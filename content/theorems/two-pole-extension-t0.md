---
name: A two-pole extension is T₀ iff the space is
kind: transfer
operator: two-pole-extension
rule: iff-all
property: t0
status: lean
lean: TopologyByExample.TwoPoleExtension.t0Space_iff
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md) $S(X)$ is
[T₀](../properties/t0.md) if and only if $X$ is T₀.

## Proof

*If $X$ is T₀.* Two distinct points of $X$ are separated by an open set of $X$, which
remains open in $S(X)$. A point of $X$ and a pole are separated by the open set $X$. The
two poles $p$ and $q$ are separated by the open set $X \cup \{p\}$.

*If $S(X)$ is T₀.* Because [$X$ embeds in $S(X)$](two-pole-extension-open-embedding.md),
$X$ inherits the T₀ property as a subspace. $\blacksquare$
