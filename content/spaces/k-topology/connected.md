---
value: true
status: lean
lean: TopologyByExample.KTopology.preconnectedSpace
---
Let $N = (-\infty, 0)$ and $P = (0, \infty)$. We show that $N \cup \{0\}$ and
$P \cup \{0\}$ are connected; since they share the point $0$ and their union is
$\mathbb{R}$, it follows that $\mathbb{R}$ is connected.

*Claim 1: $N$ and $P$ are connected in the K-topology.* The identity map from
$\mathbb{R}$ with the Euclidean topology to $\mathbb{R}$ with the K-topology is
[continuous at every point other than $0$](results/euclidean-away-from-zero.md), so
its restrictions to $N$ and to $P$ are continuous. The intervals $N$ and $P$ are
connected in the Euclidean topology, so they are connected in the K-topology, as
continuous images of connected spaces.

*Claim 2: $0$ lies in the K-topology closure of $N$ and of $P$.* Let $V$ be a
neighbourhood of $0$. It contains an open set $U \setminus B$ containing $0$, with
$U$ open in the Euclidean topology and $B \subseteq K$. There is $\varepsilon > 0$
with $(-\varepsilon, \varepsilon) \subseteq U$, so
$(-\varepsilon, \varepsilon) \setminus K \subseteq V$. This set contains
$-\varepsilon/2 \in N$, and it meets $P$, since $(0, \varepsilon)$ is uncountable
and $K$ is countable.

*Conclusion.* By Claims 1 and 2, $N \subseteq N \cup \{0\} \subseteq \overline{N}$ and
$P \subseteq P \cup \{0\} \subseteq \overline{P}$, so by the theorem that
[a set between a preconnected set and its closure is preconnected](../../theorems/preconnected-between-closure.md)
the sets $N \cup \{0\}$ and $P \cup \{0\}$ are connected. They
share the point $0$, so their union $\mathbb{R}$ is connected. $\blacksquare$
