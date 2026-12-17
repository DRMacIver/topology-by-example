---
value: false
status: lean
lean: TopologyByExample.FanTests.Tree.not_hasCountableDispersionSet
---
## Proof

Assign to each vertex its initial apex by tracing parents, assigning
new fan points to the vertex where the test was made. Given a countable
set, discard all branches rooted at its initial apexes. The remaining
roots have indices in $\mathcal F$, and the remaining vertices form a
nondegenerate connected set by the [subtree argument](biconnected.md). $\blacksquare$
