package com.employee.dao;

import java.util.ArrayList;
import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.cfg.Configuration;

import com.employee.model.Employee;

public class EmployeeDAO {
	Transaction transaction = null;

    private static final SessionFactory FACTORY = buildSessionFactory();

    private static SessionFactory buildSessionFactory() {
        try {
            return new Configuration()
                    .configure("hibernate.cfg.xml")
                    .buildSessionFactory();
        } catch (Throwable ex) {
            System.err.println("Initial SessionFactory creation failed: " + ex);
            ex.printStackTrace();
            throw new ExceptionInInitializerError(ex);
        }
    }

    public boolean addEmployee(Employee employee) {
        try (Session session = FACTORY.openSession()) {
            transaction = session.beginTransaction();
            session.save(employee);
            transaction.commit();
            return true;
        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            e.printStackTrace();
            return false;
        }
    }

    public List<Employee> GetAllEmployee() {
        List<Employee> employees = new ArrayList<>();
        try (Session session = FACTORY.openSession()) {
            transaction = session.beginTransaction();
            employees = session.createQuery("from Employee", Employee.class).list();
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            e.printStackTrace();
        }
        return employees;
    }
    public Employee getEmployeeeById(int id) {
        try (Session session = FACTORY.openSession()) {
            transaction = session.beginTransaction();
            Employee employee = session.get(Employee.class, id);
            transaction.commit();
            return employee;
        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            e.printStackTrace();
        }
		return null;
	}

    public boolean updateEmployee(Employee employee) {
		try(Session session = FACTORY.openSession()) {
			transaction = session.beginTransaction();
			session.update(employee);
			transaction.commit();
			return  true;
		} catch (Exception e) {
		return false;
		}
	}
    public boolean deleteEmployee(int id) {
		try(Session session = FACTORY.openSession()) {
			transaction = session.beginTransaction();
			Employee employee = session.get(Employee.class, id);
			if (employee!=null) {
				session.delete(employee);
				transaction.commit();
				return  true;
			}
			return  false;
		} catch (Exception e) {
		return false;
		}
	}
}
