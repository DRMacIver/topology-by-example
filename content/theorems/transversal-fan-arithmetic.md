---
name: 'Counting the subsets of $\omega_1$'
kind: general
axioms: [martins-axiom-aleph-one, continuum-aleph-two]
status: lean
lean: TopologyByExample.TransversalFans.Thinning.powerset_one
---
## Statement

Assume [Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md)
and [$\mathfrak c=\aleph_2$](../axioms/continuum-aleph-two.md).
Then $2^{\aleph_1}=\aleph_2$.

## Proof

Choose an almost disjoint family $\mathcal A$ of
$\aleph_1$ infinite subsets of $\mathbb N$, for example
by coding the finite prefixes of distinct binary sequences.
We show that each subfamily $\mathcal B\subseteq\mathcal A$
has the form
$$
 \mathcal B=\{A\in\mathcal A:|A\cap D|=\aleph_0\}
$$
for a suitable $D\subseteq\mathbb N$.

Use finite conditions $(s,H)$, where $s\subseteq\mathbb N$
and $H\subseteq\mathcal A\setminus\mathcal B$. Extend
by enlarging both sets while keeping new integers outside
$\bigcup H$. Conditions with the same $s$ have a common
extension for every finite subfamily, so the order has the
countable chain condition.

Require each $A\in\mathcal A\setminus\mathcal B$ to enter
$H$, and require arbitrarily large members of each
$A\in\mathcal B$ to enter $s$. The latter requirements
are dense by almost disjointness. There are at most $\aleph_1$
requirements. For a filter meeting them let $D$ be the union
of the sets $s$. Each excluded $A$ meets $D$ only in the
finite set already chosen when $A$ entered $H$, whereas
each included $A$ meets $D$ infinitely often.

Thus $2^{\aleph_1}\le\mathfrak c$, and the reverse inequality
follows from $\aleph_0\le\aleph_1$. $\blacksquare$
