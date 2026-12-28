---
name: Extending maps into the pseudo-arc from a subcontinuum
status: lean
lean: TopologyByExample.PseudoArcConstruction.extend_from_subcontinuum
---
## Statement

Let $X$ be compact Hausdorff with any two intersecting subcontinua
nested, and let $A$ be a subcontinuum. Every continuous map
$\pi:A\to P$ into the pseudo-arc extends to a continuous map
$X\to P$.

## Proof

Take $a\in\pi(A)$ and choose $b$ outside its
[composant](../../../theorems/composants-dense.md).
Indeed, the composant of a point of $P$ is a
[countable union](../../../theorems/composants-countable-compact-union.md)
of proper subcontinua, which have empty interior by
indecomposability. Thus it has empty interior by Baire's theorem.

The [fine chains](chainable.md) and
[nesting of subcontinua](hereditarily-indecomposable.md) give
[fine charts at $a,b$](../../../theorems/composants-endpoint-charts.md).
Choose such a chart $u:P\to[0,1]$. Extend $u\pi$ continuously
to $v:X\to[0,1]$ by Tietze's theorem. Now
[approximately lift](../../../theorems/relative-interval-lift.md)
$v$ through $u$, preserving the given lift $\pi$ on $A$. Any
positive tolerance gives the required extension. $\blacksquare$
