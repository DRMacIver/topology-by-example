# Encoding a prescribed countable set by fixed ports

This is an informal construction using the [two-copy shift](two-core-shift.md)
and its seed assumptions. It has not been formalized in Lean.

Let $Y$ be **any** nontrivial connected Polish space and $T$ any
countable subset, possibly dense. There is a connected Polish space
$X$ with two disjoint closed discrete dispersion sets and a continuous
surjection $f:X\to Y$ with the following properties.

1. All fibres are totally disconnected. Over $T$ they are singletons,
   forming a closed discrete set $P$ disjoint from both dispersion sets.
2. For every $S\subseteq T$, the space $X\setminus f^{-1}(S)$ is
   connected exactly when $Y\setminus S$ is connected. The same
   equivalence holds after deleting any further finite set upstairs
   off $P$.
3. Two disjoint countable subsets each meeting every countable closed
   separator of $X$ exist exactly when two disjoint subsets of $T$
   each meet every closed separator of $Y$ contained in $T$.

Consequently, if $Y$ remains connected after finite deletions and
**any two nondegenerate connected subsets meet on $T$**, then $X$
answers the two-core question positively. Indeed connected sets of
more than one point have nondegenerate connected images, so meet at
a singleton fibre. Finite deletions leave $X$ connected and therefore
it has no dispersion point. This applies conditionally to the
[finite packing case](two-core-finite-packing.md) even starting with
a Polish candidate without specified closed cores, since two members
of the resulting ultrafilter intersect.

The [marked-pair argument](two-core-marked-pairs.md) also handles
a closed countable set meeting pairs of Polish subcandidates, with
a separate construction when two centres survive outside it.

No such carrier is supplied here. The intersection assumption already
requires biconnectedness downstairs. The point of the construction
is that even within the shift model the fixed-port separator problem
can encode arbitrary Polish carriers, with no closedness requirement
on their marked set.

## A zero-dimensional presentation

Choose a countable open base $(U_n)$ of $Y$ with boundaries missing
$T$, using balls of suitable radii. Let $G$ be the dense $G_\delta$
obtained by omitting the boundaries and $T$. In $Y\times 2^{\mathbb N}$
take the closure $R$ of the graph over $G$ recording membership in
the $U_n$. Write $p:R\to Y$ for projection. It is closed by compactness
of the second factor and onto by density. Each fibre $R_y$ over a
point off all boundaries is a singleton. The space $R$ is Polish
and zero-dimensional. Indeed the bit cylinders give a base since
a bit equal to one forces membership in $\overline U_n$ and is
forced over $U_n$, and the balls can have closure inside any
prescribed neighbourhood. The graph over $G$ is dense in $R$ and
homeomorphic to $G$. Call points of $G$ good.

We need countably many closed sets $F_n\subset Y$ missing $T$ such
that

* they cover every $y$ with $|R_y|>1$,
* their inverse images have dense union in $R$,
* in each $p^{-1}(F_n)$ the points over $G$ are dense and every
  nonempty relative open contains uncountably many of them.

For each boundary $B=\partial U_n$ start with $p^{-1}(B)$. For every
basic open of $R$ meeting this set add a compact Cantor set inside
the open on the graph over $G$, within distance $2^{-j}$ of
$p^{-1}(B)$ for the $j$th open in the list. This is possible by
density and the fact that $G$ is crowded Polish. The union with
$p^{-1}(B)$ is closed since any limit along distinct additions
belongs to $p^{-1}(B)$. It is saturated since the added points
have singleton fibres. Take its closed image. Also include images
of compact Cantor sets on the graph inside each nonempty basic open
of $R$. Repeat each resulting closed set infinitely often in the list.

## Two kinds of shifts

Use the closed alphabet
$$
L=\{0^\infty\}\cup\bigcup_{n\ge 0}0^n1\mathbb N^{\mathbb N}
\subset\mathbb N^{\mathbb N}.
$$
Write $0$ for its zero sequence and allow the whole cylinder of
index $n$ at $y$ just when $y\in F_n$. Zero is always allowed.
Call the resulting alphabet $L_y$. The relation of being allowed
is closed.

In $(R\times L)^{\mathbb Z}$ take the sequences $((r_i,c_i))$
over one $y$, so $p(r_i)=y$ and $c_i\in L_y$ throughout. Impose
two more conditions. All nonzero letters $c_i$ must use the same
cylinder index, and
$$
y\notin G\quad\Longrightarrow\quad (c_i)\text{ is constant}.
$$
The resulting space $V$ is zero-dimensional Polish. The conditions through the common
cylinder index are closed and the excluded set is $F_\sigma$. Write
$q:V\to Y$ for the coordinate projection followed by $p$, and
$h$ for the bilateral shift. Over $T$ there is just one configuration
per point, fixed by $h$.

For $y\in G$ the fibre is the union of the zero configuration and
the full shifts on zero together with any one allowed cylinder. For $y\notin G$
it is the full shift on $R_y$ separately at each constant parameter
$c\in L_y$. This distinction will let us separate orbits within
each fibre while forcing agreement of colours across parameters.

