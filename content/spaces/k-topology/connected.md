---
value: true
status: lean
lean: TopologyByExample.KTopology.preconnectedSpace
---
Let $N = (-\infty, 0)$ and $P = (0, \infty)$. The identity map from $\mathbb{R}$
with the Euclidean topology to $\mathbb{R}$ with the K-topology is
[continuous at every point other than $0$](results/euclidean-away-from-zero.md),
so its restrictions to $N$ and to $P$ are continuous. Since $N$ and $P$ are
connected in the Euclidean topology, they are connected in the K-topology, as
continuous images of connected spaces.

The point $0$ lies in the closure of $N$ and in the closure of $P$ in the
K-topology. Indeed, a neighbourhood $V$ of $0$ contains an open set
$U \setminus B$ containing $0$, with $U$ Euclidean open and $B \subseteq K$; there
is $\varepsilon > 0$ with $(-\varepsilon, \varepsilon) \subseteq U$, so
$(-\varepsilon, \varepsilon) \setminus K \subseteq V$. This set contains
$-\varepsilon/2 \in N$, and it contains points of $(0, \varepsilon)$, since that
interval is uncountable and $K$ is countable.

A set lying between a connected set and its closure is connected, so
$N \cup \{0\}$ and $P \cup \{0\}$ are connected. They share the point $0$, so
their union $\mathbb{R}$ is connected. $\blacksquare$
