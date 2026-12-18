---
name: "An $S_3$-decorated suspension is T₀ iff the space is"
kind: transfer
operator: s3-decorated-suspension
rule: iff-all
property: t0
status: lean
lean: TopologyByExample.OrdinalSumLeft.t0Space_iff
---
## Statement

The $S_3$-decorated suspension [$S_3$-decorated suspension](../operators/s3-decorated-suspension.md) $S_{S_3}(X)$ is [T₀](../properties/t0.md) if and only if $X$ is T₀.

## Proof

*If $X$ is T₀.* Distinct points of $X$ are separated by open sets of $X$, which remain
open in $S_{S_3}(X)$. Any point of $X$ and any adjoined point are separated by the open set
$X$. Distinct adjoined points $a, b$ of the five-point poset $\{p\} \sqcup V_3$ satisfy $a \not\le b$ or
$b \not\le a$ by antisymmetry, so the principal upper set of one separates them.

*If $S_{S_3}(X)$ is T₀.* Since $X$ embeds as an open subspace of $S_{S_3}(X)$, $X$ is T₀.
$\blacksquare$
