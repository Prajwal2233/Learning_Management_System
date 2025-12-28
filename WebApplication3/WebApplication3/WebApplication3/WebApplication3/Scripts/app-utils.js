/**
 * LearnEase Common JavaScript Utilities
 * Optimized for ASP.NET Web Forms & Bootstrap 5
 */

const LearnEase = {
    // 1. Enhanced Form Validation
    // Checks both HTML5 required and Bootstrap is-invalid classes
    validateForm: function (containerId) {
        const container = document.getElementById(containerId);
        if (!container) return false;

        let isValid = true;
        const inputs = container.querySelectorAll('input, select, textarea');

        inputs.forEach(input => {
            if (input.hasAttribute('required') && !input.value.trim()) {
                isValid = false;
                input.classList.add('is-invalid');
            } else {
                input.classList.remove('is-invalid');
            }
        });

        return isValid;
    },

    // 2. Real-time Password Strength Meter
    // Returns an object with score and Bootstrap color class
    checkPasswordStrength: function (password) {
        let score = 0;
        if (password.length > 8) score++;
        if (/[A-Z]/.test(password)) score++;
        if (/[0-9]/.test(password)) score++;
        if (/[^A-Za-z0-9]/.test(password)) score++;

        const results = [
            { label: 'Weak', color: 'bg-danger', percent: 25 },
            { label: 'Fair', color: 'bg-warning', percent: 50 },
            { label: 'Good', color: 'bg-info', percent: 75 },
            { label: 'Strong', color: 'bg-success', percent: 100 }
        ];

        return results[Math.min(score, 3)];
    },

    // 3. Robust Global Alert System
    // Fixed to prevent multiple alerts from overlapping
    showAlert: function (message, type = 'success') {
        const wrapper = document.getElementById('alert-wrapper') || this.createAlertWrapper();
        const alertDiv = document.createElement('div');

        alertDiv.className = `alert alert-${type} alert-dismissible fade show shadow-sm`;
        alertDiv.innerHTML = `
            <div class="d-flex align-items-center">
                <i class="bi bi-${type === 'success' ? 'check-circle' : 'exclamation-triangle'}-fill me-2"></i>
                <div>${message}</div>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>`;

        wrapper.appendChild(alertDiv);

        // Auto-close after 4 seconds
        setTimeout(() => {
            const bsAlert = bootstrap.Alert.getOrCreateInstance(alertDiv);
            if (bsAlert) bsAlert.close();
        }, 4000);
    },

    createAlertWrapper: function () {
        const wrapper = document.createElement('div');
        wrapper.id = 'alert-wrapper';
        wrapper.className = 'position-fixed top-0 start-50 translate-middle-x mt-3';
        wrapper.style.zIndex = '1080';
        wrapper.style.minWidth = '300px';
        document.body.appendChild(wrapper);
        return wrapper;
    },

    // 4. Dynamic Navigation Highlighting
    setActiveNav: function () {
        const currentPath = window.location.pathname.toLowerCase();
        document.querySelectorAll('.nav-link').forEach(link => {
            const href = link.getAttribute('href')?.toLowerCase();
            if (href && currentPath.includes(href) && href !== 'default.aspx') {
                link.classList.add('active', 'fw-bold');
            }
        });
    }
};

// 5. Lifecycle Management (The ASP.NET Secret Sauce)
function initScripts() {
    LearnEase.setActiveNav();

    // Smooth scroll logic
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
        anchor.addEventListener('click', function (e) {
            const target = document.querySelector(this.getAttribute('href'));
            if (target) {
                e.preventDefault();
                target.scrollIntoView({ behavior: 'smooth' });
            }
        });
    });
}

// Ensure scripts run on initial load AND after UpdatePanel postbacks
document.addEventListener('DOMContentLoaded', initScripts);

if (typeof Sys !== 'undefined' && typeof Sys.WebForms !== 'undefined') {
    Sys.WebForms.PageRequestManager.getInstance().add_endRequest(initScripts);
}