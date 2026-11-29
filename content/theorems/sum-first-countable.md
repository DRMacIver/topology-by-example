---
name: A disjoint sum is first countable iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: first-countable
axioms: []
status: lean
lean: TopologyByExample.firstCountableTopology_sum_iff
---
## Statement

$X \sqcup Y$ is first countable if and only if $X$ and $Y$ both are.

## Proof

Since $X$ is open in $X \sqcup Y$ and carries the subspace topology, for
$x \in X$ a set $N \subseteq X$ is a neighbourhood of $x$ in $X$ exactly when it
is a neighbourhood of $x$ in $X \sqcup Y$, and every neighbourhood of $x$ in
$X \sqcup Y$ contains one lying inside $X$ (intersect with $X$). So a countable
neighbourhood base of $x$ in either space yields one in the other (intersecting
its members with $X$ in one direction). The same holds for points of $Y$.
$\blacksquare$
