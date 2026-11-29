---
name: Compact sets lie in finitely many basic neighbourhoods
status: lean
lean: TopologyByExample.RationalSequence.exists_finite_subset_biUnion_basicNhd_of_isCompact
order: 8
---
## Statement

For every compact subset $K$ of the rational sequence topology there is a finite
set $A \subseteq \mathbb{R}$ with $K \subseteq \bigcup_{x \in A} B(x, 0)$.

## Proof

The set $F = K \cap P$ of irrationals in $K$ is
[finite](compact-sets-finitely-many-irrationals.md). The set
$W = \bigcup_{x \in F} B(x, 0)$ is open, so $K \setminus W$ is a closed subset of
$K$ and hence compact. It consists of rationals, since every irrational of $K$
lies in $F \subseteq W$, so it is discrete, and therefore finite, as a compact
discrete space. Let $A = F \cup (K \setminus W)$. Every point of $K$ lies in $W$
or in $K \setminus W$, and a point $q \in K \setminus W$ lies in
$B(q, 0) = \{q\}$. $\blacksquare$
