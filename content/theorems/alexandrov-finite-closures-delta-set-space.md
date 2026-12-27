---
name: "Finite point closures give the $\\Delta$ property in Alexandrov spaces"
kind: general
concerns: {properties: [alexandrov, delta-set-space]}
status: lean
lean: TopologyByExample.DeltaSetSpace.of_finite_closure
---
## Statement

An [Alexandrov](../properties/alexandrov.md) space in which each
singleton has finite closure is a [$\Delta$-space](../properties/delta-set-space.md).

## Proof

Given $f:X\to\mathbb N$, put
$g(x)=\max\{f(y):y\in\overline{\{x\}}\}$.
If $y\in\overline{\{x\}}$ then
$\overline{\{y\}}\subseteq\overline{\{x\}}$ and $g(y)\le g(x)$.
Thus every sublevel set of $g$ contains the closure of each of
its points. It is a union of closed sets, hence closed in an
Alexandrov space. Apply the [majorant criterion](delta-set-space-majorants.md). $\blacksquare$
