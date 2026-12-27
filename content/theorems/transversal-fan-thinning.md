---
name: 'Thinning an uncountable set against almost disjoint countable sets'
kind: general
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.TransversalFans.Thinning.thin
---
## Statement

Assume [Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md).
Let $X$ be uncountable and $(C_i)_{i\in I}$ be countable
subsets of $X$ with $|I|\le\aleph_1$. Suppose $C_i\cap C_j$
is finite for distinct indices. There is an uncountable
$B\subseteq X$ meeting each $C_i$ in a finite set.

## Proof

Fix an injection $e:\omega_1\to X$. In the
[thinning order](transversal-fan-ccc.md) require that $H$
contain $i$, once for each $i\in I$. Also require, for
each $\alpha<\omega_1$, that $F$ contain some $e(\beta)$
with $\beta\ge\alpha$. Each requirement is dense. An index
can be added freely, and the forbidden sets for new points
have countable union.

Take a filter meeting these at most $\aleph_1$ requirements.
The union $B$ of its point sets contains the image of a
cofinal subset of $\omega_1$, so is uncountable. Given $i$,
choose a condition in the filter with $i\in H$. Every point
of $B\cap C_i$ lies in its finite set $F$, by passing to a
common extension with a condition supplying that point. $\blacksquare$
