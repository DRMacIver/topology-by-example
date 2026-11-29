---
name: A disjoint sum is second countable iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: second-countable
axioms: []
status: lean
lean: TopologyByExample.secondCountableTopology_sum_iff
---
## Statement

$X \sqcup Y$ is second countable if and only if $X$ and $Y$ are both second
countable.

## Proof

*If $X$ and $Y$ are second countable.* Let $\mathcal{B}_X$ and $\mathcal{B}_Y$ be
countable bases of $X$ and $Y$. Their union is a countable family of open sets of
$X \sqcup Y$. It is a base: an open set $W$ of $X \sqcup Y$ is
$(W \cap X) \cup (W \cap Y)$, and $W \cap X$ and $W \cap Y$ are unions of members
of $\mathcal{B}_X$ and $\mathcal{B}_Y$ respectively.

*If $X \sqcup Y$ is second countable.* Let $\mathcal{B}$ be a countable base of
$X \sqcup Y$. Then $\{B \cap X : B \in \mathcal{B}\}$ is a countable family of
open sets of $X$. It is a base: an open set of $X$ is open in $X \sqcup Y$, hence
a union of members $B$ of $\mathcal{B}$, and replacing each such $B$ by $B \cap X$
does not change the union. Exchanging the roles of $X$ and $Y$ gives the same
for $Y$.
$\blacksquare$
