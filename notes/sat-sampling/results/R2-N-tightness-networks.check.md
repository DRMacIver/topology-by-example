# Referee report: R2-N-tightness-networks.md

Definitions were checked against `content/properties/*.md` (anticompact, gdelta-space, locally-countable,
sigma-locally-finite-network, sigma-locally-finite-k-network, countable-pi-weight, k1/k2-hausdorff, kc-space,
k1/k2-space, countable-dense-homogeneous, homogeneous, finitely-many-orbits, open-orbits, paracompact,
strongly-paracompact, realcompact, hereditarily-realcompact, linearly-orderable, locally-compact,
core-compact, nowhere-locally-compact, countable-spread, k-omega-3-space, gdelta-points, omega-bounded,
sigma-locally-compact, embedded-arc-connected, well-based, compact-open-basis, locally-path-connected,
scattered, and the homotopy pages acyclic, rationally-acyclic, aspherical, finite-fundamental-group,
simply-connected, unique-path-class, finitely-generated-homology, trivial-first-homology,
torsion-free-homology, cardinality-c). Every property page used here has no built-in separation axiom
except realcompact (a closed subspace of some R^J, so Tychonoff).

## Claim 0: X(Z) for Z = bing-example-h. Confirmed (ZFC)

- Topology: closed under unions (a nonempty V_i already forces a cofinite E_i) and finite intersections
  (if V_1 ∩ V_2 is nonempty, both E_i are cofinite). Z is a closed subspace with its own topology (traces
  are exactly the V; D is open).
- Recorded values: `bing-example-h/countable-tightness.md` is false, and `perfectly-normal.md` is true, so
  Z is a G_δ space (`perfectly-normal-implies-gdelta-space`). Z is T1: non-distinguished points are
  isolated, and a spike N(p,F,n) with n ≥ y(∅) misses y and contains no other distinguished point. Z has
  more than two points.
- Tightness, π-base, separability: checked. The witness A ⊆ Z keeps its closure.
- G_δ space: the list of closed sets is right. Type (i) uses C = ∩V_n with every V_n nonempty, and type (ii)
  uses the open sets Z ∪ (D∖{d}). Checked.
- Not KC, not k1-Hausdorff, not k2-Hausdorff: checked. D ∪ {z} is compact, and its closure is all of X(Z)
  because no type-(i) set contains D. The maps on ω+1 are continuous because d_n → z and d_n → z'.
- Not CDH: a homeomorphism preserves the set D of isolated points, so it cannot carry D onto D ∪ {z}.
  Checked.
- T1 (types (i) with C = {z} or C = ∅), not T2, nontrivial convergent sequence, not anticompact: checked.

Bing's Example H is a ZFC construction. Everything is in ZFC.

## Claims 1–3: open (σ-compact, Menger, core-compact). Partial lemmas confirmed

- Lemma 1: each open set is a countable union of closed, hence Lindelöf, sets. Lindelöfness of every open
  subspace gives hereditary Lindelöfness. Correct. σ-compact, σ-relatively compact (as defined on its page),
  Menger and Markov Menger all imply Lindelöf.
- Lemma 2: correct.
- Lemma 3: each closed F_n ⊆ V with V ≪ X is compact (add X∖F_n to a cover). If A witnesses uncountable
  tightness at x, then A ∩ V witnesses it inside the open σ-compact G_δ subspace V. Correct.
- Lemma 4: I checked the topology. 𝒦 is closed under finite unions (union of the F's and of the C's) and
  under closed subsets. x is not in the closure of any countable C: use K = cl_A C. x is in the closure of
  A, since otherwise R_m = cl(C ∩ R_m) for some m ∉ F, which would make R is separable. The closed sets are
  the members of 𝒦 and the sets {x} ∪ F. Members of 𝒦 are G_δ in A (a countable sum of G_δ spaces is one),
  and A is open in X. For a set {x} ∪ F, the pieces F_{m,j} lie in R × {m}, so they belong to 𝒦, and
  X∖F_{m,j} is open. X is σ-compact. Correct, in ZFC.

## Claims 4–6: Theorem N2. Confirmed (ZFC)

I read `theorems/sequentially-discrete-hereditarily-lindelof-implies-anticompact.md`. Sequential
discreteness enters only through fact (a), and (a) is derived there from "an injective sequence that
converges". So (a) holds under "no nontrivial convergent sequence". Fact (b) and the Zorn argument use only
(a), compactness of K and hereditary Lindelöfness of K. The property "no injective convergent sequence"
passes to K. Nothing uses T1: the final step only needs p ∉ F∖U.

