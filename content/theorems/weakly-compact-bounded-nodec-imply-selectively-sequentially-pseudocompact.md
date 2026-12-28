---
name: Convergent selections in weakly compact-bounded nodec spaces
kind: implication
hypotheses: [weakly-compact-bounded, nodec]
conclusion: selectively-sequentially-pseudocompact
status: lean
lean: TopologyByExample.WeaklyCompactBoundedSpace.of_nodec
---
## Statement

Every [weakly compact-bounded](../properties/weakly-compact-bounded.md)
[nodec](../properties/nodec.md) space is
[selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md).

## Proof

Each compact subspace [is nodec](subspace-nodec.md), so is
[sequentially compact](nodec-countably-compact-imply-sequentially-compact.md).
Apply the [selection criterion](weakly-compact-bounded-sequentially-compact-witnesses.md).
$\blacksquare$
