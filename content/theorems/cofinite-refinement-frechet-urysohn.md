---
name: The Fréchet–Urysohn property and cofinite refinement
kind: transfer
operator: cofinite-refinement
rule: iff-all
property: frechet-urysohn
status: lean
lean: TopologyByExample.CofiniteRefinement.frechetUrysohnSpace_iff
---
## Statement

The [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md) if and only if $X$ is.

## Proof

Let $S_x$ consist of the points in every original neighbourhood of $x$.
Suppose $X$ is Fréchet–Urysohn and $x$ lies in the refined closure of
$A$ but outside $A$. If $A\cap S_x$ is infinite, a sequence of distinct
points in this intersection converges to $x$ even after refinement.
Otherwise $x$ lies in the original closure of $A\setminus S_x$, since
we can delete $A\cap S_x$ from any original neighbourhood. Take a
sequence in $A\setminus S_x$ converging to $x$ in $X$. Each individual
value is missing from some neighbourhood of $x$, so the sequence
eventually avoids each finite set. Thus it converges in $R(X)$ as well.

Conversely, let $x$ lie in the original closure of $A$. If $A$ meets
$S_x$, use a constant sequence there. Otherwise $x$ lies in the refined
closure by the [finite exclusion argument](cofinite-refinement-countable-tightness.md).
A sequence witnessing this in $R(X)$ also converges to $x$ in $X$. $\blacksquare$
