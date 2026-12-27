# A snake-like continuum with no zero-dimensional cut, TBE-OP-2913

Catalogue assertion TopologyByExample.OpenProblems.Opit2Ch57To70.ChatyrkoSnakeLikeCompactBrouwerDgOne.
It requires every nondegenerate compact Hausdorff connected space whose finite open covers refine by
finite open chains to have Dg ≤ 1 and not Dg ≤ 0. The finite rank formulation of Dg says a closed
cut across disjoint closed sets A and B must meet every compact connected set meeting both, and then
have rank one lower. A rank-one closed cut cannot contain a nondegenerate compact connected set
since different points would require a rank-zero (empty) cut.

Literature resolution. M. G. Charalambous and J. Krzempek, On Dimensionsgrad, resolutions, and
chainable continua, Fund. Math. 209 (2010), 243–265, DOI 10.4064/fm209-3-3.
See especially §3, Prop. 4.3, Thm 4.5, Prop. 5.1, Thm 5.7 and Remark 5.8(2). Their resolution of a pseudo-arc
by pseudo-arcs uses Lewis's decomposition theorem and the extra properties obtained are unnecessary
for this question. The proof here applies the idea of using a separate fibre to obstruct each
potential small cut, with a different construction whose finite projections are explicit.

## Proof

Let I=[0,1], D=2^ℕ, P the full tent-map inverse limit (the Knaster bucket-handle continuum),
p : D × I → P its continuous binary coding by inverse branches. This is onto, has zeroth
coordinate t, and is one-to-one when 0<t<1, since the inverse branches give distinct interior
values at every interior argument. Let J consist of closed subsets of D × I meeting
{c} × [1/4,3/4] for every c ∈ D. Assign different c_j ∈ D to different j ∈ J by coding
the basic opens of a countable basis missing j.

For each j construct continuous functions a_j and b_j on D, with 1/8 ≤ a_j ≤ 3/4 and
0 ≤ b_j ≤ 1/8 vanishing exactly at c_j. Put
    R_j(c,t,r) iff (r>0 ⇒ a_j(c)+r b_j(c) ≤ t) and (r<1 ⇒ t ≤ a_j(c)+r b_j(c)).
This is a closed relation with nonempty connected values. When b_j>0 this is the graph of
the clipped ramp (t−a_j)/b_j, and when b_j=0 it is a single jump completed with a full
interval at t=a_j. The values are increasing in t in the strong sense that t<t' implies
r≤r' for any respective values. At t=0,1 all r=t.

We require each j to have a sequence (c_n,t_n)∈j turning this relation into a full interval
over (c_j,a_j(c_j)). Flip one bit at index n of c_j, choose t_n from the resulting vertical,
and pass to a subsequence with t_n→t*. These c_n are distinct and converge to c_j. Let q_n be
a sequence in I hitting every member of a fixed countable dense set infinitely often, and put
b_j(c)=min(1/8,dist(c,c_j)). Prescribe a_j(c_j)=t* and a_j(c_n)=t_n−q_n b_j(c_n). These values
lie in the prescribed bounds and define a continuous function on a closed copy of the
convergent sequence. Extend by Tietze with range in [1/8,3/4]. Then R_j(c_n,t_n,q_n), and
the only admissible value there is q_n.

Inside D × I × I^J take the compact set Z of triples (c,t,r) satisfying every R_j(c,t,r_j).
Over fixed c the portion above any closed interval of heights is compact and connected,
as all vertical value sets are products of intervals and the projection is closed and onto.
Let Y be the image of Z in P × I^J via (p(c,t),r). This is compact Hausdorff and projects
onto P. For each finite F⊂J put s_F = (t + Σ_{j∈F} r_j)/(1+|F|). Then (c,t,r)↦p(c,s_F)
is constant on fibres of Z→Y because at the endpoints s_F=t. It descends to a continuous
map Y→P by compactness. It is onto by the connectedness just noted, since on each vertical
the image of s_F contains both 0 and 1. Two points of Y agree under this map iff they agree
in P and on F. Indeed an endpoint value s_F forces t to be that endpoint. Otherwise c is
recovered from the binary coding, s_F strictly distinguishes different t by strong monotonicity
of all the R_j, and at fixed c,t at most one r_j can be ambiguous, so the sum determines it.
Hence the maps separate points and have kernels directed downwards.

For compact X with a separating directed family of continuous surjections to compact Hausdorff
chainable spaces, every finite open cover W_i admits a chain refinement. Otherwise each map
has a fibre contained in no W_i (if each fibre were covered by some W_i then refine the
open cover by complements of images of corresponding closed complements and pull back).
In the compact power X^{indices} this gives a nonempty closed set of tuples with ith entry
outside W_i and all entries in one fibre. Directedness and compactness give a tuple for all
maps at once. Its entries coincide and miss the cover, impossible. By this criterion the
unit interval (mesh subdivision and Lebesgue number), P (coordinate projections), then Y
(finite F) are chainable. Connectedness follows from chainability and nonemptiness.

Take as A and B the closed levels t=1/4 and t=3/4 in Y. A closed cut H between them
meets the lifted middle vertical for every c, so the pullback j of the projection of H by p
is an element of J. For (c_n,t_n) chosen for j, H has a point over p(c_n,t_n) with r_j=q_n.
The projection of H onto P × I in coordinate j is compact. Consequently over p(c_j,a_j(c_j))
this projection contains the entire interval, by closedness and our choice of q_n. The
corresponding fibre portion of H is a compactum mapping bijectively onto I, as all other
coordinates there are forced. Thus H contains an arc. No rank-one cut is possible, refuting
the exact catalogue statement in ZFC. No upper bound for Dg of this example is needed.

All eleven claims, including the direct negation of the catalogue assertion, were checked against the integrated modules.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