Trying to break it: a countable cofinite space is compact and hereditarily Lindelöf, but it has convergent
injective sequences, so it is consistent with the theorem.

- σ-LF network: traces on a compact K form a σ-LF network of K. A locally finite family of nonempty sets in
  a compact space is finite. So K has a countable network, hence is hereditarily Lindelöf. Correct.
- Locally countable: compact sets are countable, hence hereditarily Lindelöf. Correct.

## Claim 7: closed extension of the countable ultrafilter space. Confirmed (ZFC)

Anticompactness of A: correct (one of the two infinite halves is not in u). Uncountable π-weight: the
chosen points a_n, b_n are distinct across all n, and the sets {a_n} and {b_n} are disjoint, so one is not
in u. The family member X lies in no member of u. Correct. k-network: a compact set in X avoiding p is a
compact subspace of A, so it is finite. Correct. Compactness, ω-boundedness, σ-local compactness: correct.
Sequential compactness is immediate even without the recorded theorem, because every sequence converges to
p. Countable, T0, not T1: correct.

## Claims 8–9: N4a. Confirmed (ZFC)

The paracompact page assumes no Hausdorffness, so the proof uses exactly the stated definition. Each member
of the refinement is countable because it refines the cover by countable open sets. The singleton families
𝒩_n are locally finite, and their union is all singletons, which is a network. A star-finite open
refinement is locally finite. Correct.

## Claim 10: the long rational ray L. Confirmed with repair (ZFC)

- Locally countable, first countable, T2, LOTS, not paracompact: checked. Not paracompact also follows
  from claim 8 together with the next point.
- No σ-LF network: M is closed. A point (α,q) with q > 0, or with α a successor, has an interval
  neighbourhood missing M. Traces of intervals at (λ,0) are the sets (β,λ] ∩ M, and points of M with a
  predecessor in M are isolated, so M ≅ ω_1. ω_1 has no σ-LF network: this is derived, not stored. ω_1 is
  countably compact (ω-bounded), so `countably-compact-sigma-locally-finite-network-implies-countable-network`
  would give a countable network, and with it separability. But countable subsets of ω_1 are bounded.
  Traces of a σ-LF network form one on a subspace. Correct.
- Homogeneity: the I_α are clopen, countable, densely ordered and without isolated points. Correct.
  **Repair:** the step "≅ ℚ by Sierpiński's theorem" rests on a citation. (The repository's
  `sierpinski-theorem` is a different theorem, about continua.) Replace it with Cantor's back-and-forth
  theorem (any two countable dense linear orders without endpoints are isomorphic; Mathlib
  `Order.iso_of_countable_dense`), as follows.
  (1) Every point other than (0,0) has a clopen convex neighbourhood bounded by two irrational cuts. That
  neighbourhood is a countable dense order without endpoints, so it is order-isomorphic, hence
  homeomorphic, to ℚ.
  (2) Two distinct points can be put in disjoint such pieces, since an irrational cut lies between them.
  Swapping the two pieces by a homeomorphism that sends x to y (ℚ is homogeneous by translation) and fixing
  the rest is a homeomorphism of L.
  (3) (0,0) has the clopen neighbourhood [(0,0),(0,s)) ≅ [0,s) ∩ ℚ. This space is homeomorphic to ℚ:
  pick irrationals u_n ↓ 0 and write [0,s) ∩ ℚ = {0} ⊔ ⨆_n C_n, where the C_n are the irrational-cut
  intervals between consecutive u_n. Write ℚ = {0} ⊔ ⨆_n B_n with B_n = (s_{n+1},s_n) ∪ (−s_n,−s_{n+1})
  (B_0 the outside part). Each C_n and each B_n is ≅ ℚ, using ℚ ⊔ ℚ ≅ ℚ by splitting at an irrational.
  The map fixing 0 and matching C_n with B_n carries the neighbourhood base {0} ∪ ⨆_{n≥N} of one space onto
  that of the other.
  So (0,0) also has a clopen neighbourhood ≅ ℚ, and (2) applies to every pair of points. One orbit, so
  finitely many orbits and open orbits.

## Claims 11–12: open. Partial statements confirmed

