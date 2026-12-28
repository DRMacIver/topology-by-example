---
name: 'A countable selection of cuts'
order: 5
status: lean
lean: TopologyByExample.TaggedRows.Data.cuts
---
## Statement

Fix $d\in D$ and $b<\omega_2$. At each cut $a\le b$ prescribe
a countable test $K_a$ on the coordinates of $G$. There is a
countable set $J$ of cuts at most $b$ such that every
$R_d\cap a$ with $a\le b$ agrees with $R_d\cap j$ on $K_j$
for some $j\in J$.

## Proof

Induct on $b$. Include $b$ itself. For every ordinary coordinate
$i<b$ in $K_b$, include a countable selection for cuts at most
$i$ by induction. These choices suffice. Indeed, a cut $a\le b$
which disagrees with $b$ on $K_b$ must have $a\le i<b$ for
one of these coordinates, since neither cut has any tags. $\blacksquare$
