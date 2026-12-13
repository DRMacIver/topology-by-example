# The hard rows: aspherical spaces with perfect or torsion homology, and perfect π₁ with torsion

The 32-property finite T₀ study ([extension note](full-property-extension.md), [ledger](full32-ledger.md))
left three classes of unwitnessed rows outside the reach of decorations (counts from parcel M1's frontier,
403 unwitnessed rows in all):

* **148 "Kan–Thurston" rows**: aspherical spaces whose fundamental group is nonabelian (hence, here,
  infinite and torsion-free) and whose homology is perfect (H₁ = 0), has torsion, or is rationally
  acyclic. Eighteen homotopy keys, connected and disconnected, with and without the fixed-point property.
* **40 perfect-π₁ rows**: H₁ = 0, π₁ infinite, nonabelian and with torsion, not aspherical.
* **12 "other connected" rows**: two rationally acyclic, non-aspherical types with the fixed-point property.

**Result.** All 200 rows are witnessed [computed]: 148 of 148 Kan–Thurston rows, 40 of 40
perfect-π₁ rows and 12 of 12 other rows, by 24 base spaces and their decorations (37 to 6,786 points).
The aspherical witnesses rest on one literature claim, the asphericity of Higman's presentation complex,
already used by the study.

Every witness is a finite poset built by `tools/finite_t0_hard_rows.py`, rebuilt from a recipe term of
`finite_poset_constructions.py` (a `covers` atom, possibly with `beat-extension`, `semiregularise` or
`disjoint-union` on top) and re-evaluated. The report is `work/finite-poset-study/M3-witnesses.json` (not
tracked), in the format that `full32_collect.py` reads.

Status marks:
* **[computed]**: checked by the tool (homology by sparse elimination; the evaluator's own coordinates;
  explicit maps checked point by point; SAT);
* **[proved]**: a short argument given here from standard facts;
* **[standard]**: a textbook theorem, cited by number and not reread unless marked otherwise;
* **[literature]**: a published claim, with its checking status.

Nothing here is formalised in Lean.

## 1. Graphs of spaces as finite posets

A *graph of finite spaces* has finite posets as vertex spaces and edge spaces, each edge space E with two
order-preserving maps f, g to vertex spaces. The tool's poset is the disjoint union of all of them with
e < x whenever e ∈ E, x lies in the target V of f (or g) and f(e) ≤ x (or g(e) ≤ x), closed transitively.

**Lemma 1.1 (the order complex is the graph of spaces).** [proved] Points of different edge spaces, and of
different vertex spaces, are incomparable, so a chain lies in a single vertex space, or in an edge space E
together with one of its two targets. Hence the order complex is the union of the order complexes of the
non-Hausdorff mapping cylinders B(f) and B(g) of all the edge maps, glued along the order complexes of the
vertex and edge spaces. By McCord's theorem and Barmak's mapping-cylinder lemma (the lemma that the
presentation-complex models of `finite_poset_constructions.py` and parcel R already use), each |K(B(f))|
deformation retracts to the target with the inclusion of the source homotopic to |f|. So the order complex
is homotopy equivalent to the realisation of the graph of spaces: the iterated double mapping cylinder.

**Lemma 1.2 (asphericity).** [standard; literature checked] If every vertex and edge space is connected and
aspherical and every edge map is injective on π₁, the realisation is aspherical, with π₁ the fundamental
group of the graph of groups. This is Whitehead's theorem as quoted by Baumslag, Dyer and Heller (BDH §1,
checked against our copy) for a union A ∪ B with A, B, A ∩ B aspherical and π₁-injective inclusions,
applied edge by edge (Hatcher, Thm 1B.11, gives the graph-of-spaces form; not reread).

**Lemma 1.3 (the group).** [standard] With injective edge maps the vertex groups embed in the fundamental
group of a graph of groups (normal form theorem), and an element of finite order is conjugate into a vertex
group (it fixes a vertex of the Bass–Serre tree; Serre, *Trees*; not checked against the source). So if
every vertex group is torsion-free, so is the group; if one vertex group is Higman's group G, the group is
nonabelian and infinite.

**Pieces and maps.**
* K: the 97-point Higman presentation complex; its loop of a is the crown v, p < e, e'. The study's atoms
  give G = π₁(K) infinite, torsion-free and nonabelian with a of infinite order, and K acyclic. The
  asphericity of K is a [literature] claim (BDH §3, checked against our copy, attribute it to Dyer and
  Vasquez; that paper is not checked), already used by 30 rows of the study.
