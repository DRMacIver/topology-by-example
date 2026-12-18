---
name: The Kolmogorov quotient is pseudoradial iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: pseudoradial
status: lean
lean: TopologyByExample.QuotientTests.pseudo_separation
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
is [pseudoradial](../properties/pseudoradial.md) if and only if $X$ is.

## Proof

Write $q:X\to X_0$ for the quotient map. The implication from $X$ to $X_0$
follows from [descent along quotient maps](product-pseudoradial-reflection.md).

Conversely, assume $X_0$ is pseudoradial and $A\subseteq X$ is radially closed.
The inverse image of $A$ under any continuous map from a pseudoradial space is closed, since inverse images of radially closed sets are radially closed.

In particular, apply this to the indiscrete two-point space, which is
sequential and hence pseudoradial. Any two points in one fibre of $q$
are topologically indistinguishable, so they are the images of a continuous
map from this pair. The only closed subsets of the pair are the empty set
and the whole space. Thus $A$ is a union of fibres.

Choose a section $s:X_0\to X$. Every open set of $X$ is pulled back from
$X_0$, so $s$ is continuous. Now $s^{-1}(A)$ is closed by the inverse
image argument. Since $A=q^{-1}(s^{-1}(A))$, it too is closed. $\blacksquare$
