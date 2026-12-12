# Making a countable set closed discrete by a graph

This is an informal topology refinement argument. The use of an
isolated point of a colour interface is related to the
[oscillatory graph argument](archive/n-punctiform-graph.md#3-a-graph-connectedness-lemma).
It has not been formalized in Lean.

Let $Y$ be a nontrivial Polish space connected after every finite
deletion, including the empty deletion. Let $T$ be countable and
$A=\overline T$. Assume each $t\in T$ has arbitrarily small open
neighbourhoods in $Y$ with boundary missing $A$. Then there is a
**finer Polish topology on the same points**, connected after every
finite deletion, in which $T$ is closed discrete.

**Consequently the two-core existence question is equivalent to
its closed discrete version.** Apply this to the union of the two
closed countable cores. The union is closed and countable, so
around each point take balls with radii missing the countable
set of distances to it. In this case the construction preserves
**exactly the same connected subsets**, including non-Polish ones.
Thus every dispersion set and the effect on connectedness of
every deletion are unchanged. The topology of the complement of
the union is unchanged as well. There is no claim that arbitrary
closed subsets in the finer topology were closed originally.

It suffices for $A$ to be zero-dimensional. Indeed for $t\in U$
with $U$ open take a relative clopen $B$ in $A$ containing $t$
and contained in $U$. Separate the disjoint closed sets $B$ and
$(A\setminus B)\cup(Y\setminus U)$ with a continuous function
and cut at an intermediate value. More generally the local
condition means precisely that $A$ has a clopen neighbourhood
base at each marked point.

Thus if $Y$ is biconnected it stays biconnected and has no dispersion
point in the new topology. Every old dispersion set remains one,
since the identity to the old space is continuous. In particular
two disjoint countable dispersion sets whose union satisfies the
local condition would yield the required two closed cores. In the closed
countable case a set meeting the intersections of all Polish
subcandidates still does so. Indeed any new subcandidate is
connected without a dispersion point in the original topology.
Close it there after removing the marked points it missed. This
gives an original subcandidate with exactly its trace, as in the
[marked-pair proof](two-core-marked-pairs.md).

## Placing the boundaries

For empty $T$ keep the old topology. Otherwise fix a compatible metric. Schedule each $t\in T$ infinitely often,
writing $t_j$ for the point at step $j$. Choose an open $U_j$
containing $t_j$ and a closed neighbourhood $B_j$ of
$\partial U_j$ such that
$$
\overline{U_j}\cup B_j\subset B(t_j,2^{-j}),
\qquad B_j\cap A=\varnothing,
\qquad B_j\cap B_i=\varnothing\quad(i<j).
$$
Indeed first shrink the ball to avoid all earlier closed
neighbourhoods, then use the local condition inside a smaller
ball and normality for the closed boundary. The $B_j$ are locally
finite off $A$ by their radii. Choose a continuous function
$b_j:Y\to[0,1]$ equal to one on the boundary and zero off the
interior of $B_j$.

In the Hilbert space $\ell^2(T)$ let $e_t$ be the standard unit
vectors. Use the graph of
$$
g(y)=
\begin{cases}
e_y & y\in T,\\
\sum_j b_j(y)e_{t_j} & y\notin T.
\end{cases}
$$
At most one summand is nonzero. The graph is Polish. Over $Y\setminus A$
it is a continuous graph, over $A\setminus T$ it has constant
height zero, and over $T$ it is closed discrete by uniform separation
of the unit vectors. These three parts are $G_\delta$ in the
product, as is their finite union. Give $Y$ the graph topology.

## Checking connectedness

Delete any finite set and write $M$ for the remaining points with
their original topology. Pull a continuous binary colouring of the
remaining graph back to a function $c$ on $M$. It is continuous
off $A$. We show continuity also at every $a\in M\cap(A\setminus T)$.

Near $a$, every point of $M$ at height zero has the colour of $a$
by graph continuity.

First consider only approaching points **off $A$**. A sequence
of opposite colours must eventually lie in interiors of $B_j$
with indices tending to infinity since
each $B_j$ is closed and misses $a$. A late such $B_j$ lies
entirely in the neighbourhood controlling height zero, by its
diameter. The opposite colour inside $M\cap B_j$ is closed in
$M$ by continuity off $A$, and open in $M$ because it misses
the boundary of $B_j$. It misses $a$ and is nonempty, contrary
to connectedness of $M$. This proves continuity relative to
$M\setminus T$ at $a$.

Every surviving $t$ is approached by points off $A$ with colour
$c(t)$. Indeed at late steps with $t_j=t$, the boundary of
$U_j$ in $M$ is nonempty by connectedness of $M$ and shrinking
radii, and lies on the original boundary at height $e_t$.
These points converge to the graph point over $t$. Consequently
a sequence of opposite marked points approaching $a$ could be
replaced by one off $A$, already excluded. This proves the
asserted continuity on $M$ at $a$.

If both colours occur, the intersection of their closures in $M$
is nonempty by connectedness and is contained in $T$. Being closed
countable in a Polish space, it has an isolated point $t$. In a
neighbourhood of $t$ punctured at $t$ the colouring is continuous.
Choose a late $j$ with $t_j=t$ and $\overline{U_j}$ inside this
neighbourhood. By graph continuity the whole surviving boundary
has colour $c(t)$. The opposite colour occurs arbitrarily close
to $t$. Choose a later $k$ for the same point with
$\overline{U_k}\subset U_j$, missing a chosen opposite point
of $M\cap U_j$, and again with monochromatic surviving boundary.
The opposite colour in
$$
M\cap(U_j\setminus\overline{U_k})
$$
is now a nonempty proper clopen in $M$. Indeed the closure of
the annulus misses $t$ and its boundary within $M$ has the
other colour. This contradiction finishes the proof.

## Checking the stronger assertion separately

Let $T$ be closed countable. Take any originally connected $M$
with at least two points. Pull back a binary colouring as above.
It is continuous on the open part $M\setminus T$ since the graph
map is continuous there. No approximation or Baire argument
inside $M$ is needed. A mixed interface, if nonempty, is a subset
of $T$ and has an isolated point. Indeed every nonempty subset of
the countable Polish space $T$ has one, by applying Baire to its
closure in $T$ and using density. Near that point the identical
annulus argument works relative to $M$. Boundaries of the
intersections with $M$ are contained in the original boundaries,
and the two neighbourhoods can be chosen after selecting the
isolated point, however sparse $M$ is. This proves connectedness
in the graph. The continuous projection gives the converse.

## Allowing boundaries to meet the closure

Here is another sufficient condition. Assume $A$ is nowhere dense
and for each $t\in T$ there are arbitrarily small open neighbourhoods
$U$ with

* $\partial U$ missing $T$, and
* $\partial U\setminus A$ zero-dimensional.

We give a separate proof of the changes needed. The conclusion
about the graph is the same. The second condition follows, for
example, from zero-dimensional boundaries. We still require the
first condition on the chosen neighbourhoods.

Again schedule the shrinking neighbourhoods of the marked points.
Intersperse requests for an extra point of height $e_t$ inside
each basic open meeting $A$, for **every** $t\in T$, with infinitely
many repetitions. At each step choose all new closed supports
disjoint from the closures of the earlier families of supports.
For a neighbourhood step also choose $\overline U$ disjoint from
those earlier closures. The following details verify feasibility.

At step $j$ for a neighbourhood of $t$ choose $U$ with closure
in the ball of radius $2^{-j}$ about $t$ and avoiding the finitely
many earlier families as just specified. Write $F=\partial U$.
Partition $F\setminus A$ into countably many relatively clopen
pieces $P$ of diameter less than $d(P,A)/4$, each at positive
distance from $A$. Use a countable clopen refinement by sufficiently
small sets and take successive differences. Each piece is closed
in $Y$ and the family is discrete in $Y\setminus A$ since there
it partitions a closed set into relative opens.

Thicken these pieces to disjoint closed neighbourhoods $B_P$
missing $A$, still discrete in $Y\setminus A$, inside the same
ball and missing earlier closed families. Require
$$
d(x,P)\le d(P,A)/8 \quad(x\in B_P).
$$
For detail, first use the closed condition
$3d(x,P)\le d(x,(F\setminus P)\cup A)$ and the displayed bound.
They give neighbourhoods of $P$ since the competing set is closed
and disjoint. These neighbourhoods are disjoint. If points from
distinct neighbourhoods converge outside $A$, their distances to
the corresponding pieces must tend to zero by the factor three
and comparison with other terms of the convergent sequence.
Explicitly, for two terms $x_i,x_k$ and distances $a_i,a_k$
to their pieces, $3a_i\le d(x_i,x_k)+a_k$ and conversely.
This forces convergence to a point of $F\setminus A$, impossible
by discreteness there. Shrink further by normality to stay in the
required open region and impose $d(x,P)\le 2^{-i}$ at piece
number $i$ in the partition. Consequently the only extra points
in the closure of this family lie in $F\cap A$, hence miss $T$.
Put a continuous bump on each support equal to one on its piece,
giving height $e_t$ there.

At an extra point request in an open set meeting $A$, the open
set meets $T$ by density in $A$. All earlier closed families
miss $T$, so there is room left in that open set off $A$ by
nowhere denseness. Put a single closed ball there of diameter
at most $2^{-j}$ missing all earlier closures and $A$. Use a
bump of height $e_t$ at its centre. In addition require this ball
to lie at distance less than $2^{-j}$ from $A$ throughout, possible
by choosing near the marked point of the open set.

These choices preserve local finiteness off $A$ and the following
property used in the proof. If points in supports tend to $a\in A$,
the diameters of those supports tend to zero. For late steps use
the radius bound. For any fixed neighbourhood step use the bound
on distance to the piece and its diameter relative to $d(P,A)$.

Use the same graph formula with these disjoint bumps. Polishness
and the argument at height zero off $T$ are unchanged. Every
surviving marked point is now approximated by extra points of its
height. Hence the mixed interface is again contained in $T$.
For an isolated interface point $t$, graph continuity gives a
neighbourhood where all surviving points of height $e_t$ have
colour $c(t)$. Every surviving point of $A$ there other than $t$
has the same colour by approximation by extra points of this height
and ordinary continuity of $c$ off the interface, shrinking the
neighbourhood to avoid the remaining interface. The late boundaries
for $t$ therefore have colour $c(t)$ both on and off $A$. The same
annulus contradiction applies.

## Scope

The local conditions restrict these arguments.
Total disconnectedness of $A$ alone supplies no such small
neighbourhoods in the proof. In the [opposite-arm construction](two-core-marked-pairs.md#separating-two-traces-by-taking-the-opposite-arms)
the two closed trace closures are totally disconnected since each
misses the other dispersion set. The graph argument would apply
if their union had the local clopen bases at the marked points.
Neither sufficient condition has been established there in general.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
