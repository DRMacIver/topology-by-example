# Referee report: R2-L-weak-separation.md

All definitions checked against `content/properties/*.md`. Recorded values used: two-limit-lattice
(T1, semiregular, compact, diagonal converges to both limits), converging-sequence-non-hausdorff
(T1, semiregular, not locally Hausdorff), arens-fort-space (T2, anticompact), arens-space
(countable, zero-dimensional, not Fréchet–Urysohn), real-projective-plane (not dim ≤ 1, rationally
acyclic), theorems `closed-retracts-implies-t1`, `kc-implies-unique-sequential-limits`,
`kc-space-implies-weak-hausdorff`, `pseudonormal-countable-implies-normal`,
`normal-less-than-continuum-implies-dim-at-most-one`, `t1-pseudonormal-implies-regular`,
`t2-implies-semi-hausdorff`. Semi-Hausdorff for the recorded semiregular spaces follows from
semiregular + T1 (an open set containing x and omitting y contains a regular open set around x).

Side remark: `content/properties/unique-sequential-limits.md` lists "semi-Hausdorff" as an alias of
US, which collides with the distinct property `semi-hausdorff` used throughout this file.

## General facts

- **F1.** Checked. int(A × Y) = int A × Y (a box inside A × Y has first factor inside A), so U × Y
  is regular open. The closed-copy arguments need the other factor to be T1 (so X × {y₀} is closed),
  which holds in every use. k₂-space passes to closed subspaces: correct as stated.
- **F2.** Checked. Every subspace S of X × I has topology pulled back from π(S); closed sets of S are
  saturated, so disjoint closed sets of S have disjoint images. This gives the normality-type
  transfers (normal, completely normal, CWN, shrinking, paracompact, hereditary paracompactness).
  The homotopy equivalence works: s(x) = (x, i₀) is a section, and s∘π ≃ id via
  ((x,i),t) ↦ (x, i for t<1, i₀ at t=1), continuous because every map into I is.
- **F3, F4.** Correct. In F4 note z ≠ ρ(z) because z ∉ R.

## Claims

**0 (Q). Confirmed.** Topology well defined; T1, first countable. cl U_N = {x ≥ N} ∪ {c, r},
interior U_N; balls regular open; so semiregular and semi-Hausdorff. d_k = (k,k) converges to both
ends: not US, hence not KC, not k₂-Hausdorff (the two maps from ω+1), not k₁-Hausdorff, no KC square.
U_N is a Hausdorff neighbourhood of c. Arcs: segments, horizontal ray ∪ {c} (trace of U_N is a
tail), axes ∪ {c, r}; all embedded. Homotopy checked in full: ψ_s(p) is a convex combination of
(s,s) and p, the bound |ψ_s(p) − (s,s)| ≤ (s/m)²·√2(m+s) is right, and the four continuity cases are
correct (at (c,0) the x-coordinate of ψ_s(q) lies between s and q.x, both > N). H₁ maps into the
convex open subspace A, whose subspace topology is Euclidean, so the straight-line contraction
finishes. Homology is a homotopy invariant for arbitrary spaces, so contractible ⇒ acyclic etc.
with no Hausdorff hypothesis. The retraction (x,y) ↦ (max,max), c, r ↦ r is continuous at c
(ρ(U_N) ⊆ V_N) and has non-closed image (c in its closure). Sober: T1 and every irreducible closed
set is a singleton (two Hausdorff-separated points make it reducible; {c, r} is a union of two
closed points). ZFC.

**1 (W). Confirmed.** Walls are a locally finite family of closed sets, so the bases define a
topology. cl U_N = closed strips ∪ {c, r}; edges are not interior (they touch walls) and r is not
interior (V_M contains wall points); so U_N regular open. (m+¾, m+¾) ∈ S_m ∩ T_m converges to both
ends. Closed retracts: I rechecked every step: cl T_n = closed strip ∪ {c} (r ∉ cl T_n since
V_{n+1} misses T_n), and cl T_n ∩ V_M = T_n because the edge lines lie in horizontal walls and
c ∉ V_M; so T_n is clopen in V_M, connectedness of S_m forces ρ(S_m) ⊆ T_n, and continuity at r
gives the contradiction. Not path connected: the last-visit argument is correct ({r} closed, the
components T_n of V_M \ {r} are disjoint open, and a path converging to r must leave each T_n). ZFC.

