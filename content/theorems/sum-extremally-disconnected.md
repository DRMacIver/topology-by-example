---
name: A disjoint sum is extremally disconnected iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: extremally-disconnected
status: lean
lean: TopologyByExample.extremallyDisconnected_sum_iff
---
## Statement

$X \sqcup Y$ is [extremally disconnected](../properties/extremally-disconnected.md) if and only if $X$ and $Y$ are both extremally disconnected.

## Proof

Since $X$ is closed in $X \sqcup Y$, the closure in $X \sqcup Y$ of a set $A \subseteq X$ lies in $X$, so it equals the closure of $A$ in $X$. Since $X$ is open in $X \sqcup Y$, a subset of $X$ is open in $X$ exactly when it is open in $X \sqcup Y$. The same holds for $Y$.

*If $X$ and $Y$ are extremally disconnected.* Let $W$ be open in $X \sqcup Y$. Then
$$\overline{W} = \overline{W \cap X} \cup \overline{W \cap Y}.$$
The first set is the closure in $X$ of the open set $W \cap X$ of $X$, so it is open in $X$, and hence in $X \sqcup Y$. Likewise the second is open. So $\overline{W}$ is open.

*If $X \sqcup Y$ is extremally disconnected.* Let $U$ be open in $X$. Then $U$ is open in $X \sqcup Y$, so its closure there is open in $X \sqcup Y$. This closure is the closure of $U$ in $X$, and as a subset of $X$ open in $X \sqcup Y$ it is open in $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
