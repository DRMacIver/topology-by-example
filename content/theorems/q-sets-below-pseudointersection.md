---
name: 'Sets of size below the pseudointersection number are Q-sets'
kind: general
concerns:
  properties: [second-countable, t1]
status: lean
lean: TopologyByExample.isQSubset_of_lt_pseudoIntersectionNumber
---
## Statement

Let $X$ be second countable and $T_1$. If $Q\subseteq X$
has size less than the [pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md)
$\mathfrak p$, then $Q$ is a $Q$-set. That is, every subset
of $Q$ is a relative $F_\sigma$.

## Proof

Fix $S\subseteq Q$. List the finite unions of members of a
countable basis as $(U_n)_{n\in\mathbb N}$, including the
empty union and repeating every union infinitely often.
For $x\in Q$ put
$$
A_x=\{n:x\in S\ \Longleftrightarrow\ x\notin U_n\}.
$$
For any finite subset $D$ of $Q$ take for each member of
$D\setminus S$ a basic neighbourhood missing $D\cap S$.
The latter set is closed by $T_1$. The indices of the union
belong to all $A_x$ for $x\in D$, so all finite intersections
are infinite.

Take an infinite pseudointersection and list its members
without repetition as $n_0,n_1,\ldots$. For each $x\in Q$
the test defining $A_x$ succeeds at all sufficiently late
$n_j$. Thus
$$
S=Q\cap\bigcup_m\bigcap_{j\ge m}(X\setminus U_{n_j}).
$$
$\blacksquare$