* Crowns C_{2k} model circles; maps between crowns of degree 1 (once round, then back and forth on one
  edge), 2 (twice round) and the half-turn ρ (an automorphism of C₄ without fixed points).
* T² = C₄ × C₄ and the torus edges C_{2k} × C_{2l} (the product order realises the product of
  realisations); torus maps are products of crown maps, possibly with the factors swapped, so they induce
  the expected integer matrices on H₁ and their determinants on H₂.
* P = K × C₄ (388 points), aspherical with π₁ = G × ℤ; the torus ⟨a⟩ × ⟨t⟩ injects because a has infinite
  order. Its homology is that of S¹ (Künneth, K acyclic).
* W = T² ∪_{u=a} K, gluing the u-circle of T² to the loop a of K; H₁(W) = ℤ (generated by v), H₂(W) = ℤ (the
  torus).
* K edges: K included in two copies of P as K × {point} (π₁-injective: G → G × ℤ).

**Homology** [computed; predicted by Mayer–Vietoris] For a graph of spaces whose pieces have free homology,
H_n = coker φ_n ⊕ ker φ_{n−1} with φ_n : ⊕ H_n(edges) → ⊕ H_n(vertices); the tool computes the homology of
every witness directly (sparse unit-pivot elimination, then a Smith form, the code of parcel R) and every
value agreed with the prediction. The sparse code agrees with the evaluator's dense code on every poset of
at most 320 points (all witnesses of that size are cross-checked with `evaluate`) and on random posets
(test).

## 2. The spaces

| Space | Points | Construction | H₁, H₂, H₃ | χ | π₁ |
|---|---:|---|---|---:|---|
| X7 | 109 | K ∪ S¹ along a = c² (edge C₈: degree 1 into K, 2 onto C₄) | ℤ/2, 0, 0 | 1 | G ∗_{a=c²} ℤ |
| XA | 198 | K ∪_a K, second attachment turned by ρ | 0, ℤ, 0 | 2 | G ∗_ℤ G |
| XA′ | 198 | K ∪_a K, both attachments equal | 0, ℤ, 0 | 2 | G ∗_ℤ G |
| WTW | 298 | W₁ ∪_T W₂, T = C₈ × C₈ → T²₁ by (2u₁, v₁), → T²₂ by (e₁, e₂) ↦ (v₂, 2u₂) | 0, ℤ ⊕ ℤ/2, 0 | 2 | graph of groups |
| X8 | 537 | W ∪_T P, T = C₈ × C₄ → T² by (2u, v), → P by (e₁, e₂) ↦ (t, a) | 0, ℤ/2, 0 | 1 | graph of groups |
| XB | 792 | P₁ ∪_T P₂, (a₁, t₁) ↔ (t₂, a₂) | 0, 0, ℤ | 0 | graph of groups |
| XC | 856 | P₁ – T² – P₂, maps (2u, v) and (e₁, e₂) ↦ (2v, u) | 0, ℤ/2, ℤ | 0 | graph of groups |
| PPP | 1,196 | Q₁ – P – Q₂ (all K × C₄), Tᵢ → P by (a, ρⁱt), → Qᵢ by (t, a) | 0, ℤ, ℤ² | 0 | graph of groups |
| C2sym | 1,324 | P′₁ – T²₁ – P – T²₂ – P′₂, determinant-2 maps, half-turn on P | 0, ℤ ⊕ (ℤ/2)², ℤ² | 0 | graph of groups |
| XB ∪_K XB | 1,681 | two copies of XB joined by a K edge | 0, 0, ℤ² | −1 | graph of groups |
| XC ∪_K XB | 1,745 | XC and XB joined by a K edge | 0, ℤ/2, ℤ² | −1 | graph of groups |