Hereditarily realcompact spaces are Tychonoff by the realcompact page. Claim 8 forbids paracompactness. On
regular Hausdorff spaces, "σ-space" and "σ-LF network" are equivalent by the recorded theorems
`regular-hausdorff-sigma-locally-finite-network-implies-sigma-space` and
`sigma-space-implies-sigma-locally-finite-network`. The round-1 result used is ROUND1 l.151/199
(completely regular submetrizable spaces of non-measurable cardinality are realcompact).

## Claim 13: open. Partial statement confirmed with repair

"Locally Lindelöf paracompact spaces are sums of Lindelöf clopen subspaces" is cited, not proved.

**Repair (specialised to local countability, no separation axiom needed):** take a locally finite open
refinement 𝒱 of the cover by countable open sets. A countable V ∈ 𝒱 meets only countably many members,
because each of its points has a neighbourhood meeting finitely many. So 𝒱 is star-countable. The
components of the graph "V meets W" are countable, their unions are open, pairwise disjoint and cover X, so
each is a countable clopen set. A countable Tychonoff space is submetrizable, and so is a sum of such
spaces. The Lindelöf case is correct: a locally countable Lindelöf space is countable.

## Claim 14: N5c, |X| ≤ ℵ1. Confirmed (ZFC)

I checked the argument in full.
- The V_x can be taken open (the interior of a countable neighbourhood).
- The recursion is possible: the union of fewer than ℵ2 countable sets has at most ℵ1 points.
- The chosen points are distinct, and x_α ∉ V_{x_β} for β < α.
- B_α = {β < α : x_β ∈ V_{x_α}} is countable, so a colour in ω_1 avoiding the colours of B_α exists.
- ℵ2 is regular, so some colour class S has size ℵ2.
- For distinct α, γ in S: if γ < α, then x_γ ∉ V_{x_α} by the colouring. If γ > α, then x_γ ∉ V_{x_α} by
  the recursion.

So {x_γ : γ ∈ S} is discrete of size ℵ2, contradicting countable spread. No separation axiom is used.
Hereditarily separable spaces have countable spread, and ℵ1 ≤ 𝔠. Correct.

## Claim 15: countable-branch-space × [0,𝔠⁺]. Confirmed (ZFC)

Recorded values: countable-branch-space is core-compact and nowhere locally compact (both lean), and
countable. closed-ordinal-c-plus is compact (lean), and Hausdorff as a LOTS, so its points have bases of
compact neighbourhoods.
- Product lemma: correct. Boxes suffice, because V' ≪ U ⊆ W gives V' ≪ W.
- Nowhere local compactness: by projection. Correct.
- Hereditary transfer and the failures in Y: correct. In particular, a σ-LF network of a compact space is
  countable, and a countable network gives (hereditary) separability.
- |B × Y| = 𝔠⁺ > 𝔠.

## Claim 16: N7. Confirmed (ZFC)

Claim 5 together with `anticompact-sigma-locally-finite-network-implies-sigma-locally-finite-k-network`
(recorded, lean).

## Claim 17: [0,ω_1] ⊕ ℕ. Confirmed (ZFC)

k_{ω,3} with K_n = [0,ω_1] ∪ {0,…,n}. Not ω-bounded, because ℕ is closed and not compact. {ω_1} is not
G_δ. T2, σ-compact, locally compact. All correct.

## Claim 18: uniform-cone-cocountable-reals. Confirmed (ZFC)

`operators/uniform-cone.md`: open sets are product-open on the cylinder, plus a strip {v} ∪ X × (0,ε)
around v. The copy X × {1} is homeomorphic to X.

Z (cocountable ℝ) is hereditarily Lindelöf: one cocountable member covers all but countably many points.
Z is not countably tight: 0 ∈ cl(ℝ∖{0}), while countable sets are closed.

The hereditary Lindelöf argument by rational intervals J is correct: every point of a box lies in a box
chosen for some J ⊆ I_i. Adding v keeps every open subspace Lindelöf.

Arcs: {x,y} is discrete because Z is T1, and every open set containing v contains {v} ∪ {x,y} × (0,ε). So
one segment, or two segments glued at v, is homeomorphic to an interval. Not T2 is inherited from Z × {1}
(matching `t2.md`).

## Claim 19: Khalimsky fan. Confirmed (ZFC)

- Topology and the base B(f) (f odd): checked. Each ray is a subspace with the Khalimsky topology.
- κ is continuous: the preimage of {n} (n odd) is (n−½,n+½), and the preimage of {n−1,n,n+1} (n even) is
  (n−3/2,n+3/2).
