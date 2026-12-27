# Generic isometries and extreme amenability

Catalogue TBE-OP-2837 and TBE-OP-3271, Glasner–Pestov questions 8 and
7. The statements in OpenProblems.Opit2Ch38To55 use arbitrary compatible
topological group presentations G of the bijective isometries of U, via
a homeomorphism respecting products and identity. Actions in the extreme
amenability definition are jointly continuous actions on nonempty compact
Hausdorff spaces, without a metrizability assumption. The MAP statement
rules out every nontrivial continuous character of the closed subgroup.
Both specify meagreness of the bad locus. I checked Theorem 6.3 of
Melleray and Tsankov, arXiv:1107.1698v2 §6, p.15. It applies to the
unbounded abelian group of integers and gives the affirmative result.
Use a direct finite proof specialised to one generator.

## A finite test

For a finite configuration F, ε>0 and a number r of colours, call an
isometry h good if there are a finite index set A and a list k:A→ℕ
such that every r-colouring of A has i,j with the same colour and
  dist(h^(k(i)+1) x, h^k(j) x) < ε    for all x∈F.
The indices can agree. This is an open condition on h, since the finite
list stays fixed and the condition is then a finite intersection (over
colourings) of finite unions of open conditions.

Suppose h passes every test. Let H be the closure of its cyclic group.
In any jointly continuous action of H on a nonempty compact Hausdorff
space X, suppose h⁻¹ has no fixed point. Around y and h⁻¹ y select
disjoint open sets. By continuity at (1,y) and at (h⁻¹,y), there are an
open neighbourhood O_y of y and a neighbourhood V_y of 1 in H such
that V_y O_y and h⁻¹ O_y are disjoint. Take a finite subcover of the
O_y, of size r, and intersect the associated identity neighbourhoods to
get V. The pointwise topology supplies a finite F and ε>0 such that
any element of H moving every point of F by less than ε lies in V.

Fix x₀∈X. Colour i by a chosen covering set containing h^(-k(i)) x₀.
The conclusion of the test says that h^(-(k(i)+1)) h^k(j) is in V.
It sends h^(-k(j)) x₀ to h⁻¹ applied to h^(-k(i)) x₀. As both points
before these operations have the same colour this is impossible.
So h⁻¹ fixes a point, as do all integral powers and then their closure,
by continuity and Hausdorffness. A continuous circle character gives
an action by multiplication on the circle, and a fixed point forces it
to be trivial by cancellation.

For genericity it suffices to consider the tests with F in a fixed countable dense set
and ε = 1/(m+1). Distances between images of nearby test points differ
by at most twice the error since powers are isometries. There are
countably many such tests. Once each is dense, the union of their
closed nowhere dense complements is meagre.

## Finding a good approximation

Let g be any isometry, and prescribe approximation within η>0 on a
finite set E. Let B include E, g(E), and F. Choose D>0 bounding all
distances in B. Choose n sufficiently large that the Hamming
concentration lemma applies to r sets at normalised radius ε/D,
independently of the finite nonempty alphabet. The existing proof of
Urysohn.exists_hamming_length has this uniformity by the bound
4r < n(ε/D)^2.

Choose pairwise coprime positive integers m_i for i<n, each larger
than D/η, and put W = ∏_{i<n} ℤ/m_i. For w∈W and x∈B consider the
array
  T(w,x)(i,j) = g^((j + w_i) mod m_i) x    (j∈ℤ/m_i).
On the finite image of T use the mean over i of the means over j
of min(D,dist(·,·)). This is a metric. The entries have positive
uniform weights and truncated distances satisfy the triangle inequality.
At w=0 this embeds B isometrically since all powers of g are isometries.
Translation w↦w+1 acts by an isometry of the image because it permutes
the j indices inside each i block. By finite universality and homogeneity
embed the image into U with T(0,x)=x. Extend the translation to an
ambient isometry h. Then h^k x = T(k,x) for x∈B and natural k.
For x∈E the arrays T(1,x) and T(0,g x) differ in at most one position
per block, so dist(h x,g x) ≤ average_i D/m_i < η.

Use the words v∈W^n as index set A. For each v the Chinese remainder
theorem supplies a natural k(v) with residue v_i(i) modulo m_i. The
word permutation σ(v)=v+1 adds one to every entry, hence h^(k(v)+1)x
is the embedded T(diag(σ(v)),x). Hamming concentration for the
colour classes and this permutation gives a word v and a word u of the
same colour differing from σ(v) in fewer than n ε/D coordinates. At
all unchanged positions the corresponding blocks for h^(k(v)+1)x
and h^k(u)x coincide. The remaining blocks contribute at most D each
to the mean, proving the test.

Truncation keeps the single exceptional entry per cyclic block bounded
even when g has unbounded orbits.

The modules in `Theorems/GenericIsometry` prove both results for
an arbitrary presentation with the indicated finite extension properties
and a separable underlying space. The specialisations to the Urysohn
universal space are in `OpenProblems/Resolved/GenericIsometry`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