All are aspherical with torsion-free, nonabelian, infinite π₁ by Lemmas 1.2 and 1.3 [proved, given the
literature claim on K]. The determinant conditions are what make H₁ vanish while H₂ keeps a ℤ/2: for X8, the
H₁ map ℤ² → ℤ_v ⊕ ℤ_t is the unimodular (e₁ ↦ t, e₂ ↦ v) while the H₂ map ℤ → H₂(W) = ℤ is
multiplication by det = 2. The same Mayer–Vietoris count shows that with only circle edges H₂ is free (so a
torus edge into a vertex with H₂ is needed for 2-torsion with H₁ = 0), and that in a tree whose vertex groups
are free abelian H₁ vanishes only if every vertex group is trivial (root the tree at a vertex of positive
rank; each edge group has rank at most that of its end away from the root), which is why
G × ℤ vertices appear. XA is Baumslag, Dyer and Heller's group-theoretic suspension G ∗_F G with F = ⟨a⟩
(BDH §6, checked against our copy), and their §6 also builds finite aspherical complexes with the homology
of spheres from Higman's group; XB is a model of the same kind. These are routine constructions; we make no
claim of novelty.

**Non-aspherical pieces** (perfect and "other" classes):
* P(2I): the 77-point binary icosahedral complex (acyclic, π₁ of order 120), M(ℤ/2, 2) = S(RP²), S² and the
  eight-point S³ = S(S(C₄)); wedges at maximal points (π₁ the free product; homology adds).
* S₃b: the presentation complex of ⟨a, b | a², abab⁻²⟩ (37 points). [proved] With a² = 1 the second
  relator says aba⁻¹ = b², so b = a²ba⁻² = b⁴ and b³ = 1; ⟨b⟩ is normal and the group has order at most 6;
  a ↦ (12), b ↦ (123) satisfies both relators and is onto S₃. So π₁ ≅ S₃: finite, nonabelian, with an
  element of order 2. The presentation is balanced, so χ = 1, and H₁ = ℤ/2 [computed]: the complex is
  rationally acyclic but not acyclic. Unlike the study's ⟨a, b | a², b², (ab)³⟩ (χ = 2), it is rationally
  acyclic.

## 3. The fixed-point property and the automorphism coordinates

* **Fixed-point property, true.** Rationally acyclic spaces: finite-poset Lefschetz (as in the evaluator).
  Otherwise [computed] a SAT search over all order-preserving self-maps of the base found none without a
  fixed point: X7 ∨ C (122 points, 1 s), X7 ∨ C ∨ C (135, 1 s), XA′ (198, 4 s), WTW (298, 104 s), XB (792, 8,926 s) and XC (856, 11,960 s),
  where C is the study's 14-point circle model. A finite T₀ space has the fixed-point property exactly when
  its core does (the evaluator's `CORE_INVARIANT`), and every decoration has the base as its core [computed:
  same core size and homology], so the decorated witnesses inherit the value.
* **Fixed-point property, false**, for connected spaces: an explicit map, checked point by point: the
  retraction onto the core (composite of beat-point retractions) followed by a fixed-point-free automorphism
  of the core. The base needs such an automorphism. [proved] *Rotation trick*: in XA the second copy of K is
  attached along α∘ρ instead of α; then K₁ ↔ K₂ (identity on labels) together with ρ on the edge circle is
  an automorphism, since α(ρ(ρ(e))) = α(e); it moves every point. *Doubled wedge*: if B has an automorphism σ
  without fixed points and b is maximal, A ∨_b B ∨_{σ(b)} A′ (two copies of A wedged at b and σ(b)) has the
  fixed-point-free automorphism σ ∪ (A ↔ A′), and is homotopy equivalent to A ∨ A ∨ B. In PPP and C2sym the
  half-turn of the middle P's circle, with the swap of the two sides, is such an automorphism. For
  disconnected rows the property fails anyway, and Y ⊔ Y (swap the copies) gives a fixed-point-free
  homeomorphism with the same key.
* **Parity obstruction** [proved; it shaped the designs]: a free involution of a graph of spaces that swaps
  the two ends of a torus edge acts on the edge torus by a free involution, which acts on H₁ by
  diag(1, −1) up to conjugacy; the two H₁-images that must form a unimodular matrix then have even
  determinant. So the symmetric designs put the involution on a vertex (the half-turn of P), not on an edge.
* **Decorations.** Each base is decorated by beat points: R's scheme (twins above a maximal point for ℤ/2 and
  S₃, a pendant point to break symmetry, `semiregularise`), extended by twins above x and σ(x) (σ survives,
  the group becomes nonabelian) and a two-point chain, followed by the randomized search of
  `finite_poset_decorate.KeySearch` for what is left, and doubling for disconnected keys. Every hit is
  rebuilt from its recipe and re-evaluated.

