# Lipham units: the four remaining questions (notebook)

> Working notebook from the Lipham spaces programme (December 2026), kept as a record of the
> informal mathematics behind the open problems it led to. Claims marked "checked" were written
> out in full by the author; none has had an independent check or a Lean formalisation unless
> it says so. See [the programme note](../vl-programme.md).

Setting: a **Lipham space** is T1, nondegenerate, biconnected (`TopologyByExample.BiconnectedSpace`,
`Theorems/DispersionPoint.lean`) and has no dispersion point. Axioms allowed: ZFC, or V=L
consequences already formalised (CH, ◇, GCH, coanalytic induction, "no measurable" in the form
`BelowMeasurable`).

Questions: does some Lipham space have
(a) `p-space` (`TopologyByExample.PSpace`, Theorems/PSpaces.lean),
(b) `locally-orderable` (`TopologyByExample.LocallyOrderableSpace`, Theorems/LocalOrder.lean:786:
    every point has a neighbourhood U, not necessarily open, whose subspace topology is the order
    topology of some linear order on U),
(c) `uniquely-homogeneous` (`UniquelyHomogeneousSpace`, Theorems/HomeomorphismGroupProperties.lean:95),
(d) `countable-endomorphisms` (`CountableEndomorphisms`, Theorems/SparseTwin042.lean:182: `Countable C(X, X)`)?

## Status (2026-12-18, this session)

All four are **still open**. Nothing here settles a cell. What this notebook adds:

* (b) Four ZFC lemmas (B1–B4) that strongly restrict a witness. Every orderable neighbourhood is
  hereditarily disconnected and zero-dimensional. The witness is regular at *no* point. No point
  can have an ultrafilter-indexed neighbourhood trace unless that ultrafilter is countably
  complete, which rules out every ZFC ultrafilter construction in the library. Also an example (B5)
  shows that "connected, T1, every point has a Cantor-set neighbourhood" is consistent. So any
  impossibility proof must use biconnectedness in an essential, global way.
* (a) Hyperconnected witnesses reduce to an ultrafilter statement (A1). The trace recipe
  {∅} ∪ (ρ ∩ F) can never give a P-space without a measurable cardinal (A2). On a countable index
  set a P-type base for a free ultrafilter is impossible (A3). A structural consequence for
  hyperconnected Lipham P-spaces is in A4.
* (c), (d): short reductions only (C1, D1–D3); no new construction.

Previous findings used here: `p-space-sigma.md` (L1–L4), `homeo-groups.md` (L1–L4),
`strong-rigidity.md`, `rigid.md`.

---------------------------------------------------------------------------------------------------

## (b) locally orderable

Throughout, X is Lipham and locally orderable. N_x denotes an orderable neighbourhood of x, and
U_x = int N_x (an open set containing x).

### B0 (ZFC). A preconnected subset of a linearly ordered space with two points contains two disjoint nondegenerate preconnected subsets.

