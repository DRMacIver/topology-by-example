# Orbits and the ranked triples

## Rank 283

This triple is impossible. In a well-filtered space every nonempty
chain in the specialisation preorder has an upper bound. Otherwise
the principal upper sets of its members are a filtered family of
nonempty compact saturated sets with empty intersection.

By Zorn's lemma every point has a maximal point above it. If orbits
are open, each point is in the same orbit as such a maximal point.
Homeomorphisms preserve maximality, so all points are maximal and
specialisation is symmetric.

The remaining constructions are informal witnesses.

## Ranks 29, 351 and 833

Let $\kappa>\mathfrak c$ be an infinite cardinal. Use the Boolean
group $G$ with basis $p_i,q_i$ for $i<\kappa$. Colour four sets of
differences separately:
$$
S_1=\{p_i\},\quad S_2=\{q_i\},\quad S_3=\{p_i+q_i\},\quad
S_4=\{p_i+q_j:i<j\}.
$$
Indices range over $\kappa$. The only bijections preserving these
four relations in both directions are translations. Indeed, translate
to fix zero. The first two relations together give the graph of the
finite subsets of the basis joined by a single change. Distances to
zero and the basis vectors recover the support of every element.
Thus the map acts by permutations of the two sets of basis vectors.
The third relation forces these permutations to agree and the fourth
forces them to preserve the well-order, hence to be trivial.

Encode the relations in a poset as follows. For each $g\in G$ take
five chains labelled $(g,j)$ for $0\le j\le4$, with $j+1$ elements
in the chain of label $(g,j)$. Add mutually incomparable maximal
points of two kinds.

* $u_g$ lies above precisely the five chains at $g$.
* $v_{g,j}$, for $1\le j\le4$, lies above the chain $(g,0)$ and
  the chains $(g+s,j)$ for $s\in S_j$.

Give the poset the upper set topology. The nonmaximal points recover
the separate chains, and their lengths recover their labels $j$.
The maximal points above all five types recover the matching of
the five copies of $G$. Each remaining maximal point is determined
by its chain of type zero and the other type below it, so their
incidences recover the four relations. Therefore the homeomorphisms
are precisely the translations. They have finitely many orbits and
form an abelian group of exponent two.

Each $u_g$ is open as a singleton, so density exceeds $\mathfrak c$.
The cover by upper sets of the chain minima has no countable subfamily
with dense union, since each member contains just one $u_g$.

## Ranks 281, 502 and 917

Take the free group on two letters $a,b$. Put $x\le y$ if $y=xw$
for a positive word $w$, allowing the empty word. Use the upper set
topology. Left translation is transitive. The undirected Cayley graph
is a tree, so any two predecessors of one point that have a common
lower bound are comparable. Dually, two successors of one point with
a common upper bound are comparable. In particular a directed family
with supremum $s$ attains $s$. Above any member $d$ its cofinal part
lies on the finite segment from $d$ to $s$. This proves the Scott
property.

Every principal upper set is regular open. From any strict predecessor
of its generator one can follow the other outgoing edge to a point
with no common upper bound with the generator. Thus no such predecessor
is in the interior of the closure. More generally if a point $z$ has
a common successor with the generator but does not lie above it, either
$z$ is a strict predecessor or their directed paths first meet strictly
above $z$. In both cases taking the other edge at $z$ works by the
tree property. The principal upper sets form a base. Well-filteredness
fails on the decreasing compact saturated upper sets of $a^n$, with
empty intersection.

The graph is connected, so there is no nontrivial clopen set. The
lower sets of $a^{-1}$ and $b^{-1}$ are disjoint closed sets, ruling
out ultranormality. The open upper set of $a$ has the identity in its
closure but $b$ outside its closure. Thus its closure is not open.

## Rank 444

Give $[0,1]$ the Scott topology of its usual order. The nonempty closed
sets are exactly the initial segments $[0,t]$, each the closure of the
unique point $t$. Increasing bijections act transitively on the interior
and there are only two endpoints. For $t>0$ no open set cuts $[0,t]$
down to $\{t\}$.

## Rank 806

Take the topological sum of indiscrete spaces of sizes $2,3,\ldots$.
The indistinguishability classes have distinct sizes and are exactly
the orbits. Every nonempty subset has an accumulation point, since for
any member we may choose another point of the same class.

## Rank 931

Let $D$ be uncountable discrete, $K=D\cup\{\infty\}$ its one-point
compactification. In $K^{\mathbb N}$ take the points differing in only
finitely many coordinates from a fixed sequence alternating between
$\infty$ and one fixed isolated point. Any two points can be matched
by permuting coordinates and permuting $D$ separately at finitely many
coordinates. Indeed match the two infinite sets of positions taking
value $\infty$ and their infinite complements. The coordinate permutation
preserves the space since these two sets of positions differ only
finitely from the prescribed ones. Thus the space is homogeneous.

The space is a countable union of copies of finite powers of $K$.
Each is Rothberger by induction. Choose a member of the first cover
containing the all-infinity point. Its complement lies in finitely
many sections with one coordinate fixed at an isolated point. Divide
the remaining covers into infinite subsequences for the sections.
The same division into subsequences works for a countable union.
Prescribing any one isolated value at the first coordinate gives an
uncountable disjoint family of nonempty open cylinders as the value
varies.

## Rank 958

Take countably many layers, each of cardinality greater than
$2^{\mathfrak c}$. A nonempty open set contains all but finitely many
whole layers and meets each remaining layer in either a cofinite set
or the empty set. This defines a homogeneous $T_1$ topology. Complements
of finite unions of whole layers form a countable π-base. A base of
cardinality at most $\mathfrak c$ would distinguish all points by
their membership patterns, of which there could be at most
$2^{\mathfrak c}$.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
