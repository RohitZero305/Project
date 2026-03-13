<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>RT-7(C) Stock Entry</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #fdf5e6; }
        .app-window { border: 2px solid #888; border-radius: 5px; background-color: #fff; margin-top: 20px; box-shadow: 0px 4px 8px rgba(0,0,0,0.2); }
        .window-header { background-color: #dcdcdc; padding: 5px 15px; font-weight: bold; border-bottom: 1px solid #888; color: #b22222; text-transform: uppercase; }
        .sidebar-panel { background-color: #d8bfd8; padding: 20px; min-height: 600px; border-right: 2px solid #888; }
        .main-panel { background-color: #87cefa; padding: 20px; }
        .action-btn { width: 100%; margin-bottom: 15px; background-color: #f8f9fa; border: 1px solid #999; box-shadow: 1px 1px 3px rgba(0,0,0,0.2); }
        .action-btn:hover { background-color: #e2e6ea; }
        
        /* Data Grid Styling */
        .table-container { background-color: white; border: 1px solid #999; height: 380px; overflow-y: auto; margin-bottom: 15px; }
        .table th { background-color: #f0f0f0; position: sticky; top: 0; font-size: 0.85rem; z-index: 1; padding: 6px; border-bottom: 2px solid #999; }
        .table td { padding: 4px; font-size: 0.85rem; vertical-align: middle; }
        .table-striped tbody tr:nth-of-type(odd) { background-color: #e0ffff; }
        .input-grid { width: 100%; border: none; background-color: transparent; outline: none; padding: 2px 4px; }
        .input-grid:focus { background-color: #fffacd; border: 1px solid #000; }
        
        /* Tabs Styling */
        .nav-tabs .nav-link { background-color: #f0f0f0; color: #333; border: 1px solid #999; margin-right: 2px; font-weight: bold; }
        .nav-tabs .nav-link.active { background-color: #fff; color: #b22222; border-bottom-color: transparent; }
        .tab-content { background-color: #fff; padding: 15px; border: 1px solid #999; border-top: none; }
    </style>
</head>
<body>
    <jsp:include page="includes/navbar.jsp" />

    <div class="container-fluid px-4 mb-5">
        <a href="dashboard.jsp" class="btn btn-sm btn-outline-dark mt-2">&larr; Back to Dashboard</a>
        <div class="row app-window mx-2">
            <div class="window-header">RT-7(C) MONTHLY STOCK DATA ENTRY</div>
            <div class="row m-0 p-0">
                
                <div class="col-md-2 sidebar-panel">
                    <button type="button" class="btn action-btn mt-2">New</button>
                    <button type="button" class="btn action-btn">Find</button>
                    <button type="button" class="btn action-btn">Change</button>
                    <button type="button" class="btn action-btn">Save</button>
                    <button type="button" class="btn action-btn">Cancel</button>
                    <button type="button" class="btn action-btn">Delete</button>
                    <a href="dashboard.jsp" class="btn action-btn mt-5">Close</a>
                </div>

                <div class="col-md-10 main-panel">
                    <form action="RT7CStockServlet" method="POST">
                        
                        <div class="row mb-3 align-items-center bg-white p-2 border rounded shadow-sm mx-0">
                            <label class="col-auto fw-bold text-dark mb-0">Stock Date:</label>
                            <div class="col-auto">
                                <input type="date" class="form-control form-control-sm" name="stockDate" required>
                            </div>
                            <label class="col-auto fw-bold text-dark mb-0 ms-4">Report Month:</label>
                            <div class="col-auto">
                                <input type="month" class="form-control form-control-sm" name="reportMonth" required>
                            </div>
                        </div>

                        <ul class="nav nav-tabs" id="rt7cTabs" role="tablist">
                            <li class="nav-item" role="presentation">
                                <button class="nav-link active" id="process-tab" data-bs-toggle="tab" data-bs-target="#process" type="button" role="tab">In-Process Stock</button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <button class="nav-link" id="sugar-tab" data-bs-toggle="tab" data-bs-target="#sugar" type="button" role="tab">Sugar & Molasses Stock</button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <button class="nav-link" id="old-stock-tab" data-bs-toggle="tab" data-bs-target="#old-stock" type="button" role="tab">Old Season Recoveries</button>
                            </li>
                        </ul>

                        <div class="tab-content" id="rt7cTabsContent">
                            
                            <div class="tab-pane fade show active" id="process" role="tabpanel">
                                <div class="table-container shadow-sm">
                                    <table class="table table-bordered table-striped mb-0">
                                        <thead>
                                            <tr>
                                                <th style="width: 30%;">Material Name</th>
                                                <th style="width: 15%;">Volume (HL)</th>
                                                <th style="width: 15%;">Sp. Gravity</th>
                                                <th style="width: 13%;">Brix %</th>
                                                <th style="width: 13%;">Pol %</th>
                                                <th style="width: 14%;">Purity %</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <tr>
                                                <td class="fw-bold"><input type="hidden" name="matId" value="1">Clear Juice</td>
                                                <td><input type="number" step="0.01" class="input-grid" name="vol"></td>
                                                <td><input type="number" step="0.01" class="input-grid" name="spGr"></td>
                                                <td><input type="number" step="0.01" class="input-grid" name="brix"></td>
                                                <td><input type="number" step="0.01" class="input-grid" name="pol"></td>
                                                <td><input type="number" step="0.01" class="input-grid bg-light" name="purity" readonly></td>
                                            </tr>
                                            <tr>
                                                <td class="fw-bold"><input type="hidden" name="matId" value="2">Unsulphited Syrup</td>
                                                <td><input type="number" step="0.01" class="input-grid" name="vol"></td>
                                                <td><input type="number" step="0.01" class="input-grid" name="spGr"></td>
                                                <td><input type="number" step="0.01" class="input-grid" name="brix"></td>
                                                <td><input type="number" step="0.01" class="input-grid" name="pol"></td>
                                                <td><input type="number" step="0.01" class="input-grid bg-light" name="purity" readonly></td>
                                            </tr>
                                            <tr>
                                                <td class="fw-bold"><input type="hidden" name="matId" value="3">Sulphited Syrup</td>
                                                <td><input type="number" step="0.01" class="input-grid" name="vol"></td>
                                                <td><input type="number" step="0.01" class="input-grid" name="spGr"></td>
                                                <td><input type="number" step="0.01" class="input-grid" name="brix"></td>
                                                <td><input type="number" step="0.01" class="input-grid" name="pol"></td>
                                                <td><input type="number" step="0.01" class="input-grid bg-light" name="purity" readonly></td>
                                            </tr>
                                            <tr>
                                                <td class="fw-bold"><input type="hidden" name="matId" value="4">A-Massecuite</td>
                                                <td><input type="number" step="0.01" class="input-grid" name="vol"></td>
                                                <td><input type="number" step="0.01" class="input-grid" name="spGr"></td>
                                                <td><input type="number" step="0.01" class="input-grid" name="brix"></td>
                                                <td><input type="number" step="0.01" class="input-grid" name="pol"></td>
                                                <td><input type="number" step="0.01" class="input-grid bg-light" name="purity" readonly></td>
                                            </tr>
                                            <tr>
                                                <td class="fw-bold"><input type="hidden" name="matId" value="5">B-Massecuite</td>
                                                <td><input type="number" step="0.01" class="input-grid" name="vol"></td>
                                                <td><input type="number" step="0.01" class="input-grid" name="spGr"></td>
                                                <td><input type="number" step="0.01" class="input-grid" name="brix"></td>
                                                <td><input type="number" step="0.01" class="input-grid" name="pol"></td>
                                                <td><input type="number" step="0.01" class="input-grid bg-light" name="purity" readonly></td>
                                            </tr>
                                            <tr>
                                                <td class="fw-bold"><input type="hidden" name="matId" value="6">C-Massecuite</td>
                                                <td><input type="number" step="0.01" class="input-grid" name="vol"></td>
                                                <td><input type="number" step="0.01" class="input-grid" name="spGr"></td>
                                                <td><input type="number" step="0.01" class="input-grid" name="brix"></td>
                                                <td><input type="number" step="0.01" class="input-grid" name="pol"></td>
                                                <td><input type="number" step="0.01" class="input-grid bg-light" name="purity" readonly></td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>
                            </div>

                            <div class="tab-pane fade" id="sugar" role="tabpanel">
                                <div class="table-container shadow-sm">
                                    <table class="table table-bordered table-striped mb-0">
                                        <thead>
                                            <tr>
                                                <th style="width: 30%;">Product / Grade</th>
                                                <th style="width: 15%;">Quantity (Qtls)</th>
                                                <th style="width: 15%;">Sp. Gravity</th>
                                                <th style="width: 13%;">Brix %</th>
                                                <th style="width: 13%;">Pol %</th>
                                                <th style="width: 14%;">Purity %</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <tr>
                                                <td class="fw-bold"><input type="hidden" name="matId" value="10">Brown Sugar</td>
                                                <td><input type="number" step="0.01" class="input-grid" name="qty"></td>
                                                <td><input type="number" step="0.01" class="input-grid bg-light" readonly value="1.00"></td>
                                                <td><input type="number" step="0.01" class="input-grid" name="brix"></td>
                                                <td><input type="number" step="0.01" class="input-grid" name="pol"></td>
                                                <td><input type="number" step="0.01" class="input-grid bg-light" name="purity" readonly></td>
                                            </tr>
                                            <tr>
                                                <td class="fw-bold"><input type="hidden" name="matId" value="11">BISS Sugar</td>
                                                <td><input type="number" step="0.01" class="input-grid" name="qty"></td>
                                                <td><input type="number" step="0.01" class="input-grid bg-light" readonly value="1.00"></td>
                                                <td><input type="number" step="0.01" class="input-grid" name="brix"></td>
                                                <td><input type="number" step="0.01" class="input-grid" name="pol"></td>
                                                <td><input type="number" step="0.01" class="input-grid bg-light" name="purity" readonly></td>
                                            </tr>
                                            <tr>
                                                <td class="fw-bold"><input type="hidden" name="matId" value="12">Final Molasses (Saleable)</td>
                                                <td><input type="number" step="0.01" class="input-grid" name="qty"></td>
                                                <td><input type="number" step="0.01" class="input-grid" name="spGr"></td>
                                                <td><input type="number" step="0.01" class="input-grid" name="brix"></td>
                                                <td><input type="number" step="0.01" class="input-grid" name="pol"></td>
                                                <td><input type="number" step="0.01" class="input-grid bg-light" name="purity" readonly></td>
                                            </tr>
                                            <tr>
                                                <td class="fw-bold"><input type="hidden" name="matId" value="13">A-Heavy Molasses</td>
                                                <td><input type="number" step="0.01" class="input-grid" name="qty"></td>
                                                <td><input type="number" step="0.01" class="input-grid" name="spGr"></td>
                                                <td><input type="number" step="0.01" class="input-grid" name="brix"></td>
                                                <td><input type="number" step="0.01" class="input-grid" name="pol"></td>
                                                <td><input type="number" step="0.01" class="input-grid bg-light" name="purity" readonly></td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>
                            </div>

                            <div class="tab-pane fade" id="old-stock" role="tabpanel">
                                <div class="alert alert-warning py-2 mb-2" role="alert" style="font-size: 0.9rem;">
                                    <strong>Note:</strong> Enter stocks recovered from previous seasons that are being reprocessed.
                                </div>
                                <div class="table-container shadow-sm" style="height: 335px;">
                                    <table class="table table-bordered table-striped mb-0">
                                        <thead>
                                            <tr>
                                                <th style="width: 40%;">Old Stock Source</th>
                                                <th style="width: 20%;">Quantity Reprocessed</th>
                                                <th style="width: 20%;">Pol %</th>
                                                <th style="width: 20%;">Total Sugar (Calc)</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <tr>
                                                <td class="fw-bold"><input type="hidden" name="oldMatId" value="20">Scrapped Sugar Unit-1</td>
                                                <td><input type="number" step="0.01" class="input-grid" name="oldQty"></td>
                                                <td><input type="number" step="0.01" class="input-grid" name="oldPol"></td>
                                                <td><input type="number" step="0.01" class="input-grid bg-light" name="oldTotalSugar" readonly></td>
                                            </tr>
                                            <tr>
                                                <td class="fw-bold"><input type="hidden" name="oldMatId" value="21">Old Brown Sugar Reprocessed</td>
                                                <td><input type="number" step="0.01" class="input-grid" name="oldQty"></td>
                                                <td><input type="number" step="0.01" class="input-grid" name="oldPol"></td>
                                                <td><input type="number" step="0.01" class="input-grid bg-light" name="oldTotalSugar" readonly></td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>

                    </form>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <script>
        document.querySelectorAll('.input-grid[name="pol"], .input-grid[name="brix"]').forEach(input => {
            input.addEventListener('input', function() {
                const row = this.closest('tr');
                const brix = parseFloat(row.querySelector('input[name="brix"]').value);
                const pol = parseFloat(row.querySelector('input[name="pol"]').value);
                const purityInput = row.querySelector('input[name="purity"]');
                
                if(brix > 0 && !isNaN(pol)) {
                    const purity = (pol / brix) * 100;
                    purityInput.value = purity.toFixed(2);
                } else {
                    purityInput.value = '';
                }
            });
        });
    </script>
</body>
</html>