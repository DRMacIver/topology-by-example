# Two sharp size bounds for finite fixed-point spaces

## Claims

For a finite T₀ space with the fixed-point property,

* if it has at most nine points its order complex is contractible, so in
  particular it is rationally acyclic,
* if it has at most ten points it is simply connected.

These bounds are sharp, by the ten-point sphere and eleven-point circle
models. Section 6 of the finite-spaces fixed-point notes reported the
lower bounds as computed. The proof below uses direct combinatorics in
place of a census. We use the standard beat-point and order-complex
reductions, including the McCord comparison. No claim of priority is
intended.

Regard the space as a finite poset with the upper-set topology. The
fixed-point property, abbreviated FPP, means that every monotone endomap
has a fixed point. Write $L$ for the minimal elements, $H$ for the maximal
elements and $B$ for all remaining elements.

## 1. Basic reductions

Delete beat points (points with a greatest strict predecessor or least
strict successor). This preserves the FPP and homotopy type. We may thus
assume there are no beat points. In a nontrivial such FPP poset there is
no point both minimal and maximal, since it could be swapped with the
rest of the poset collapsed to one other point. Each nonminimal point
has at least two minimal points below it. Indeed, below it choose a
minimal nonminimal point, whose strict predecessors are all minimal.
Use the dual statement as well.

When $|L|=2$ all of $L$ lies below the rest. Remove $L$. Any monotone
fixed-point-free endomap of the remainder would extend by interchanging
the two minima, so the remainder has the FPP. It has no beat points,
since a greatest strict predecessor in the remainder would be above
both removed points, and the upper sets have not changed. It has at
least two points by the dual degree bound. The same argument works for
$H$. Once we prove that nontrivial beat-free FPP posets with at least
three points in each extremal layer have size at least nine, this
eliminates either extremal layer of size two at size at most ten, by
iteration.

## 2. Covers joining the two extremal layers

Here is a general obstruction. If $a\in L$, $b\in H$, $a<b$ and there
is no intervening point, remove the comparison $a<b$ to obtain a partial
order $R$. In an FPP poset this separates $a$ from $b$ in the comparability
graph. Indeed, starting at $a$ take successive $R$-upward and $R$-downward
closures $S_1,S_2,\ldots$, with $S_0=\{a\}$. They are nested. Each step
adds all neighbors for $R$-comparability, since the preceding set is
already closed in the opposite direction. If $b$ ever appears, the first
such step $k$ is odd, since $b$ is maximal, and $k\ge3$. Trace the
witnesses backwards to find
$$
 a=x_0<x_1>x_2<\cdots <x_k=b .
$$
Each $x_i$ first appears at step $i$, since otherwise $b$ could have
been reached sooner. Give each point rank the first step it appears,
capped at $k$, with points never reached also assigned rank $k$.
Comparable points for $R$ have equal or adjacent ranks, and a
comparison of adjacent ranks is directed from the even to the odd
rank by closure. So sending rank $i$ to $x_{i+2\bmod(k+1)}$ is monotone
even for the original order, using $a<b$ at the wrap. All image points
are moved. This contradicts the FPP.

Let $C$ be the union of the $S_i$. Then $a\in C$ and $b\notin C$ and the
only comparison across this partition is $a<b$. Both sides have at
least six points. We prove this for $C$, the other side following by
duality. Suppose $|C|\le5$. If $C$ contains a middle point $x$ it contains
two minima below it and two maxima above it. These exhaust $C$ together
with $x$, and either of those maxima has greatest strict predecessor $x$,
a contradiction. Thus there are only extrema in $C$. There is a maximum
above $a$ in $C$ since globally there are at least two. It is above
another minimum in $C$. This other minimum lies below at least two
maxima in $C$. If there are just two minima then every maximum contains
both below it. Otherwise there are just two maxima and at least two
minima other than $a$, both of which are below both maxima. In either
case there are two minima and two maxima in $C$ with all four
comparisons. Map all minima in $C$ to the chosen pair without fixed
points, and do the same for the maxima. Send the complement of $C$
to the image of $a$. This gives the forbidden fixed-point-free map.

Hence, with at most ten points, **every minimal–maximal comparison
factors through the middle layer**. Every minimum is below at least two
members of $B$, since otherwise there would be a least strict successor.
The dual statement holds for maxima.

