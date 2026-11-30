---
name: Open sets have their Euclidean closures
status: lean
lean: TopologyByExample.IndiscreteIrrationalExtension.closure_eq
order: 1
---
## Statement

For every open set $O$ of $X$, the closure of $O$ in $X$ equals its closure in the Euclidean
line.

## Proof

*Every nonempty open set of $X$ meets $\mathbb{P}$.* A nonempty open set contains a neighbourhood of one
of its points $x$, hence a set $\mathbb{P} \cap U$ with $U$ a Euclidean open set containing $x$; this set
is nonempty since $\mathbb{P}$ is dense in the Euclidean line.

Every Euclidean open set is open in $X$, so every Euclidean closed set is closed in $X$, and the
closure of $O$ in $X$ lies in its Euclidean closure. Conversely, let $p$ be in the Euclidean
closure of $O$, and let $N$ be a neighbourhood of $p$ in $X$. It contains $\mathbb{P} \cap U$ for some
Euclidean open set $U$ containing $p$. The set $U$ meets $O$, since $p$ is in the Euclidean
closure of $O$, so $U \cap O$ is a nonempty open set of $X$. By the claim it contains a point
$d \in \mathbb{P}$. Then $d \in \mathbb{P} \cap U \subseteq N$ and $d \in O$, so $N$ meets $O$. Hence $p$ is in
the closure of $O$ in $X$. $\blacksquare$
