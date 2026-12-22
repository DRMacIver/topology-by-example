---
name: Exchanging two unbounded branches at a closed point
kind: general
concerns:
  properties: [artinian, t0, connected, countable, finite, ultraconnected, rigid,
    has-closed-point, has-isolated-point, has-cut-point, coherent, compact,
    countably-compact, lindelof, locally-countable, locally-finite, pseudonormal,
    extremally-disconnected, dim-at-most-one, contractible, pointed-contractions,
    h-space, finite-homeomorphism-group, abelian-homeomorphism-group, torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.Branches.twin_tests
---
## Statement

Let $X$ be a countable connected compact [coherent](../properties/coherent.md)
[Artinian](../properties/artinian.md) T₀ space with abelian homeomorphism
group. Choose a homeomorphism $f$ fixing all closed points of $X$ such
that each of its fixed points is fixed by every homeomorphism. For
example one may use a rigid space or a
[product with a rigid factor](product-moving-compact-part.md)
satisfying these hypotheses.

Let $T$ be an infinite rigid [ultraconnected](../properties/ultraconnected.md)
Artinian T₀ space without closed points. At a single closed point
$x$ of $X$ attach [two branches](artinian-branches.md), each with
a copy $T_i$ of $T$ and a joining point $q_i$. Thus open sets have
open traces on $X$ and the $T_i$ and must contain $q_i$ if they
contain $x$ or meet $T_i$.

The result $E$ is Artinian and T₀ and has closed points. It fails
[pseudonormality](../properties/pseudonormal.md) and
[extremal disconnectedness](../properties/extremally-disconnected.md).

* $E$ has the cardinality of $T$ and agrees with $T$ on compactness,
  countable compactness, the Lindelöf property, coherence and local
  countability. It is locally finite exactly when both $X$ and $T$ are.
* $E$ agrees with $X$ on [dimension at most one](../properties/dim-at-most-one.md),
  connectedness, path connectedness, the homotopy group and homology
  properties, Euler characteristic zero, contractibility, pointed
  contractions at every point and existence of an H-space structure.
* If $X$ has finite homeomorphism group, so does $E$.

There is a [marking admitting a fixed-point-free motion of the marks](infinite-moving-marked-indiscrete-fibres.md)
on $E$ which includes a nonclosed isolated cut point and excludes
all closed points. Every two homeomorphisms preserving the marking
commute, and every such homeomorphism fixes each unmarked point.
The unmarked set is finite exactly when $f$ has finitely many fixed
points. If $X$ has a homeomorphism of infinite order, so does $E$
by a symmetry preserving the marks.

## Proof

The old space and the copies of $T$ are closed pieces and the two
remaining points are isolated. This gives the cardinal and covering
claims by the [finite decomposition argument](artinian-branches.md).
For coherence, compact saturated sets restrict to compact saturated
sets on each closed piece. Conversely, a compact saturated set in
$T_i$ remains compact and saturated after adjoining both joining
points. Thus coherence of $E$ gives coherence of $T$ by restricting
intersections. The [branch contraction](branch-pointed-contractions.md)
gives the homotopy equivalence with $X$ and the assertion on pointed
contractions.

For a finite open cover first refine its trace on $X$ with multiplicity
at most two, assuming this dimension bound on $X$. Delete $x$ from all
but one of the refined sets containing it, which preserves openness.
Ultraconnectedness places each $T_i$ in a single original cover
member. Assign it to that member and include $q_i$ in the sets
assigned to $T_i$ and to $x$. This gives an open refinement with
multiplicity still at most two. The reverse implication follows by
pulling covers back along the retraction and restricting refinements.

The closed sets $\{x\}$ and $T_i$ cannot be separated since both
require $q_i$ in every open neighbourhood. The two open singletons
$\{q_i\}$ have intersecting closures at $x$. Removing either $q_i$
disconnects its copy of $T$ from the rest.

A point belongs to $X$ precisely when each of its specialisations
has a closed specialisation. Indeed compact T₀ spaces have a
[closed point](compact-t0-nonempty-implies-has-closed-point.md)
in each nonempty closed subset. No point of $T_i$ has a closed
specialisation, and $q_i$ specialises to all of $T_i$. Among points
outside $X$ just the joining points have a specialisation in $X$.
Consequently every symmetry preserves $X$ and permutes the branches.
Rigidity of $T$ leaves only the choice of permutation. Conversely
every symmetry of $X$ fixes $x$, so it extends independently of
that choice.

Mark the points moved by the simultaneous exchange of branches and
application of $f$ on $X$. The unmarked points are exactly the fixed
points of $f$. They include the closed points, all of which lie in
$X$. The group is the direct product of the group of $X$ with the
two-element permutation group. Hence it is abelian, preserves the
marking and has the asserted finiteness and order properties. $\blacksquare$
