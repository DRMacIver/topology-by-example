# A homogeneous arcwise connected curve which is not locally connected

## Target and provenance

TBE-OP-0694 asks the implication
`TopologyByExample.OpenProblems.ContinuaAndDimension.ArcwiseConnectedHomogeneousCurveLocallyConnected`.
Negate it by constructing a nontrivial compact metrizable Hausdorff
arcwise connected homogeneous space with covering dimension one and
with a point having no connected neighborhood inside some open set.

J. R. Prajs, *A homogeneous arcwise connected non-locally-connected
curve*, Amer. J. Math. **124** (2002), no. 4, 649–675,
[DOI 10.1353/ajm.2002.0023](https://doi.org/10.1353/ajm.2002.0023),
gave such an example. I checked the abstract via Crossref. The full
Project MUSE text was unavailable. The construction below combines
ideas from the following two papers.

* N. Brodskiy, J. Dydak, B. LaBuz and A. Mitra, *Group actions and
  covering maps in the uniform category*, arXiv:0802.4304v1, §5,
  especially Theorem 5.1. A compact abelian group of lifts over a
  Peano continuum gives a way to achieve global path connectedness
  while retaining a local obstruction in the fibre.
* A. Panagiotopoulos and S. Solecki, *A combinatorial model for the
  Menger curve*, arXiv:1803.02516v3, §§1–4. Use connected graph
  epimorphisms, the fibre-product amalgam and the quotient by
  coordinatewise adjacency. Compare Theorems 1.1, 3.1 and 3.2 and
  Corollary 4.1.

This variant works with all finite mod-two walk parities. We prove
the needed results directly, including the pointed lifting and the
path construction, without identifying the base up to homeomorphism
or invoking any comparison of homology theories.

## 1. Finite graphs and a generic sequence

Graphs are nonempty finite connected reflexive undirected graphs.
An epimorphism $p:H\to G$ preserves edges, is onto edges, and has
connected vertex fibres. This makes it onto vertices. The inverse image
of any connected subgraph is connected, since a walk lifts one edge
at a time with travel inside the vertex fibres to match endpoints.
Composites are epimorphisms. If $p$ and $g p$ are epimorphisms, so is
$g$. Given epimorphisms $f:G\to A$, $g:B\to A$, take the induced
subgraph of the product on pairs with $f(x)=g(y)$. Both projections
are epimorphisms by independent lifting of edges and by the vertex
fibre condition.

Construct a sequence of epimorphisms $p_n:G_{n+1}\to G_n$.
Start with the path on three vertices and choose an endpoint as the
root. Each new root projects to the old one. At stage $n$, consider
all epimorphisms $f:G_n\to A$, $g:B\to A$ with $A,B$ of size at
most $n$, up to relabeling. There are finitely many. Take successive
pullbacks to obtain a common refinement on which each $f$ lifts through
$g$ by an epimorphism. As a final refinement replace a graph $D$ by the
graph on its ordered edges $(v,w)$, making each set with fixed first
coordinate a clique and joining each ordered edge to its reverse.
Projection to the first coordinate is an epimorphism. Each closed star
maps to at most two adjacent vertices.

Denote the composite from stage $m$ to $n$ by $p_{mn}$. We have

1. each closed star at stage $n+1$ projects inside a single edge at
   stage $n$, and
2. given any $f:G_n\to A$, $g:B\to A$ as above with no bound on
   their finite sizes, some $m\ge n$ admits an epimorphism $h:G_m\to B$
   with $gh=f p_{mn}$. Indeed make the request at a sufficiently late
   stage after precomposition with the intervening projection.

## 2. Charged walks and the quotient

A test on $G$ assigns a bit to every undirected edge, zero to loops.
We can regard tests as symmetric functions on all vertex pairs vanishing
on the diagonal. The charge $[v,w]$ of a step is evaluation at $(v,w)$,
viewed as a vector of bits indexed by tests. A walk has charge the sum
modulo two of its step charges. Reversal does not change charge. Every
map of vertices induces a pushforward of charges by precomposition
of tests. This operation is additive and functorial, even on arbitrary
bit vectors. It sends step charge to step charge.

A state is a pair $(v,t)$ of a vertex and a charge. Call it valid if
some walk from the root to $v$ has charge $t$. Join $(v,t)$ to
$(w,t+[v,w])$ for every edge $vw$. This forms a finite covering graph,
and each graph projection pushes states forward. Every valid state at a
coarser stage lifts to a valid state at the next one by lifting a walk.
For a walk contained in the preimage of one edge under a projection,
its projected charge is the step charge of its projected endpoints.
This follows by cancellation on a two-element set. In particular the
closed star of every state maps into a single edge of states.

Let $R$ be the compact metrizable inverse limit of these finite discrete
valid states, and write $x_n=(v_n(x),t_n(x))$. Each valid state occurs
in $R$. The pointwise adjacency relation is a closed equivalence
relation. Indeed a two-edge path at stage $n+1$ projects into one edge
at stage $n$. Its quotient $X$ is compact Hausdorff, and each equivalence
class projects at each stage into at most two adjacent states.
The quotient map $q:R\to X$ is closed. The complements of the images
of complements of finite unions of cylinders give a countable base,
so $X$ is metrizable. It is nontrivial since the two nonadjacent
endpoints at stage zero both occur.

For covering dimension, given a finite open cover choose $n$ large
enough that each cylinder specifying a state at $n$ maps into some
cover member. Indeed compactness gives a finite subcover of such
cylinders with possibly different indices. Assign each state at $n$
to one suitable member. For each state $s$ at $n+1$, the set of
quotient points all of whose representatives have state at $n+1$
adjacent to $s$ is open and contains the image of the cylinder of $s$.
Intersect it with the member assigned to the projection of $s$ and
take unions by assigned member. This is an open shrinking. At any point
choose a representative. The states contributing at that point lie
in the star of its state, hence project to at most two states, giving
order at most two. A nontrivial connected Hausdorff space cannot
have dimension zero, as a disjoint open refinement of the complements
of two distinct singletons would disconnect it.

## 3. Paths by refining walks

A full walk visits every directed edge of the underlying graph, loops
included. There is a full walk of any attainable charge between fixed
endpoints, by inserting out-and-back walks to visit all edges. We need
the following refinement result for an epimorphism $p:H\to G$.

Suppose $W$ is full in $G$ and a walk $U$ in $H$ projects to the
endpoints and charge of $W$. We can replace each step $ab$ of $W$ by a
walk in the inverse image of $\{a,b\}$ to obtain a full walk upstairs
with exactly the endpoints and charge of $U$. Require the replacement
walk for each step to cover every edge in this inverse image.
Initially pick arbitrary lifts of intermediate vertices and join them
inside the indicated inverse images, covering all the required edges.
This gives a walk $V$ with the correct projected charge. We can adjust
its charge by any finite sum of charges of loops each supported in
the preimage of one edge. Indeed that edge occurs in $W$, and in its
replacement we can insert a path to the loop, the loop and the reverse
path. This does not spoil coverage.

For clarity about why these corrections suffice, choose a section $s$
of $p$, and for each vertex $u$ of $H$ a walk inside its fibre to
$s(pu)$ of charge $d_u$. For each unordered edge $ab$ choose a walk
from $s(a)$ to $s(b)$ over that edge with charge $L(a,b)=L(b,a)$,
taking $L(a,a)=0$. For a step $uv$ of $H$ the charge
$$
 [u,v]+d_u+d_v+L(pu,pv)
$$
is that of a loop over one edge. Sum these local corrections over
both $U$ and $V$. The endpoint terms cancel, and so do the $L$ terms
because for each test upstairs their evaluations form a test downstairs
and the projected walk charges agree. We are left with exactly the sum
of the charges of $U$ and $V$. This proves the refinement result.

Now take $x,y\in R$. At each level there are walks between $v_n(x)$
and $v_n(y)$ of charge $t_n(x)+t_n(y)$ by reversing one witnessing
walk and following the other. Start with a full one at stage zero and
use the refinement result recursively to achieve those very charges.
Lift every walk to states starting at $x_n$, so it ends at $y_n$.

Think of a walk as a binary concatenation of steps. Assign it the
closed unit interval, bisect at each concatenation, and assign both
end states of a step throughout its closed subinterval. This gives a
closed relation between times and states, with a nonempty set at every
time. At a subdivision point the neighboring steps share an endpoint,
so all assigned states at any one time are in a single closed star.
In a refinement retain each previous step interval and subdivide it
for the replacement walk. Its states all project to one of the previous
two end states since the projected walk stays on one edge. Thus the
closed requirements on $(t,z)\in[0,1]\times R$ for $z_n$ to be an
assigned state at $t$ decrease with $n$ and have a common solution for
each time by compactness. Any two solutions at one time are equivalent,
by projecting the closed stars. Their images form the graph of a
continuous map $[0,1]\to X$ by compactness and Hausdorffness, with
the required endpoints $q(x),q(y)$. This proves path connectedness,
and loop erasure gives arcs.

## 4. Homogeneity by pointed refinements

Fix $x\in R$. Write $C_n$ for the set of underlying stage-$n$ vertices
of representatives of $q(x)$. It is a clique of size at most two.
A centred chart is an epimorphism $f:G_n\to A$ constant on $C_n$.
Its test on a representative $z$ is the state in $A$ with vertex
$f(v_n(z))$ and charge $f_*(t_n(z)+t_n(x))$. Its range is all states
valid from the centre $f(v_n(x))$, by lifting walks with prescribed
starting vertex and extending valid states to $R$. It preserves
adjacency. If $f$ factors through a finer chart via an epimorphism,
so do its tests.

**Pointed lifting.** Given an epimorphism $g:B\to A$ and a vertex $b$
over the centre, we can refine a centred chart $f$ to a centred chart
into $B$ with centre $b$. First pass to a stage $m\ge n$ such that
$f p_{mn}$ is constant with central value throughout the closed stars
of all members of $C_m$. To see this, if no such stage exists, consider
pairs of representatives $u,v$ with $u$ equivalent to $x$, whose
underlying vertices are adjacent at the given stage, and with
$f(v_n(v))$ off centre. Choose the charge at $v$ there by adjoining
the specified step to the state of $u$ and extend to a representative,
so that the states are adjacent too. These nonempty compact conditions
decrease with the stage. A common pair would imply $v$ equivalent to
$x$, contrary to the centring condition.

Now make a triple copy of $G_m$, joining two vertices just when their
projections are adjacent. Use the generic extension property to realize
it as an intermediate quotient $D$ of a later stage over $G_m$.
The images of the distinguished class form a set $C$ of at most two
vertices in $D$, hence miss one entire layer. In the fibre product of
$D$ and $B$ over $A$, above $C$ allow only the second coordinate $b$.
Projection onto $D$ is still an epimorphism. Its fibres are connected,
and for an edge touching $C$ we may use $b$ at both ends by the closed
star condition. Projection onto $B$ is also an epimorphism. The unused
layer already gives the full pullback over $G_m$, and every vertex
joins its copy there with the same second coordinate. Realize this
intermediate graph over $D$ by another generic extension. The resulting
chart to $B$ sends the whole marked class to $b$.

**Separating charts.** A given centred chart can be refined so that
adjacency of two tests in the new chart implies adjacency of their
states at any prescribed stage $n$. Increase $n$ if necessary to be
at least the stage of the given chart. At $m=n+1$ collapse $C_m$ to
one vertex, leaving all other vertices single and retaining images of
all edges. Write $a:G_m\to D$ for this epimorphism and $s$ for the
section choosing $v_m(x)$ at the collapsed vertex. The old chart
factors through $a$ since it is constant on $C_m$. Write $p=p_n$,
$d=p s a$. For vertices $u,v$ with adjacent images in $D$,
$u,v,s a u,s a v$ lie in a single closed star of $G_m$. Indeed if a
collapsed vertex occurs, an edge witnessing adjacency gives a centre
in the clique, and otherwise nothing has changed. Thus
$p u,p v,d u,d v$ all lie on a single edge.

Along any walk starting at $v_m(x)$ and ending at $u$, pushing its charge
forward by $p$ or by $d$ gives results differing exactly by $[p u,d u]$.
This follows by adding the two-point identity on each step, since the
initial vertices agree and the intermediate corrections cancel.
If two tests in the collapsed chart are adjacent, push them forward
by $p s$ and apply this correction to both endpoints. The same
two-point identity gives adjacency of the original stage-$n$ states,
after undoing the common translation by $t_n(x)$.

To match $x$ to $y$, take a pair of centred charts, one at each point,
to the same graph with the same centre. Start with the one-vertex graph.
Refine the first chart to separate at stage zero and use pointed lifting
to refine the second to the same graph with the same centre. Reverse
roles, then continue through all stages. The relations on $R\times R$
of equality of tests are closed and decrease, and each projects onto
both factors by the range property. Their intersection still projects
onto both factors and contains $(x,y)$. For any two pairs in it, the
first coordinates are equivalent if and only if the second coordinates
are equivalent, by preservation and separation of adjacency. Its
image in $X\times X$ is therefore the compact graph of a homeomorphism
taking $q(x)$ to $q(y)$.

## 5. Failure of local connectedness

Let $x$ be the sequence of roots with zero charges. The complement of
the image of the stage-zero cylinder over the opposite endpoint $w$
is an open neighborhood of $q(x)$, since the endpoints are nonadjacent.
In this sentence the cylinder only specifies the underlying vertex.

For any $n$ pick a vertex $w_n$ over $w$. Insert the triple copy of
$G_n$ as an intermediate quotient of some later $G_m$. Use the test
that counts the unordered edge between two specified copies of $w_n$,
pulled back to $G_m$. Evaluation of the stage-$m$ charge at this test
is a bit constant on equivalent representatives throughout the chosen
open neighborhood. Indeed a change across an adjacent step requires
both projections to be over $w$. Thus this bit descends continuously
there by the quotient property on open subsets.

The triangle of three copies of $w_n$ has charge one on the test and
projects to a constant walk at stage $n$. Lift the triangle to a closed
walk upstairs, joining the ends inside a vertex fibre, and conjugate
by a walk from the root. It still has test value one and zero projected
charge. Extending its end state to $R$ gives a point agreeing with $x$
through stage $n$ and with opposite bit. Every neighborhood of $q(x)$
contains such a point for large enough $n$ by the cylinder basis at
$x$. No connected neighborhood inside our chosen open set is possible.
This completes the counterexample.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
