---
name: Unbounded branches at moving closed points
kind: general
concerns:
  properties: [artinian, finite, connected, t0, hereditarily-connected, has-closed-point,
    has-isolated-point, has-cut-point, collectionwise-hausdorff, pseudonormal,
    extremally-disconnected, dim-at-most-one, locally-finite, locally-countable,
    compact, countably-compact, lindelof, coherent, pointed-contractions, h-space,
    finite-homeomorphism-group, abelian-homeomorphism-group, homeomorphism-fixed-point-property]
  operators: [product]
status: lean
lean: TopologyByExample.MarkedFibres.Moving.site_models
---
## Statement

Let $X$ be a connected finite [T₀](../properties/t0.md) space with
a marking $P$ as in the [finite moving construction](moving-marked-indiscrete-fibres.md).
Require at least one marked closed point. Thus there are distinct
closed points $b,c$ sharing a generisation, with $b$ marked.

Let $T$ be an infinite [hereditarily connected](../properties/hereditarily-connected.md)
[Artinian](../properties/artinian.md) T₀ space with no closed point.
At each marked closed point of $X$ attach one
[branch](artinian-branches.md) with a copy of $T$ and a joining point.
Call the result $E$. It is Artinian and T₀, has closed points and
fails both [pseudonormality](../properties/pseudonormal.md) and
[extremal disconnectedness](../properties/extremally-disconnected.md).

* $E$ has the cardinality of $T$ and agrees with $T$ on local
  finiteness, local countability, coherence, compactness, countable
  compactness and the Lindelöf property.
* $E$ agrees with $X$ on [dimension at most one](../properties/dim-at-most-one.md),
  connectedness, path connectedness, homotopy group and homology
  properties, vanishing Euler characteristic, contractibility,
  pointed contractions at all points and existence of an H-space
  structure.

Mark the new points of $E$ as well as $P$. Alternatively take
$E\times S$, where $S$ is the Sierpiński space, and mark both
points above each mark of $E$. In either space one may then erase
all marks on isolated points, or erase all marks except those at
closed points.

Both spaces have finite homeomorphism groups. For every choice of
marks the following hold.

* Some homeomorphism preserves the marking and moves every marked
  point. The marking is proper. Its complement is finite except in
  the closed-only case, when it is infinite. There is a marked
  isolated point exactly when no marks were erased.
* The closed points correspond to those of $X$, with the same
  marks and the same pairs sharing a generisation. In particular,
  $b,c$ still witness failure of pseudonormality after giving the
  unmarked points [indiscrete fibres](indiscrete-fibres-pseudonormal.md)
  of any size while keeping singleton fibres on the marks.
* There is a marked cut point in $E$ and none in $E\times S$.

If all homeomorphisms of $X$ preserving $P$ commute with one
another and fix each unmarked point, the same holds for either
construction before any marks are erased.

## Proof

The arguments for [two branches at one point](artinian-interchangeable-branches.md)
apply to these finitely many branches at distinct closed points.
In particular, $X$ and the copies of $T$ are closed pieces and
only finitely many joining points remain. This gives the local
and covering tests, and [collapsing the branches](branch-pointed-contractions.md)
gives the homotopy assertions. For the dimension bound, remove
each attachment point from all but one of the refined sets covering
it on $X$. This preserves openness since each point is closed.
Each copy of $T$ lies in one original cover member by
ultraconnectedness. Its joining point is needed only in the sets
assigned to the copy and to the attachment point. Conversely,
refine a cover pulled back along the retraction and restrict to $X$.

Only the old closed points are closed, and projecting onto $X$
preserves any common generisation. A joining point is isolated
and specialises to its attachment point and the entire copy of $T$,
so that copy and the attachment point cannot be separated.
The closure of the joining point meets $X$ just at the attachment
point. This singleton is not open in $X$, by connectedness, so
the closure is not open. Deleting $b$ separates its branch from
the rest of the space. Indeed, the branch is open and its only
additional closure point is $b$.

Write $U$ for the set of points with no closed specialisation.
It consists of the copies of $T$. A point belongs to $X$ exactly
when none of its specialisations lies in $U$. Thus each
homeomorphism preserves $X$. It must take each branch to the
branch at the image of its attachment point, since the joining
point is the only new point specialising to the attachment
point. The copy of $T$ is a well-ordered chain in the specialisation
order, so its map to the target copy is uniquely determined.
Restriction to $X$ is therefore injective. Conversely, any
homeomorphism of $X$ preserving $P$ extends by the indicated
permutation of branches, so the moving homeomorphism extends.
All new points are marked, giving the assertion on commuting
homeomorphisms and unmarked fixed points.

The closures of points of $U$ are chains. Hence the
[Sierpiński product](product-sierpinski-linear-closures.md) has
exactly the same symmetries acting on both levels. Its closed
and isolated points are the corresponding points of $E$ on the
closed and open levels respectively. It has no cut points by the
[product cut criterion](product-has-cut-point-subsingleton-factor.md).

Finally, the homeomorphism moving the marks still preserves the
marking after either erasure. There are only
[finitely many isolated or closed points](infinite-marked-indiscrete-fibres.md),
and no point is both. Thus the closed marks, including $b$, are
untouched. The two closed singletons corresponding to $b,c$ have
a common generisation, so the singleton over $b$ and the closed
fibre over $c$ cannot have disjoint neighbourhoods. $\blacksquare$
