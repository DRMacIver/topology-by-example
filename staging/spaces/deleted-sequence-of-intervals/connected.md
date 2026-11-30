---
value: true
status: lean
lean: TopologyByExample.DeletedSequenceOfIntervals.preconnectedSpace
---
Let $N = (-\infty, 0)$ and $P = (0, \infty)$. We show that $N \cup \{0\}$ and $P \cup \{0\}$
are connected; they share the point $0$ and their union is $\mathbb{R}$, so $\mathbb{R}$ is
connected.

*Claim 1: $N$ and $P$ are connected.* The identity map from the Euclidean line to $\mathbb{R}$ with
the deleted sequence of intervals topology is
[continuous at every point other than $0$](results/euclidean-away-from-zero.md), so its
restrictions to $N$ and to $P$ are continuous. The intervals $N$ and $P$ are connected in the
Euclidean topology, so they are connected, as continuous images of connected spaces.

*Claim 2: $0$ lies in the closure of $N$ and of $P$.* A neighbourhood of $0$ contains
$(-\varepsilon, \varepsilon) \setminus A$ for some $\varepsilon > 0$. This set contains
$-\varepsilon/2 \in N$. Choose $n \ge 1$ with $\frac{1}{2n} < \varepsilon$; the midpoint of the
gap $(\frac{1}{2n+2}, \frac{1}{2n+1})$ lies in $P$, is less than $\varepsilon$ and is not in $A$,
so it lies in the neighbourhood.

*Conclusion.* By the claims, $N \subseteq N \cup \{0\} \subseteq \overline{N}$ and
$P \subseteq P \cup \{0\} \subseteq \overline{P}$, so by the theorem that
[a set between a preconnected set and its closure is preconnected](../../theorems/preconnected-between-closure.md)
the sets $N \cup \{0\}$ and $P \cup \{0\}$ are connected. They share the point $0$, so their
union $\mathbb{R}$ is connected. $\blacksquare$
