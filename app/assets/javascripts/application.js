// Test JavaScript file for asset_sync
// This file will be precompiled and uploaded to S3

(function() {
  console.log("Asset sync test application loaded");

  // Some sample code to make the file larger for compression testing
  var testData = {
    name: "Asset Sync Test",
    version: "1.0.0",
    description: "Testing JavaScript file upload with gzip compression",
    features: [
      "Automatic sync to S3",
      "Gzip compression support",
      "Multiple file types"
    ]
  };

  function initialize() {
    console.log("Initializing:", testData.name);
  }

  document.addEventListener("DOMContentLoaded", initialize);
})();
