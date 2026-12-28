---
name: Paths along chains of specializations
kind: general
concerns: {properties: [first-countable, countably-many-regular-open-sets, locally-path-connected]}
status: lean
lean: TopologyByExample.SpecializationPaths.locallyPathConnected
---
## Statement

Let $X$ be [first countable](../properties/first-countable.md)
with finitely many irreducible components. Suppose that for each
nonempty [hyperconnected](../properties/hyperconnected.md) open
set $W$ there is a set $P$ with $\overline P=\overline W$
such that for every $y\in P$, the set
$$
\{z\in P:y\in\overline{\{z\}}\}
$$
is dense in $P$. Then $X$ is
[locally path connected](../properties/locally-path-connected.md).

## Proof

Fix an irreducible component $C$. Let $W$ be the complement of
the union of the other components. This is an open subset of $C$,
nonempty because irreducibility prevents the finitely many other
closed components from covering $C$. Hence $W$ is hyperconnected
and dense in $C$. Take $P$ as in the hypothesis.

Suppose $U$ is open and $x\in C\cap U$. Choose any $y\in P\cap U$,
and a decreasing open neighbourhood base $(B_n)$ at $x$.
Starting with $y_0=y$, choose $y_{n+1}\in P\cap B_n$ with
$y_n\in\overline{\{y_{n+1}\}}$. This is possible since $x\in\overline P$
and $B_n$ is open. Every open set containing $y_n$ contains all
subsequent terms, so the entire sequence lies in $U$. It converges
to $x$.

Define a path by $g(0)=x$ and $g(t)=y_{\lceil 1/t\rceil-1}$ for
$0<t\le1$. On $(0,1]$ the index is at least $n$ exactly where
$nt<1$. These sets are open, so the observation about subsequent
terms gives continuity at every positive $t$. Convergence gives
continuity at zero. This joins $x$ to $y$ within $U$.

Thus any two points of $C\cap U$ can be joined in $U$ by using
the same $y$. For any $x\in U$, delete from $U$ the finitely many
components missing $x$. The resulting open neighbourhood lies in the
path component of $x$ in $U$. Hence path components of open sets
are open. $\blacksquare$
