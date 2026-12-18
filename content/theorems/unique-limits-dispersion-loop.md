---
name: "Contracting loops whose images admit no injective circle map"
kind: general
concerns: {properties: [unique-sequential-limits, has-countable-dispersion-set, finite-fundamental-group], spaces: [circle]}
status: lean
lean: TopologyByExample.DispersionCompact.contract_loop
---
## Statement

In a space with [unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md),
a loop contracts fixing its basepoint if its image contains no continuous
injective image of the [circle](../spaces/circle/index.md).

## Proof

Write the loop as $p=i\circ g$ by the
[compact factorisation](unique-limits-dispersion-factor.md), with
$g:I\to K$ and $i:K\to X$ injective. Then $g(0)=g(1)$.
The compact Hausdorff space $g(I)$ admits no continuous injection
from the circle, since composition with $i$ would give such an injection
into $p(I)$. Its fundamental group is therefore
[trivial](weak-hausdorff-no-circle-homotopy.md). Composing a based
contraction of $g$ with $i$ contracts $p$ fixing its basepoint.
$\blacksquare$
