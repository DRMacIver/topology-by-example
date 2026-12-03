---
name: Every power of the discrete naturals is Baire
kind: general
status: lean
lean: TopologyByExample.DiscreteNaturalsPower.baireSpace
concerns:
  properties: [baire]
---
## Statement

For every index set $J$, the product $\mathbb{N}^J$ of discrete copies of
$\mathbb{N}$ is a [Baire](../properties/baire.md) space.

## Proof

Let $(U_n)_{n \in \mathbb{N}}$ be a sequence of dense open subsets of
$\mathbb{N}^J$, and let $O \subseteq \mathbb{N}^J$ be nonempty and open. A
*basic cylinder* is a subset of $\mathbb{N}^J$ obtained by fixing the values of
finitely many coordinates. Since basic cylinders form a base for the product
topology, $O$ contains a nonempty basic cylinder $C_0$. Recursively, given a
nonempty basic cylinder $C_n$, the intersection $C_n \cap U_n$ is nonempty and
open because $U_n$ is dense and open, so it contains a nonempty basic cylinder
$C_{n+1} \subseteq C_n \cap U_n$.

For any $m \le n$, we have $C_n \subseteq C_m$ and $C_n$ is nonempty, so the
finitely many coordinate values prescribed by $C_m$ and $C_n$ agree on every
coordinate restricted by both. Define $f \in \mathbb{N}^J$ by setting $f(j)$ to
the prescribed value whenever some $C_n$ restricts coordinate $j$, and
$f(j) = 0$ otherwise. Then $f \in C_n$ for every $n \in \mathbb{N}$, so
$f \in O \cap \bigcap_{n \in \mathbb{N}} U_n$. Thus
$\bigcap_{n \in \mathbb{N}} U_n$ meets every nonempty open set, so it is dense.
$\blacksquare$
