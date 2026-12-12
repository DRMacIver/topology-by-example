---
value: true
status: lean
lean: TopologyByExample.FedorchukSpine.kcSpace
lean_proof: "TopologyByExample.FedorchukSpine.kcSpace required_pos_diamond"
---
A set in $Q$ is closed if its intersection with each compact subset is closed. Indeed, pull it back to the locally compact Hausdorff product, where this test suffices, and use the quotient topology.

A compact subset missing infinity is closed in $Q$ and hence in the compactification. If a compact set contains infinity, its trace on each compact subset of $Q$ is compact, since that subset is closed in the compactification. The trace is therefore closed there. The test just proved makes the entire trace closed in $Q$, as required. $\blacksquare$
