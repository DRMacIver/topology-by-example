# Widely connected spaces

The complete metric example answers Cook’s question 1189, equivalent to 1662.
The second construction gives Tychonoff examples of arbitrarily large size
for Bellamy’s question 3327. Both use ZFC. A nondegenerate connected
subset of either example must be dense.

For the first proof we adapt the endpoint graphs in D. Lipham,
[Widely-connected sets in the bucket-handle continuum](https://arxiv.org/abs/1608.00292),
§§2 and 6, Theorem 4. For the second we use the selection argument of
[Large widely-connected spaces](https://arxiv.org/abs/1611.02303),
Lemmas 1–2 and the theorem on pp. 1–2. The underlying continua below
are chosen for the two proofs.

## 1189. The suspension

Use the existing suspension $K$ of the 2-adic odometer acting on the Cantor set $C$ and its
proved facts (PolishBiconnectedVL.Suspension). The quotient is compact Polish, each leaf is
preconnected and dense, and every nondense connected subset lies in a leaf. A leaf is the union
of the arcs from the successive points of an odometer orbit to their successors. Each closed
fibre arc $t\mapsto[x,t]$ is an embedding because $x$ differs from its odometer successor in its
first bit.

Use the existing jump functions $L_j,U_j$ (PolishBiconnectedVL.JumpStrip). Take the countably
many indices with $0<L_j(x)\le U_j(x)<1$ for all $x$. For every interval inside $(0,1)$ there is
such an index with all values in this interval, since a rational subinterval occurs in the
enumeration. For each $j$ delete both endpoint graphs, the sets $F_j=\{[x,t]:t=L_j(x)\text{ or }
t=U_j(x)\}$. They are closed. In the full closed graph strip $H_j$ any height strictly within a
jump can be approached by points of $H_j$ only on that same fibre by monotonicity, so it has an
open neighbourhood avoiding all endpoints. Compactness and the quotient map give the closed image
in K. The remaining subspace $W$ is Polish, contains the whole seam and is dense, since each
vertical arc loses countably many points.

Suppose $W$ has a nontrivial clopen partition. The closures $A,B$ of the parts in $K$ cover $K$
and intersect in a nonempty closed $D$ outside $W$. Baire category in $D$ gives an open patch
meeting $D$ within one $F_j$. At any such point use the open suspension chart to choose a
rectangle $U\times(a,b)$ around it whose overlap is contained in the two endpoints of this graph.
No vertical line of the rectangle has points outside $A$ and outside $B$.

Suppose such heights $r<s$ exist on a common fibre, in either order of the two colors. The two
strict conditions persist horizontally on some nonempty open subset of $U$. By density choose a
jump point $x$ there, with $L_j(x)<U_j(x)$ and $x$ approached from each side in the lexicographic
order on $C$. If $s<U_j(x)$, move to a nearby fibre to the right. Both endpoints there lie at or
above $U_j(x)$, so the connected interval $[r,s]$ exhibits opposite colors but no overlap, an
impossibility. Similarly $L_j(x)<r$ is impossible by moving left. The same argument applies to
any pair of opposite colors at $x$ in the interval. We must have $r\le L_j(x)<U_j(x)\le s$. But
the midpoint of the jump is not in the overlap and has at least one of the colors. Pairing it
with a point of the opposite color contradicts one of those two inequalities.

Return to the chosen point of $D$. Its fibre has a height in $(a,b)$ different from either
endpoint, say outside $A$. This inequality persists on nearby fibres. Since $A$ is the closure of
its part of $W$, there is also a nearby fibre with a point of that part in the rectangle, hence
outside $B$. This contradicts the claim. Thus $W$ is connected.

For widely connectedness, let $S$ be a nondense preconnected subset of $W$. Its image in $K$ is
nondense and lies in a single leaf. Its intersections with the countably many closed fibre arcs
cover it by closed sets. Each such piece embeds into the real line with dense complement, since
there is a deleted height in every subinterval of $(0,1)$. It is zero-dimensional. By the
countable closed sum theorem for second-countable regular Hausdorff spaces $S$ is
zero-dimensional and hence has at most one point. This yields a widely connected Polish example,
and a complete compatible metric gives the catalogue result. The suspension and jump theorem
statements invoked above have no set-theoretic hypothesis.

## 3327 proof, a finite version of the repeated folding construction

Deklan Webster’s [solution](../../lean/TopologyByExample/OpenProblems/Resolved/LargeWidelyConnected.lean)
already answers the catalogue question and retains its award. The argument below gives
an alternative construction with the specified cardinality $2^κ$ for every infinite $κ$.
Its endpoint is `LiphamLarge.exists_cardinal`.

The folding construction uses ideas of M. Smith, Generating large indecomposable continua,
Pacific Journal of Mathematics 62 (1976), Theorem 2 and Lemmas A–B, pp. 589–591. We replace
Smith’s countably many successive layers by three copies with alternate orientation. This lets us
work with all finite-coordinate projections without defining transfinite bonds or their limit
spaces. Lipham’s Lemma 1 then applies using our explicit dense connected tails as the assigned
subsets.

Take an infinite linearly ordered index set I of size κ. In the unit cube on I let X consist of
the following patterns. For any i, if 4x(i) lies in [0,1) or (2,3), all earlier coordinates are
forced to zero. If it lies in (1,2) or (3,4], all earlier coordinates are forced to one. The
three cut values 1,2,3 of the scaled coordinate impose no restriction. These implications are
closed conditions so X is compact. The all-zero and all-one points lie in X. Whenever a tail is
specified by cut values only, it may be attached without any constraints to a permissible initial
segment.

For each nonempty finite F ⊂ I there is a continuous code h_F:X→[0,1], surjective, with
h_F(x)=h_F(y) exactly when x and y agree on F. The extreme patterns are coded by 0,1. For a
singleton take the coordinate itself. Every value can be realized by filling all earlier
coordinates with the required constant and all later ones with a cut. To add a largest coordinate
i to a nonempty F, put t=4x(i), u=h_F(x). When t lies away from a cut, u is forced to the same
value as the earlier coordinates. The possible pairs (t,u) traverse seven straight segments in
order. A continuous scalar code before renormalization is

    z = t + u + 2 min(1,max(0,t−1))(1−u) + 2 min(1,max(0,t−2))u.

It has successive formulas t, 1+u, t+1, 4−u, t+2, 5+u, t+3 on the four permitted horizontal and
three vertical segments, with respective ranges [0,1] through [6,7]. This determines both t and u
uniquely. Every z∈[0,7] occurs. First realize u below i by the inductive hypothesis, choosing
constant zero or one when u is an endpoint. Then insert t/4 at i and cut values above i. Divide
by 7 for the new code.

For a labelling f:I→{1/4,3/4} and an index i let P(f,i)⊂X consist of the patterns agreeing with f
from i onwards. These sets are compact connected. For a separation by two disjoint closed pieces,
finitely many coordinates suffice to distinguish all cross pairs by compactness of the product of
the pieces. Discard coordinates at or above i since the pieces agree there. The finite set left
is nonempty. Its code maps P(f,i) onto the whole interval since any lower values may be realized
and then spliced with f. The two compact images are disjoint, a contradiction.

Assume I has no greatest element. The union C(f) over i is connected by nesting and dense by the
splicing observation. Take 2^κ labellings any two of which disagree cofinally, e.g. I=ℕ ×ₗ κ with
a label on κ repeated in each row. The sets C(f) are then pairwise disjoint. Moreover every
connected set S meeting C(f), C(g) for distinct labels is dense in X. Indeed, take any nonempty
finite F. At a coordinate i above F witnessing a sufficiently late disagreement the scaled values
1,3 both occur on S. Hence so do 1.5 and 2.5 by connectedness, forcing all of F to one and zero
respectively. Thus h_F(S) is the whole interval, so S realizes every finite pattern and is dense.

There are at most 2^κ open subsets of X. For instance a compact subset is determined by its
compact real images under all finite codes, by finite-coordinate separation, and there are κ many
finite sets and at most continuum many closed sets of reals. Thus assign every open U as a task
to some label via a surjection from the labels onto open sets. On C(f) assigned U, choose a point
in its frontier whenever U and the exterior of its closure are nonempty. This is possible by
connectedness and density. Otherwise choose an arbitrary point of C(f). The selected set W has
cardinal 2^κ and is dense. For any proper nonempty open set, take a smaller nonempty open U whose
closure lies inside it, and meet its frontier. A nontrivial separation of W would be the traces
of two disjoint nonempty ambient open sets U,V by density. The task for U gives a point in
neither, impossible. Finally every nondegenerate connected subset of W meets two different C(f),
so is dense. As a subspace of the cube W is Tychonoff.

[Construction modules](../../lean/TopologyByExample/Spaces/WidelyConnected)
and [applications](../../lean/TopologyByExample/OpenProblems/Resolved/WidelyConnected).

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
