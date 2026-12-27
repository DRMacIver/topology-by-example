---
name: 'A dense meagre subgroup'
order: 8
status: lean
lean: TopologyByExample.PointwisePerm.Data.category
---
## Statement

The finitary subgroup is dense, meagre and a countable union of
discrete subspaces. Each bounded support level
$\{g:|\operatorname{supp}(g)|\le n\}$ is nowhere dense.

## Proof

Density follows from [finite approximation](approximation.md).
By the [support level theorem](levels.md), the exact levels are
discrete and their finite unions up through level $n$ are closed.
Every nonempty cylinder contains permutations moving more than $n$
points. Indeed, start with a finitary member and multiply it by
arbitrarily many disjoint transpositions outside its support and
the finite set of prescribed inputs. The bounded levels therefore
have empty interior. Their countable union is precisely the
finitary subgroup. $\blacksquare$
