---
name: Separability of countable-dimensional Baire spaces of countable spread under PFA
kind: implication
hypotheses: [baire, countable-spread, countable-dimensional]
conclusion: separable
axioms: [pfa]
status: lean
lean: TopologyByExample.BaireSpread.separable
lean_proof: "TopologyByExample.BaireSpread.separable a1"
---
## Statement

Under the [Proper Forcing Axiom](../axioms/pfa.md), every
[countable-dimensional](../properties/countable-dimensional.md)
[Baire space](../properties/baire.md) of
[countable spread](../properties/countable-spread.md) is
[separable](../properties/separable.md).

## Proof

Write $X$ as a countable union of zero-dimensional subspaces $A_n$.
Take a [countable family](pfa-baire-spread-open-closures.md) $\mathcal D$
of nonempty open sets refining the closures of all nonempty open sets.
For every $D\in\mathcal D$ and $n$ such that $D\cap A_n$ is nonempty,
choose a point in this intersection.

Given a nonempty open $U$, the Baire property gives an $n$ such that
$W=U\cap\operatorname{int}\overline{A_n}$ is nonempty. The set $A_n$
is dense in $W$ in the sense that $W\cap A_n$ is dense there.
Take a nonempty clopen subset of $A_n$ contained in $W$, writing
it as $V\cap A_n$ for $V$ open in $X$ with $V\subseteq W$.
Then $V\cap A_n$ is dense in $V$ and closed in $A_n$, giving
$\overline V\cap A_n=V\cap A_n$.

Some $D\in\mathcal D$ lies inside $\overline V$. As $D$ is open
it meets $V\cap A_n$, and $D\cap A_n$ lies entirely inside $V$.
Hence one of the chosen points lies in $U$. $\blacksquare$