**2 (two-limit-lattice × [0, ω₁]). Confirmed.** Lattice is semiregular T1 (recorded) hence
semi-Hausdorff; [0, ω₁] is T2; product semi-Hausdorff by F1. KC, k₁, k₂, KC square fail in the
closed copy of the lattice (diagonal converges to both limits). No G_δ-diagonal: in the closed copy
{x₀} × [0, ω₁], since ω₁ is not a G_δ point. ZFC.

**3 (K × [0, ω₁]). Confirmed.** K semiregular T1, not locally Hausdorff (recorded); F1 transfers.
ω₁ ∈ cl[0, ω₁) with no countable subset reaching it gives the failure of countable tightness in the
closed copy {x₀} × [0, ω₁]. ZFC.

**4 (K × Arens–Fort). Confirmed.** Arens–Fort is T2 and anticompact (recorded); a map from compact
Hausdorff L has finite image, so f⁻¹(A) is a finite union of closed fibres; every set passes the
test and the space is not discrete, so not k₂. Closed copy {x₀} × AF gives not k₂, hence not CGWH.
ZFC.

**5 (K × ℚ). Confirmed.** A compact neighbourhood in the product projects to a compact neighbourhood
in ℚ (π open); ℚ has none. ZFC.

**6 (K × D, |D| = 2^c). Confirmed.** Trivial. ZFC.

**7 (Z). Confirmed** (details supplied). Each Q_k is closed in Z and carries the topology of Q; Q_k
\ {o_k} is open. All pairs other than (c_k, r_k) are Hausdorff separated: a neighbourhood of
o_k = 1/k is an interval of B small enough to contain no other 1/j, plus a neighbourhood of the
origin in Q_k; 0 is separated using [0, ε') ∪ ⋃_{1/j<ε'} Q_j. U_N of Q_k has closure inside the open
set Q_k \ {o_k}, so it is regular open in Z. Not locally Hausdorff: each neighbourhood of 0 contains
some Q_j, whose pair c_j, r_j stays inseparable in the subspace. Not US: d_n in Q_k. Embedded arcs:
the pieces (arcs in Q_k from x to o_k: segment, or origin–axis–end, segment of B, arc in Q_j) are
closed in Z and meet only at consecutive endpoints, so the pasted bijection from [0,3] is a closed
map, hence an embedding. ZFC.

**8 (H\*_S = (ℓ² × S)\*). Confirmed.** S is a well-defined Hausdorff, locally path connected space;
E = spine ends has p in its closure and meets every compact set finitely (the cover argument is
right), so S and ℓ² × S are not k-spaces. OPC fact 3 (checked: a cover member containing ∞ leaves
A ∩ C, closed in compact C) gives not KC. OPC facts 1 and 2 (checked, see claim 9) give US and
k₂-Hausdorff. Not T2: ℓ² × S is not locally compact. Rays in a slice ℓ² × {h} avoid a compact C
(C ∩ slice is compact) and converge to ∞; ray ∪ {∞} is an embedded arc (every compact set meets
the ray in a bounded set). Two rays are either disjoint closed rays (union with ∞ is an arc) or in
one slice (broken segment). So every {∞} ∪ (complement of a compact) is connected by embedded arcs.
Locally arc connected at points of ℓ² × S: directly, a basic B × star is arc connected by
{x} × [h,p] ∪ [x,y] × {p} ∪ {y} × [p,k] (an injective path into a Hausdorff space, hence an arc).
ZFC (ω₁ is used only as an index set).