## 3. Three middle points

If $B$ has just two members, both are above every minimum and below
every maximum. They must be incomparable, since otherwise each minimum
would be a beat point. Moving each layer into itself without fixed
points contradicts the FPP. Thus $|B|\ge3$, proving the nine-point
bound for nontrivial beat-free FPP posets as explained in §1.

Suppose $|B|=3$. Then $B$ is an antichain. Indeed, if $p<q$ in $B$
and $r$ is the remaining point, every minimum below $p$ is below $r$
and $p\not\le r$, since otherwise $p$ would be its least strict successor.
Dually every maximum above $q$ is above $r$ and $r\not\le q$. Thus $r$
is incomparable with both. Send $p,q$ to $r$ and $r$ to $p$, minima
into two chosen minima below $p$ avoiding fixed points, and maxima
into two chosen maxima above $q$ likewise.

More generally if any pair in the middle antichain has at least
two common minima and two common maxima, map $B$ into that pair and
$L,H$ into the respective common pairs, always avoiding fixed points.

Write $B=\{b_0,b_1,b_2\}$. Orient so $|L|=3$, with $|H|=3$ or $4$.
Each minimum or maximum misses at most one $b_i$, where missing
means being incomparable. Each $b_i$ misses at most one minimum.
If no minimum sees all three, we can label the minima $l_i$ so that
$l_i$ misses exactly $b_i$.

We record two fixed-point-free maps in this labelled case.

* If each pair of $B$ has a common maximum but no maximum sees all
  three, take the cycle on $B$ and the corresponding cycle on the
  minima. Each maximum sees exactly one pair and can be sent to a
  maximum over its rotated pair. If instead two maxima see all three,
  do the same and send maxima to the two universal maxima, avoiding
  fixed points.
* If $b_0,b_1$ have no common maximum, the maxima are in two nonempty
  classes $H_0,H_1$ according as they see $b_0$ or $b_1$. They all see
  $b_2$. Choose $h_i\in H_i$. Interchange $l_2$ and $l_0$, sending
  $l_1$ also to $l_2$. Send $b_0,b_1,b_2$ to $h_1,h_0,l_2$ respectively.
  Send every member of $H_i$ to $h_{1-i}$. Both chosen minima are
  below both chosen maxima, while both minima below $b_2$ are sent to
  $l_2$. This map preserves every comparison and has no fixed points.

In fact the disjoint case cannot occur even without assuming the
labelling. Each class $H_i$ contains at least two points, so $b_i,b_2$
cannot have two common minima. Thus each of the three middle points
has exactly two minima and some minimum is missed at each $b_i$.
The missing minima are distinct because every minimum sees two
middle points. We can therefore use the second map. We conclude
that *each pair of middle points has a common minimum and a common
maximum*. Moreover *some minimum or maximum sees all three*, by
the first map when no minimum sees all three.

## 4. The nine-point case

Here $|L|=|H|=3$. If some minimum sees all three middle points,
at least one middle point sees all the minima, as the other two
minima can miss at most two middle points in total. A dual statement
holds for maxima. We cannot have both such a middle point on the
minimal side and one on the maximal side, since they would form a
pair with two common minima and two common maxima (if equal, adjoin
any other middle point). Up to duality we thus have the labelled
case above. There is exactly one maximum $h$ seeing all three middle
points, by the two maps and §3. Each of the other two maxima misses
one $b_i$ and these omissions are distinct, so we may label them
$h_0,h_1$.

Delete $l_2$ as a weak point. Its strict upper set consists of
$b_0,b_1$ and all three maxima, with $h_0,h_1$ each above just one
of these middle points. Move $h_0,h_1$ down to these unique points.
The image is contained below $h$, proving contractibility by the
pointwise-comparison homotopies. In the complement of $l_2$, move
$b_0,b_1$ down to their respective unique minima. The image is the
union of two cones on $b_2$. Move the two minima up to $b_2$ and
then the maxima down to $b_2$. Thus this complement is contractible.
The order complex of the original space is contractible by deletion
of a point with contractible strict upper set. This conclusion is
unchanged on reversing the order. Beat deletion in §1 transfers
it to the general case.

## 5. Simple connectivity through ten points

