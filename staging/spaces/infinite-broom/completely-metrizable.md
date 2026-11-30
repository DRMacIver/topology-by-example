---
value: true
status: lean
lean: TopologyByExample.InfiniteBroom.isCompletelyMetrizableSpace
---
The plane is completely metrizable, so by the theorem that
[a $G_\delta$ subset of a completely metrizable space is completely metrizable](../../theorems/g-delta-completely-metrizable.md)
it suffices to show that $B$ is a $G_\delta$ set in the plane. Let
$C = \bigcup_n L_n \cup ([0, 1] \times \{0\})$ be the
[closed infinite broom](../closed-infinite-broom/index.md), a
[compact](../closed-infinite-broom/compact.md) and hence closed subset of the plane. We show that
$$B = C \cap \bigl(\{(x, y) : x > 1/2\} \cup \{(x, y) : y \ne 0\} \cup \{(x, y) : x \le 0\}\bigr).$$
A point of $L_n$ with $y = 0$ is $o$, which has $x \le 0$; every other point of $L_n$ has $y \ne 0$;
and the points of $(1/2, 1] \times \{0\}$ have $x > 1/2$. So $B$ lies in the right-hand side.
Conversely, a point of $C$ in the right-hand side either lies on some $L_n$, or is $(x, 0)$ with
$0 \le x \le 1$ and either $x > 1/2$, when it lies in $B$, or $x \le 0$, when it is $o \in L_0$.

The first two sets in the union are open and the third is closed. In a metrizable space every
closed set is a $G_\delta$ set, since $F = \bigcap_k \{z : d(z, F) < 1/(k + 1)\}$ for a closed
$F$, and finite unions and intersections of $G_\delta$ sets are $G_\delta$ sets. So $B$ is a
$G_\delta$ set. $\blacksquare$