**9 (H\* = (ℓ²)\*). Confirmed** (special scrutiny (a)). Against the exact definition on
`k2-hausdorff.md` (coincidence set of any two maps from a compact Hausdorff K is closed):
the general lemma "X Hausdorff ⇒ X\* k₂-Hausdorff" is correct. If z ∈ cl Z \ Z with f(z), g(z) ∈ X,
disjoint open sets of X (open in X\*) separate. If f(z) = ∞ ≠ g(z), K is regular so a closed
neighbourhood N of z has g(N) ⊆ X; C = g(N ∩ cl Z) is compact in X (X is an open subspace), hence
closed in X, so X\* \ C is open; f⁻¹(X\* \ C) ∩ int N is a neighbourhood of z missing Z (on Z ∩ N,
f = g ∈ C). The file says "misses Z ∩ N"; intersecting with int N is the obvious completion. Both
values ∞ means z ∈ Z. No local compactness is used. US: a sequence converging to x ∈ X is
eventually in X, converges in X, and with x forms a compact L whose complement is a neighbourhood of
∞ avoided by the tail. Not T2 since ℓ² is not locally compact; so not k₁-Hausdorff (H\* itself) and
no KC square. KC: I supplied the proof (the file only says "because ℓ² is a k-space"): a compact
K ∋ ∞ with x ∈ cl(K ∩ ℓ²) \ K gives x_n ∈ K, x_n → x, distinct; cover K by X\* \ L
(L = {x_n} ∪ {x}) and small balls V_n with V_n ∩ L = {x_n}; no finite subcover. Compact K ∌ ∞ is
compact in ℓ², hence closed. Locally path / arc / embedded-arc connected: the direction set
{(u−p)/|u−p|} is compact, the unit sphere of ℓ² is not, so a ray from p misses C; a ray through
p + sv ∈ C would put v in the direction set. Ray ∪ {∞} is an embedded arc; two rays give a broken
segment or an arc through ∞ (disjoint closed rays form a topological sum). {∞} ∪ (ℓ² \ C) is open,
so it is a basic embedded-arc-connected neighbourhood of ∞; balls handle the other points. ZFC.

**10 (open: lpc + US + not locally embedded-arc connected).** Status not checked. The partial remark
"a witness must be non-Hausdorff" rests on the classical theorem that Hausdorff path-connected spaces
are arc connected (not proved in the file), combined with the recorded
`locally-arc-connected-t2-implies-locally-embedded-arc-connected`. The remark about a doubled ∞ is
correct.

**11 (Y). Confirmed.** Topology checked (unions, finite intersections). T1; F is closed, its trace
topology is exactly cocountable (G ∪ D is open for cocountable G), so F is irreducible with no
generic point: not sober (indeed not quasi-sober). Basic neighbourhoods W are regular open
(cl W = F ∪ (W ∩ D); c ∈ C is not interior because W misses D_c). US: the open set
Y \ (C ∪ ⋃ D_c) is correct and forces a convergent sequence into {a} ∪ D_a; D-points are isolated.
KC: K ∩ F finite; K meets only finitely many points outside the columns of K ∩ F (both "one other
column infinitely" and "infinitely many other columns" are excluded by deleting countably many
columns); then Y \ K is open. Compact sets are also Hausdorff (separate the a_i by deleting the
other finitely many columns and stray points), so k₁-Hausdorff and KC square; weak Hausdorff from
KC. Not countably tight: correct. The interchange retraction is continuous (checked case by case)
and has non-closed image. ZFC.

**12 (open: semiregular + not sober + closed retracts).** Status not checked; the remark that a
witness is T1 is the recorded `closed-retracts-implies-t1`; correct.

**13 (Ψ₂). Confirmed.** T1. Every basic neighbourhood is compact and open (for c: the member
containing c leaves finitely many compact convergent sequences {p_m} ∪ A_m), so locally compact and
core-compact (a compact open V ⊆ U satisfies V ≪ U). n ↦ d_{n,n}, ω ↦ c is continuous with r in the
closure of its image: not weak Hausdorff, not CGWH, and d_{n,n} → c, r so not US. Semi-Hausdorff:
inseparable pairs are exactly {c, r}, {p_m, r}, {q_n, c} (p_m and q_n are separated by deleting
d_{m,n}); cl U_N = U_N ∪ {r} ∪ {q_n}, cl({p_m} ∪ A_m) = {p_m} ∪ A_m ∪ {r}, and the added points are
not interior because of the private points b_{n,k} (resp. a_{m,k}); so these sets are regular open
and serve both orders. The retraction onto {d_{n,n}} ∪ {r}: ρ⁻¹(V_N) = all limit points ∪ isolated
points with max index ≥ N, which is open at every p_m, q_n, c, r; preimages of isolated d_{j,j} are
finite sets of isolated points. Image not closed (c). ZFC.

