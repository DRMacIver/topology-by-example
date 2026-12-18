---
name: The Kolmogorov quotient is compactly generated iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: k2-space
status: lean
lean: TopologyByExample.QuotientTests.generated_separation
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
is [compactly generated](../properties/k2-space.md) if and only if $X$ is.

## Proof

Write $q:X\to X_0$ for the quotient map. The implication from $X$ to $X_0$
follows from [descent along quotient maps](product-k2-space-reflection.md).

Conversely, assume $X_0$ is compactly generated and $A\subseteq X$ has closed preimage under every compact Hausdorff probe.
The inverse image of $A$ under any continuous map from a compactly generated space is closed, by composing that map with the compact Hausdorff probes of its domain.

In particular, apply this to the indiscrete two-point space, which is
sequential and hence compactly generated. Any two points in one fibre of $q$
are topologically indistinguishable, so they are the images of a continuous
map from this pair. The only closed subsets of the pair are the empty set
and the whole space. Thus $A$ is a union of fibres.

Choose a section $s:X_0\to X$. Every open set of $X$ is pulled back from
$X_0$, so $s$ is continuous. Now $s^{-1}(A)$ is closed by the inverse
image argument. Since $A=q^{-1}(s^{-1}(A))$, it too is closed. $\blacksquare$
