---
name: A disjoint sum is Baire iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: baire
axioms: []
status: lean
lean: TopologyByExample.baireSpace_sum_iff
---
## Statement

The disjoint sum $X \sqcup Y$ is a [Baire](../properties/baire.md) space if and
only if $X$ and $Y$ are both Baire spaces.

## Proof

*If $X$ and $Y$ are Baire.* Let $(D_n)_{n \in \mathbb{N}}$ be dense open sets in
$X \sqcup Y$ and let $U \subseteq X \sqcup Y$ be a nonempty open set. If $U$
meets $X$, then the traces $D_n \cap X$ are dense open in $X$, so their
intersection meets $U \cap X$, and hence $\bigcap_n D_n$ meets $U$. The case
where $U$ meets $Y$ is symmetric.

*If $X \sqcup Y$ is Baire.* Each summand is an open subspace of $X \sqcup Y$,
and open subspaces of Baire spaces are Baire. $\blacksquare$
