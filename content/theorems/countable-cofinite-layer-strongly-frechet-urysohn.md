---
name: Strong Fréchet selection after adding a countable cofinite layer
kind: transfer
operator: countable-cofinite-layer
rule: iff-all
property: strongly-frechet-urysohn
status: lean
lean: TopologyByExample.CofiniteLayer.stronglyFrechetUrysohn_iff
---
## Statement

The [countable cofinite layer extension](../operators/countable-cofinite-layer.md)
of $X$ is [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
if and only if $X$ is.

## Proof

The argument works for an added layer $D$ of any cardinality.
Suppose $X$ is strongly Fréchet–Urysohn and $z$ belongs to the closure
of each set in a decreasing sequence $A_n$ in the extension.

If each $A_n\cap D$ is infinite, choose $a_n\in A_n\cap D$ successively,
avoiding the finitely many previous choices. Every neighbourhood of $z$
misses only finitely many points of $D$, so $a_n\to z$.

Otherwise, from some index on, $A_n\cap D$ is finite and closed.
Since $X$ is closed as well, for all these indices
$$
\overline{A_n}=\overline{A_n\cap X}^{\,X}\cup(A_n\cap D).
$$
If $z\in D$, it therefore belongs to all sufficiently late $A_n$, hence
to all of them, so use the constant sequence. If $z\in X$, it belongs
to the closure in $X$ of every $A_n\cap X$, again by decreasingness.
Choose the required sequence in $X$.

Conversely, apply strong Fréchet selection in the extension to decreasing
sets in $X$ and a common closure point in $X$. The selected sequence
lies in $X$ and converges there. $\blacksquare$
