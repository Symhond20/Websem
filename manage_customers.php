<?php
/** Renders customer management and customer-order detail interactions. */
require_once __DIR__ . '/../require_admin.php';

$adminPageTitle = 'Customer Management | Nasugbu Aquatica';
$adminTopbarTitle = 'Welcome, Admin to Customer Management';
$activeAdminSection = 'customers';

require __DIR__ . '/../../includes/admin_header.php';
?>

<section class="admin-orders-panel" aria-label="Registered customers">
    <div class="admin-orders-toolbar">
        <div>
            <h2>Registered customers</h2>
            <p>Review customer contact information and order history.</p>
        </div>

        <div class="admin-orders-filters">
            <label class="admin-order-search">
                <i class="bi bi-search" aria-hidden="true"></i>
                <span class="visually-hidden">Search customers</span>
                <input
                    id="customerSearch"
                    type="search"
                    class="form-control"
                    placeholder="Name, email, or phone"
                >
            </label>

            <button
                id="refreshCustomersButton"
                class="admin-orders-refresh"
                type="button"
                aria-label="Refresh customers"
                title="Refresh customers"
            >
                <i class="bi bi-arrow-clockwise" aria-hidden="true"></i>
            </button>
        </div>
    </div>

    <div
        id="customerMessage"
        class="alert d-none mx-3 mt-3 mb-0"
        role="status"
        aria-live="polite"
    ></div>

    <div class="table-responsive admin-orders-table-wrap">
        <table class="table admin-orders-table mb-0">
            <thead>
                <tr>
                    <th scope="col">Customer</th>
                    <th scope="col">Contact</th>
                    <th scope="col">Registered</th>
                    <th scope="col">Orders</th>
                    <th scope="col">Paid total</th>
                    <th scope="col" class="text-end">Details</th>
                </tr>
            </thead>

            <tbody id="customersTableBody">
                <tr>
                    <td colspan="6" class="admin-orders-empty">
                        Loading customers…
                    </td>
                </tr>
            </tbody>
        </table>
    </div>

    <div class="admin-orders-footer">
        <span id="customerCount" aria-live="polite">Loading customers…</span>
    </div>
</section>

<!-- Customer Details Modal -->
<div
    class="modal fade admin-order-modal"
    id="customerDetailsModal"
    tabindex="-1"
    aria-labelledby="customerDetailsHeading"
    aria-hidden="true"
>
    <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
        <div class="modal-content">
            <div class="modal-header">
                <div>
                    <p class="admin-order-modal-eyebrow">Customer account</p>
                    <h2 class="modal-title" id="customerDetailsHeading">
                        Customer details
                    </h2>
                </div>

                <button
                    type="button"
                    class="btn-close"
                    data-bs-dismiss="modal"
                    aria-label="Close"
                ></button>
            </div>

            <div class="modal-body">
                <div id="customerDetailsLoading" class="admin-order-detail-loading">
                    Loading customer details…
                </div>

                <div id="customerDetailsContent" class="d-none">
                    <div
                        id="customerDetailFields"
                        class="admin-order-detail-grid"
                    ></div>

                    <div class="admin-order-items-heading">
                        <h3>Recent orders</h3>
                        <span id="customerOrderCount"></span>
                    </div>

                    <div class="table-responsive">
                        <table class="table admin-order-items-table mb-0">
                            <thead>
                                <tr>
                                    <th scope="col">Order</th>
                                    <th scope="col">Date</th>
                                    <th scope="col">Status</th>
                                    <th scope="col" class="text-end">Total</th>
                                </tr>
                            </thead>

                            <tbody id="customerOrdersTableBody"></tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
