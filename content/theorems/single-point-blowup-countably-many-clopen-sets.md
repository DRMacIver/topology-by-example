---
name: Countability of the clopen sets of a single-point indiscrete blow-up
kind: transfer
operator: single-point-blowup
rule: iff-all
property: countably-many-clopen-sets
status: lean
lean: TopologyByExample.SinglePointBlowUp.countablyManyClopenSets_iff
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md)
of $X$ has [countably many clopen sets](../properties/countably-many-clopen-sets.md)
if and only if $X$ does.

## Proof

The retraction onto $X$ induces the topology of the blow-up, so
[inverse images give a bijection on clopen sets](clopens-and-sigma-compact-neighbourhoods-under-inducing-surjections.md).
$\blacksquare$
