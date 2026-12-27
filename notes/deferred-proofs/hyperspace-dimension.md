# TBE-OP-1236. The hyperspace of subcontinua of a continuum of dimension greater than one

Exact target TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis106RogersDimGtOneImpliesHyperspaceInfiniteDim.
The catalogue's CoveringDimLe n is the finite-refinement form (any finite indexing of the
refinement). A shrinking with the original indices suffices, and conversely a refinement
can be grouped according to a containing original member without increasing order.
SubcontinuumHyperspace X uses the subspace topology on connected nonempty closed sets
in the Vietoris space. For compact metric X it agrees with the subtype of Mathlib's
NonemptyCompacts X whose underlying carrier is connected.

## Literature audit

W. Stadnicki, arXiv 1209.3443, Theorem 1.2 and its proof, pp.1,5, reduces the nonmetric
case of a stronger result to the metric one due to M. Levin and J. T. Rogers Jr., A
generalization of Kelley's theorem for C-spaces, Proc. Amer. Math. Soc. 128, 1537–1541.
M. Levin and Y. Sternfeld, Hyperspaces of two-dimensional continua, Fund. Math. 150
(1996), 17–24, DOI 10.4064/fm-150-1-17-24, open full text from
https://www.impan.pl/shop/publication/transaction/download/product/109358?download.pdf,
checked §§1–2 including Lemma 2.4 and the proof of Theorem 2.1. They state their
result in Proc. Amer. Math. Soc. 125 (1997), 2771–2775, DOI 10.1090/S0002-9939-97-04172-5,
for the two-dimensional case. The stronger statement proved in the Fund. Math. paper
requires the large-dimensional hyperspaces to come from one-dimensional subcontinua.
The AMS papers themselves were not checked. The earlier audit is stored in
notes/open-problems-survey/haiku-literature-scan/opus-audit.json.

Below is a direct argument inspired by Levin and Sternfeld's Whitney-level selection.
It needs neither a product dimension theorem nor a reduction to dimension exactly two.
In particular the argument applies to infinite dimensional X as well.

## Informal proof, settled before writing the Lean proof

Suppose X compact metrizable, and the hyperspace C(X) of its nonempty subcontinua has
finite covering dimension, say ≤ n. The proof will give dim X ≤ 1 without requiring
connectedness of X. For any compact Hausdorff space T call the following condition E(T).
For each continuous map g:T→ℂ and closed A⊂T on which g has no zeros, there is a
continuous zero-free map T→ℂ agreeing with g on A. We will use Tietze for ℂ as well.

### 1. A selection from a family of continua

Let T be a compact Hausdorff space of dimension ≤ n and t↦K(t) a continuous Vietoris
family of nondegenerate continua in X. Fix an open cover U of X. There exists a finite
family of pairwise disjoint closed rectangles V_i × D_i ⊂ T × X such that the V_i cover T,
each D_i lies in a member of U, and every t∈V_i satisfies K(t)∩D_i ≠ ∅.

Put m=2^(n+1)+1. For each t choose m different points of K(t). A connected Hausdorff
space with more than one point is infinite. Take pairwise disjoint closed neighborhoods
around the points. The same neighborhoods still meet each K(s) in their interiors
for s in an open neighborhood of t. Keep finitely many such m-tuples covering T
in this sense. Around each point of X there are arbitrarily small closed neighborhoods
which meet at most one member of each retained m-tuple, since each tuple consists
of disjoint closed sets and there are only finitely many. Thus every t admits an
m-tuple of closed sets, each contained in a given cover member and in a different
member of one retained m-tuple, meeting K(t) in its interior and meeting at most one
member of every retained m-tuple. Again nearby K(s) all meet the m sets. In particular
a set from any one of these new tuples intersects at most one member of any other tuple.

Refine a finite open cover of T by such neighborhoods to order ≤ n+1. Use a partition
of unity (or just finitely many nonnegative continuous functions f_i, each supported in
the corresponding open member, at least one positive at each point). For nonempty subsets
S of the indices with |S|≤n+1 let O_S be the open locus where all f_i with i∈S are
positive and strictly larger than every f_j with j outside S. These sets cover (take
all positive indices), and two such sets can meet only if S and S' are comparable by
inclusion. Shrink to a closed cover V_S. Each V_S is contained in a member of the
given cover, hence has an available m-tuple as above. Choose one set D_S from each
tuple in order of increasing cardinality, making it disjoint from D_R whenever R⊊S.
Indeed there are at most 2^(n+1) earlier subsets and each forbids at most one choice.
The rectangles V_S × D_S are as required. This replaces the Euclidean bounded-neighbor
cover step in the proof of Lemma 2.4.

### 2. Separators on hereditarily indecomposable compacta

Let Y be a nondegenerate hereditarily indecomposable compact metric continuum and
f:Y→X continuous light (no connected subset of a fibre has more than one point).
Given disjoint closed sets A,B in Y, and another disjoint closed pair C,D, we can find
continuous u,v:Y→[−1,1] with u=−1 on A and +1 on B, v=−1 on C and +1 on D, without a
common zero. We use the following elementary observation repeatedly. Given closed
Z⊂Y with no subcontinuum of Z meeting both A and B, it has a relatively clopen piece
containing Z∩A disjoint from B (compact components are quasi-components). Hence u can be
chosen nonzero on Z, by including the two pieces in the two closed sets to be separated.
For each x∈X apply this first to f⁻¹{x} and extend over a neighborhood U_x of x
by compactness. Thus no connected subset of f⁻¹(U_x) joins A to B.