- The path p stays in [m,∞) × {i} ⊆ B(f) and is continuous at 0.
- Scattered: correct.
- No compact open set contains ∞: a minimal neighbourhood of an even point (g(i)±1,i) can contain
  (g(i),i), but every cover member other than B(g+2) ∩ W lies in one ray, and so contains at most one of
  the points (g(i),i). The argument holds.
- Not well-based: the f_ξ form a nondecreasing chain, cofinal in (ω^ω, ≤). The three cofinality cases are
  correct.
- Countable, T0, not T1: correct. Not first countable follows from not well-based.

## Claim 20: Poincaré homology sphere minus a ball. Confirmed (ZFC)

- Perfectness of the binary icosahedral group: if −1 ∉ [G,G], then [G,G] ≅ A_5, which needs an involution
  other than −1, and SU(2) has none. Correct.
- The action is free and orientation preserving. π_1 = G, and H_1 = 0.
- H_2(P) ≅ H^1(P) = Hom(H_1, ℤ) = 0.
- In the Mayer–Vietoris sequence, H_3(P) → H_2(S²) is an isomorphism, so H_3(X) = H_2(X) = 0, and
  H_1(X) ≅ H_1(P) = 0.
- X is path connected with π_1 ≅ G at every basepoint, finite and nontrivial.

This matches the acyclic page (reduced integral homology vanishes) and finite-fundamental-group (every
basepoint). The proof uses standard textbook algebraic topology (van Kampen, Poincaré duality,
Mayer–Vietoris), not literature claims.

## Claim 21: ℝP^∞. Confirmed (ZFC)

The cellular boundaries d_k = 1 + (−1)^k give H_{odd} = ℤ/2 and H_{even ≥ 2} = 0. With ℚ the
multiplication-by-2 maps are isomorphisms, so ℝP^∞ is rationally acyclic. It is not acyclic, and its
homology is not finitely generated (nonzero in infinitely many degrees, against the "H_n = 0 for n ≥ N"
clause). It is aspherical via the covering S^∞, and has cardinality 𝔠. All match the pages.

## Claim 22: ℝP^∞ × indiscrete I, |I| = 2^𝔠. Confirmed (ZFC)

The homotopy H((x,i),t) is (x,i) for t < 1 and (x,i_0) at t = 1. It is continuous because the first
coordinate is the projection and every map into an indiscrete space is continuous. So the inclusion at
i_0 and the projection are inverse homotopy equivalences, and homology is unchanged. π_n at every basepoint
(x,i) is π_n(ℝP^∞,x) × π_n(I,i), and I is contractible, so the space is still aspherical.

Cardinality 2^𝔠 ≠ 𝔠.

## Claim 23: countable CW wedge of M(ℤ/2,2). Confirmed with repair (ZFC)

Cellular homology of the CW wedge: H̃_* is the direct sum, so H_1 = 0, H_2 = ⊕ℤ/2 (not finitely
generated), H_3 = 0, and the space is rationally acyclic. It is simply connected by van Kampen, since the
wedge point has contractible open neighbourhoods in a CW complex.

**Repair:** the JSON value "aspherical: false" is not argued in the file. By Hurewicz (the space is simply
connected), π_2 ≅ H_2 = ⊕ℤ/2 ≠ 0.

## Claim 24: S² × ℝ^ω. Confirmed (ZFC)

ℝ^ω is contractible (straight-line homotopy), so S² × ℝ^ω ≃ S². It is simply connected, so it has a
unique path class. H_2 = ℤ, so it is neither acyclic nor rationally acyclic.

It is not locally compact: a compact neighbourhood would project into some coordinate as a compact set
containing ℝ. It is not core-compact: it is Hausdorff, hence sober, and a quasi-sober core-compact space is
locally compact (ROUND1 l.28). T2.

## Claim 25: circle ⊕ ℝP² ⊕ arens-fort-space. Confirmed (ZFC)

π_1 = ℤ at a point of the circle, and ℤ/2 ⊆ H_1. Arens–Fort is not k1 and not k2; neither value is stored,
but both follow from the stored values. It is anticompact (stored) and T2, so every subset meets compact
sets in finite, hence closed, sets. For the k2 test, images of compact Hausdorff spaces are finite, so
every preimage is a finite union of closed fibres. But Arens–Fort is not discrete. The clopen-summand
transfer is correct.

