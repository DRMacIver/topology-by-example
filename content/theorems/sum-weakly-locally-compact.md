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

*If $X$ and $Y$ are weakly locally compact.* Let $x \in X$. There are a compact
set $K \subseteq X$ and an open set $U$ of $X$ with $x \in U \subseteq K$. In
$X \sqcup Y$ the set $K$ is still compact and $U$ is still open. The same holds
for points of $Y$.

*If $X \sqcup Y$ is weakly locally compact.* Let $x \in X$, and let $K$ be a
compact set and $U$ an open set of $X \sqcup Y$ with $x \in U \subseteq K$. Since
$X$ is closed in $X \sqcup Y$, the set $K \cap X$ is a closed subset of $K$, and
hence compact. The set $U \cap X$ is open in $X$, and
$x \in U \cap X \subseteq K \cap X$. Exchanging the roles of $X$ and $Y$ gives the
same for $Y$. $\blacksquare$