document.addEventListener('DOMContentLoaded', function () {

    // Get customer management elements
    const tableBody = document.getElementById('customersTableBody');
    const customerCount = document.getElementById('customerCount');
    const customerMessage = document.getElementById('customerMessage');
    const searchInput = document.getElementById('customerSearch');
    const refreshButton = document.getElementById('refreshCustomersButton');

    // Get customer details modal elements
    const modalElement = document.getElementById('customerDetailsModal');
    const modal = bootstrap.Modal.getOrCreateInstance(modalElement);
    const detailsLoading = document.getElementById('customerDetailsLoading');
    const detailsContent = document.getElementById('customerDetailsContent');
    const detailFields = document.getElementById('customerDetailFields');
    const customerOrdersBody = document.getElementById('customerOrdersTableBody');
    const customerOrderCount = document.getElementById('customerOrderCount');

    // Format currency using Philippine peso
    const currency = new Intl.NumberFormat('en-PH', {
        style: 'currency',
        currency: 'PHP'
    });

    let customers = [];
    let listRequestSequence = 0;
    let detailRequestSequence = 0;

    // Builds the URL for the customer data endpoint
    function getCustomerEndpoint() {
        return new URL('process/fetch_customers.php', window.location.href);
    }

    // Requests customer information from the server
    async function requestCustomerData(url) {
        const response = await fetch(url, {
            headers: {
                'X-Requested-With': 'XMLHttpRequest'
            },
            cache: 'no-store',
            credentials: 'same-origin'
        });

        let payload;

        try {
            payload = await response.json();
        } catch (error) {
            throw new Error('The server returned an invalid response.');
        }

        if (!response.ok || !payload || payload.success !== true) {
            throw new Error(
                payload && payload.message
                    ? payload.message
                    : 'Unable to load customer information.'
            );
        }

        return payload;
    }

    // Formats a server date for the customer list and order history
    function formatDate(value, includeTime) {
        if (!value) {
            return '—';
        }

        const date = new Date(value.replace(' ', 'T'));

        if (Number.isNaN(date.getTime())) {
            return value;
        }

        const options = includeTime
            ? {
                dateStyle: 'medium',
                timeStyle: 'short'
            }
            : {
                dateStyle: 'medium'
            };

        return new Intl.DateTimeFormat('en-PH', options).format(date);
    }

    // Creates a table cell using text content
    function makeCell(value, className) {
        const cell = document.createElement('td');

        cell.textContent = value || '—';

        if (className) {
            cell.className = className;
        }

        return cell;
    }

    // Displays a customer-management notice
    function showMessage(message, type) {
        customerMessage.textContent = message;
        customerMessage.className = 'alert alert-' + type + ' mx-3 mt-3 mb-0';
    }

    // Hides and clears the current notice
    function clearMessage() {
        customerMessage.textContent = '';
        customerMessage.className = 'alert d-none mx-3 mt-3 mb-0';
    }

    // Renders the customer table using the current search filter
    function renderCustomers() {
        const term = searchInput.value.trim().toLocaleLowerCase();

        const filtered = customers.filter(function (customer) {
            const searchableValues = [
                customer.name,
                customer.username,
                customer.email,
                customer.phone
            ];

            return !term || searchableValues
                .join(' ')
                .toLocaleLowerCase()
                .includes(term);
        });

        tableBody.replaceChildren();

        if (filtered.length === 0) {
            const row = document.createElement('tr');
            const cell = document.createElement('td');

            cell.colSpan = 6;
            cell.className = 'admin-orders-empty';

            cell.textContent = customers.length === 0
                ? 'No customer accounts have registered yet.'
                : 'No customers match your search.';

            row.append(cell);
            tableBody.append(row);

            customerCount.textContent = customers.length === 0
                ? '0 customers'
                : '0 of ' + customers.length + ' customers';

            return;
        }

        filtered.forEach(function (customer) {
            const row = document.createElement('tr');

            // Customer name and username
            const customerCell = document.createElement('td');
            customerCell.className = 'admin-order-customer';

            const name = document.createElement('strong');
            name.textContent = customer.name || customer.username;

            const username = document.createElement('small');
            username.textContent = '@' + customer.username;

            customerCell.append(name, username);

            // Customer contact information
            const contactCell = document.createElement('td');
            contactCell.className = 'admin-order-payment-cell';

            const email = document.createElement('span');
            email.textContent = customer.email;

            const phone = document.createElement('small');
            phone.textContent = customer.phone || 'No phone number';

            contactCell.append(email, phone);

            // Order count
            const ordersCell = document.createElement('td');
            ordersCell.textContent = String(customer.order_count);

            // View customer details button
            const viewCell = document.createElement('td');
            viewCell.className = 'text-end';

            const viewButton = document.createElement('button');
            viewButton.type = 'button';
            viewButton.className = 'admin-order-view-button';
            viewButton.dataset.customerId = String(customer.user_id);
            viewButton.textContent = 'View';

            viewCell.append(viewButton);

            // Add customer information to the row
            row.append(
                customerCell,
                contactCell,
                makeCell(formatDate(customer.created_at, false), ''),
                ordersCell,
                makeCell(
                    currency.format(Number(customer.paid_total)),
                    'admin-order-total'
                ),
                viewCell
            );

            tableBody.append(row);
        });

        customerCount.textContent = filtered.length === customers.length
            ? customers.length + ' customer' + (customers.length === 1 ? '' : 's')
            : filtered.length + ' of ' + customers.length + ' customers';
    }

    // Fetches the customer list and refreshes the table
    async function loadCustomers() {
        const requestId = ++listRequestSequence;

        clearMessage();
        refreshButton.disabled = true;
        customerCount.textContent = 'Loading customers…';

        const row = document.createElement('tr');
        const cell = document.createElement('td');

        cell.colSpan = 6;
        cell.className = 'admin-orders-empty';
        cell.textContent = 'Loading customers…';

        row.append(cell);
        tableBody.replaceChildren(row);

        try {
            const result = await requestCustomerData(getCustomerEndpoint());

            if (requestId !== listRequestSequence) {
                return;
            }

            customers = result.customers;
            renderCustomers();

        } catch (error) {
            if (requestId !== listRequestSequence) {
                return;
            }

            customers = [];

            const errorRow = document.createElement('tr');
            const errorCell = document.createElement('td');

            errorCell.colSpan = 6;
            errorCell.className = 'admin-orders-empty is-error';
            errorCell.textContent = error.message;

            errorRow.append(errorCell);
            tableBody.replaceChildren(errorRow);

            customerCount.textContent = 'Customers could not be loaded.';

        } finally {
            if (requestId === listRequestSequence) {
                refreshButton.disabled = false;
            }
        }
    }

    // Adds one labeled value to the customer-details panel
    function addDetail(label, value) {
        const item = document.createElement('div');
        item.className = 'admin-order-detail';

        const term = document.createElement('span');
        term.textContent = label;

        const detail = document.createElement('strong');
        detail.textContent = value || '—';

        item.append(term, detail);
        detailFields.append(item);
    }

    // Renders one customer's profile information and recent orders
    function renderCustomerDetails(customer, orders) {
        document.getElementById('customerDetailsHeading').textContent =
            customer.name || customer.username;

        detailFields.replaceChildren();

        addDetail('Full name', customer.name);
        addDetail('Username', '@' + customer.username);
        addDetail('Email', customer.email);
        addDetail('Phone', customer.phone);
        addDetail('Address', customer.address);
        addDetail('Registered', formatDate(customer.created_at, true));
        addDetail('Total orders', String(customer.order_count));
        addDetail('Paid total', currency.format(Number(customer.paid_total)));

        customerOrdersBody.replaceChildren();

        if (orders.length === 0) {
            const row = document.createElement('tr');
            const cell = document.createElement('td');

            cell.colSpan = 4;
            cell.className = 'admin-orders-empty';
            cell.textContent = 'This customer has not placed any orders.';

            row.append(cell);
            customerOrdersBody.append(row);

        } else {
            orders.forEach(function (order) {
                const row = document.createElement('tr');

                const code = document.createElement('td');
                code.textContent = order.order_code;

                const statusCell = document.createElement('td');

                const status = document.createElement('span');
                status.className = 'admin-order-status is-' +
                    order.order_status.toLocaleLowerCase();
                status.textContent = order.order_status;

                statusCell.append(status);

                row.append(
                    code,
                    makeCell(formatDate(order.created_at, true), ''),
                    statusCell,
                    makeCell(
                        currency.format(Number(order.total)),
                        'text-end'
                    )
                );

                customerOrdersBody.append(row);
            });
        }

        customerOrderCount.textContent =
            orders.length + ' recent order' + (orders.length === 1 ? '' : 's');

        detailsLoading.classList.add('d-none');
        detailsContent.classList.remove('d-none');
    }

    // Loads a customer's profile and recent orders
    async function loadCustomerDetails(userId) {
        const requestId = ++detailRequestSequence;

        detailsLoading.textContent = 'Loading customer details…';
        detailsLoading.classList.remove('d-none');
        detailsContent.classList.add('d-none');

        modal.show();

        const url = getCustomerEndpoint();
        url.searchParams.set('id', String(userId));

        try {
            const result = await requestCustomerData(url);

            if (requestId !== detailRequestSequence) {
                return;
            }

            renderCustomerDetails(result.customer, result.orders);

        } catch (error) {
            if (requestId !== detailRequestSequence) {
                return;
            }

            detailsLoading.textContent = error.message;
        }
    }

    // Handles clicks on customer View buttons
    tableBody.addEventListener('click', function (event) {
        const button = event.target.closest('button[data-customer-id]');

        if (!button) {
            return;
        }

        const userId = Number(button.dataset.customerId);

        if (Number.isInteger(userId) && userId > 0) {
            loadCustomerDetails(userId);
        }
    });

    // Search customers while typing
    searchInput.addEventListener('input', function () {
        renderCustomers();
    });

    // Refresh the customer list
    refreshButton.addEventListener('click', function () {
        loadCustomers();
    });

    // Reset pending detail requests when the modal closes
    modalElement.addEventListener('hidden.bs.modal', function () {
        detailRequestSequence += 1;
        detailsLoading.textContent = 'Loading customer details…';
    });

    // Load customers when the page is ready
    loadCustomers();
});
</script>

<?php require __DIR__ . '/../../includes/admin_footer.php'; ?>

