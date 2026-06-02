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

                <div class="col-md-6">

                    <div class="card shadow">

                        <div class="card-header bg-primary text-white">
                            <h3 class="text-center">
                                Add New Car
                            </h3>
                        </div>

                        <div class="card-body">

                            <form action="insert">

                                <div class="form-group">

                                    <label>Brand</label>

                                    <input type="text"
                                           name="brand"
                                           class="form-control"
                                           placeholder="Enter Brand"
                                           required>

                                </div>

                                <div class="form-group">

                                    <label>Model</label>

                                    <input type="text"
                                           name="model"
                                           class="form-control"
                                           placeholder="Enter Model"
                                           required>

                                </div>

                                <div class="form-group">

                                    <label>Cyclinder</label>

                                    <input type="number"
                                           name="cyclinder"
                                           class="form-control"
                                           placeholder="Enter Number of Cyclinders"
                                           required>

                                </div>

                                <div class="form-group">

                                    <label>Price</label>

                                    <input type="text"
                                           name="price"
                                           class="form-control"
                                           placeholder="Enter Price"
                                           required>

                                </div>

                                <div class="text-center">

                                    <input type="submit"
                                           value="Save"
                                           class="btn btn-success">

                                    <a href="list"
                                       class="btn btn-secondary">
                                        Back
                                    </a>

                                </div>

                            </form>

                        </div>

                    </div>

                </div>

            </div>

        </div>

    </body>
</html>