---
name: A disjoint sum is zero-dimensional iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: zero-dimensional
status: lean
lean: TopologyByExample.zeroDimensionalSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [zero-dimensional](../properties/zero-dimensional.md) if and only
if $X$ and $Y$ are both zero-dimensional.

## Proof

The summands $X$ and $Y$ are open and closed in $X \sqcup Y$ and carry their own
topologies as subspaces. So a subset of $X$ is open in $X$ exactly when it is open
in $X \sqcup Y$, and open and closed in $X$ exactly when it is open and closed in
$X \sqcup Y$. The same holds for $Y$.

*If $X$ and $Y$ are zero-dimensional.* Let $W$ be open in $X \sqcup Y$ and
$x \in W$, say $x \in X$. Then $W \cap X$ is open in $X$, so some set $U$, open and
closed in $X$, satisfies $x \in U \subseteq W \cap X$, and $U$ is open and closed
in $X \sqcup Y$.

*If $X \sqcup Y$ is zero-dimensional.* Let $W$ be open in $X$ and $x \in W$. Then
$W$ is open in $X \sqcup Y$, so some set $U$, open and closed in $X \sqcup Y$,
satisfies $x \in U \subseteq W$. Since $U \subseteq X$, it is open and closed in
$X$. The same argument applies to $Y$. $\blacksquare$
