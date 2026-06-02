<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
    <head>
        <title>Car Shop Application</title>

        <link rel="stylesheet"
              href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">

    </head>

    <body class="bg-light">

        <div class="container mt-5">

            <div class="row justify-content-center">

                <div class="col-md-8">

                    <div class="card shadow">

                        <div class="card-header bg-dark text-white text-center">

                            <h1>Car Shop MVC Application</h1>

                        </div>

                        <div class="card-body">

                            <ul class="list-group">

                                <li class="list-group-item">

                                    <a href="http://localhost:8080/Car_Shop/list"
                                       class="btn btn-primary btn-block">

                                        All Car List

                                    </a>

                                </li>

                                <li class="list-group-item">

                                    <a href="http://localhost:8080/Car_Shop/new"
                                       class="btn btn-success btn-block">

                                        Add New Car

                                    </a>

                                </li>

                            </ul>

                        </div>

                    </div>

                </div>

            </div>

        </div>

    </body>
</html>