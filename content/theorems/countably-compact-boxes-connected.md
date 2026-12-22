---
name: Connected boxes in countably compact subspaces of powers
kind: general
status: lean
lean: TopologyByExample.PowerSubspace.isPreconnected_box
concerns:
  properties: [connected, locally-connected, countably-compact]
---
## Statement

Let $M$ be a [connected](../properties/connected.md) [metrizable](../properties/metrizable.md)
space and let $\kappa$ be a set. Let $Y$ be a [countably compact](../properties/countably-compact.md)
space whose topology is induced by a map $i:Y\to M^\kappa$, and suppose that $Y$ has a countable
subset $D$ with $i(D)$ dense in $M^\kappa$. Let $F\subseteq\kappa$ be finite, and for $k\in F$ let
$O_k$ be a connected open subset of $M$. Then the set
$$P=\{y\in Y: i(y)_k\in\overline{O_k}\text{ for all }k\in F\}$$
is connected.

## Proof

Let $W$ be the open set of all $y\in Y$ with $i(y)_k\in O_k$ for all $k\in F$. Then
$W\subseteq P$, and $P$ is closed.

*The set $D\cap W$ is dense in $P$.* Let $y\in P$ and let $V\subseteq M^\kappa$ be open with
$i(y)\in V$. The point $i(y)$ is in the closure of the open set of all $p$ with $p_k\in O_k$ for $k\in F$.
So this set meets $V$ in a nonempty open set, which contains $i(d)$ for some $d\in D$. Then
$d\in D\cap W\cap i^{-1}(V)$.

Suppose that $P$ is the union of two disjoint nonempty closed sets $A$ and $B$.

*Countably many coordinates.* For each $d\in D\cap W\cap B$ the set $W\setminus A$ is an open
neighbourhood of $d$ contained in $B$. So there are a finite set $E_d\subseteq\kappa$ and open sets
$R_{d,k}\ni i(d)_k$ for $k\in E_d$ such that each $y\in Y$ with $i(y)_k\in R_{d,k}$ for all
$k\in E_d$ is in $B$. Let $J$ be the union of $F$ and all the sets $E_d$. It is countable, so $M^J$ is
metrizable. Let $\pi(y)\in M^J$ be the restriction of $i(y)$ to $J$.

The sets $\pi(A)$ and $\pi(B)$ are countably compact subsets of a metrizable space, so they
are closed. Let $C\subseteq M^J$ be the product of the sets $\overline{O_k}$ for $k\in F$ and of
copies of $M$ for the other $k\in J$. It is connected and contains $\pi(P)$. As in the first step, $\pi(D\cap W)$ is dense in $C$. Hence $C=\pi(A)\cup\pi(B)$.
Since $C$ is connected, there are $a\in A$ and $b\in B$ with $\pi(a)=\pi(b)$.

*The point $a$ is in the closure of $B$.* Consider a neighbourhood of $a$ given by a finite set
$G\subseteq\kappa$ and open sets $u_k\ni i(a)_k$ for $k\in G$. For $k\in G\cap J$ we have
$i(b)_k=i(a)_k\in u_k$. Since $b\notin A$ and $D\cap W$ is dense in $P$, there is
$d\in(D\cap W)\setminus A$ with $i(d)_k\in u_k$ for all $k\in G\cap J$. Then $d\in B$. Let $p\in M^\kappa$ agree with $i(d)$ on $J$
and with $i(a)$ outside $J$. Then $p_k\in u_k$ for $k\in G$ and $p_k\in R_{d,k}$ for
$k\in E_d$. These conditions define an open set, so it contains $i(c)$ for some $c\in D$. The point $c$
is in the given neighbourhood of $a$, and it is in $B$ by the choice of the sets $R_{d,k}$.

So $a\in\overline B=B$, which contradicts the disjointness of $A$ and $B$. $\blacksquare$
