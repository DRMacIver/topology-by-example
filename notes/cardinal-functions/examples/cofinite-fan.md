# TBE-OP-11194. The countable power of the real cofinite fan

## A product of two sequential fans

See K. Eda, M. Kada and Y. Yuasa, *The tightness about sequential
fans and combinatorial properties*, J. Math. Soc. Japan 49 (1997),
https://doi.org/10.2969/jmsj/04910181, Definition 1.2, Theorems 1.3(3), 1.4
and 2.2. In the case of the product of S_ω and S_𝔠, tightness is 𝔟*.
Here 𝔟* is the least λ such that every unbounded family in (ℕ^ℕ, ≤*) has
an unbounded subfamily of size ≤ λ. It is at least 𝔟, by the existence of
an unbounded family, and at most 𝔡, by choosing from the given family
a function escaping each member of a fixed dominating family. In particular
ℵ₁ ≤ 𝔟* ≤ 𝔡. The paper reports consistency of each strict inequality
𝔟 < 𝔟* and 𝔟* < 𝔡, which we do not use. Here is a proof of the special
case of Theorem 2.2, using a sequence of witnesses for each test function
instead of the full argument needed for arbitrary second factor cardinal.

Write (k,m) and (α,n) for spoke points, with k,m,n natural and α a sequence
of naturals. A basic neighbourhood of the pair of vertices is determined
by functions h and H, requiring m ≥ h(k), n ≥ H(α), with a vertex allowed
in either coordinate. For the lower bound, given an unbounded family F,
the points ((k,f(k)),(f,k)), k arbitrary and f in F, accumulate at the pair
of vertices since some f escapes any h infinitely often. Any subfamily of
points still accumulating there must use unboundedly many labels in the
sense that the set of f's occurring is unbounded. Otherwise an eventual
bound plus one on the left, with the appropriate cutoff per f on the right,
misses it. This proves 𝔟* ≤ tightness.

For the upper bound, closure at a point with one coordinate isolated is
witnessed by countably many points by countable tightness of the other
factor. Suppose A accumulates at the pair of vertices. A point 'fits'
(k,m,α,n) if each coordinate is the indicated spoke point or the vertex.
There is an easy case if some k has the following property: for every M,
there is an α such that for every N some point of A fits (k,m,α,n) with
m ≥ M and n ≥ N. Choosing these points for all pairs M,N gives a
countable witness.

Otherwise fix M(k) defeating this property, so for each k and α the
n-values occurring with m ≥ M(k) are bounded. Given any h, there is an
α allowing arbitrarily large n with m ≥ M(k) and m > h(k) for some k.
Otherwise choose H bounding n on every label and use the basic neighbourhood
with left cutoff max(M,h+1) to contradict closure. For this α, choose a
sequence p_i in A fitting (k_i,m_i,α,n_i) with k_i,n_i ≥ i and
m_i > h(k_i). This is possible since the n's for each of the finitely many
k < i are bounded. Associate to the sequence the function taking k to the
largest m_i with k_i = k, or zero if none. It exceeds h arbitrarily far out,
so these associated functions form an unbounded family. Choose an unbounded
subfamily of size at most 𝔟* and one witnessing sequence for each. Their
union still accumulates at the vertex pair. Indeed, missing a rectangle
(h,H) would give the common eventual bound h on all the associated
functions since at each label α only the finitely many i < H(α) could
contribute an excess. This proves the formula.

The product retains character δ by the product formula. One isolated spoke
point in the first factor crossed with the closed discrete isolated points
in the second gives extent and cellularity 𝔠. Pseudocharacter and π-character
are countable by the corresponding estimates for the factors.

A countable product of spaces with countable π-character also has countable
π-character. Choose at the specified point a countable local π-base in
each coordinate. The nonempty finite intersections of their inverse images
supply the required local π-base, by testing finite cylinders and choosing
one base member in each specified coordinate. In the countable power of
the real cofinite fan, the constant sequences embed as a closed subspace.
This transfers the lower bounds on extent, pseudocharacter and character.
Cellularity transfers by a projection. The standard weight bound for
countable products applies.

For tightness of this countable power an absolute lower bound 𝔟* follows
from the product formula. A copy of each sequential fan is closed inside
the real cofinite fan, using an injection of labels into ℝ and the natural
numbers as positions. This map is continuous because finite omissions
per target spoke pull back to finite omissions per source spoke. Its
closedness follows from the forward image of a set meeting each spoke
finitely again meeting each spoke finitely. The product of two such
copies embeds in the countable power via the first two coordinates,
repeating the second coordinate afterwards.

