---
name: Continuous maps are constant on almost all lower fibres
status: lean
lean: TopologyByExample.RudinDiagonal.Original.constant_fibres
order: 1
---
## Statement

Let $M$ be [Rudin's manifold](../index.md) and $J=(0,1)$. For every continuous map $f:M\to Y$ to a
[second countable](../../../properties/second-countable.md)
[Urysohn](../../../properties/urysohn.md) space,
$t\mapsto f(x,-t)$ is constant on $J$ for all but countably many $x\in J$.

## Proof

The [normality argument](../normal-hausdorff.md) shows that disjoint
closed sets have lower traces with countable intersection. These are
precisely the traces of the parametrisation $(x,t)\mapsto(x,-t)$.
The [trace criterion for continuous maps](../../../theorems/countable-lower-traces-constant-fibres.md)
therefore applies. $\blacksquare$
