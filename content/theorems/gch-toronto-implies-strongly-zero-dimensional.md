---
name: Under GCH, Toronto spaces are strongly zero-dimensional
kind: implication
hypotheses: [toronto]
conclusion: strongly-zero-dimensional
axioms: [gch]
status: lean
lean: TopologyByExample.TorontoTraces.strong
---
## Statement

Assume [GCH](../axioms/gch.md). Every
[Toronto space](../properties/toronto.md) is
[strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

In a finite space every zero set is clopen since the defining
function has finite range. In an infinite Toronto space each
continuous real function is constant on the nonisolated points,
since otherwise disjoint real intervals would give
[disjoint neighbourhoods](gch-toronto-nonisolated-neighbourhoods.md)
of two such points. Thus of two disjoint zero sets at least one
consists entirely of isolated points. It is clopen, and therefore
separates the two sets. $\blacksquare$
