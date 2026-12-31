---
name: Separability of countable-dimensional strongly Choquet spaces of countable spread under PFA
kind: implication
hypotheses: [strongly-choquet, countable-spread, countable-dimensional]
conclusion: separable
axioms: [pfa]
status: lean
lean: TopologyByExample.ChoquetSpread.separable
lean_proof: "TopologyByExample.ChoquetSpread.separable (TopologyByExample.SetTheory.PFAFor.base a1)"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md). Every
[countable-dimensional](../properties/countable-dimensional.md)
[strongly Choquet](../properties/strongly-choquet.md) space of
[countable spread](../properties/countable-spread.md) is
[separable](../properties/separable.md).

## Proof

Let $\mathcal D$ be a [countable family](pfa-choquet-spread-open-closures.md)
of nonempty open sets refining the closures of all nonempty open sets.
Cover $X$ by zero-dimensional subspaces $A_n$. Pick one point of
$D\cap A_n$ whenever $D\in\mathcal D$ and the intersection is nonempty.

To see that these points are dense, fix a nonempty open set $U$.
The interiors of the closures of the $A_n$ have dense union by the
[Baire property](strongly-choquet-implies-baire.md).
Thus $U$ meets $A_n$ inside $W=\operatorname{int}\overline{A_n}$
for some $n$. Use the clopen base of $A_n$ to find an open set
$V\subseteq U\cap W$ with $V\cap A_n$ nonempty and closed in $A_n$.
Since $V\subseteq W$, the set $V\cap A_n$ is dense in $V$.
Consequently $\overline V\cap A_n=V\cap A_n$.

Choose $D\in\mathcal D$ contained in $\overline V$. It meets $V$ by
openness and hence meets $V\cap A_n$. The point chosen in $D\cap A_n$
lies in $V$, as required. $\blacksquare$
