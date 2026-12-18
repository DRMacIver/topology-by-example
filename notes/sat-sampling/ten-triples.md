# Ten triples from the strict sample

These are informal arguments. None of the ten answers has been added to the
formal results or the sampling ledger.

I fixed the ten choices before investigating their answers. I used the
[20-row experiment](pair-replay.md) at `1c7999f04`, with the pair filter
and the additional recipe list. I screened out combinations contradicted
by the informal ledger's prohibitions or directly witnessed by a ledger
profile. Among the remaining triples with rounded gap ratio at most 0.05,
I picked five with high minimum pair support, three with zero recorded
gaps, and two tied for the highest row count. I chose different topics
within those groups, skipping near duplicates. This small selection does
not estimate the success rates of the heuristics.

Support is the least number of named unconditional profiles witnessing
any of the three pairs. The rows column counts occurrences in the twenty draws.
A tilde negates a property. The question is whether all three signs can
hold together.

| # | Signed properties | Support | Gap ratio | Rows | Answer |
|---|---|---:|---:|---:|---|
| 1 | countable-spread ~perfectly-normal regular | 202 | .043 | 1 | Independent |
| 2 | ~cech-complete locally-compact semi-hausdorff | 184 | .044 | 3 | Yes |
| 3 | ~embedded-arc-connected path-connected semi-hausdorff | 168 | .005 | 1 | Yes |
| 4 | fully-t4 strongly-zero-dimensional ~ultraparacompact | 153 | .017 | 1 | No |
| 5 | gdelta-diagonal strongly-zero-dimensional ~totally-path-disconnected | 119 | .045 | 1 | Yes |
| 6 | normal ~shrinking submetacompact | 79 | 0 | 2 | No |
| 7 | compact-open-basis semi-hausdorff ~totally-path-disconnected | 66 | 0 | 1 | Yes |
| 8 | ~countable-network k-lindelof ~k-menger | 53 | 0 | 1 | Yes |
| 9 | cardinality-2-to-c completely-normal ~dim-at-most-one | 5 | .043 | 5 | Yes |
| 10 | ~aspherical lc ~sigma-locally-finite-k-network | 1 | .028 | 5 | Yes |

## 1. Countable spread