## Comparison with the countable power of a sequential fan

The bound 𝔟* ≤ t(R^ℕ) ≤ 𝔠 is verified in Lean. Therefore equality
holds under 𝔟* = 𝔠, in particular under CH. The substantive remaining
question is whether t(R^ℕ) < 𝔠 is consistent, allowing large cardinals.


I checked Eda, Kada and Yuasa, *The tightness about
sequential fans and combinatorial properties*, Theorems 1.3, 1.4 and 2.2
(https://doi.org/10.2969/jmsj/04910181) for the mixed product. I also
checked S. Todorčević, *Coherent Sequences*, Theorem 13.8, Question 13.14
and Corollary 13.15 (https://www.math.toronto.edu/~stevo/cseq.pdf,
pp. 93–95 in this version). The latter gives t(S_θ × S_θ) = θ for a regular
uncountable θ carrying a nontrivial square sequence and, in particular,
if θ is not weakly compact in L. These results imply t(R^ℕ) = 𝔠 when 𝔠
satisfies those hypotheses, or when such θ are cofinal below 𝔠, since
each S_θ embeds in R by choosing θ spokes and countably many positions.
Question 13.14 asks about t(S_ω₂ × S_ω₂), a related but distinct question.
My searches for work on tightness of products of sequential fans,
reflection, higher finite powers and the real cofinite fan found no
unconditional resolution of t(R^ℕ).

There is a reduction to the countable power of the ordinary sequential fan
with 𝔠 spokes, S = S_𝔠. We have t(R^ℕ) = t(S^ℕ) = sup_n t(S^n), with
the supremum over finite n. The second equality follows because closure
at a point of a countable product is tested on initial finite coordinates:
choose a small closure witness in each projection and lift each of its
points before taking the countable union. The reverse inequality follows
from the embeddings of finite powers. The first equality has the easy
direction from S embedding into R. Here is the other direction.

Fix a point x ∈ R. Choose a point b_x of S and associate to every y ∈ R
a nonempty set T_x(y) ⊆ S. We require two neighbourhood properties.

1. Each neighbourhood V of b_x determines a neighbourhood of x consisting
   of those y for which T_x(y) meets V.
2. For every neighbourhood U of x there is a neighbourhood V of b_x such
   that T_x(y) meeting V implies y ∈ U.

For isolated x let b_x be isolated and set T_x(x) = {b_x}, and T_x(y) equal
to the singleton vertex for other y. For the vertex x, let b_x be the
vertex too and T_x(x) = {b_x}. Use pairs (r,u) ∈ ℝ × [0,1] as labels of
S. Fix a closed discrete injection a ↦ d_a from ℝ into ℕ^[0,1] by the
distance code of StandardDominatingReal. For the point y in spoke r at
position a put T_x(y) = {((r,u), d_a(u)) : u ∈ [0,1]}. For a neighbourhood
of b_x the excluded heights in each spoke are finite. The points of a
given R-spoke whose images entirely miss that neighbourhood have codes
lying in a compact box of finite coordinate bounds. There can be only
finitely many such codes since the image is closed discrete. This proves
property 1. For property 2 exclude, in each (r,u), the heights d_a(u) for
the finitely many a omitted from the r-th spoke by a chosen open subset
of U containing x. These exclusions give the required neighbourhood of b_x.

Now for x in the closure of A ⊆ R^ℕ, form B ⊆ S^ℕ by replacing each y ∈ A
by all points with i-th coordinate in T_{x_i}(y_i) for all i. The point
(b_{x_i}) belongs to the closure of B by property 1 applied to finitely
many coordinates. Take B' ⊆ B witnessing this with |B'| ≤ t(S^ℕ). Choose
for each element of B' an original y ∈ A representing it. By property 2,
the set of chosen y's still accumulates at x, as required.

One obstacle is that varying the number of coordinates is essential in
some related cover arguments. In t(S^n) at the all-vertex point a
closure condition amounts to covering the assignments of natural heights
to spokes with cylinders of coordinatewise upper bounds, testing at most
n labels each time. Allowing a different finite arity for each cylinder
can change the resulting covering property, and the countable product's
tightness only takes the supremum of the fixed finite arity numbers.

Written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
