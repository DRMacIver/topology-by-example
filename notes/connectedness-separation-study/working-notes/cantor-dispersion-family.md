# Continuum many countable dispersion sets under a marked intersection hypothesis

**Status.** This is a paper proof. The [countable theorem](https://github.com/lucaswiman/topology-by-example/blob/32dd10e4379457ab1cd4431b6c0f67fa637cc841/notes/connectedness-separation-study/working-notes/countable-packing-equivalence.md)
is formalized and allows an arbitrary candidate as input. Here the input
must satisfy an additional intersection hypothesis. I do not know how
to obtain that hypothesis from the existence of a candidate.

Call a nontrivial Polish biconnected space without a dispersion point a
*candidate*. A dispersion set meets every nondegenerate connected subset.

**Claim.** Suppose a candidate $Y$ has a countable set $T$ such that
any two nondegenerate connected subsets have a common point in $T$.
Then there is a candidate $W$ with a closed subspace homeomorphic to
$$
2^{\mathbb N}\times\mathbb N
$$
in which every slice $\{z\}\times\mathbb N$ is a dispersion set for
$W$. In fact every nondegenerate connected subset of $W$ meets every
slice infinitely often. The new space still has a countable set with
the marked intersection property, disjoint from the displayed subspace.

The point of using a Cantor set is that we can enforce equality of two
colours across every gap without putting any interval into a fibre.

## Where the hypothesis enters

We need the intersection property for *arbitrary* connected subsets,
including ones with dispersion points. One common mark suffices. The
argument for a single puncture below is why we do not need two.

The [marked-pair reduction](two-core-marked-pairs.md) gives a useful
sufficient condition. Suppose a countable set meets every pairwise
intersection of Polish subcandidates. Pass to the subcandidate given
by that reduction. Any two nondegenerate connected subsets missing
one another on the marks now share a dispersion point. If only countably
many points outside the marks arise as dispersion points of such
subsets, add them all to the marks. This gives the hypothesis of the
claim. It leaves a difficulty when there are uncountably many such
points. There is also no general reduction here to a countable set
meeting all pairwise intersections of Polish subcandidates.

Use the [graph refinement](two-core-countable-graph.md) to make $T$
closed discrete. Connected subsets in the finer topology are connected
in the original one. The space and all its one-point deletions stay
connected because these were connected Polish subspaces.

## Data from the countable construction

Use the [word construction](https://github.com/lucaswiman/topology-by-example/blob/32dd10e4379457ab1cd4431b6c0f67fa637cc841/notes/connectedness-separation-study/working-notes/countable-packing-equivalence.md#changing-one-letter-at-a-time)
up to the choice of matches. Here are the facts needed, all obtained
before using any intersection property.

* $R$ is the space of infinite words naming a single point of $Y$.
  The common projection $q:R\to Y$ is an open continuous surjection.
  $L$ consists of pairs of words over the same point differing in at
  most one position. Write $a,b:L\to R$ for the two projections and
  $p=qa=qb$. Both label spaces are homeomorphic to Baire space
  $\mathbb N^{\mathbb N}$.
  Each fibre of $p$ and $q$ over $T$ is a singleton.
* There are countably many matches $(l_i,r_i)$ with
  $r_i=a(l_i)$ or $r_i=b(l_i)$. For each rule the left labels using
  it are dense in $L$. The points $p(l_i)$ are distinct and include $T$.
  The right labels are dense in $R$ since $a$ is continuous and onto.
* A continuous binary colouring $g$ of $R$ with $ga=gb$ is constant
  on each fibre of $q$. Indeed, changing any one letter preserves
  colour. Copy successively longer initial segments and take a limit.
  This proof works separately on each fibre.

We use the [strip lemma](https://github.com/lucaswiman/topology-by-example/blob/32dd10e4379457ab1cd4431b6c0f67fa637cc841/lean/TopologyByExample/Wip/Conj5BridgePair.lean)
twice. Given a countable dense set in a space homeomorphic to
$\mathbb N^{\mathbb N}$, it supplies a totally disconnected Polish space
with a continuous surjection to the labels. Each specified label
has a singleton fibre called a port. The ports form a closed discrete
set. Every continuous binary colouring factors continuously through
the label map.

The colouring conclusion persists over an open subset of the label
space. On the preimage of a clopen subset inside that open set extend
the colouring by zero elsewhere, then factor it. These local factors
agree wherever both are defined by surjectivity, and the clopen sets
cover the open set.

## A strip with a Cantor set over each moving match

On the right take an ordinary strip $B$ over $R$ with the $r_i$ as
specified labels. On the left choose a countable dense set of labels
disjoint from the $l_i$, possible since $L$ is a Baire space without
isolated points. Take a strip $\pi:S\to L$ for the union of both lists.
Denote the ports over the $l_i$ by $e_i$, their set by $E$, and the
auxiliary ports by $P$. Both sets are closed discrete.

Take a continuous $u:S\to[0,1]$ with zero set $E$ and one set $P$,
using $d(x,E)/(d(x,E)+d(x,P))$. Write $K$ for the ternary Cantor set.
Start with $E\times K$ in $S\times[0,1]$. For each complementary
interval $(s,t)$ of $K$, add the two graphs over all $x\in S$ at heights
$$
s+(t-s)u(x)/2,\qquad t-(t-s)u(x)/2.
$$
Call the resulting space $N$. The graphs meet over $P$ at the midpoint
and meet $E\times K$ over $E$ at the respective endpoints.

The complement of $N$ consists of $(S\setminus E)\times K$ and an open
set, the union over the gaps of the open regions missing both graphs.
It is $F_\sigma$, so $N$ is Polish. Its fibres over $S$ are Cantor sets
over $E$ and countable elsewhere.

For compatible metrics put $w(x)=d(a(\pi x),b(\pi x))$. Take the image
$M$ of $N$ under
$$
(x,h)\longmapsto (x,w(x)h)
$$
in $S\times\mathbb R$, with the subspace topology. This collapses the
entire vertical fibre wherever the two rules coincide. Over $w>0$,
scaling the ambient vertical interval gives a homeomorphism onto the
relatively closed region $0\le h\le w(x)$
in the open positive-width cylinder. Its inverse divides by $w(x)$.
The image of that part of $N$ is therefore $G_\delta$. Since every
$x$ has a point on each gap graph, the rest of $M$ is exactly the
closed set $\{w=0\}\times\{0\}$. Thus $M$ is again $G_\delta$ and Polish.
It is totally disconnected since $S$ and all the vertical fibres are.
Write $\lambda(x,h)=\pi x$.

Every continuous binary colouring on $M$ factors continuously through
$\lambda$. Pull it back to $N$. On either graph in a gap it factors
through $\pi$. These two factors agree on the dense set of auxiliary
labels by the midpoint identifications, so they agree everywhere. In
particular the colouring on $\{e_i\}\times K$ agrees at the endpoints
of each gap. It is constant there. Otherwise two points of opposite
colours at minimum distance exist by compactness, and no point of $K$
is strictly between them. They bound a gap, a contradiction. All the
graph factors therefore agree on the dense set of $l_i$ and so coincide.
This proves the factorization. As with an ordinary strip it persists
over open sets of labels.

## The joined space

Join $M$ to $B$ at the matches. Use $(e_i,0)$ on the left for the
first rule and $(e_i,w(e_i))$ for the second, with no ambiguity in a
tie. These points form a closed discrete set by projection to $E$.
The [closed discrete gluing lemma](https://github.com/lucaswiman/topology-by-example/blob/32dd10e4379457ab1cd4431b6c0f67fa637cc841/lean/TopologyByExample/Wip/Conj5BridgeGlue.lean)
gives a Polish space $W$ covered by the two closed embedded pieces.

A continuous binary colouring gives factors $f$ on $L$ and $g$ on $R$.
Agreement at matches and density for each rule give $f=ga=gb$. By
the word argument $g$ descends to $Y$, continuously because $q$ is open.
Thus $W$ is connected. The projection to $Y$ given by $p\lambda$ on
the left and $q$ of the right label on the right is continuous and
onto. Each point of $T$ has a unique lift. Indeed the two labels there
are unique, the width on the left is zero, and the two ports are joined.
Call the set of these lifts $T^*$.

Every nondegenerate connected subset in a union of two closed totally
disconnected pieces must visit two different points of their intersection.
With no such point it lies in one piece. With only one, retract each
side of the subset onto that point in turn by closed pasting, contradicting
total disconnectedness of the other piece. The matches project to distinct
points of $Y$, so the image of any nondegenerate connected subset is
nondegenerate. The intersection property on $T$ now gives the same
property on $T^*$ and hence biconnectedness.

If $W$ had a dispersion point, splitting its complement into two
nonempty clopens and adjoining the point to each gives two connected
sets meeting only there. Hence the point lies in $T^*$. But deleting
the lift of $y\in T$ merely restricts the two pieces to labels over
$Y\setminus\{y\}$. These label sets are open. Both matching rules
remain dense there, the colour factorizations still hold, and the
restricted word map is still open and onto. Repeating the connectedness
proof over the connected puncture of $Y$ gives a contradiction.

## Cutting at any interior Cantor level

For $z\in K\cap(0,1)$ delete
$$
D_z=\{(e_i,w(e_i)z):w(e_i)>0\}.
$$
No such point is a match. On the remaining part of $M$ use the map
to $R$ given by $a(\pi x)$ for $h\le w(x)z$ and $b(\pi x)$ for
$h\ge w(x)z$. At equality the width must be zero, since a positive
width at equality would put $(x,z)$ in $N$, forcing $x\in E$. The
formulas agree at zero width. Closed pasting gives continuity and the
map agrees with the right label at every join. A connected subset of
the complement therefore maps to a single point of $R$ and hence of
$Y$. It must be trivial. Thus $D_z$ disperses $W$.

In fact deleting any point $x$ outside $T^*$ from any nondegenerate
connected subset $C$ leaves it connected. Otherwise a separation of
$C\setminus\{x\}$ gives two nondegenerate connected subsets meeting
only at $x$, by adjoining $x$ to each side. Each enlarged side is a
continuous image of $C$ by collapsing the other side to $x$ and using
closed pasting. This contradicts the common mark property. Since a
nondegenerate connected Hausdorff space is infinite, the argument
iterates through a finite deletion outside $T^*$. In particular
$C\cap D_z$ must be infinite, or deleting it would contradict the
dispersion property.

Finally restrict $z$ to a closed Cantor copy inside $(0,1)$, for
example $K\cap[2/9,1/3]$. The union of these slices is closed in
$M$, hence in $W$, and homeomorphic to the product of that copy with
the discrete set of positive-width ports. The latter set is closed discrete
in $S$, and division by the width recovers the Cantor coordinate there.
There are countably infinitely many such ports by the preceding
paragraph. Each slice is closed discrete, so losing a compact subset
of the ambient space removes only finitely many of its points.

This note was written by Codex (OpenAI's AI model) working under the
direction of Lucas Wiman.
