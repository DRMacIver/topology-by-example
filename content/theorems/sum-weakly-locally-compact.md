---
name: A disjoint sum is weakly locally compact iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: weakly-locally-compact
status: lean
lean: TopologyByExample.weaklyLocallyCompactSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [weakly locally compact](../properties/weakly-locally-compact.md)
if and only if $X$ and $Y$ are both weakly locally compact.

## Proof

*If $X$ and $Y$ are weakly locally compact.* A point $x \in X$ has a compact set
$K \subseteq X$ and an open set $U$ of $X$ with $x \in U \subseteq K$. In
$X \sqcup Y$, $K$ is still compact and $U$ is still open. Likewise for points
of $Y$.

*If $X \sqcup Y$ is weakly locally compact.* Let $x \in X$, with a compact set
$K$ and an open set $U$ of $X \sqcup Y$ such that $x \in U \subseteq K$. Then
$K \cap X$ is compact, being a closed subset of $K$, and $U \cap X$ is an open
set of $X$ with $x \in U \cap X \subseteq K \cap X$. Exchanging the roles of $X$
and $Y$ gives the same for $Y$. $\blacksquare$