Take a Whitney size w on nonempty compact subsets of Y. It is continuous and strictly
increasing for proper inclusion and vanishes on singletons. Choose t>0 less than
w(Y) and small enough that w(M)>t whenever M is a continuum meeting both C and D.
This is possible by compactness. By the existing Whitney-level results for spaces with
nested intersecting subcontinua, at each y∈Y there is a unique subcontinuum q(y) with
Whitney size t containing y. It depends continuously on y, is nondegenerate and is
constant on its own values. The map g(y)=f[q(y)]∈C(X) is continuous, its image T is
compact of dimension ≤ n, and none of these continua degenerates because f is light.

Apply §1 to T with K(t')=t' and the neighborhoods U_x. Pull the union of the rectangles
back by y↦(g(y),f(y)) to a closed Z⊂Y. Every q(y) meets Z by the incidence requirement
and constancy of g on q(y). Every subcontinuum of Z lies in a single pulled back rectangle,
so it cannot join A to B. Choose u as above nonzero on Z. No subcontinuum M⊂{u=0} can
meet both C and D. Otherwise w(M)>t and for any y∈M nestedness forces q(y)⊂M, contradicting
that q(y) meets Z. Apply the observation again to obtain v nonzero on {u=0}.

To establish E(Y), take δ>0 so each point of the closed set where g must remain unchanged
has |Re g|≥2δ or |Im g|≥2δ. Use as A,B the loci Re g≤−δ, Re g≥δ, and as C,D the analogous
imaginary loci. The map u+iv is nonzero. Interpolate with g by a cut-off equal to 1 on
the prescribed closed set and supported where |Re g|>δ or |Im g|>δ, using g with that
weight. There one of their coordinates has the same strict sign, so the interpolation is
zero-free. Singletons have E trivially. E passes from all components of a compact space
to the space. Use Tietze to extend the solution on each component together with the prescribed closed
set. The solution remains nonzero on a clopen neighborhood of the component.
Take a finite such clopen cover and glue the maps on the successive differences.
Consequently E(Y) holds for an arbitrary compact metrizable Y with nested intersecting
subcontinua and a light map to X.

### 3. A light map preserving the extension obstruction

Use the three-sheet relations Allowed of Spaces/UniversalHI/Sheets and the separating
real tests already available from Spaces/UniversalHI/Tests. Put P=X×[0,1]^ℕ.
For z=(x,r) truncate after k coordinates by replacing those with index ≥k by zero.
Denote the resulting point by p_k(z). For n=pair(k,j) let s_n(z) be the jth separating
test applied to p_k(z). The n-th constraint requires Allowed(s_n(z),r_n), i.e. the
possible values are 0 if s_n≤3, 1 if s_n≥−3, and middle(s_n) if |s_n|≤3. Here middle
goes from 1 at −2 to 0 at 2, constant beyond. Since k≤n the test depends only on x
and earlier coordinates of r. Write Y_m for the compact set where the first m constraints
hold and Y for their intersection. The projection to X is light on Y. On a connected
set in a fibre the coordinates r_n are constant in succession, since each belongs to a
fixed finite set after the earlier coordinates are fixed. To check nesting in Y, suppose K,L are incomparable. Take points z∈K outside L and w∈L outside K. For a sufficiently
large k, p_k(z) lies outside p_k(L) and p_k(w) outside p_k(K), by compactness. Choose j
by the separating tests for these projected compacta. The n=pair(k,j) coordinate of K
is identically 0 by the left-sheet lemma and on L identically 1 by the right-sheet
lemma. Hence they are disjoint.

We claim E(Y) implies E(X). Pull the given g and A back to P. Use E(Y), then extend
the new function on Y together with the prescribed function on the pullback of A by
Tietze. Compactness gives a finite m where the result is zero-free on Y_m. Descend one
constraint at a time. Given h:Y_{n+1}→ℂ nonzero and correct over A, let h₀,h₁,h* be
the evaluations obtained by replacing coordinate n by 0,1,middle(s_n) where allowed.
On Y_n take h₀ below s_n=−3, h₁ above s_n=3, and h₀·h₁/h* in between. This is continuous
by cancellation on the boundaries, has no zero and is correct on A since c·c/c=c for
nonzero c. Earlier constraints are unchanged. Descend all the way to Y₀=P, then restrict
to the section with zero tail. This establishes E(X). No decomposition theorem for
X×I or cohomological suspension is needed.

### 4. Elimination of triple intersections

Given E(X), start with any finite open cover and eliminate triple intersections one at a
time by shrinking, always preserving the cover. For a triple i,j,k put F equal to the
closed complement of the union of all other members. Choose continuous f_l≥0 supported
in the given members, with at least one positive at each point. The function
d=(f_i−f_k)+i(f_j−f_k) is nonzero on the closed subset of F where the three cover members
fail to meet, since there some f vanishes but some is positive. Extend zero-freely while
preserving d on this closed set. Denote its new real and imaginary coordinates by a,b.
Shrink the three members by retaining only points where the corresponding value a,b,0
is strictly larger than their minimum. At least one value attains the minimum, so the
triple intersection vanishes. Over F inside all three the new values are not all equal,
and over the remainder of F their order agrees with that of the f's, so some member
containing the point is retained. Iterate through all triples. This proves dim X ≤ 1.
Contraposition gives the exact catalogue assertion in ZFC.

Twelve claims passed the compiled check after integration. The main theorem `HyperspaceDimension.dimension` applies to all compact metrizable spaces.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