Let L be a linear order with its order topology, and let C ⊆ L be preconnected with a < b in C.
*Density in C.* There is c ∈ C with a < c < b. Otherwise C ∩ Iio b = C ∩ Iic a. The first set
is relatively open and the second relatively closed, so this set is clopen in C. It contains a
and not b, which contradicts preconnectedness. Applying this twice gives c < c' in C with
a < c < c' < b.
*Halves are preconnected.* Claim: C ∩ Iic c is preconnected. Suppose C ∩ Iic c = P ⊔ Q with P and
Q relatively clopen, both nonempty, and c ∈ Q. Since Q is relatively open and c ∈ Q, P avoids
C ∩ Ioc d c for some d < c. (If c is isolated from the left in C ∩ Iic c, then
P ⊆ C ∩ Iio c holds anyway.) So P ⊆ Iio c, and P is open in C: it is open in C ∩ Iic c and
contained in C ∩ Iio c, which is open in C. P is also closed in C. Its closure in L lies in
Iic c, because Iic c is closed, so a limit point of P in C lies in C ∩ Iic c, and there P is
closed. Hence P is a nonempty proper clopen subset of C, a contradiction.
Symmetrically, C ∩ Ici c' is preconnected. These two sets are disjoint, preconnected, and contain
{a, c} and {c', b} respectively. ∎
Mathlib: `IsPreconnected.Icc_subset` / `IsPreconnected.ordConnected`
(Mathlib/Topology/Order/IntermediateValue.lean:202, needs `OrderClosedTopology`) give the
convexity, which can replace the density step. The halves argument is new (about 60 lines).

### B1 (ZFC). In a biconnected space every orderable subspace is hereditarily disconnected.

Let S ⊆ X carry an order topology, and let C ⊆ S be preconnected in S with two points. Then C is
preconnected in X. B0 gives two disjoint nondegenerate subsets that are preconnected in S, hence
in X. This contradicts `BiconnectedSpace.subsingleton_or_subsingleton`
(Theorems/BiconnectedObstructions.lean:126). ∎ Lean: about 30 lines on top of B0.
So every N_x is hereditarily disconnected. A hereditarily disconnected LOTS is zero-dimensional:
given x ∈ (a, b), the subspace [a, x] is not connected, so it has a jump or a gap. This gives a
clopen initial segment containing a and not x. Do the same on the right and remove both segments.
(Standard. Lean is not needed for the obstruction lemmas below if they are stated with
"hereditarily disconnected" only.)

### B2 (ZFC). X is regular at no point. More precisely: if W ≠ ∅ is open and W ⊆ U_x, then cl W ⊄ N_x.

Suppose cl W ⊆ N_x. Choose y ∈ W. N_x is zero-dimensional (B1), so it has a set W' ∋ y that is
clopen in N_x with W' ⊆ W. W' is open in N_x and contained in U_x, so it is open in X. Its
closure is cl_X W' ⊆ cl W ⊆ N_x. Also cl_X W' ∩ N_x = cl_{N_x} W' = W'. So cl W' = W', and W' is
clopen in X. W' is nonempty, and W' ≠ X because W' is hereditarily disconnected while X is
connected and nondegenerate. This contradicts connectedness. ∎
Corollaries:
* No point of X has a closed neighbourhood inside N_x. In particular X is not regular at any
  point. This generalises the known "regular Lipham spaces are not locally orderable"
  (`LeafBundle022.connectedLocal`, `zeroDimensional`).
* For each open W with ∅ ≠ W ⊆ U_x that is closed in N_x, ∂W ≠ ∅ and ∂W ⊆ X ∖ N_x.
* X is not hyperconnected, and no nonempty open subset is (since int N_x is Hausdorff).
* Generic points (homeo-groups.md L1) do not exist in X. If e were generic, pick disjoint
  nonempty open V, V' ⊆ U_e ∖ {e} (U_e is Hausdorff with at least 3 points). Then V ∪ {e} and
  V' ∪ {e} are neighbourhoods of e, and their intersection {e} is a neighbourhood, so e would
  be isolated.
Lean: about 60 lines, given B1 and zero-dimensionality. The library's
`LeafBundle022.zeroDimensional` may already cover the chart step.

### B3 (ZFC; the chain lemma). Ultrafilter traces at points of a LOTS are countably complete.

Let L be a LOTS (a GO-space works too), x ∈ L, φ : L ∖ {x} → I any map, and 𝒰 an ultrafilter on I.
Suppose that (i) φ(V ∖ {x}) ∈ 𝒰 for every neighbourhood V of x, and (ii) every A ∈ 𝒰 contains
φ(V ∖ {x}) for some neighbourhood V of x. Then 𝒰 is countably complete. So 𝒰 is principal unless
|I| is at least a measurable cardinal, and principal in L.
*Proof.* For a < x put L_a = φ((a, x)), and for b > x put R_b = φ((x, b)). If there is no a < x,
or x has an immediate predecessor, set L ≡ ∅, and dually for R. The sets L_a decrease as a
increases, and the R_b decrease as b decreases. The basic neighbourhoods (a, b) give
φ((a,b) ∖ {x}) = L_a ∪ R_b, which lies in 𝒰 by (i).
If some L_{a₀} ∉ 𝒰, then for every b and every a ≥ a₀ we have L_a ∉ 𝒰, so R_b ∈ 𝒰. By (ii) the
chain {R_b} is then a base of 𝒰. Otherwise every L_a ∈ 𝒰. If also some R_b ∉ 𝒰, then {L_a} is a
base. If all R_b ∈ 𝒰, then L_a ⊆ L_a ∪ R_b shows that {L_a} is a base again. In every case 𝒰
has a base that is a ⊆-chain, indexed by one side of x and of cofinality λ.
* If λ > ω: for A_n ∈ 𝒰 choose chain members inside the A_n. A common later member lies in all
  of them, so ⋂ A_n ∈ 𝒰.
* If λ = ω: there is a decreasing base B_0 ⊇ B_1 ⊇ …. If it were not eventually constant, pick
  i_k ∈ B_{n_k} ∖ B_{n_{k+1}} along a strictly decreasing subsequence. Then neither
  {i_k : k even} nor its complement contains a B_m, a contradiction. So 𝒰 is generated by one
  set, hence principal.
* λ = 1 (an immediate neighbour) would put ∅ in 𝒰, which is impossible. ∎
*Use.* In every ZFC Lipham construction in the library (free ultrafilter topology, ultrafilter
attachments, bridge trees, the thin-rim and thin-bridge trees, uniform-ultrafilter spaces), some
point has neighbourhoods whose trace on an index set of pieces is a free ultrafilter on ω or on
ω₁. B3 shows that no such point has an orderable neighbourhood without a measurable cardinal.
Even with a measurable cardinal, it would need a countably complete ultrafilter. So none of
these mechanisms can produce (b). Lean: about 120 lines, and optional; it is an obstruction to
methods, not a theorem about the cell.

### B4. Sanity example (ZFC): connected T1 spaces all of whose points have Cantor-set neighbourhoods exist.

Let C be the Cantor set, and enumerate its nonempty proper clopen sets K_m. Pick c_m ∈ K_m and
d_m ∉ K_m. Let X = C ⊔ {p_m : m ∈ ℕ}. The base consists of the open subsets of C, together with
the sets {p_m} ∪ (B(c_m, r) ∖ {c_m}) ∪ (B(d_m, r) ∖ {d_m}) for r > 0.
* T1: c_m ∉ any basic neighbourhood of p_m, and no open subset of C contains p_m.
* Each p_m has a neighbourhood that is compact, metrizable, zero-dimensional and crowded, hence a
  Cantor set: take clopen balls with r small. It is Hausdorff, since a point z ≠ c_m of a
  punctured ball is separated from p_m by a smaller radius. A compact subset of ℝ is a LOTS in
  its subspace topology (the order topology is coarser, Hausdorff, and the subspace topology is
  compact), so every point has an orderable neighbourhood.
* Connected: let A be clopen. Then A ∩ C is clopen in C. If A ∩ C = K_m, then p_m ∈ A forces
  d_m ∈ cl A = A, and p_m ∉ A forces c_m ∈ cl(X ∖ A). Both are impossible, so A ∩ C ∈ {∅, C}.
  Since C is dense, A ∈ {∅, X}.
So local zero-dimensionality, T1 and connectedness are compatible. A ZFC proof of "no Lipham
space is locally orderable" must use biconnectedness globally, beyond B1–B3. I have not checked
whether such "join spaces" (C plus join points, possibly uncountably many, chosen by a CH
recursion) can be made biconnected. In them C is open and dense, P = X ∖ C is closed discrete,
and every nondegenerate connected set must contain join points. **This is the most concrete
YES route for (b)** (CH, Miller-style: enumerate potential separations and add or withhold join
points). The worry is that adding joins makes *both* sides of a partition more connected. I
expect a NO proof instead, if one exists, to use B2: every small open set has boundary points
outside its chart, and one would need to build two disjoint connected sets out of these
boundaries. Neither is done.

---------------------------------------------------------------------------------------------------

## (a) P-space

Known (p-space-sigma.md): a Lipham P-space is σ-connected (L1) and not regular (L2), and with no
measurable it is a countable union of proper closed sets (L3). A measurable cardinal gives one (L4).

### A1 (ZFC). Hyperconnected case: the "somewhere-open" ultrafilter.

Let X be T1, hyperconnected (nonempty open sets pairwise meet), without isolated points, and
irresolvable. Put 𝒰 = {A : int A ≠ ∅}.
* 𝒰 is an ultrafilter. For any A, irresolvability makes one of A, X ∖ A non-dense, so the other
  has nonempty interior. Two disjoint sets cannot both have nonempty interior (hyperconnected).
  For A, B ∈ 𝒰, int(A ∩ B) = int A ∩ int B ≠ ∅.
* 𝒰 is free, since there are no isolated points.
By homeo-groups.md L3, a hyperconnected T1 space is biconnected iff it is irresolvable and every
proper closed set is hereditarily disconnected. So every hyperconnected Lipham space carries this
free ultrafilter, and τ ∖ {∅} ⊆ 𝒰 is cofinal in 𝒰. If X is also a P-space, then 𝒰 is
countably complete iff every countable family of nonempty open sets has nonempty intersection. In
L (no measurable) it is not, so there are nonempty open G_0 ⊇ G_1 ⊇ … with ⋂ G_n = ∅.

### A2 (ZFC). The trace recipe never gives a P-space without a countably complete ultrafilter.

Let ρ be a T1 topology that is not hyperconnected, let F be a free ultrafilter such that every
F-set has F-large ρ-interior (rigid.md §6, condition (*)), and put σ = {∅} ∪ (ρ ∩ F). If σ is a
P-space, then F is countably complete.
*Proof.* Suppose F is not countably complete: A_n ∈ F with ⋂ A_n ∉ F. Shrink to decreasing A_n
with ⋂ A_n = ∅ (subtract ⋂ A_n, which is not in F). By (*) choose decreasing σ-open V_n ⊆ A_n
in F, so ⋂ V_n = ∅. ρ is not hyperconnected, so there is a nonempty ρ-open O ∉ F: take two
disjoint nonempty ρ-open sets, at most one of which is in F. Each V_n ∪ O is ρ-open and in F,
so σ-open. But ⋂_n (V_n ∪ O) = O, which is nonempty and not in F, hence not σ-open. ∎
So none of the ZFC ultrafilter-trace Lipham spaces, and no space of this form, is a P-space in L.
Lean: about 50 lines, if wanted as a library obstruction.

### A3 (ZFC). No free ultrafilter on a countable set has a cofinal base 𝒮 closed under unions and nonempty countable intersections.

Let 𝒮 ⊆ p be such a base, with p free on a countable set I and I ∈ 𝒮. For i ∈ I put
M_i = ⋂{S ∈ 𝒮 : i ∈ S}. Because I is countable, this is a countable intersection, nonempty since
it contains i, so M_i ∈ 𝒮 ⊆ p. Every S ∈ 𝒮 is ⋃_{i∈S} M_i. Cofinality: each A ∈ p contains some
S ∈ 𝒮, hence some M_i. So {M_i} is a countable base of p, and p is principal (proof as in B3,
λ = ω). ∎
*Consequence for (a).* A Lipham P-space cannot be obtained as a topology on a countable index set
lifted fibrewise, and indeed X is uncountable with every countable set closed discrete. It also
explains why the measurable-cardinal example (L4) has no countable analogue.

### A4 (ZFC). Structure of a hyperconnected Lipham P-space, when the ultrafilter 𝒰 of A1 is not countably complete.

Take G_n as in A1. Put T_{−1} = X ∖ G_0 and T_n = G_n ∖ G_{n+1}, a partition of X, and let
π : X → {−1} ∪ ℕ be the index map. Then:
1. p := π_*𝒰 = {S : int ⋃_{n∈S} T_n ≠ ∅} is a **free** ultrafilter on ω. If int T_n ≠ ∅, that
   open set misses the nonempty open G_{n+1}, against hyperconnectedness.
2. For each x the neighbourhood filter 𝒩_x is countably complete (P-space). So π_*𝒩_x is a
   countably complete filter on a countable set, hence principal, generated by
   M_x = {m : x ∈ cl T_m}. M_x ∈ p, and π(x) ∈ M_x.
3. Hence every point lies in cl T_m for p-many m. For S ∈ p, ⋃_{m∈S} cl T_m = X. This set is
   closed (P-space), and so it is a cover by countably many closed sets cl T_m ⊆ X ∖ G_{m+1}.
I could not turn this into a contradiction: A3 needs {M_x} to be countable, and here it is
indexed by the uncountable X. Attempts at a construction (X = ⋃ T_n with T_n = ω₁ × {n}, point
neighbourhoods {x} ∪ ⋃_{m∈M_x} (ω₁-tail of T_m)) fail at coherence: openness forces
M_y ∖ {π(y)} ⊆ M_x for co-countably many y in each T_m. With uncountably many x this pushes M_y
towards a non-p set. A ⊆*-tower (P-point under CH) only gives ⊆*. I think this coherence problem
is the real obstruction, but it is not proved.

**(a) verdict:** open. Plausible conjecture (unverified): in L there is no biconnected T1 P-space.
The hyperconnected case reduces to the coherence problem above.

---------------------------------------------------------------------------------------------------

## (c) uniquely homogeneous

### C1 (ZFC, reductions; all short)
* Identify X with G = Homeo(X) through g ↦ g(e). Then the homeomorphisms are exactly the left
  translations. A right translation r_a is continuous only if a is central (it is then a
  homeomorphism sending e to a, so it equals l_a). If inversion is continuous, it is a
  homeomorphism fixing e, so it is the identity, and G is Boolean. (homeo-groups.md already has
  this for topological groups.)
* Excluded witnesses (previous notes): generic points (all transpositions are homeomorphisms);
  Hausdorff locally connected spaces (L4, so not van Mill's group); filter topologies and
  ultrafilter attachments. B2 also shows that a locally orderable witness, if any, is regular at
  no point.
* Constructive route (not attempted): a biconnected **Boolean** subgroup of a path-connected
  Boolean Polish group, for example the measure algebra with the Fréchet–Nikodym metric or
  L⁰(ℤ/2). It would be built under CH with a van Mill-style diagonalisation that kills all
  non-translation homeomorphisms between G_δ extensions, as in
  `content/spaces/biconnected-plane-power-group` combined with van Mill's technique. Research
  scale.
**(c) verdict:** open.

## (d) countable endomorphisms

* D1 (ZFC). A witness is countable: the constant maps inject X into C(X, X).
* D2 (ZFC, previous). A countable Lipham space is not functionally Hausdorff, so it is not regular
  (countable regular spaces are Lindelöf, hence normal and Tychonoff).
* D3 (ZFC). A witness has no infinite family of pairwise disjoint "twin pairs" {x_n, y_n} for
  which every product of the transpositions (x_n y_n) is a homeomorphism. There would be 2^ℵ₀
  such products. This covers generic points and every F-trace space on ω with infinitely many
  ρ-isolated points (homeo-groups.md L3 recipe).
* Route (not attempted): a countable hyperconnected σ = {∅} ∪ (ρ ∩ F) with ρ countable, crowded,
  zero-dimensional and submaximal. Condition (*) then holds automatically: in a submaximal space
  A ∖ int A is closed discrete and nowhere dense, so int A ⊇ A ∩ (dense open) ∈ F once F extends
  the dense-open filter. So σ is a countable Lipham space with no ρ-isolated points (checked in
  this session, informal). Self-maps of σ would then have to be killed by building F (and
  possibly ρ) by a CH recursion of length ω₁ against all 𝔠 maps ω → ω. Plausible, but not done.
  Note that it gives a *countable Lipham space without generic points* in ZFC, assuming van
  Douwen's countable crowded zero-dimensional maximal spaces (ZFC). Check this independently
  before relying on it.
**(d) verdict:** open.

---------------------------------------------------------------------------------------------------

## Resume here

1. Most promising YES: (d) via the submaximal σ-space plus a CH diagonalisation of F, and (b)
   via CH "join spaces" (B4). Most promising NO: (a) in L via the coherence problem (A4).
2. Lean-ready now (ZFC, small model): B0, B1, B2 (about 150 lines in total), A2 (about 50
   lines). B3 is optional. Put them in `lean/TopologyByExample/Wip/` first.
3. Needs an independent check: B2's corollary list, A4 items 1–3, and the submaximal claim in (d).

This notebook was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
