import "./main.tsp";
import "@azure-tools/typespec-client-generator-core";

using Azure.ClientGenerator.Core;

#suppress "@azure-tools/typespec-azure-resource-manager/missing-operations-endpoint" "Operations API was moved to its own service."
namespace Microsoft.Monitor;

// Only generate a client for the Slis interface.
// SloView (sliSignalPreview) is intentionally excluded — it is an internal
// preview API not meant for public consumption. By explicitly marking only
// Slis as a @client, the SDK generators will not create a client for SloView.
@@client(Slis, {
  name: "SlisClient",
  service: Microsoft.Monitor,
});
