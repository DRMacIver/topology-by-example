---
name: Symmetrizability in the cross topology
kind: general
concerns:
  properties: [symmetrizable]
status: lean
lean: TopologyByExample.CrossTopology.symmetrizable
references:
  - source: karlova-mykhaylyuk-2016-cross
    locator: '§2'
    note: 'Definition of the cross topology.'
---
## Statement

If $X$ and $Y$ are [symmetrizable](../properties/symmetrizable.md),
so is $X\times Y$ in the [cross topology](compact-sets-cross-topology.md).

## Proof

Take decreasing systems $B_n(x)$ and $C_n(y)$ of symmetric balls
testing openness in the two factors. At $(x,y)$ use
$$
(B_n(x)\times\{y\})\cup(\{x\}\times C_n(y)).
$$
These sets decrease to the singleton and their membership relation is
symmetric. If a set contains such a cross at every one of its points,
then all its sections are open. Conversely, if both sections through a
point are open, take the larger of the two ball indices supplied by
those sections. The corresponding cross is contained in the set.
$\blacksquare$