## 4. The witnesses

| Base | Class | Key | Rows | Points |
|---|---|---|---:|---|
| S₃b | other | connected, FPP, ℚ-acyclic, H₁ = ℤ/2, χ = 1, not aspherical | 6 | 37–74 |
| X7 ∨ M(ℤ/2, 2) | other | connected, FPP, ℚ-acyclic, torsion, χ = 1, not aspherical | 6 | 123–234 |
| P3, P4 | perfect | connected, ¬FPP: A ∨ S³ ∨ A (doubled wedge) with A = P(2I) ∨ M(ℤ/2, 2) ∨ S², resp. P(2I) ∨ M(ℤ/2, 2) | 20 | 188–398 |
| P1, P2 | perfect | a point ⊔ P(2I) ∨ P(2I) ∨ S³ ∨ S³, with resp. without M(ℤ/2, 2) | 20 | 168–732 |
| X7 | KT | connected, FPP, ℚ-acyclic, H₁ = ℤ/2 | 6 | 109–231 |
| X7 ∨ C, X7 ∨ C ∨ C | KT | connected, FPP, H₁ ≠ 0 with torsion, χ = 0 / χ = −1 | 12 | 122–256 |
| X8 | KT | connected, FPP, ℚ-acyclic, H₁ = 0, H₂ = ℤ/2 | 6 | 537–1,076 |
| XA′, WTW | KT | connected, FPP, H₁ = 0, χ = 2, torsion-free / torsion | 12 | 198–578 |
| XB, XC | KT | connected, FPP, H₁ = 0, χ = 0, torsion-free / torsion | 12 | 792–1,665 |
| XA, WTW ∨ XA ∨ WTW | KT | connected, ¬FPP, H₁ = 0, χ = 2 / χ = 4, torsion-free / torsion | 20 | 198–1,504 |
| PPP, C2sym | KT | connected, ¬FPP, H₁ = 0, χ = 0, torsion-free / torsion | 20 | 1,196–2,574 |
| WTW ⊔ K, pt ⊔ WTW | KT | disconnected, H₁ = 0, torsion, χ ≠ 0, without / with a point component | 20 | 299–1,496 |
| XB ⊔ XB, XC ⊔ XB | KT | disconnected, H₁ = 0, χ = 0, torsion-free / torsion | 20 | 1,584–6,398 |
| pt ⊔ (XB ∪_K XB), pt ⊔ (XC ∪_K XB) | KT | a point component, H₁ = 0, χ = 0, torsion-free / torsion | 20 | 1,682–6,786 |

