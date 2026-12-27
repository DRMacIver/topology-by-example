# A rational order inside the trace of a connected set

This is an informal argument for the [two-core question](two-core-separators.md).
It has not been formalized in Lean.

Let $X$ be connected, separable and metrizable, with disjoint closed
countable dispersion sets $A,B$. There are fixed linear orders on
$A,B$ such that **every nondegenerate connected subspace** $C$ meets
at least one of them in a set containing a copy of the rational order.
The orders are auxiliary and need not induce the subspace topologies.
Call a trace thin if it contains no such copy.

In fact, if $C$ has thin trace on $A$, **every nonempty clopen in
$C\setminus A$** contains a copy of the rational order on its
$B$-trace. The symmetric assertion holds as well.

## Ordering a closed countable set

Let $T$ be totally disconnected, separable and metrizable and let
$D$ be closed and countable in $T$. We construct an order on $D$
and a continuous injection $e:D\to 2^{\mathbb N}$. Suppose
$F\subseteq T$ has a point outside $D$ and every nonempty clopen
in $F$ meets $D$. Then $F\cap D$ contains a copy of the rational
order and $e(F\cap D)$ has uncountable closure.

Start with $T$. At each nonsingleton node choose a partition into
two nonempty relatively clopen children, called left and right.
Keep only nodes meeting $D$, taking intersections along branches at
limit stages with the same retention rule. All nodes are closed in
$T$. Each $d\in D$ reaches a singleton at a countable stage.
Indeed every strict successor step along its path loses a basic open
set meeting the parent and missing the child, and that basic open
can never be used again along the path. Thus the tree has only
countably many nodes, being the union of these countably many
countable paths.

Order points by their first divergence, left before right. This is
the lexicographic order of the terminal paths. Give each split a
binary coordinate on $D$ distinguishing its two children. The two
closed traces can be separated by a clopen in $D$, by taking a
distance ratio and cutting at an intermediate value omitted on the
countable domain. Use a constant for an empty trace on one side.
These coordinates, padded by zeros if needed, give $e$.

We need a part of $F$ where every nonempty clopen can be split
repeatedly. Remove the union $U$ of all relatively open countable
subsets of $F$. This union is countable by second countability.
The remainder $H$ is nonempty, since a countable metric $F$ would
have a clopen neighbourhood of a point outside $D$ missing $D$
by a distance cut. Every nonempty relatively open subset of $H$
is uncountable. Moreover every nonempty clopen $L$ of $H$ still
meets $D$. Otherwise separate the disjoint closed subsets
$$
L,\qquad (H\setminus L)\cup(F\cap D)
$$
of $F$ by a continuous function taking values zero and one there.
Cut at an intermediate value missed on $U$ to contradict the
hypothesis on $F$.

For a nonempty clopen $L$ in $H$, follow the tree while $L$ lies
entirely in one child. That child is retained since $L$ meets $D$.
At a limit the whole of $L$ survives in the intersection. A split
with $L$ meeting both children must occur, since the path of any one
point of $L\cap D$ ends in a singleton. The two pieces of $L$
are clopen in $H$, have ordered traces and have images of their
traces in disjoint closed coordinate cylinders.

Repeat this operation to obtain binary subdivisions. Along each
infinite binary path the nested closures of the trace images have
nonempty intersection by compactness, and distinct paths give
disjoint intersections. This proves the closure assertion. For the
order assertion, subdivide each piece twice to get four ordered
pieces. Choose a point of $D$ in the second and recurse on the
first and fourth. The chosen points form a countable dense linear
order without endpoints. Each has descendants on both sides, and
between two incomparable nodes lies the choice at their common
ancestor of greatest depth. For comparable nodes take a descendant
of the deeper one towards the other. This gives the claimed copy.

## Why one of the two orders works

Apply the construction to $D=A$ in $T=X\setminus B$ and conversely.
For a given $C$, collapse $C\cap A$ and $C\cap B$ to distinct
points $a,b$ in a quotient $Q$ of $C$. Both traces are nonempty
by dispersion. The quotient is connected and $T_1$, and the map
is closed since saturation of a closed set adds at most two closed
sets. In particular its restriction over any subspace of $Q$ is
still a quotient map.

