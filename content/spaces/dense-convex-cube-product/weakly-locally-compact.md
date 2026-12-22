---
value: false
status: lean
lean: TopologyByExample.DenseConvexCubeProduct.not_weaklyLocallyCompactSpace
---
Suppose that the space is weakly locally compact. The first projection is continuous and open, so a point of $C$ has a compact neighbourhood $N$ in $C$. There is an open set $O\subseteq Q$ with $\emptyset\ne O\cap C\subseteq N$. The set $N$ is closed in $Q$, and $O\cap C$ is dense in $O$, because $C$ is dense in $Q$. So $O\subseteq N\subseteq C$.

The open set $O$ contains a point $c$ and all points of $Q$ that agree with $c$ on some finite set $F\subseteq I$. There are $2^{\mathfrak c}$ of them. But [the set $C$ has at most $\mathfrak c$ points](results/cardinality.md), a contradiction. $\blacksquare$