**14 (open: core-compact + not CGWH + closed retracts).** Status not checked; no partial theorem.

**15 (Arens space × I₂). Confirmed** (one step supplied). Arens space is countable, zero-dimensional
and T1, hence regular and Lindelöf, hence normal, and so are all its subspaces: completely normal,
transferred by F2. Not radial: not recorded; supplied here. In a countable T1 space a well-ordered
injective transfinite sequence has countable order type, so it has cofinality ω (giving an ordinary
sequence) or a last element (forcing the limit to be that point); so radial = Fréchet for countable
T1 spaces, and Arens space is not Fréchet (recorded). F2 transfers non-radiality (P radial ⇒ X
radial by projecting). Not sober: not T0. ZFC.

**16 (Baire space × I₂). Confirmed.** ℕ^ℕ is metrizable, nowhere locally compact, paracompact and
CWN; F2 transfers all (a compact neighbourhood in P projects to one in X). ZFC.

**17 (ℝP² × I₂). Confirmed** (special scrutiny (b)). Quasi-sober: irreducible closed sets of P are
π⁻¹ of points, i.e. closures of singletons. dim > 1 transfers (open covers and their orders
correspond). Homotopy claims: P ≃ ℝP² by the explicit section and homotopy in F2, valid without any
separation; so H_*(P; ℚ) is that of ℝP² (rationally acyclic) and π₁(P) = ℤ/2, so no unique path
class. ZFC.

**18 (cofinite-reals × indiscrete-reals). Confirmed.** Every nonempty closed set is uncountable, so
pseudonormal vacuously; R₀ since point closures are fibres. Not regular, not R₁, not semiregular
(only ∅ and P are regular open), not normal, not CWN (two fibres form a discrete family), not
shrinking (any nonempty open set is dense): all checked. Hereditarily paracompact: every subspace is
compact (a nonempty member of a cover contains all but finitely many fibres, each fibre lies in any
open set meeting it). The partial theorem in line 9(a) is correct (R₀ gives cl{x} ∩ F = ∅). ZFC.

**19, 20 (independent: |X| < c + pseudonormal + not normal / not dim ≤ 1). Confirmed, not ZFC**
(special scrutiny (c)). Under CH, |X| < c means countable, so pseudonormal ⇒ normal ⇒ dim ≤ 1 (both
recorded). Under ¬CH, cofinite-naturals × I_{ω₁} has cardinality ω₁ < c, is pseudonormal (nonempty
closed sets uncountable) and not normal. dim > 1 for cofinite ℕ (supplied, since F2 cites it as
recorded and I did not find a record): the cover ℕ \ {1,2}, ℕ \ {0,2}, ℕ \ {0,1} has no two members
covering ℕ, and any three nonempty open sets meet, so no shrinking has order ≤ 2. The witness needs
¬CH and the impossibility needs CH: both claims are marked "zfc": false.

**21 (cofinite-naturals × I₂). Confirmed.** Finite sets are G_δ in cofinite ℕ, so P is a G_δ space;
G_δ subsets of P × P are saturated, the diagonal is not; fibres are distinguishable and have no
disjoint neighbourhoods, so not R₁. (Note cofinite ℕ itself does have a G_δ diagonal, so the
indiscrete factor is essential.) ZFC.

**22 (G↑). Confirmed with repair.** The open sets do form a topology (up-sets of a chain are
nested). The ordered group, the bound −e_β, homogeneity, countable compactness, countable
metacompactness and sequential compactness are all correct. *Error:* "for x < y, y ∉ cl{x}" is
false when y = x + e₀: e₀ is the successor of 0, so an up-set containing x + e₀ but not x has least
element x + e₀ and is not open; x and x + e₀ are indistinguishable. *Repair:* take y = x + e₁. The
set {g : g ≥ x + e₁ − n e₀ for some n} is an up-set with no least element containing y and not x,
while x ∈ cl{y}; so G↑ is not R₀. *Supplied:* not compact (the JSON asserts it): the sets
V_β = ⋃_n (−n e_β, ∞) are open (no least element), cover G, increase with β, and V_β misses
−e_{β+1}, so there is no finite subcover. ZFC.