```json
[
 {"index": 0, "verdict": "confirmed", "note": "All 12 values checked; Z=Bing H is perfectly normal (G-delta space), T1, not countably tight (recorded)", "zfc": true},
 {"index": 1, "verdict": "confirmed", "note": "Open; Lemmas 1, 2, 4 (row construction) verified", "zfc": true},
 {"index": 2, "verdict": "confirmed", "note": "Open; Menger implies Lindelof reduction verified", "zfc": true},
 {"index": 3, "verdict": "confirmed", "note": "Open; Lemma 3 (core-compact G-delta reduces to an open sigma-compact subspace) verified", "zfc": true},
 {"index": 4, "verdict": "confirmed", "note": "Recorded proof uses sequential discreteness only via fact (a), which holds without nontrivial convergent sequences; no T1 used", "zfc": true},
 {"index": 5, "verdict": "confirmed", "note": "Locally finite families in compact spaces are finite, so compact subspaces have countable networks", "zfc": true},
 {"index": 6, "verdict": "confirmed", "note": "Compact subsets are countable, hence hereditarily Lindelof", "zfc": true},
 {"index": 7, "verdict": "confirmed", "note": "All values checked; sequential compactness is trivial since every sequence converges to p", "zfc": true},
 {"index": 8, "verdict": "confirmed", "note": "Singletons network from a locally finite refinement; the paracompact page has no T2", "zfc": true},
 {"index": 9, "verdict": "confirmed", "note": "Star-finite open refinements are locally finite", "zfc": true},
 {"index": 10, "verdict": "repaired", "note": "Sierpinski citation replaced by Cantor back-and-forth: clopen copies of Q around every point (including the minimum via [0,s) cap Q = Q), then swap; no sigma-LF network via the closed copy of omega_1 (derived from countably compact + sigma-LF => countable network)", "zfc": true},
 {"index": 11, "verdict": "confirmed", "note": "Open; partial statements (Tychonoff, not paracompact by claim 8) verified", "zfc": true},
 {"index": 12, "verdict": "confirmed", "note": "Open; equivalence with no sigma-LF network for regular T2 spaces via recorded theorems", "zfc": true},
 {"index": 13, "verdict": "repaired", "note": "Open; the cited decomposition of paracompact locally countable spaces is replaced by a star-countable component argument", "zfc": true},
 {"index": 14, "verdict": "confirmed", "note": "Right-separated omega_2-sequence plus omega_1-colouring checked in full; no separation axioms", "zfc": true},
 {"index": 15, "verdict": "confirmed", "note": "Product lemma for core-compactness verified; [0,c+] embeds and fails the four properties; cardinality c+", "zfc": true},
 {"index": 16, "verdict": "confirmed", "note": "Claim 5 plus the recorded anticompact + sigma-LF network theorem", "zfc": true},
 {"index": 17, "verdict": "confirmed", "note": "All values checked", "zfc": true},
 {"index": 18, "verdict": "confirmed", "note": "Hereditarily Lindelof proof and embedded arcs checked against the uniform-cone topology", "zfc": true},
 {"index": 19, "verdict": "confirmed", "note": "Topology, paths via kappa, scattered, no compact open neighbourhood of infinity, not well-based (cofinality cases) all verified", "zfc": true},
 {"index": 20, "verdict": "confirmed", "note": "Standard algebraic topology; perfectness of the binary icosahedral group and the Mayer-Vietoris computation checked", "zfc": true},
 {"index": 21, "verdict": "confirmed", "note": "Cellular homology and asphericity match the page conventions", "zfc": true},
 {"index": 22, "verdict": "confirmed", "note": "The projection from the product with an indiscrete factor is a homotopy equivalence (maps into indiscrete spaces are continuous); pi_n at every basepoint unchanged", "zfc": true},
 {"index": 23, "verdict": "repaired", "note": "aspherical=false was unargued: Hurewicz gives pi_2 = H_2 = (Z/2)^(omega), nonzero", "zfc": true},
 {"index": 24, "verdict": "confirmed", "note": "Homotopy equivalent to S^2; not locally compact; not core-compact via Hausdorff => sober and ROUND1", "zfc": true},
 {"index": 25, "verdict": "confirmed", "note": "Arens-Fort not k1/k2 follows from anticompact + T2 + not discrete; summand transfer checked", "zfc": true}
]
```


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
