# A partition for the large discrete witness, without GCH

Let κ be any infinite cardinal, μ = 2^κ, J a μ-set, I a κ-set.
Inside 2^J choose a set A of 2^μ points with the following independence
property. For every S ⊆ A of size at most κ every bit function on S
is the restriction to S of one coordinate projection.

Index the points by b : J → Bool. Each coordinate's code consists of

* g : I × I → J,
* u : I → (I × I → Bool),
* v : I → Bool.

All codes together have cardinality μ since κ × κ = κ and μ^κ = μ.
At this coordinate the point x_b has bit 1 iff b ∘ g agrees with u(i)
for some i with v(i) = 1. For any nonempty set of at most κ indices
enumerate them with repetitions as b_i, i ∈ I. Choose g(i,j) distinguishing
b_i and b_j whenever different. Set u(i) = b_i ∘ g and v(i) equal to
the bit requested at b_i. This works because different b_i have different
traces on g. In particular the x_b are distinct.

For S ⊆ A with |S| = κ, the closure of S meets A exactly in S. To exclude
an outside point, give it bit 1 and all points of S bit 0 on a common
coordinate. On the other hand this closure has size at least μ. Enumerate
S by the finite subsets of I. For each i ∈ I choose a coordinate coding
membership of i. The corresponding continuous map from the closure into
2^I has compact image containing the dense finite-support points. Thus
the image is all of 2^I.

Now in B = SigmaZero κ × CantorCube μ fix any first coordinate y.
Let D = sigCantDenseSet κ of size at most κ, let E = ({y} × A) ∖ D,
and put Z = B ∖ (D ∪ E). Clearly |E| = 2^μ. If K is closed in B and
disjoint from Z, its intersection with the fiber over y cannot include
κ of the chosen points. Otherwise their closure, taken in that compact
fiber, lies in K and has cardinal at least μ, but it contains no other
chosen point. Hence it lies in the union of those κ points and D, a
contradiction. In particular |K| ≤ κ, stronger than the requested μ.
This gives the same partition guarantee as exists_bernstein_sigCant.
All six profiles using that lemma therefore have a ZFC construction.

More generally D can be any set of size ≤ κ and the first factor can be
any nonempty space. All that is needed about the fiber inclusion is
continuity and injectivity.

For the six ranks use κ = ℶₖ with k = 1, 2 or 3. Append the one-point
extension with independent tails and take the sum with a Katětov space
of density κ and size 2^κ as in the original construction. In beth
indices the vector is (0,k,k+3,k+1,k+3,k+2). A Fort space of size ℶⱼ
for j ≤ k raises only cellularity. Take (k,j) = (1,0), (2,0), (1,1),
(2,1), (2,2), (3,2). Under ℵ_ω ≤ 𝔠 replace the Fort space by one of
size ℵ₁ for k = 1, 2 to get two more gap profiles.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
