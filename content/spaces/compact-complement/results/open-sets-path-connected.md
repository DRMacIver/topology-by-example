---
name: Every nonempty open set is path connected
status: lean
lean: TopologyByExample.CompactComplement.isPathConnected_of_isOpen
order: 3
---
## Statement

Every nonempty open set $U$ of the compact complement topology is path connected.

## Proof

The complement of $U$ is compact in the Euclidean topology, so it is bounded above,
by $b$ say. Let $N = b + 1$. Every real number $r \ge N$ lies in $U$. We show that
every point $x \in U$ is joined to $N$ by a path in $U$; then any two points of $U$
are joined through $N$.

Define $\gamma \colon [0, 1] \to \mathbb{R}$ by $\gamma(0) = x$ and
$\gamma(t) = N - 1 + 1/t$ for $t > 0$. Then $\gamma(1) = N$. For $t > 0$ we have
$1/t \ge 1$, so $\gamma(t) \ge N$ and $\gamma(t) \in U$; and $\gamma(0) = x \in U$.

It remains to show that $\gamma$ is continuous for the compact complement topology.
The topology is coarser than the Euclidean topology, since its open sets are empty
or complements of Euclidean closed sets. On $(0, 1]$ the map $\gamma$ is continuous
for the Euclidean topology, so it is continuous at every $t > 0$. At $t = 0$, let
$V$ be an open set containing $x$. Its complement $L$ is compact in the Euclidean
topology, so it is bounded above, by $c$ say. For $0 < t < 1/(|c - N| + 2)$ we have
$\gamma(t) = N - 1 + 1/t > N - 1 + |c - N| + 2 > c$, so $\gamma(t) \notin L$, that
is, $\gamma(t) \in V$. Together with $\gamma(0) = x \in V$, this shows that $\gamma$ is
continuous at $0$. $\blacksquare$
