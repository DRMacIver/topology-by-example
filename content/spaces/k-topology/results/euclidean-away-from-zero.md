---
name: Away from $0$ the K-topology agrees with the Euclidean topology
status: lean
lean: TopologyByExample.KTopology.continuousAt_toReal_symm
order: 2
---
## Statement

The identity map from $\mathbb{R}$ with the Euclidean topology to $\mathbb{R}$
with the K-topology is continuous at every $x \ne 0$.

## Proof

Let $x \ne 0$, and let $N$ be a neighbourhood of $x$ in the K-topology. It
contains a set $U \setminus B$ that contains $x$, with $U$ Euclidean open and
$B \subseteq K$. We find a Euclidean open set $J$ with
$x \in J \subseteq U \setminus B$. The set $K \cup \{0\}$ is closed in the
Euclidean topology, since it consists of the terms of the sequence $(1/n)$ and its
limit $0$.

- If $x \in K$, say $x = 1/n$, the other points of $K$ lie at distance at least
  $\varepsilon = 1/n - 1/(n + 1) > 0$ from $x$, so there is a Euclidean open
  interval $J \subseteq U$ around $x$ that meets $K$ only in $x$. Since
  $x \notin B$, the interval $J$ misses $B$, so $J \subseteq U \setminus B$.
- If $x \notin K$, then $x \notin K \cup \{0\}$, so
  $J = U \setminus (K \cup \{0\})$ is a Euclidean open set containing $x$, and
  $J \subseteq U \setminus B$.

In both cases $N$ contains the Euclidean neighbourhood $J$ of $x$. $\blacksquare$

At $0$ the identity is not continuous: the set $\mathbb{R} \setminus K$ is a
neighbourhood of $0$ in the K-topology, but every Euclidean neighbourhood of $0$
contains points $1/n$ of $K$.
