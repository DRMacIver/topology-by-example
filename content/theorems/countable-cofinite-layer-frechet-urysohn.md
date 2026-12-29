---
name: The Fréchet–Urysohn property after adding a countable cofinite layer
kind: transfer
operator: countable-cofinite-layer
rule: iff-all
property: frechet-urysohn
status: lean
lean: TopologyByExample.CofiniteLayer.frechetUrysohnSpace_iff
---
## Statement

The [countable cofinite layer extension](../operators/countable-cofinite-layer.md)
of $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md)
if and only if $X$ is.

## Proof

Suppose $X$ is Fréchet–Urysohn. Let $z\in\overline A$ in the extension.
If $A$ contains infinitely many added points, any sequence of distinct
such points converges to $z$, since every nonempty open set contains
all but finitely many added points.

Otherwise $A\setminus X$ is finite and closed. Either $z$ lies in
$A\setminus X$, when a constant sequence suffices, or $z$ lies in
the closure of $A\cap X$. Since $X$ is closed, in the latter case
one can choose a sequence in $A\cap X$ converging to $z$ in $X$.

Conversely, given $A\subseteq X$ and a point of its closure in $X$,
choose a sequence in $A$ converging to this point in the extension.
It also converges in $X$. $\blacksquare$