Use a group labelling of comparable pairs $\lambda(x,y)$ for $x\le y$,
with $\lambda(x,y)\lambda(y,z)=\lambda(x,z)$ and $\lambda(x,x)=1$.
It suffices to prove each such labelling a coboundary, since the FPP
ensures connectedness.

When $|B|=3$ every pair has a common minimum and a common maximum
as proved above. When $|B|=4$, both extremal layers have size three
and each middle point sees at least two elements of each layer,
so again every pair has both. Thus there is a well-defined transition
$$
 d(x,y)=\lambda(l,x)^{-1}\lambda(l,y)
       =\lambda(x,h)\lambda(y,h)^{-1}
$$
for any $x,y\in B$, $l$ a common minimum and $h$ a common maximum.
The equality follows by factoring $\lambda(l,h)$ in the two ways,
and gives independence of all choices. If $x,y,z$ have a common
minimum or maximum then $d(x,y)d(y,z)=d(x,z)$. For $|B|=3$ this
always holds by §3. For $|B|=4$, if $w$ is the fourth point and
the law fails on $x,y,z$, it must also fail on one of the three
triples obtained by replacing a vertex by $w$, since otherwise
the transitions factor through $w$.

We now rule out two such triples, say $x,y,z$ and $x,y,w$, both
without a common minimum or a common maximum. Among $x,y,z$ each
misses at most one minimum and at most one maximum. Consequently
the missing minima are distinct and exhaust $L$, and the same
holds for the missing maxima. The fourth point $w$ has exactly
the same incidences with $L,H$ as $z$ by the other triple. Collapse
$w$ onto $z$ and cycle $x,y,z$ together with their corresponding
missing minima and maxima. This is a fixed-point-free monotone map,
since any comparable middle points must have the same missing minimum
and hence the same image. This argument also works with any number
of middle points if each of them has one of the three patterns of
incidence with the extrema. Otherwise choose a point $w$ with a new
pattern. The preceding duplicate argument implies that every triple
formed by $w$ and a pair from $x,y,z$ has a common bound. Thus the
transition law always holds. This proves simple connectivity also
for arbitrarily large middle layers when the extremal layers both
have size three and all extremal comparisons factor through the
middle layer.

Fix $u\in B$ and put $g(x)=d(u,x)$ on $B$. For a minimum $l$ extend
by $g(l)=g(x)\lambda(l,x)^{-1}$ using any $x\in B$ above it. Similarly
extend to a maximum $h$ by $g(h)=g(y)\lambda(y,h)$ for any $y\in B$
below it. The transition law gives independence and the required
$\lambda(x,y)=g(x)^{-1}g(y)$ for every comparison touching $B$,
including comparisons inside $B$. Every extremal comparison factors
through $B$, completing the proof.

## 6. Transfer and exact minima

At most eight points force the original space to be contractible,
since the core has to be a single point. At nine points the McCord
comparison transfers vanishing of all positive homotopy and homology
groups and path connectedness from the contractible order complex.
This yields weak contractibility and integral as well as rational
acyclicity.

For any space, the Kolmogorov quotient admits a continuous section.
Each map on the quotient lifts by composing with the quotient map on
the right and the section on the left. A fixed point upstairs projects
to a fixed point downstairs. Thus the quotient inherits the FPP and
has the same homotopy type. All three size bounds therefore remain
true counting just the topologically distinguishable points and,
in particular, counting all points of a finite space without assuming
any separation axiom.

For sharpness at nine points use the existing nine-point core,
whose comparabilities are given by the pattern in §4. The FPP was
established independently, and the order has no beat point, so it is
not contractible by Stong's theorem. At ten points the existing sphere
example has rational second homology a copy of the rationals. At
eleven points the existing circle example is not simply connected.
Consequently the least size of a finite FPP space failing
contractibility, rational acyclicity, or simple connectivity is
respectively nine, ten or eleven. The last two examples have order
complexes homeomorphic to the two-sphere and homotopy equivalent to
the circle respectively. Any finite model with order complex of the
corresponding homotopy type obeys the respective bound because a
contractible order complex has trivial second homology and a simply
connected order complex cannot have the homotopy type of the circle.

See [the Lean theorems](../../lean/TopologyByExample/Theorems/SmallFixed/Sharp.lean)
and [the model census](../finite-spaces-study/fpp-models.md).

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