Suppose the $A$-trace is thin. Then $Q\setminus\{b\}$ is totally
disconnected. Indeed a nondegenerate connected subset there must
contain $a$, since off both points the map is a homeomorphism onto
its image and the domain there is totally disconnected. Its full
preimage $F$ contains a point outside $A$ and every nonempty clopen
in $F$ meets $A$, since otherwise it descends to a nontrivial clopen.
The ordering argument contradicts thinness.

Now $Q\setminus\{a\}$ is connected. This is the component-complement
step in the [dispersion point uniqueness proof](../../../lean/TopologyByExample/Theorems/ConnectedCuts/Conj5CounterexampleObstruction.lean#L61).
Directly, if a separation existed, the side missing $b$ together
with $a$ would be connected, as collapsing the other side together
with $a$ to $a$ gives a continuous retraction by closed pasting.
This contradicts total disconnectedness off $b$.

Consequently every nonempty clopen of $C\setminus A$ meets $B$,
again by descent. Each such clopen is uncountable. Otherwise a
point in it would have a countable open neighbourhood in $C$, which
is impossible since the distance from that point takes all sufficiently
small positive values in $C$. Apply the ordering argument to the
clopen itself in $X\setminus A$ with $D=B$. This also gives the
uncountable closure assertion for its labels.

## Fixing the side

Suppose now $X$ is a nontrivial Polish biconnected space without a
dispersion point. If every Polish subcandidate has rich (nonthin)
$A$-trace, retain $X$. Otherwise take a Polish subcandidate $Y$
with thin $A$-trace. Every nondegenerate connected subset of $Y$
then has rich $B$-trace. In the first case one can also arrange
the conclusion for arbitrary nondegenerate connected subsets,
after at most one puncture, as follows.

A nondegenerate connected set with thin $A$-trace must have a
dispersion point. Otherwise take its closure in the Polish subspace
obtained by deleting all the unused points of $A$. The closure is
still connected without a dispersion point, since deleting any point
leaves a nondegenerate connected subset. This gives a Polish
subcandidate with the same thin trace.

The union of two such thin traces is thin. Indeed in a copy of the
rational order one colour is dense on some nonempty open interval
or the other contains an entire such interval. Thus any two
nondegenerate connected sets with thin trace have connected union
by biconnectedness and that union still has thin trace. Its dispersion
point must be a dispersion point of each set, hence their unique
one. Delete this common point if any such sets exist, using
[finite removal](../../../lean/TopologyByExample/Theorems/CompactBiconnectedObstructions.lean#L508).
This proves the fixed-side assertion.

## Uniformity over all choices of splits

In fact we can fix the side and the subcandidate **before choosing
any of the trees**. On each core call a set small if it is covered
by finitely many sets, each of which either has thin order or has
labels with countable closure for some choice of the construction
on that core. The choice may differ between covering sets.

In the ordering argument $F\cap D$ cannot be small. Given a finite
cover, some covering set meets every nonempty relative clopen of
some nonempty clopen $L$ in $H$. Indeed, starting with $H$, if
the first set misses a nonempty clopen, restrict to that clopen and
try the second set, and so on. Failure throughout would leave a
nonempty clopen missing $D$. Run the binary subdivisions on $L$
with the tree for the successful covering set, choosing points
only from that set. Both conclusions still follow, a contradiction.

Hence the quotient argument works with smallness in place of
thinness, as does the fixed-side proof since small sets are closed
under finite unions. In particular, on the resulting subcandidate
there is a core such that **every finite colouring of the trace of
any nondegenerate connected subset has one colour working for all
trees at once**. Its order contains a rational copy and its labels
have uncountable closure for each choice.

If both cores have the [ultrafilter refinement property](two-core-finite-packing.md)
on the same candidate, at least one of those ultrafilters contains
no small set. Indeed refine the resulting subcandidate inside any
member of the ultrafilter on the fixed side. This leaves unresolved
whether such rich traces can be sustained in a biconnected Polish
space without a dispersion point.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