Here are details ensuring that $V$ is homeomorphic to Baire space
and has enough orbits for the matching. In every nonempty basic
open there are configurations of infinite orbit with the following
freedom.

* If some configuration there has nonconstant $r_i$, hold its
  $y$ fixed. There are uncountably many choices of constant $c$
  since $|R_y|>1$ activates a cylinder. Every neighbourhood of
  zero contains an active cylinder by repetition, and a nonzero
  letter can be varied freely beyond its prescribed prefix. The
  finitely prescribed letters in $R_y$ extend to a nonperiodic
  sequence, for instance one eventually constant in both directions
  with different tails.
* Otherwise take a configuration with constant $r_i=r$. If the
  prescribed letters include a nonzero letter of index $n$,
  all prescribed nonzero letters use that index. Since $y\in F_n$,
  the third property of the list gives
  uncountably many good $y'$ whose graph point is close enough
  to $r$ and which allow the required letters. For the all-zero
  pattern use the dense union property and then the third property.
  At each such $y'$ fill free positions in $L_{y'}$ nonperiodically.

In the first case one can vary a free digit of the constant
parameter through all natural numbers inside the chosen cylinder.
In the second one can vary a digit of a free letter in the same
way at a fixed good point. Thus no nonempty open has compact closure.
The characterization of Baire space by zero-dimensional Polishness
and nowhere local compactness applies. Explicitly, recursively
partition each nonempty clopen into countably infinitely many
nonempty clopens of diameter at most $2^{-k}$ at depth $k$ for a
complete metric. Use a clopen cover with no finite subcover, refine
to the required mesh, take a countable subcover and disjointify.
Completeness identifies the branches with the points.

## Invariant binary functions

For every $S\subseteq T$, each continuous invariant binary function
on $q^{-1}(Y\setminus S)$ factors continuously through $Y\setminus S$.
On a full shift it is constant since any two nonempty cylinders
meet after translation. Thus for each fixed $y,c$ it is constant
on the horizontal shift with parameter $c$. Over good points it
also ignores the parameter since all the full shifts share the
zero configuration. At arbitrary $r\in R_y$ with $y\notin S$
compare the constant configurations $(r,c)$ and $(r,0)$. If $c$
lies in cylinder $n$, approximate $r$ by graph points over
$G\cap F_n$ and use the same two letters there. Equality passes
to the limit. Hence the function depends only on $y$. It is
continuous downstairs by restricting to the constant configurations
$(r,0)$ and using the closed surjection $p$ restricted over
$Y\setminus S$, still closed onto that subspace.

## Choosing the ports

Select countably many infinite orbits of each matching type, dense
for each type. Schedule a fresh orbit in each basic open for each
type. Over good points use distinct $y$ for all selected orbits.
Over other points use distinct pairs $(y,c)$. The two freedom
statements above allow this at every step. Add all configurations
over $T$ as identity ports. These countable dense port coordinates
can be used by the change of coordinates in the [shift construction](two-core-shift.md).
Perform its two-copy gluing, matching by identity on type zero and
by $h$ on type one. The map $q$ on both reflections induces $f$.
The two sets of **moving** ports of the respective types disperse
$X$. Indeed fixed ports obey both matching rules, so either
remaining rule alone gives a projection with totally disconnected
fibres into $V$. The fixed ports over $T$ give precisely $P$ by
the singleton property of the seed there.

Over a good $y$ only one type of matching occurs, proving total
disconnectedness of that fibre by the same projection. Over any
other $y$ the constant parameter gives a continuous map on the
fibre to the zero-dimensional alphabet, since both matching rules
preserve it there. At each parameter again at most one type occurs.
This proves the assertion for all fibres.

## Checking deletions and the two colours

After deleting the ports over $S$ the two dense moving types still
force agreement and invariance of the two binary factors. Even
after a further finite deletion off $P$, take the two colour
closures as in the [interface argument](two-core-shift.md#where-a-discontinuity-must-live),
now relative to $q^{-1}(Y\setminus S)$. Their intersection is
invariant and contained in finitely many deleted moving labels.
It is empty since each such orbit is infinite. The factors thus
extend to one continuous invariant binary function on this relative
domain. The factorization just proved gives connectedness if
$Y\setminus S$ is connected. Conversely a separation downstairs
pulls back, since both open sides meet $G$ in infinitely many points.

For assertion 3, necessity follows by pulling back closed separators
contained in $T$ and taking traces of the two sets on $P$. Conversely
lift the two given subsets to $P$. Enlarge them disjointly by two
batches of internal midpoints in each seed and two disjoint selections
of moving ports each dense in each type and meeting every selected
moving orbit. This is possible by the countable scheduling argument
for infinite orbits. Delete any countable set missing one enlarged
set. Write $S$ for its deleted fixed labels downstairs. The same
relative interface argument works since no whole moving orbit was
deleted. Also $Y\setminus S$ is connected. Otherwise the intersection
of the closures of two sides would be a closed separator contained
in $S$, by density of the complement of a countable set. Thus the
remaining space upstairs is connected. Each enlarged set therefore
meets every countable closed separator, as required.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
