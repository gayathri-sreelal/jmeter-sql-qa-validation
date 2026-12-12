# Performance Testing (Apache JMeter) & SQL Data Validation

QA portfolio demonstrating:
1. **Load & Performance Testing (`web_load_test_plan.jmx`)** using **Apache JMeter**.
2. **Backend Database QA Validation (`sql_data_validation_queries.sql`)** for verifying data integrity, duplicate prevention, workflow state transitions, and financial/order reconciliation.

## 1. Apache JMeter Test Plan (`web_load_test_plan.jmx`)
- **Target:** Public REST endpoints (`jsonplaceholder.typicode.com`)
- **Configuration:** 20 virtual users, 10s ramp-up, 3 loop iterations, HTTP `200` Response Assertion, `2000ms` Duration Assertion, Summary Report listener.

### Run in Non-GUI Mode
```bash
jmeter -n -t web_load_test_plan.jmx -l results.jtl -e -o report-html
```

## 2. SQL Backend Data Validation (`sql_data_validation_queries.sql`)
Covers practical QA backend checks inspired by enterprise & e-governance ERP verification:
- Null / missing mandatory field audits
- Duplicate transaction / registration detection
- Foreign-key orphan record checks
- Order / invoice total vs. line-item sum reconciliation
- Workflow status transition validation
