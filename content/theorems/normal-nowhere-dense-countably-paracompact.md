---
name: "Testing countable paracompactness on closed nowhere dense sets"
kind: general
concerns: {properties: [normal, countably-metacompact, countably-paracompact]}
status: lean
lean: TopologyByExample.countablyParacompact_of_normal_nowhereDense
---
## Statement

Suppose $X$ is [normal](../properties/normal.md) and every closed
nowhere dense subspace of $X$ is
[countably metacompact](../properties/countably-metacompact.md).
Then $X$ is [countably paracompact](../properties/countably-paracompact.md).

## Proof

Let $F_n$ be decreasing closed sets with empty intersection. Put
$B=\bigcup_n\partial F_n$. Each point has a neighbourhood missing
some $F_n$, hence all the later frontiers. Thus the frontiers form
a locally finite family of closed nowhere dense sets and $B$ is
closed nowhere dense.

In $B$, [expand](countably-metacompact-decreasing-closed-sets.md)
the sets $F_n\cap B$ to relatively open sets $V_n$ with empty
intersection. Then $C_n=B\setminus V_n$ are closed in $X$, cover
$B$ and miss $F_n$. Use normality to find open sets $U_n,W$ with
$$
C_n\subseteq U_n\subseteq\overline{U_n}\subseteq X\setminus F_n,
\qquad
B\subseteq W\subseteq\overline W\subseteq\bigcup_n U_n.
$$
The open sets
$$
G_n=\operatorname{int} F_n\cup (W\setminus\overline{U_n})
$$
contain $F_n$, since $\partial F_n\subseteq B$. A point lying in
all the closures $\overline{G_n}$ would belong to $\overline W$,
as it misses some $F_n$. Hence it belongs to some $U_j$, which
is open and disjoint from $G_j$. This is impossible. The
[closed-sequence criterion](countably-paracompact-closed-sequence-criterion.md)
now applies. $\blacksquare$
