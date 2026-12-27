---
name: Fine covers with connected cores in a dendroid
kind: general
concerns:
  properties: [compact, arc-connected, metrizable]
status: lean
lean: TopologyByExample.Dendroids.core_cover
---
## Statement

Let $X$ be a [dendroid](dendroid-endpoints-exist.md) with a compatible
metric. For every $\delta>0$ there is a finite closed cover $(P_i)$
by sets of diameter less than $\delta$, with a nonempty compact
connected subset $D_i\subseteq P_i$ for each $i$, such that
$D_i\cap D_j\ne\varnothing$ whenever $P_i\cap P_j\ne\varnothing$.

## Proof

Start with a finite closed cover of mesh less than $\delta$ whose
interiors cover $X$ and with no triple intersection. To obtain it,
refine a cover by small balls using the
[dimension bound](dendroid-covering-dimension.md) and shrink the
finite open cover by normality. We group components of each member
so that one component of each group can serve as its core.

*The graph of components.* Let $V$ be the space of components of
the disjoint sum of the cover members. This is compact, metrizable
and zero-dimensional. Indeed, components of a compact Hausdorff
space are intersections of clopen sets, so the quotient is Hausdorff
with a clopen base. A closed surjection from a compact second
countable space to a Hausdorff space preserves second countability,
by taking complements of images of complements of finite unions
of basic opens. Colour each vertex by its cover member. This is a
locally constant colouring.

Write $E_v$ for the component in $X$ represented by $v$ and
$E(A)=\bigcup_{v\in A}E_v$. Join vertices when their sets meet,
allowing loops. Incidence $x\in E_v$ is closed, being the image
of the compact disjoint sum in $V\times X$. Consequently adjacency
is closed and $E(A)$ is compact for closed $A$. Any two vertices
can be joined by a finite walk. Take an arc between points of
their components and subdivide it into finitely many pieces in
the interiors of cover members. Each piece lies in one component.

Suppose $A$ is finite and $B$ closed in $V$, with $E(A),E(B)$
connected and $A\cap B$ nonempty. Then
$$
E(A)\cap E(B)=E(A\cap B).
$$
Suppose a point of the left side were missing on the right. It lies
in $E_v\cap E_w$ with $v\in A\setminus B$, $w\in B\setminus A$.
On $E_v\cap E(B)$ the component from $B$ is unique by multiplicity
two and varies continuously by closed incidence and compactness.
This intersection is connected by hereditary unicoherence, so the
component is constantly $w$. Now $E(A)\cap E(B)$ meets $E_v$ and
$E(A\setminus\{v\})$ and is itself connected. Thus it contains
a point of both, which also belongs to $E_w$. This violates
multiplicity two.

It follows that every closed family with connected union contains
the finite path between any two of its vertices. Indeed, intersect it
with the vertices of a shortest path between them. The resulting
finite family has connected union, hence connected graph, so no
vertex of the path can have been dropped. There is therefore a
unique simple path, since every simple path must contain the
shortest one and the same intersection argument applied to the
two sides of a circuit excludes a chordless circuit of length at
least four. A triangle is impossible too, since the intersection
of one component with the union of the other two would be
disconnected.

*Cuts and rays.* In the graph restricted to a clopen subset $W$,
two closed vertex sets with no walk between them can be separated
by a clopen partition of $W$ crossed by no edge. In fact no component
of $E(W)$ meets both of their unions. Otherwise take all vertices
of $W$ whose sets meet that component. This is a closed family
whose union is precisely the component, giving a walk as above.
Separate the two compact unions by a clopen partition of $E(W)$
using its space of components. Each $E_v$ lies on just one side,
and closed incidence gives the desired clopen partition of $W$.

There is no infinite simple ray $v_0,v_1,\ldots$. Otherwise take
a cluster vertex $v$ and join it to $v_0$ by a finite path. Each
closed tail, meaning the closure in $V$ of the vertices from some
index on, has connected union. Indeed each added component meets
the closure of the original union by compactness and closed
incidence. Adjoining the finite path gives a closed family with
connected union. It contains the whole ray by uniqueness of paths.
Consequently the cluster set, the intersection of the closed tails,
contains all but finitely many vertices of the ray. But the sets at graph
distance at most $n$ from $v_0$ are compact by closed adjacency
and projection of the compact space of walks. They cover the
cluster set. By Baire one contains a nonempty relatively open
part of it, which would contain arbitrarily late vertices of
the ray, a contradiction.

