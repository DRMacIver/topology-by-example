---
name: Cozero complementation passes from a uniform-height cone to its base
kind: transfer
operator: uniform-cone
clauses:
  - [~result.cozero-complemented, arg1.cozero-complemented]
status: lean
lean: TopologyByExample.UniformCone.cozero_base
lean_proof: "TopologyByExample.UniformCone.cozero_base"
---
## Statement

If the [uniform-height cone](../operators/uniform-cone.md) of $X$ is
[cozero complemented](../properties/cozero-complemented.md), so is $X$.

## Proof

Let $U=\{x:f(x)\ne 0\}$ for a continuous real-valued function $f$ on $X$.
The function $(x,t)\mapsto\min(|f(x)|,t)$ extends continuously by zero at
the apex, since it lies between zero and the height. Its cozero set is
$U\times(0,1]$. Choose a disjoint cozero set $V$ with dense union in the cone.

The projection of $V\cap(X\times(0,1])$ onto $X$ is a
[cozero set](cozero-projection-separable.md), since $(0,1]$ is separable.
It misses $U$. Its union with $U$ meets each nonempty open set $W$ in $X$,
since $W\times(0,1]$ is nonempty and open in the cone. $\blacksquare$
