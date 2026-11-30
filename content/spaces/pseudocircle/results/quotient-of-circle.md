---
name: A quotient of the circle
status: lean
lean: TopologyByExample.Pseudocircle.isQuotientMap_ofCircle
order: 1
---
## Statement

Let $S^1 = \{z \in \mathbb{C} : |z| = 1\}$ be the [circle](../../circle/index.md), and let
$q : S^1 \to X$ send each point of the open upper half circle $\{z : \operatorname{Im} z > 0\}$ to
$b_0$, each point of the open lower half circle $\{z : \operatorname{Im} z < 0\}$ to $b_1$, the
point $1$ to $a_0$ and the point $-1$ to $a_1$. Then $q$ is a quotient map: it is surjective, and
a set $V \subseteq X$ is open if and only if $q^{-1}(V)$ is open in $S^1$.

## Proof

The map is surjective, since $i$, $-i$, $1$ and $-1$ are sent to $b_0$, $b_1$, $a_0$ and $a_1$.

*If $V$ is open, then $q^{-1}(V)$ is open.* It suffices to check this for the smallest open sets
containing each point, since every open set is a union of them. These are $\{b_0\}$, $\{b_1\}$,
$\{a_0, b_0, b_1\}$ and $\{a_1, b_0, b_1\}$, whose preimages are the open upper half circle, the
open lower half circle, $S^1 \setminus \{-1\}$ and $S^1 \setminus \{1\}$, all open in $S^1$.

*If $q^{-1}(V)$ is open, then $V$ is open.* A set is open if it contains $b_0$ and $b_1$ whenever it
contains $a_0$ or $a_1$. Suppose $a_0 \in V$. Then $1 \in q^{-1}(V)$, which is open, so it contains
$e^{it}$ for all real $t$ close enough to $0$; taking $t$ slightly above $0$ gives a point of the
open upper half circle, so $b_0 \in V$, and taking $t$ slightly below $0$ gives $b_1 \in V$. If
$a_1 \in V$, the same argument at $-1 = e^{i\pi}$, with $t$ slightly below $\pi$ and slightly above
$\pi$, gives $b_0, b_1 \in V$. So $V$ is open. $\blacksquare$
