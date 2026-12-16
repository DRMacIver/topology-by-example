---
name: 'Every developable space has a $\sigma$-locally finite network'
kind: implication
hypotheses: [developable]
conclusion: sigma-locally-finite-network
status: lean
lean: TopologyByExample.Develop.network
cross_ids:
  pi-base: [T000788]
---
## Statement

Every developable space has a $\sigma$-locally finite network.

## Proof

For an open cover $(U_i)$, well-order its indices. Let $F_{ni}$ consist of
the points first covered by $U_i$ whose star at level $n$ of a development
lies in $U_i$. These cells cover the space as $n,i$ vary. Each cell is closed,
since its complement is the union of earlier $U_j$ and level-$n$ members
that are not contained in $U_i$. At fixed $n$ the cells form a discrete
family. Indeed, a level-$n$ member meeting $F_{ni}$ lies in $U_i$ and
therefore cannot meet a later cell.

Apply this construction to each cover of the development. Together the
cells form a countable union of discrete families. Given a neighbourhood
of $x$, choose a level whose star at $x$ lies in that neighbourhood.
Any cell containing $x$ obtained by refining that level lies in the star.
Thus the cells form a network. $\blacksquare$
