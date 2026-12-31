---
name: 'Compact completely normal spaces are sequentially compact under PFA'
kind: implication
hypotheses: [completely-normal, compact]
conclusion: sequentially-compact
status: lean
axioms: [pfa]
lean: TopologyByExample.CompactHausdorff.seqCompact_of_pfa_completelyNormal
lean_proof: "TopologyByExample.CompactHausdorff.seqCompact_of_pfa_completelyNormal (TopologyByExample.SetTheory.PFAFor.base a1)"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md). Every
[compact](../properties/compact.md) [completely normal](../properties/completely-normal.md)
space $X$ is [sequentially compact](../properties/sequentially-compact.md).

## Proof

Pass to the Kolmogorov quotient $Y$.
[Complete normality](kolmogorov-quotient-completely-normal.md) and
[sequential compactness](kolmogorov-quotient-sequentially-compact.md)
are invariant under this passage. Let $Z$ be the subspace of points
closed in $Y$. Every $y\in Y$ specializes to a point of $Z$. Indeed
the nonempty closed subsets of $\overline{\{y\}}$ have a minimal
member by compactness, and this is a singleton by the $T_0$ property.

Every open set containing a specialization of $y$ contains $y$.
Thus a cover of $Z$ by open sets of $Y$ covers $Y$, so $Z$ is compact.
It is completely normal and $T_1$, hence Hausdorff. By the
[sequential compactness theorem](pfa-countably-compact-completely-normal-sequentially-compact.md)
each sequence in $Z$ has a convergent subsequence. Given a sequence in
$Y$, replace each term by a closed specialization and use such a
subsequence. The original terms at the same indices converge to the
same limit. $\blacksquare$
