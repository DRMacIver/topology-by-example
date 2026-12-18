---
name: "An asymmetric suspension is T₀ iff the space is"
kind: transfer
operator: asymmetric-suspension
rule: iff-all
property: t0
status: lean
lean: TopologyByExample.OrdinalSumLeft.t0Space_iff
---
## Statement

The asymmetric suspension [asymmetric suspension](../operators/asymmetric-suspension.md) $S_{\mathrm{asym}}(X)$ is [T₀](../properties/t0.md) if and only if $X$ is T₀.

## Proof

*If $X$ is T₀.* Distinct points of $X$ are separated by open sets of $X$, which remain
open in $S_{\mathrm{asym}}(X)$. Any point of $X$ and any adjoined point are separated by the open set
$X$. Distinct adjoined points $a, b$ of the three-point poset $\{p\} \sqcup \{q_0 < q_1\}$ satisfy $a \not\le b$ or
$b \not\le a$ by antisymmetry, so the principal upper set of one separates them.

*If $S_{\mathrm{asym}}(X)$ is T₀.* Since $X$ embeds as an open subspace of $S_{\mathrm{asym}}(X)$, $X$ is T₀.
$\blacksquare$
