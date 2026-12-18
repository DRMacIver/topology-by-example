---
name: 'Every developable space is subparacompact'
kind: implication
hypotheses: [developable]
conclusion: subparacompact
status: lean
lean: TopologyByExample.Develop.subparacompact
cross_ids:
  pi-base: [T000730]
---
## Statement

Every developable space is subparacompact.

## Proof

For an open cover $(U_i)$, well-order its indices. Let $F_{ni}$ consist of
the points first covered by $U_i$ whose star at level $n$ of a development
lies in $U_i$. These cells cover the space as $n,i$ vary. Each cell is closed,
since its complement is the union of earlier $U_j$ and level-$n$ members
that are not contained in $U_i$. At fixed $n$ the cells form a discrete
family. Indeed, a level-$n$ member meeting $F_{ni}$ lies in $U_i$ and
therefore cannot meet a later cell.

At level $n$ remove from each $U_i$ all the cells $F_{nj}$ with $j\ne i$.
Their union is closed by discreteness. The resulting open sets cover the
space, since points outside all the cells lose no memberships and points
of $F_{ni}$ belong to exactly the set indexed by $i$. $\blacksquare$
