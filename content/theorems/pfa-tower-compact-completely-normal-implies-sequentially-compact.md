---
name: 'Completely normal compact spaces are sequentially compact under $\mathsf{PFA}$ and $\mathfrak t=\mathfrak c$'
kind: implication
hypotheses: [compact, completely-normal]
conclusion: sequentially-compact
axioms: [pfa, tower-number-continuum]
status: lean
lean: TopologyByExample.seqCompactSpace_of_pfa_tower_completelyNormal
lean_proof: "TopologyByExample.seqCompactSpace_of_pfa_tower_completelyNormal (TopologyByExample.SetTheory.PFAFor.base a1) a2"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md) and [$\mathfrak t=\mathfrak c$](../axioms/tower-number-continuum.md). Every [compact](../properties/compact.md) [completely normal](../properties/completely-normal.md) space is [sequentially compact](../properties/sequentially-compact.md).

## Proof

*Hausdorff spaces.* Let $X$ be compact, Hausdorff and completely normal, and let $K$ be the closure of the set of terms of a sequence in $X$. Then $K$ is separable and inherits the three properties. The Proper Forcing Axiom [implies the Open Coloring Axiom](pfa-implies-oca.md), so $K$ is [countably tight](oca-compact-t2-separable-completely-normal-countably-tight.md). Since $K$ is separable and regular, it has [weight at most $\mathfrak c$](separable-regular-implies-weight-at-most-c.md). Under the Proper Forcing Axiom a countably tight compact Hausdorff space of weight at most $\mathfrak c$ [has at most $\mathfrak c$ points](pfa-compact-t2-countably-tight-weight-at-most-c-implies-card-at-most-c.md). By $\mathfrak t=\mathfrak c$ a compact Hausdorff space with at most $\mathfrak c$ points [is sequentially compact](tower-number-continuum-compact-t2-card-at-most-c-implies-sequentially-compact.md). Hence the sequence has a convergent subsequence.

*$T_0$ spaces.* Let $X$ be compact, $T_0$ and completely normal, and let $Z$ be the set of its closed points. Every nonempty closed subset $F$ of $X$ contains a member of $Z$. Indeed, by compactness and Zorn’s lemma $F$ contains a minimal nonempty closed set, and such a set is a single point because $X$ is $T_0$.

The subspace $Z$ is compact. If open sets of $X$ cover $Z$, then the complement of their union is closed and contains no member of $Z$, so it is empty. A finite subfamily then covers $X$, and in particular $Z$. Every point of $Z$ is closed, and $Z$ is completely normal, so $Z$ is Hausdorff. By the first case it is sequentially compact.

Let $(x_n)$ be a sequence in $X$. Choose $z_n\in Z\cap\overline{\{x_n\}}$, and take a subsequence $(z_{n_k})$ converging to some $z\in Z$. If $U$ is an open neighbourhood of $z$, then $z_{n_k}\in U$ for all large $k$. For these $k$ the set $U$ is a neighbourhood of a point of $\overline{\{x_{n_k}\}}$, so $x_{n_k}\in U$. Hence $x_{n_k}\to z$.

*All spaces.* The Kolmogorov quotient of a compact completely normal space is $T_0$, [compact](kolmogorov-quotient-compact.md) and [completely normal](kolmogorov-quotient-completely-normal.md). By the previous case it is sequentially compact, and therefore [so is the original space](kolmogorov-quotient-sequentially-compact.md). $\blacksquare$