**23 (Σ). Confirmed.** Homeomorphisms preserve indistinguishability classes and their sizes, the
classes are the I_n, and permutations inside one I_n are homeomorphisms; so the orbits are the I_n,
open and infinitely many. Not T1. ZFC.

```json
[
 {"index": 0, "verdict": "confirmed", "note": "Q: all values checked, including the explicit contraction (homology is homotopy invariant for all spaces) and sobriety", "zfc": true},
 {"index": 1, "verdict": "confirmed", "note": "W: closed-retracts argument rechecked step by step (T_n clopen in V_M); r is a path component", "zfc": true},
 {"index": 2, "verdict": "confirmed", "note": "lattice semiregular T1; F1 closed copies; omega_1 not a G_delta point", "zfc": true},
 {"index": 3, "verdict": "confirmed", "note": "F1 with K semiregular T1 not locally Hausdorff", "zfc": true},
 {"index": 4, "verdict": "confirmed", "note": "Arens-Fort anticompact non-discrete, so not k2; closed copy", "zfc": true},
 {"index": 5, "verdict": "confirmed", "note": "open projection", "zfc": true},
 {"index": 6, "verdict": "confirmed", "note": "trivial", "zfc": true},
 {"index": 7, "verdict": "confirmed", "note": "Z: supplied that Q_k is closed with topology of Q and that the arc pieces are closed, so pasting gives an embedding", "zfc": true},
 {"index": 8, "verdict": "confirmed", "note": "OPC facts 1-3 checked; ray argument in slices; local arc connectedness of l2 x S shown directly", "zfc": true},
 {"index": 9, "verdict": "confirmed", "note": "OPC of a Hausdorff space is k2-Hausdorff (proof correct against the page definition); KC proof supplied for metrizable l2; rays give local embedded-arc connectedness at infinity", "zfc": true},
 {"index": 10, "verdict": "confirmed", "note": "open; status not checked; partial remark relies on the classical theorem that Hausdorff path-connected spaces are arc connected", "zfc": true},
 {"index": 11, "verdict": "confirmed", "note": "Y: topology, semiregularity, US, KC (and compact sets Hausdorff), tightness and the interchange retraction all checked", "zfc": true},
 {"index": 12, "verdict": "confirmed", "note": "open; status not checked; T1 remark is closed-retracts-implies-t1", "zfc": true},
 {"index": 13, "verdict": "confirmed", "note": "Psi_2: compact open basic neighbourhoods, regular open sets for the inseparable pairs, retraction continuity checked", "zfc": true},
 {"index": 14, "verdict": "confirmed", "note": "open; status not checked", "zfc": true},
 {"index": 15, "verdict": "confirmed", "note": "non-radiality supplied: radial = Frechet for countable T1 spaces; completely normal via countable zero-dimensional T1", "zfc": true},
 {"index": 16, "verdict": "confirmed", "note": "F2 transfers from metrizable Baire space", "zfc": true},
 {"index": 17, "verdict": "confirmed", "note": "explicit homotopy equivalence with RP^2, valid without separation; quasi-sober and dim transfer", "zfc": true},
 {"index": 18, "verdict": "confirmed", "note": "all nine values checked; every subspace compact", "zfc": true},
 {"index": 19, "verdict": "confirmed", "note": "independent: CH excludes it (countable pseudonormal => normal); not-CH witness cofinite-naturals x indiscrete(omega_1)", "zfc": false},
 {"index": 20, "verdict": "confirmed", "note": "independent: CH gives normal => dim<=1; not-CH witness; dim>1 of cofinite N proved directly (3-set cover)", "zfc": false},
 {"index": 21, "verdict": "confirmed", "note": "G_delta sets of P x P saturated; not R1", "zfc": true},
 {"index": 22, "verdict": "repaired", "note": "x and x+e_0 are indistinguishable (e_0 is the successor of 0), so 'y not in cl{x} for all x<y' is false; use y = x+e_1 with the up-set generated by x+e_1-n e_0; not-compact proof supplied", "zfc": true},
 {"index": 23, "verdict": "confirmed", "note": "orbits are the indistinguishability classes I_n", "zfc": true}
]
```


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
