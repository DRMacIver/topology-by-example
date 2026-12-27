# Approximating a contractible curve by finite trees

The target is TBE-OP-2030. We aim to approximate the identity by
maps which simultaneously miss **all** endpoints.

A nondegenerate compact contractible metric space of dimension at
most one is a dendroid. In fact an obstruction to splitting the
intersection of two subcontinua comes from a circle map without a
lift. The dimension bound would extend the map to the whole space,
where the contraction would give a lift. We use the existing proof
of this intersection property and the theory of hulls in dendroids.

## Reduction to Knaster's problem

The direct proof uses the checked solution of TBE-OP-0058 by Deklan
Webster. It applies to **every** dendroid. Choose a retraction onto
a finite tree with fibres of diameter less than $\varepsilon/2$.
Its displacement is below that bound since $x$ and $r(x)$ have the
same image. By reducing the bound below the distance between two
fixed distinct points we ensure the tree is nondegenerate.

On a finite tree, fix an endpoint $e$ and root $b\ne e$. All arcs
from $b$ to other endpoints form a compact set missing $e$.
Together with $[e,b]$ they cover the tree by the maximal-chain
argument for dendroids. Parametrize $[e,b]$ starting at $e$ and
choose a positive $a<1$ so that $[0,a]$ lies in a prescribed
neighbourhood of $e$ disjoint from the other arcs. Replace $t$ by
$\max(t,a)$ on that arc and do nothing elsewhere. The map is a
retraction, and any moved point goes to a non-endpoint in the same
neighbourhood. Perform these cuts in pairwise disjoint neighbourhoods
of the finitely many endpoints, each of diameter less than
$\varepsilon/2$. They compose to a retraction missing every
endpoint of the tree. A non-endpoint of the tree lies strictly
between two other points on an arc in the original dendroid.
Consequently the composite retraction avoids every endpoint there.

## A cover method

Another approach works directly with locally constant choices on
a cover. The graph construction here is an alternative special-case
argument. The full Knaster proof already includes the harder
unbounded-depth case.

Fix $\varepsilon>0$. By covering dimension followed by normal
shrinking, choose a finite closed cover $D_i$ with covering interiors,
multiplicity at most two and mesh less than $\varepsilon/4$.
Regard the components of the different $D_i$ as vertices, with
colour $i$, adjacent when they meet. Take the disjoint union of the
component quotient spaces for the vertex topology. It is compact,
Hausdorff and zero-dimensional. Adjacency is closed. The contraction
and a Lebesgue number give a uniform bound on the length of a walk
from a root to each vertex. Hereditary unicoherence rules out cycles
of distinct vertices. Indeed one vertex meeting both ends of a
simple path avoiding it would meet the union in a disconnected set,
since the intersections with distinct other vertices are disjoint
closed sets by the order bound.

There is a locally constant, colour-preserving endomorphism of this
reflexive graph. To see why, say $t$ may represent $v$ to depth zero
if their colours agree. At depth $d+1$ also require that every
neighbour of $v$ have a representative to depth $d$ next to $t$.
For fixed $t$ these conditions are open by compact projection, and
every vertex represents itself. Start at the root with depth the
diameter bound. Extend one layer at a time, preserving the previous
choices and requiring one less depth. Each new vertex has a unique
predecessor and no other neighbour in the enlarged layer except
itself. Thus admissible representatives exist. For each candidate
the requirements are open by compact projection of forbidden pairs
with the previous closed layer. Disjoint clopen refinement gives
locally constant choices. The resulting graph map has finite image.

For each chosen component pick a point. Move it to an interior point
of an arc starting there, so close that the subarc lies in the ball
of radius $\varepsilon/4$ about the chosen point. The new point is
not an endpoint. Between the new points for adjacent vertices use
their unique arc, or a constant path for equal points. The arc stays
in the union of the two components with the two short subarcs
adjoined, by hereditary unicoherence. No point of this arc is an
endpoint of the dendroid.

For the formal proof use the interpolation theorem for open covers
of multiplicity two. Split each colour into its locally constant
pieces, take interiors and use the corresponding components as
target sets. Enlarge each target $A$ by adjoining the short subarcs
from every $x\in A$ to a nearby non-endpoint $t(x)$, then remove every
endpoint. This leaves a path-connected set by the hull argument.
A point of intersection $x$ of two components gives a common point
$t(x)$ of the enlarged, trimmed sets. One may also restrict all
targets to the subtree spanned by finitely many such witnesses, one
for every nonempty pairwise overlap. Thus each point and its image
are within $\varepsilon/4$ of a common cover member of diameter less
than $\varepsilon/4$.

This brief was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
