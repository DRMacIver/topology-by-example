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

$X \sqcup Y$ is second countable if and only if $X$ and $Y$ both are.

## Proof

If $\mathcal{B}_X$ and $\mathcal{B}_Y$ are countable bases of $X$ and $Y$, their
union is a countable family of open sets of $X \sqcup Y$, and it is a base: an
open $W$ is $(W \cap X) \cup (W \cap Y)$, a union of members of $\mathcal{B}_X$
and of $\mathcal{B}_Y$. Conversely, if $\mathcal{B}$ is a countable base of
$X \sqcup Y$, then $\{B \cap X : B \in \mathcal{B}\}$ is a countable base of the
subspace $X$ (an open set of $X$ is open in the sum, hence a union of members
$B$, each of which may be replaced by $B \cap X$); likewise for $Y$.
$\blacksquare$