Under diamond take [Fedorchuk's compactum](../../content/spaces/fedorchuk-compactum/index.md).
It is infinite, compact Hausdorff and hereditarily separable, hence regular
of countable spread. It has no nontrivial convergent sequence. If it were
perfectly normal each point would be a countable intersection of open
sets. By regularity one can choose decreasing closed neighbourhoods
intersecting in that point. By compactness they form a local base. At a
nonisolated point this would give a nontrivial convergent sequence.

Conversely, work in a model without S-spaces, whose relative consistency
is due to Todorčević (see [Dikranjan and Shakhmatov, §2](https://www.math.sci.ehime-u.ac.jp/~dima/papers/cc/Shakhmat.pdf#page=7)).
Take one representative of each class of topologically indistinguishable
points. The resulting subspace is regular Hausdorff and has countable
spread. Open and closed sets in the original space are exactly the
inverse images of the corresponding sets under the representative map,
so perfect normality lifts.

If a subspace of the representative space has an open cover without a
countable subcover, recursively pick a point outside all previously
chosen cover members and then a member containing it, for $\omega_1$
steps. Each point has a neighbourhood missing every later point. This
sequence as a subspace is non-Lindelöf, since each chosen member meets
it in only countably many points. It is hereditarily separable. Indeed,
from a nonseparable subset one could recursively pick an increasing
subsequence of length $\omega_1$ avoiding at each step the closure in
that subset of the countable initial segment of indices through the
previous choices. Intersecting neighbourhoods missing earlier and later
choices would give an uncountable discrete subspace. Thus we would
have an S-space, a contradiction.

Hence the representative space is hereditarily Lindelöf. It is normal
by regularity and Lindelöfness. Every open set is a countable union of
closed sets, by covering it with open sets whose closures lie inside it
and taking a countable subcover. This proves perfect normality.

## 2 and 3. A common arm and two private arms

Take three disjoint copies of $(0,1]$, called $C,A,B$, and two points
$a,b$. Keep the arms open with their usual topologies. Basic neighbourhoods
at $a$ consist of $a$ and the portions $(0,\epsilon)$ of $C,A$. At $b$
use $C,B$ instead. Each endpoint has compact neighbourhoods as small as
desired, by taking the two corresponding closed initial segments joined
at that endpoint. The other points have ordinary compact interval
neighbourhoods. The endpoints cannot be Hausdorff separated, so the space
fails the Tychonoff requirement for Čech completeness.

For $0<\epsilon<1$ these basic endpoint neighbourhoods are regular open.
The other endpoint belongs to their closure but misses its interior
because of its private arm. All other distinct pairs can be Hausdorff
separated, which suffices by taking the interior of the closure of one
of two disjoint open neighbourhoods. Thus the space is semi-Hausdorff.

Each private arm connects to its own endpoint, and both endpoints can be
joined to the same point on $C$, so the space is path connected. A
connected subspace containing both endpoints must accumulate at $a$ from
$C$. Otherwise its intersection with $A\cup\{a\}$ would be both open
and closed in it. But then every two relative neighbourhoods of $a,b$
intersect on $C$. No such subspace is Hausdorff, ruling out an embedded arc.

## 4. Refining by a partition

Fully T₄ implies [normality](../../content/theorems/fully-t4-implies-normal.md)
and [paracompactness](../../content/theorems/fully-t4-implies-paracompact.md)
without a separation assumption. In a normal space disjoint closed sets
are contained in disjoint zero sets by Urysohn's lemma. Strong zero
dimensionality therefore gives a clopen separator.

Here and in 6 we use the following shrinking argument. For a point-finite
open cover of a normal space, well-order the members. At each step the
points covered by no other current member form a closed subset of the
member being processed. Replace that member by an open neighbourhood of
this closed set with closure inside the member. Coverage persists at
limits because each point had only finitely many possible covering
indices to begin with.

Apply this to a locally finite open refinement of the given cover.
Between each shrunken closure and its original refinement member insert
a clopen set by the separation just proved. These clopens still form a
locally finite cover. Subtract all earlier clopens from each one. Every
such earlier union is closed by local finiteness, so the nonempty
differences form a disjoint open refinement. For the Hausdorff case see
[Van Name, Theorem 10](https://arxiv.org/pdf/1306.6086#page=5).

## 5. A path with no real-valued function distinguishing its endpoints

Let $G$ be the union of all horizontal and vertical lines at rational
coordinates in the plane. It is dense and path connected. Choose a
countable dense set of ordered pairs $(a_i,b_i)$ in the product of two
planes, with all the plane points distinct and outside $G$.
This is possible by taking one pair from each basic rectangle in turn.

Keep $G$ open with its usual topology and add points $p_i$. A basic
neighbourhood of $p_i$ consists of that point and the trace on $G$ of
the union of equal-radius balls around $a_i,b_i$. These prescriptions
give a base since the traces are open. If a continuous real function
took distinct values at two grid points, there would be plane
neighbourhoods of the two points whose grid traces have images in two
intervals with disjoint closures. Choose a pair $(a_i,b_i)$ in the
product of those neighbourhoods. Then $p_i$ lies in the closure of
both traces, an impossibility. Since $G$ is dense, all continuous real
functions on the space are constant. The only zero sets are therefore
the whole space and the empty set, so disjoint zero sets have a clopen
separator. The grid still contains nonconstant paths.

Enumerate the lines of $G$. At stage $n\ge1$ cover the grid by relatively
open sets of diameter less than $1/n$ and include one basic neighbourhood
per $p_i$ with both balls avoiding the first $n$ lines. This is possible
since their centres are off the grid and a finite union of lines is
closed. Distinct added points never share a cover member. A fixed grid
point eventually shares none with any added point, and two distinct
grid points eventually share none with one another. Thus the unions of
the squares of the members of these covers are open sets intersecting
in the diagonal.

## 6. Normal submetacompact spaces are shrinking

This implication is also [π-Base T545](https://topology.pi-base.org/theorems/T000545).
Here is an argument keeping track of the original cover indices.

For a sequence of refining open covers $\mathcal V_n$ as in
submetacompactness, let $F_{n,k}$ consist of points belonging to at most
$k$ members of $\mathcal V_n$. These sets are closed since $k+1$
distinct memberships persist on an open neighbourhood. They cover the
space as $n,k$ vary.

First, every increasing open cover $(O_j)$ has increasing closed sets
$P_j\subseteq O_j$ covering the space. Indeed, apply the preceding
construction to this cover, labelling each refinement member by an
index of a containing $O_j$. Intersect $F_{n,k}$ with the complement
of the union of members of $\mathcal V_n$ labelled above $m$. The resulting
closed set lies in $O_m$ and these sets cover as $n,k,m$ vary, since a
finite nonempty set of labels is bounded. Take $P_j$ to be the union
over $n,k,m\le j$.

Now start with the arbitrary cover $(U_i)$ to be shrunk. Enumerate its
closed layers $F_{n,k}$ as $F_j$. On each layer the corresponding
refinement is point-finite. Group it by chosen containing $U_i$ and
restrict to the layer. This is still point-finite, and the layer is
normal. The argument in 4 gives closed subsets of $F_j\cap U_i$ covering
$F_j$, one per index. They are closed in the whole space, so normality
gives open sets $W_{ji}$ covering $F_j$ with
$\overline{W_{ji}}\subseteq U_i$.

Use the preceding increasing-cover argument on
$O_j=\bigcup_{h\le j,i}W_{hi}$. By normality choose open $D_j$ with
$P_j\subseteq D_j\subseteq\overline{D_j}\subseteq O_j$.
The open sets $L_j=O_j\setminus\bigcup_{h<j}\overline{D_h}$ cover
by considering the first $O_j$ containing a given point. They are locally
finite since every point lies in some $D_h$ missing all later $L_j$.
Consequently
$$
W_i=\bigcup_j\left(L_j\cap\bigcup_{h\le j}W_{hi}\right)
$$
cover and have closures inside $U_i$, by local finiteness in $j$ and
finiteness in $h$.

## 7. Compact open neighbourhoods along a path

Over each $t\in\mathbb R$ place three points $t^0,t^-,t^+$, each with
its own private sequence of isolated points. A fibre comprises all three
points and all three sequences. A basic neighbourhood of a main point
contains that point, a tail of its own sequence, and all fibres over a
small punctured interval about $t$. Use both sides for $t^0$, only the
left side for $t^-$, and only the right side for $t^+$. These sets and
the isolated singletons form a base. In particular, at any interior
coordinate one can take a smaller interval inside the given interval.

The central copy $t\mapsto t^0$ is continuous. Distinct coordinates are
Hausdorff separable, as are pairs involving an isolated point. To
separate two main points over the same coordinate, regularize a basic
neighbourhood of the first by taking the interior of its closure.
Every neighbourhood of the second meets its own private sequence outside
that closure, so the second point is omitted. This gives semi-Hausdorffness.

For $a<b$ take all fibres strictly between them, together with $a^+$
and $b^-$ and a tail of each of their sequences. This set is open. In
any open cover choose a member at each interior central point and at
the two specified endpoints. Their basic neighbourhoods give relative
intervals covering $[a,b]$. A finite subcover of the interval covers
all fibres except possibly at its finitely many chosen centres. Each
interior fibre is a finite union of convergent sequences with their
limits, and each endpoint portion is compact as well. Hence finitely
many more members suffice. These compact open sets give a base at
central points by choosing both endpoints inside the prescribed interval,
and at a one-sided point by using it as the corresponding endpoint and
choosing the tail sufficiently far out. Isolated singletons finish the base.

## 8. A compact summand and Baire space

Take the disjoint sum of the one-point compactification $K$ of an
uncountable discrete space and Baire space $B=\mathbb N^{\mathbb N}$.
The uncountably many isolated points preclude a countable network.

Given a $k$-cover, for each finite union $V$ of basic cylinders of $B$
choose one member containing $K\cup V$ whenever possible. This is
countable. For compact $H$ a member of the original cover contains
$K\cup H$ and finitely many cylinders inside that member cover
$H\cap B$. Thus the choices form a $k$-cover.

At stage $n$ take the $k$-cover by $K\cup\{f:f(n)\le m\}$ for natural
$m$. Compact coordinate projections are finite. Against finite choices
take $f(n)$ above all bounds chosen at stage $n$, missing even the
singleton $\{f\}$.

## 9. Padding a triangle

Take the disjoint sum of a closed triangle and a discrete space of
cardinality $2^{\mathfrak c}$. This metrizable space is completely normal
and has the required size. Cover the triangle by the three sets where
the respective barycentric coordinate is positive and add the discrete
summand as a fourth set. An open shrinking of order at most two would
give a partition of unity on the triangle subordinate to the three
shrunk sets (normalize distances to their complements). The resulting
barycentric map lands in the boundary and carries each face into itself.
Its boundary restriction is homotopic to the identity by straight-line
interpolation within each edge, but extends into the circle over a disk,
contradicting degree one.

## 10. A sphere and an uncountable cube

Take $S^2\times[0,1]^{\omega_1}$. Contractible open disks and convex
basic boxes give a contractible neighbourhood base. The sphere is a
retract, so its [nonzero second homotopy group](https://1lab.dev/Homotopy.Space.Sphere.Properties.html)
injects into that of the product.

On a compact space each locally finite family of nonempty sets is finite,
by taking a finite subcover of neighbourhoods meeting finitely many
members. A σ-locally finite $k$-network here would thus give a countable
network by testing singletons. In a Hausdorff space with a countable
network each point is a $G_\delta$, by intersecting the complements of
the closures of network members whose closures miss the point. These
closures cover every other point by Hausdorff separation. But countably
many basic neighbourhoods together restrict only countably many cube
coordinates, so no point is a $G_\delta$.

---

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
