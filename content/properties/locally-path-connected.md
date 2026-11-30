---
name: Locally path connected
aliases: [locally pathwise connected]
cross_ids:
  steen-seebach: locally-path-connected
  pi-base: P000042
  mathlib: LocallyPathConnectedSpace
lean: LocallyPathConnectedSpace X
lean_invariant: TopologyByExample.Homeomorph.locallyPathConnectedSpace_iff
definition_note:
  note: >-
    The prose definition is the formal one: at every point the path connected neighbourhoods form
    a neighbourhood basis. Path connected sets (IsPathConnected) are nonempty there, which is
    automatic for a neighbourhood of a point. The page's equivalent form, a base of open path
    connected sets, is locallyPathConnectedSpace_iff_isOpen_pathComponentIn (path components of
    open sets are open).
  lean: [locallyPathConnectedSpace_iff_isOpen_pathComponentIn]
references:
  - {source: willard, locator: "27.4", note: "definition, as locally pathwise connected spaces"}
forms:
  adjective: locally path connected
  predicate: is locally path connected
  negation: is not locally path connected
  plural: are locally path connected
  plural_negation: are not locally path connected
---
## Definition

A space $X$ is **locally path connected** if every point has a neighbourhood base
of [path connected](path-connected.md) sets: for every point $x \in X$ and every
neighbourhood $N$ of $x$ there is a path connected neighbourhood $M$ of $x$ with
$M \subseteq N$.

Equivalently, every point has a neighbourhood base of open path connected sets.
Such a base is in particular a base of path connected neighbourhoods. Conversely,
let $N$ be a neighbourhood of $x$, let $W$ be its interior, and let $P$ be the set
of points joined to $x$ by a path with values in $W$. Each point on such a path is
itself joined to $x$ by a path in $W$ (an initial part of it), so the path has its
values in $P$; two points of $P$ are therefore joined in $P$ by going back along
the path from the first to $x$ and then along the path from $x$ to the second. So
$P$ is path connected; it contains $x$ and lies in $N$. It is open: for $y \in P$ there is a path connected
neighbourhood $M \subseteq W$ of $y$; each point $z \in M$ is joined to $y$ by a
path in $M$, and a path in $W$ from $x$ to $y$ followed by it is a path in $W$
from $x$ to $z$. So $M \subseteq P$, and $P$ is a neighbourhood of each of its
points.
