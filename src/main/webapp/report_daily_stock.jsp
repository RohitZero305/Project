<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Daily Stock Report</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #fdf5e6; }
        .app-window { border: 2px solid #888; border-radius: 5px; background-color: #fff; margin-top: 20px; box-shadow: 0px 4px 8px rgba(0,0,0,0.2); }
        .window-header { background-color: #dcdcdc; padding: 5px 15px; font-weight: bold; border-bottom: 1px solid #888; color: #b22222; text-transform: uppercase; }
        .sidebar-panel { background-color: #d8bfd8; padding: 20px; min-height: 600px; border-right: 2px solid #888; }
        .main-panel { background-color: #e9ecef; padding: 20px; }
        .action-btn { width: 100%; margin-bottom: 15px; background-color: #f8f9fa; border: 1px solid #999; box-shadow: 1px 1px 3px rgba(0,0,0,0.2); font-weight: bold; }
        .action-btn:hover { background-color: #e2e6ea; }
        
        /* Report Specific Styling */
        .report-paper { background-color: white; padding: 30px; border: 1px solid #ccc; box-shadow: 0px 0px 10px rgba(0,0,0,0.1); margin: 0 auto; max-width: 950px; }
        .report-title { text-align: center; font-weight: bold; color: #000; margin-bottom: 5px; font-size: 1.3rem; }
        .report-subtitle { text-align: center; font-weight: bold; font-size: 1.1rem; margin-bottom: 20px; text-decoration: underline; }
        .table-report { margin-bottom: 20px; width: 100%; border-collapse: collapse; }
        .table-report th { background-color: #f8f9fa !important; border: 1px solid #000; text-align: center; vertical-align: middle; padding: 6px; font-size: 0.85rem; }
        .table-report td { border: 1px solid #000; padding: 4px 8px; font-size: 0.85rem; }
        .section-header { background-color: #e9ecef !important; font-weight: bold; text-align: left !important; }
        
        @media print {
            body * { visibility: hidden; }
            #printableArea, #printableArea * { visibility: visible; }
            #printableArea { position: absolute; left: 0; top: 0; width: 100%; box-shadow: none; border: none; padding: 0; }
        }
    </style>
</head>
<body>
    <jsp:include page="includes/navbar.jsp" />

    <div class="container-fluid px-4 mb-5">
        <a href="dashboard.jsp" class="btn btn-sm btn-outline-dark mt-2">&larr; Back to Dashboard</a>
        <div class="row app-window mx-2">
            <div class="window-header">DAILY STOCK DATA REPORT</div>
            <div class="row m-0 p-0">
                
                <div class="col-md-2 sidebar-panel">
                    <button type="button" class="btn action-btn mt-2 text-primary" onclick="window.print()">Print Report</button>
                    <button type="button" class="btn action-btn text-danger">Export to PDF</button>
                    <button type="button" class="btn action-btn text-success">Export to Excel</button>
                    <a href="dashboard.jsp" class="btn action-btn mt-5">Close</a>
                </div>

                <div class="col-md-10 main-panel">
                    
                    <form action="GenerateDailyStockServlet" method="GET" class="mb-4 bg-white p-3 border rounded shadow-sm w-75 mx-auto">
                        <div class="row align-items-center justify-content-center">
                            <label class="col-auto fw-bold text-dark">Select Stock Date:</label>
                            <div class="col-auto">
                                <input type="date" class="form-control form-control-sm" name="reportDate" required>
                            </div>
                            <div class="col-auto">
                                <button type="submit" class="btn btn-sm btn-dark px-4 fw-bold">Generate</button>
                            </div>
                        </div>
                    </form>

                    <div id="printableArea" class="report-paper">
                        <h3 class="report-title">Shri. Chhatrapati S.S.K. Ltd, Bhavaninagar.</h3>
                        <h5 class="report-subtitle">Daily Product & By-Product Stock Ledger</h5>
                        
                        <div class="row mb-3" style="font-size: 0.95rem; font-weight: bold;">
                            <div class="col-4">Season: 2025-2026</div>
                            <div class="col-4 text-center">Unit: 1 (Combine)</div>
                            <div class="col-4 text-end">Date: 15/12/2025</div>
                        </div>

                        <table class="table table-report table-sm">
                            <thead>
                                <tr>
                                    <th style="width: 5%;">Sr.</th>
                                    <th style="width: 25%;">Product Name</th>
                                    <th style="width: 10%;">Unit</th>
                                    <th style="width: 15%;">Opening Balance</th>
                                    <th style="width: 15%;">Production (Today)</th>
                                    <th style="width: 15%;">Dispatch / Sale</th>
                                    <th style="width: 15%;">Closing Balance</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td class="section-header" colspan="7">1. Final Sugar Stock</td>
                                </tr>
                                <tr>
                                    <td class="text-center">1.1</td>
                                    <td>Sugar Grade: L-30</td>
                                    <td class="text-center">Qtls</td>
                                    <td class="text-end">12,500.00</td>
                                    <td class="text-end">1,200.00</td>
                                    <td class="text-end">500.00</td>
                                    <td class="text-end fw-bold">13,200.00</td>
                                </tr>
                                <tr>
                                    <td class="text-center">1.2</td>
                                    <td>Sugar Grade: M-30</td>
                                    <td class="text-center">Qtls</td>
                                    <td class="text-end">45,000.00</td>
                                    <td class="text-end">2,500.00</td>
                                    <td class="text-end">1,000.00</td>
                                    <td class="text-end fw-bold">46,500.00</td>
                                </tr>
                                <tr>
                                    <td class="text-center">1.3</td>
                                    <td>Sugar Grade: S1-30</td>
                                    <td class="text-center">Qtls</td>
                                    <td class="text-end">8,200.00</td>
                                    <td class="text-end">450.00</td>
                                    <td class="text-end">0.00</td>
                                    <td class="text-end fw-bold">8,650.00</td>
                                </tr>
                                <tr>
                                    <td class="text-center">1.4</td>
                                    <td>Raw Sugar</td>
                                    <td class="text-center">Qtls</td>
                                    <td class="text-end">0.00</td>
                                    <td class="text-end">0.00</td>
                                    <td class="text-end">0.00</td>
                                    <td class="text-end fw-bold">0.00</td>
                                </tr>
                                <tr>
                                    <td class="text-center">1.5</td>
                                    <td>Brown / BISS Sugar</td>
                                    <td class="text-center">Qtls</td>
                                    <td class="text-end">350.00</td>
                                    <td class="text-end">25.00</td>
                                    <td class="text-end">0.00</td>
                                    <td class="text-end fw-bold">375.00</td>
                                </tr>
                                <tr class="bg-light fw-bold">
                                    <td colspan="2" class="text-end">Total Sugar:</td>
                                    <td class="text-center">Qtls</td>
                                    <td class="text-end">66,050.00</td>
                                    <td class="text-end">4,175.00</td>
                                    <td class="text-end">1,500.00</td>
                                    <td class="text-end text-primary">68,725.00</td>
                                </tr>

                                <tr>
                                    <td class="section-header" colspan="7">2. By-Products Stock</td>
                                </tr>
                                <tr>
                                    <td class="text-center">2.1</td>
                                    <td>Final Molasses</td>
                                    <td class="text-center">MT</td>
                                    <td class="text-end">8,450.250</td>
                                    <td class="text-end">145.300</td>
                                    <td class="text-end">200.000</td>
                                    <td class="text-end fw-bold">8,395.550</td>
                                </tr>
                                <tr>
                                    <td class="text-center">2.2</td>
                                    <td>Bagasse (Loose & Baled)</td>
                                    <td class="text-center">MT</td>
                                    <td class="text-end">15,200.000</td>
                                    <td class="text-end">925.500</td>
                                    <td class="text-end">850.000 <br><small>(Boiler/Cogen)</small></td>
                                    <td class="text-end fw-bold">15,275.500</td>
                                </tr>
                                <tr>
                                    <td class="text-center">2.3</td>
                                    <td>Press Mud / Filter Cake</td>
                                    <td class="text-center">MT</td>
                                    <td class="text-end">2,100.000</td>
                                    <td class="text-end">120.000</td>
                                    <td class="text-end">150.000 <br><small>(Given to Farmers)</small></td>
                                    <td class="text-end fw-bold">2,070.000</td>
                                </tr>
                            </tbody>
                        </table>
                        
                        <div class="row mt-5">
                            <div class="col-3 text-center fw-bold mt-5">Store Keeper</div>
                            <div class="col-3 text-center fw-bold mt-5">Chief Chemist</div>
                            <div class="col-3 text-center fw-bold mt-5">Chief Accountant</div>
                            <div class="col-3 text-center fw-bold mt-5">Managing Director</div>
                        </div>
                    </div>

                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>