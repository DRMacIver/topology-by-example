---
name: 'A proper map for a Lindelöf $\Sigma$-space'
kind: general
concerns: {properties: [countable-network, lindelof]}
status: lean
lean: TopologyByExample.SigmaStability.of_closed_product
---
## Statement

A continuous image of a closed subspace $F$ of $K\times M$, with
$K$ compact and $M$ second countable, has a
[presentation by a proper map](proper-countable-network-presentations.md).
This applies in particular to Lindelöf $\Sigma$-spaces, taking
$M$ separable metrizable.

## Proof

A countable base is a countable network. The projection
$K\times M\to M$ is closed by compactness of $K$ and has compact
fibres. Its restriction to $F$ is still closed and each fibre is
a closed subspace of the original compact fibre. $\blacksquare$
