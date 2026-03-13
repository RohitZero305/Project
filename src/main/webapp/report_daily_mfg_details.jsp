<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Daily Manufacturing Details Report</title>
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
        .report-paper { background-color: white; padding: 30px; border: 1px solid #ccc; box-shadow: 0px 0px 10px rgba(0,0,0,0.1); margin: 0 auto; max-width: 900px; }
        .report-title { text-align: center; font-weight: bold; color: #000; margin-bottom: 5px; }
        .report-subtitle { text-align: center; font-weight: bold; font-size: 1.1rem; margin-bottom: 20px; }
        .table-report th { background-color: #f8f9fa !important; border: 1px solid #000; text-align: center; vertical-align: middle; padding: 5px; font-size: 0.9rem; }
        .table-report td { border: 1px solid #000; padding: 4px 8px; font-size: 0.9rem; }
        
        @media print {
            body * { visibility: hidden; }
            #printableArea, #printableArea * { visibility: visible; }
            #printableArea { position: absolute; left: 0; top: 0; width: 100%; box-shadow: none; border: none; }
        }
    </style>
</head>
<body>
    <jsp:include page="includes/navbar.jsp" />

    <div class="container-fluid px-4 mb-5">
        <a href="dashboard.jsp" class="btn btn-sm btn-outline-dark mt-2">&larr; Back to Dashboard</a>
        <div class="row app-window mx-2">
            <div class="window-header">DAILY MANUFACTURING (DETAILS) REPORT</div>
            <div class="row m-0 p-0">
                
                <div class="col-md-2 sidebar-panel">
                    <button type="button" class="btn action-btn mt-2 text-primary" onclick="window.print()">Print Report</button>
                    <button type="button" class="btn action-btn text-danger">Export to PDF</button>
                    <button type="button" class="btn action-btn text-success">Export to Excel</button>
                    <a href="dashboard.jsp" class="btn action-btn mt-5">Close</a>
                </div>

                <div class="col-md-10 main-panel">
                    
                    <form action="GenerateMfgDetailsServlet" method="GET" class="mb-4 bg-white p-3 border rounded shadow-sm w-75 mx-auto">
                        <div class="row align-items-center justify-content-center">
                            <label class="col-auto fw-bold text-dark">Select Date:</label>
                            <div class="col-auto">
                                <input type="date" class="form-control form-control-sm" name="reportDate" value="2025-11-01" required>
                            </div>
                            <div class="col-auto">
                                <button type="submit" class="btn btn-sm btn-dark px-4 fw-bold">Generate</button>
                            </div>
                        </div>
                    </form>

                    <div id="printableArea" class="report-paper">
                        <h3 class="report-title">Shri. Chhatrapati S.S.K. Ltd, Bhavaninagar.</h3>
                        <h5 class="report-subtitle">Daily Manufacturing Details<br><span class="text-muted" style="font-size: 1rem;">Combine Report</span></h5>
                        
                        <div class="row mb-3">
                            <div class="col-6 fw-bold">Season: 2025-2026</div>
                            <div class="col-6 fw-bold text-end">Crush Date: 01/11/2025</div>
                        </div>

                        <table class="table table-report table-sm mb-0">
                            <thead>
                                <tr>
                                    <th style="width: 8%;">Sr No</th>
                                    <th style="width: 35%;">Particulars</th>
                                    <th style="width: 15%;">Brix</th>
                                    <th style="width: 15%;">Pol %</th>
                                    <th style="width: 15%;">Purity</th>
                                    <th style="width: 12%;">Remark</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td class="text-center">1</td>
                                    <td>Primary Juice</td>
                                    <td class="text-end">17.76</td>
                                    <td class="text-end">14.87</td>
                                    <td class="text-end">83.73</td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td class="text-center">2</td>
                                    <td>Mixed Juice</td>
                                    <td class="text-end">11.64</td>
                                    <td class="text-end">9.51</td>
                                    <td class="text-end">81.70</td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td class="text-center">3</td>
                                    <td>Last Expressed Juice</td>
                                    <td class="text-end">3.38</td>
                                    <td class="text-end">2.61</td>
                                    <td class="text-end">77.22</td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td class="text-center">4</td>
                                    <td>Clear Juice</td>
                                    <td class="text-end">9.75</td>
                                    <td class="text-end">11.89</td>
                                    <td class="text-end">82.00</td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td class="text-center">5</td>
                                    <td>Unsulphered Syrup</td>
                                    <td class="text-end">53.49</td>
                                    <td class="text-end">43.99</td>
                                    <td class="text-end">43.99</td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td class="text-center">6</td>
                                    <td>Sulphered Syrup</td>
                                    <td class="text-end">0.00</td>
                                    <td class="text-end">0.00</td>
                                    <td class="text-end">0.00</td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td class="text-center">7</td>
                                    <td>A Massecuite</td>
                                    <td class="text-end">0.00</td>
                                    <td class="text-end">0.00</td>
                                    <td class="text-end">0.00</td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td class="text-center">8</td>
                                    <td>B Massecuite</td>
                                    <td class="text-end">89.17</td>
                                    <td class="text-end">73.30</td>
                                    <td class="text-end">82.20</td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td class="text-center">9</td>
                                    <td>C Massecuite</td>
                                    <td class="text-end">0.00</td>
                                    <td class="text-end">0.00</td>
                                    <td class="text-end">0.00</td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td class="text-center">10</td>
                                    <td>A Heavy Molasses</td>
                                    <td class="text-end">0.00</td>
                                    <td class="text-end">0.00</td>
                                    <td class="text-end">0.00</td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td class="text-center">11</td>
                                    <td>B Heavy Molasses</td>
                                    <td class="text-end">0.00</td>
                                    <td class="text-end">0.00</td>
                                    <td class="text-end">0.00</td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td class="text-center">12</td>
                                    <td>Final Molasses</td>
                                    <td class="text-end">86.08</td>
                                    <td class="text-end">27.02</td>
                                    <td class="text-end">31.39</td>
                                    <td></td>
                                </tr>
                            </tbody>
                        </table>
                        
                        <div class="row mt-5">
                            <div class="col-4 text-center fw-bold mt-4">Lab Incharge</div>
                            <div class="col-4 text-center fw-bold mt-4">Chief Chemist</div>
                            <div class="col-4 text-center fw-bold mt-4">Managing Director</div>
                        </div>
                    </div>

                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>