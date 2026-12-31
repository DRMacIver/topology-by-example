---
name: 'Retaining arbitrarily late tests on almost every row'
status: lean
lean: TopologyByExample.Alpha.CompactRamsey.Tall.controlled
order: 1
---
## Statement

For $P\subseteq K$ call row $i$ *available* if for arbitrarily large
$j$ there is a [mask](../index.md) vanishing on $P$ and taking value
one at $e_{(i,j)}$. Say a family $\mathcal A$ satisfies the row
condition if every finite union of its members leaves all but finitely
many rows available.

As in the [other graph construction](../../countably-compact-ramsey-group/results/masks.md),
$\mathcal A$ *controls* $T$ if there is a finite union $P$ of members
of $\mathcal A$ and a finite set $E\subseteq K$ such that every mask
vanishing on $P\cup E$ vanishes on $T$.

If $\mathcal A$ satisfies the row condition, every set it controls
leaves all but finitely many rows available.

## Proof

Adjoining a point $x$ to $P$ preserves availability of each available
row. If all witnessing masks vanish at $x$, there is nothing to do.
Otherwise keep one mask $d$ vanishing on $P$ with $d(x)=1$.
For sufficiently large $j$ it vanishes at $e_{(i,j)}$ by continuity.
Take witnesses $c$ for arbitrarily large such $j$. Replace $c$ by
$c-d$ when $c(x)=1$. This kills $x$ and preserves the test at the unit.

Finite induction gives the same conclusion for $P\cup E$. The masks
there work for $T$ by control. $\blacksquare$

In particular $T$ misses infinitely many units in each available row,
since each unit detected by a mask vanishing on $T$ lies outside $T$.