(C is the study's 14-point circle model with the fixed-point property; ∨ is a wedge at maximal points; for
the disconnected keys, a point component makes the space an H-space in the evaluator's sense.) The
coordinate-by-coordinate values, recipes and evidence strings are in the report. In each row group the
decorations realise every allowed combination of rigid, abelian homeomorphism group, semiregular and
homeomorphism fixed-point property (ten for keys without the fixed-point property, six with it).

**Declared coordinates.** For every witness the five π₁/asphericity coordinates come from a declaration per
path component (keyed by its core size and homology), with the justification stored in the witness's
`evidence`; all other coordinates are computed, and on posets of at most 320 points the evaluator's
`evaluate` is also run and must agree on every coordinate it decides.

* Aspherical bases (X7, XA, XA′, WTW, X8, XB, XC, PPP, C2sym, the K-joins, wedges of these and circles):
  Lemmas 1.2 and 1.3, plus the wedge rule (K(G,1) ∨ K(H,1) is a K(G ∗ H, 1); the study's level-3 atom) and
  the circle model's declared type. Each rests on the literature claim that K is aspherical, as do the 30
  rows of the study that use it.
* X7 ∨ M(ℤ/2, 2) (other class): π₁ = π₁(X7) (van Kampen); not aspherical because M(ℤ/2, 2) is a retract
  with π₂ = ℤ/2 (Hurewicz). This does not use the asphericity of K.
* S₃b: §2; not aspherical because π₁ is finite and nontrivial (the study's finite-cover atom).
* Perfect class: wedges with two summands P(2I): π₁ = 2I ∗ 2I (∗ trivial groups), infinite and nonabelian
  with elements of order 2; not aspherical because P(2I) is a retract with finite nontrivial π₁.
* Point components: contractible.

## 5. Rows not witnessed

None of the 200 rows resists. The last twelve (connected, fixed-point property, aspherical, H₁ = 0,
χ = 0) needed the fixed-point property for XB and XC, which no Lefschetz argument gives (their rational
homology is that of S³, and the identity has Lefschetz number 0). [computed] A complete SAT run of
`sat_fixed_point_free_map` found no fixed-point-free order-preserving self-map of XB (792 points, 8,926 s)
or of XC (856 points, 11,960 s). These certificates are recorded in the tool (`SAT_CERTIFICATES`) rather
than recomputed on each run; the witnesses' fixed-point coordinate is declared from them, and rerunning
them takes two to four hours.

A tooling remark: `sat_fixed_point_free_map(..., seconds=...)` cannot stop CaDiCaL (its `interrupt` raises
`NotImplementedError` in the timer thread), so the time limit is silently ignored and the call runs to
completion. Both results above are therefore complete runs, not timeouts.

**The width-3 gaps of parcel M1.** All six are filled by the witnesses above:
* aspherical ∧ ¬acyclic ∧ ℚ-acyclic, aspherical ∧ ℚ-acyclic ∧ ¬torsion-free H, aspherical ∧ ℚ-acyclic ∧
  H₁ ≠ 0, and torsion-free π₁ ∧ ℚ-acyclic ∧ H₁ ≠ 0: X7 (H₁ = ℤ/2, χ = 1);
* aspherical ∧ ¬torsion-free H ∧ H₁ = 0: X8 (and WTW, C2sym, …);
* fixed-point property ∧ aspherical ∧ ¬torsion-free H: X7, X7 ∨ C, WTW, X8, XC.

## 6. A lead: generalised Higman groups

The coordinator suggested the groups H_k = ⟨x₁, …, x₄ | x_{i+1} x_i x_{i+1}⁻¹ = x_i^k⟩ (indices mod 4).
[computed] Their presentation complexes (113 points for k = 3, 129 for k = 4) have H₁ = (ℤ/(k−1))⁴ and
H₂ = 0: balanced, so χ = 1, and rationally acyclic. [expected, not checked] Like Higman's group (k = 2), H_k
should split as an amalgam of two Baumslag–Solitar double amalgams over a free group of rank two, which
would make the group infinite and torsion-free and, with the Dyer–Vasquez-type argument, the complex
aspherical. That would give rationally acyclic aspherical spaces with torsion in H₁ directly. They are not
needed for the rows above: X7 has the same coordinates using only Higman's group. No literature was checked
for these groups.

## 7. Literature

* Baumslag, Dyer and Heller, *The topology of discrete groups*: §1 quotes Whitehead's union theorem; §3
  presents Higman's group as A ∗_C B with C free of rank two, acyclic, and attributes the asphericity of
  its presentation complex to Dyer and Vasquez; §6 defines the suspension ΣG = G ∗_F G and builds finite
  aspherical complexes with the homology of spheres from Higman's group. Checked against our copy (§1, §3,
  §6 passages only).
* Kan and Thurston (every connected complex has the homology of a K(π, 1)): the reason the rows were
  expected to exist; not used in any argument here (not checked against the source).
* Hatcher, *Algebraic Topology*: Thm 1B.11 (graphs of aspherical spaces), Prop. 1.26, Thm 4.32 (Hurewicz);
  cited by number, not reread.
* Serre, *Trees*: torsion in graphs of groups (not checked against the source).

## Reproduce

```sh
uv run tools/finite_t0_hard_rows.py --group other --group x7 --group xa --group perfect --group fpp \
  -o work/finite-poset-study/M3-scratch/run.json
uv run tools/finite_t0_hard_rows.py --group kt --seconds 0 -o work/finite-poset-study/M3-scratch/kt.json
uv run tools/finite_t0_hard_rows.py --group big --seconds 0 -o work/finite-poset-study/M3-scratch/big.json
uv run tools/finite_t0_hard_rows.py --group fpp-big --seconds 0 -o work/finite-poset-study/M3-scratch/fppbig.json
uv run python work/finite-poset-study/M3-scratch/merge.py      # -> work/finite-poset-study/M3-witnesses.json
uv run pytest tests/test_finite_t0_hard_rows.py -n 0
```

Bases run one per process (`--base NAME`); the large ones take five to fifteen minutes each. The notebook is
`work/finite-poset-study/M3-notebook.md`.

---

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
