---
name: 'Attaching lines preserves vanishing Euler characteristic'
kind: transfer
operator: attached-lines
rule: iff-all
property: euler-characteristic-zero
status: lean
lean: TopologyByExample.AttachedLines.eulerZero
---
## Statement

The space with [attached lines](../operators/attached-lines.md) $L(X)$
has [vanishing Euler characteristic](../properties/euler-characteristic-zero.md)
if and only if $X$ does.

## Proof

The [homotopy equivalence](attached-lines-homotopy-equivalence.md) induces
isomorphisms of rational homology groups in each degree. Thus the same
finiteness and vanishing conditions hold on both sides, with the same
alternating sum of Betti numbers. $\blacksquare$