*Clopen sets of leaves.* Choose a root and call the vertices on
the root path to $x$ its ancestors, including $x$. Work in any
infinite closed subtree $K$ containing the root. Outside any
prescribed finite subset there is a nonempty relatively clopen
set of leaves of $K$.

To see this, first enlarge the finite set by its ancestors.
Cover $V$ by countably many compact sets of constant graph
distance from the root. This is possible since each level is
the difference of two closed sets in a compact metric space.
On each compact piece the ancestor relation with endpoint in
the piece is closed, by projecting walks of that shortest length.
Also the vertices whose root path meets a given clopen set form
an open set. For a path meeting the set with both ends outside,
separate its endpoints by a clopen cut in the complement, as
above. All endpoints on the same side away from the root have
the required property.

By Baire there is a nonempty relatively clopen part of $K$
outside the enlarged finite set lying in one compact piece.
If it contains a nonleaf, the strict descendants in $K$ of
this part form a nonempty relatively open set, since one need
only remove the part itself from the set of paths hitting it.
Choose another such clopen part there. If the process never
ends we obtain a chain of strict descendants, one from each
part. Indeed each finite system of these closed conditions can
be met by choosing backwards, so compactness of the product
gives the chain. This would give a ray.

Fix a finite subtree $S$ containing the root. For $x\notin S$
let $e_S(x)$ be the first vertex of the root path outside $S$.
We can further shrink the clopen part of leaves away from $S$
so that $e_S$ is continuous there. On a compact piece of one
level, its graph is a countable union of compact sets, by
requiring the ancestor to be adjacent to $S$ and outside $S$.
Baire applied to their projections gives a clopen part where
one compact graph suffices. Such a part can be separated in
$V$ from the rest of $K$ by a clopen set.

*Finite retractions.* Allow any locally constant colouring on
$V$. We claim that each closed subtree $K$ containing $S$ admits
a locally constant map into itself preserving colours and edges
and fixing $S$. Its image is finite by compactness. Some positive
iterate is idempotent, by taking a sufficiently large common
multiple of the cycle lengths in this finite image.

Suppose there is a counterexample and minimize it by inclusion.
Indeed a map on the intersection of a decreasing chain of closed
subtrees extends as a locally constant map into that intersection
by extending a finite clopen partition. It preserves colours and
edges on some member of the chain. The conditions hold on open
neighbourhoods of the intersection and of its square respectively,
by local constancy and closed adjacency, so compactness applies.
A minimal counterexample $K$ must be infinite.

In $K$ all leaves in relatively clopen sets of leaves outside
$S$ where $e_S$ is continuous have the same first exit.
Otherwise shrink two such sets $L,R$ so their first exits lie
in disjoint clopen sets. Deleting either leaves a proper closed
subtree containing $S$. The two maps supplied by minimality agree
on a clopen neighbourhood of $S$ in $K$ disjoint from $L,R$.
Extend this neighbourhood to a clopen set in $V$ avoiding $L,R$.
In its complement there is no walk from $L$ to $R$, since first
exit is constant along edges outside $S$. Use a clopen cut there
to choose the map defined off $R$ on the side of $L$ and the
map defined off $L$ on the other side. The maps agree on the
neighbourhood where they may interact, so pasting gives a map
on $K$, a contradiction.

Mark one such clopen set of leaves by refining the colouring to
record membership in it. Minimize again inside $K$. The resulting
minimal counterexample still meets the marked set, since otherwise
it would have a map by the old minimality and that map would
respect the mark. Thus we can start with a minimal counterexample
having a marked set of leaves and a common first exit $p$ for it.

Keep one marked vertex $u$ and delete a nonempty clopen set of
leaves avoiding $S$ and $u$, with continuous first exit.
Retract the remaining subtree by minimality and iteration. The
finite image $H$ is a subtree containing $S$ and the image of
$u$, which is marked. Thus $p\in H$. The original subtree is
still a counterexample if we now require $H$ fixed. Any minimal
counterexample inside it for this stronger requirement must meet
the deleted set, since otherwise the retraction restricts to it.
These surviving deleted leaves all have first exit $p$ from $S$,
by the common exit property before deletion. Shrink their set
to a nonempty clopen part with continuous first exit from $H$
and mark it as before. Its first exit from $H$ is a strict
descendant of $p$. Iteration produces a ray, which is impossible.
This proves the claim.

Finally take $K=V$ with the original colouring, fixing the root.
Group the vertices by the fibres of the resulting retraction.
The unions of their components are closed by compactness and
have diameter less than $\delta$ since colour is preserved.
Take the fixed vertex of each fibre as its core component.
Preservation of adjacency gives the required contacts.
$\blacksquare$
