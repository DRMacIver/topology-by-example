---
name: 'Relative $G_\delta$ sets in small subspaces of Cantor space'
kind: general
axioms: [martins-axiom-sigma-centred, ~ch]
status: lean
lean: TopologyByExample.MrowkaQSetConstruction.exists_gDelta_cantor_of_maSigmaCentred_not_ch
---
## Statement

Assume [Martin’s axiom for $\sigma$-centred posets](../axioms/martins-axiom-sigma-centred.md)
and the negation of [the continuum hypothesis](../axioms/ch.md).
If $Q\subseteq\{0,1\}^{\mathbb N}$ has cardinality at most $\aleph_1$,
then for each $S\subseteq Q$ there are open sets $G_n$ in Cantor space
such that
$$
S=Q\cap\bigcap_{n\in\mathbb N}G_n.
$$

## Proof

A *cylinder* $[s]$ consists of all infinite binary sequences extending
a finite string $s$. Use finite sets of instructions of the following
two kinds.

* Include $[s]$ in $G_n$.
* Exclude $y$ from $G_n$, where $y\in Q\setminus S$.

A condition is a finite set of instructions in which no cylinder
required at an index contains a point excluded at that index.
Order conditions by inclusion. The empty condition is allowed.
Conditions with the same inclusion instructions form a centred
family, since the union of finitely many of them is a condition.
There are countably many possible finite sets of inclusion
instructions, so the order is $\sigma$-centred.

For each $x\in S$ and each $n$, require that some cylinder containing
$x$ be included at $n$. For each $y\in Q\setminus S$, require that
$y$ be excluded at some index. Each requirement defines an upward
closed dense set. To meet the first, take a long enough initial string
of $x$ to avoid the finitely many points already excluded at $n$.
To meet the second, choose an unused index.

There are at most $\aleph_1$ requirements, fewer than the continuum.
Take a filter meeting all of them and let $G_n$ be the union of the
cylinders required at $n$ by its conditions. These open sets contain
$S$. If a condition in the filter excludes $y$ at $n$, no condition
in the filter can include a cylinder containing $y$ at $n$, since
the two conditions would have no common extension. Thus every
$y\in Q\setminus S$ misses some $G_n$. $\blacksquare$
