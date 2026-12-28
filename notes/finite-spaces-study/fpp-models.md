# Finite models with the fixed-point property

Parcel M4 of the 32-property finite T₀ programme ([extension note](full-property-extension.md),
[conjectures C1 and C2](conjectures-c1-c2.md)). A finite T₀ space is identified with its
specialization order, open sets are upper sets, and its continuous self-maps are the
order-preserving maps. The fixed-point property (FPP) is therefore the order-theoretic one.

Status marks:

* **[Lean]**: proved in the repository's Lean library (named declaration);
* **[proved]**: a paper argument given here, from the facts cited;
* **[computed]**: decided by the study's evaluator (`tools/finite_poset_search.py`, with
  `full_row` of `tools/finite_poset_constructions.py`) and the fixed-point tests of
  `tools/finite_t0_fpp_models.py`; no Lean certificate;
* **[literature]**: a published claim, with its checking status;
* **[standard]**: a textbook fact of algebraic topology, not re-proved here.

## 1. The rows

After the decoration passes, 30 unwitnessed rows of the audit form the class "FPP model of a
non-rationally-acyclic connected type" (`full32_classes.py` on `deco-frontier-final.json`). Every
one is connected, has the FPP and is neither simply connected, aspherical nor rationally acyclic.
They are five homotopy keys, each with six patterns of the order and symmetry coordinates.

| Key | π₁ | H₁ | Homology torsion | χ = 0 |
|---|---|---|---|---|
| K1 | infinite, nonabelian, with torsion | 0 | yes | no |
| K2 | infinite, nonabelian, with torsion | 0 | yes | yes |
| K3 | infinite, nonabelian, with torsion | 0 | no | no |
| K4 | infinite, abelian, with torsion | ≠ 0 | yes | no |
| K5 | infinite, abelian, with torsion | ≠ 0 | yes | yes |

The six patterns all have the homeomorphism fixed-point property and every other order or
symmetry coordinate false, except: nothing more; semiregular; an abelian homeomorphism group; an
abelian homeomorphism group and semiregular; rigid; rigid and semiregular.

The brief suggested FPP models of the circle, RP², the torus and the Klein bottle. The actual keys
need less: K1 to K3 need no new fixed-point gadget at all, and K4 and K5 need one with
π₁ ≅ ℤ × ℤ/2 (a finitely generated abelian group that is infinite and has torsion has a free summand
and a torsion summand, so some free circle factor is unavoidable).

## 2. No exclusion is possible: the literature answers the existence question

**[literature]** Barmak (*The fixed point property in every weak homotopy type*, arXiv:1307.1722,
2013; the arXiv text was read, the journal version was not checked) proves that every connected
compact CW complex is weakly homotopy equivalent to a finite T₀ space with the FPP. Every key above
is the homotopy projection of a connected finite complex (sections 3 and 4 give one for each), so
none of the 30 rows can be excluded by any statement about the homotopy coordinates and the FPP
alone. Only explicit witnesses, with the right order and symmetry coordinates, were at stake.

This bears directly on the open problem recorded in Barmak's book (*Algebraic Topology of Finite
Topological Spaces and Applications*, Lecture Notes in Mathematics 2032, 2011, §10.1): which spaces
have finite models with the FPP, the circle being suggested as the first case. The book contains
the question; the later paper answers it for all connected compact CW complexes, and its Lemma 10
is the circle case (a 14-point space, the core of a double non-Hausdorff mapping cylinder of
degree-one and degree-two maps, after G. Kun). The repository's `circle_model` is built the same
way and also has 14 points; whether it is isomorphic to Barmak's Figure 2 has not been checked. So
the question as posed is answered in the literature, and nothing here is progress on it in that
sense. (The question is not in the repository's open-problems catalogue, so there is no solution
record to add.) Quantitative versions remain: the least number of points of a finite model with the
FPP of a given space. We have not searched the literature for them. Section 6 records what we
computed. Section 4 gives explicit models with the FPP of S¹ × RP² and of the torus. Section 6
gives the least size of a model with the FPP of S² (10 points) and of S¹ (11 points).
Both examples have Lean proofs of the FPP and of the indicated weak homotopy type.
The lower bounds are also proved in Lean by a [direct argument](../deferred-proofs/small-fixed.md), without the
census. Barmak's
general construction gives no small models. It uses iterated barycentric subdivisions and long chains of mapping
cylinders, sized by a Lebesgue-number argument.

## 3. Keys K1 to K3: wedges of an acyclic block

Let P(2I) be the 77-point finite model of the presentation complex of the binary icosahedral group
⟨r, s | r² = s³ = (s⁻¹r)⁵⟩ (`presentation` operator, recipe name `binary-icosahedral`).

* **[computed]** P(2I) is acyclic, so it has the FPP by the Lefschetz theorem for posets
  (Baclawski and Björner, Theorem 1.1; **[Lean]** `Slices/FiniteT0/Lefschetz*`).
* **[Lean]** A one-point union has the FPP exactly when both pieces have it
  (`orderFixedPointProperty_wedge_iff`), and the non-Hausdorff suspension of an FPP space has the
  FPP (`Suspension.orderFixedPointProperty`). So S(C) and S(S(C)) have the FPP, C the circle model,
  and so do M(ℤ/2, 2) = S(P(ℤ/2)) (rationally acyclic in any case) and all the wedges below.
* **[proved]** π₁(P(2I) ∨ P(2I)) = 2I ∗ 2I is infinite, nonabelian, perfect and has torsion (the
  transfer rules `wedge` and `free-product` of the extension note). Wedging on simply connected
  pieces changes only the homology.

| Key | Model | Points | χ |
|---|---|---:|---:|
| K1 | P(2I) ∨ P(2I) ∨ M(ℤ/2, 2) ∨ S(C) | 182 | 2 |
| K2 | P(2I) ∨ P(2I) ∨ M(ℤ/2, 2) ∨ S(S(C)) | 184 | 0 |
| K3 | P(2I) ∨ P(2I) ∨ S(C) | 168 | 2 |

**[computed]** The evaluator decides every coordinate of the three models, with no undecided cell;
the fixed-point property is computed by the SAT test on the whole poset (about 3 s each), and the
homotopy coordinates agree with the transfer rules. The earlier term search did not reach these
keys: its perfect-block wedge factors did not include S(C), and K1 and K2 need four pieces.

## 4. Keys K4 and K5: the product C × P(ℤ/2)

Take the product order C × P(ℤ/2) of the circle model and the 13-point model of RP² (182 points). Its
order complex realizes the product, so it is weakly equivalent to S¹ × RP², with π₁ = ℤ × ℤ/2,
H₁ = ℤ ⊕ ℤ/2, H₂ = ℤ/2 and χ = 0 (key K5). Wedging on S(C) adds a free H₂ summand and makes χ = 1
(key K4, 197 points).

**[literature]** A product of two finite posets with the FPP has the FPP (Roddy, *Fixed points and
products*, Order 11, 1994). We have not checked this against the paper; it is only the reason the
product was tried, and the property is computed below.

**[computed]** The fixed-point property of the product. The evaluator's SAT encoding (one variable
for each point and each candidate image, monotonicity over all comparable pairs) did not finish in
five minutes on the 182 points, and an encoding over covering pairs only did not finish in three.
`product_fixed_point_free_map` encodes a self-map of A × B as its two coordinate maps
F: A × B → A and G: A × B → B, one-hot each, monotone along the covering pairs of the product, with
f(p) incomparable with p for every p (a point comparable with its image starts a monotone sequence
of iterates, which stops at a fixed point). The solver shows in about 3 s that there is no
fixed-point-free map. As an independent check, the generic encoding over covering pairs, run with a
long budget on the whole 182-point product, reaches the same answer in 37 minutes
(`work/finite-poset-study/M4-generic-product-check.py`). The product encoding agrees with the
generic one on every product of two posets with at most three points or the four-point circle
(`tests/test_finite_t0_fpp_models.py`), and returns checked fixed-point-free maps whenever one
exists. For K4 and for decorations, the recipe is followed down to the product. It passes through
beat-point steps (**[Lean]** `orderFixedPointProperty_erase_iff`), through the opposite order, which
has the same self-maps, and through wedges (**[Lean]** `orderFixedPointProperty_wedge_iff`). All other
models are tested on the whole poset.

The same encoding shows **[computed]** that C × C (196 points), a finite model of the torus, has
the FPP (10 s), while C × (four-point circle) and the product of two four-point circles do not. So
the torus and S¹ × RP² have explicit finite models with the FPP of 196 and 182 points.

The homology and π₁ coordinates of the products are computed by the evaluator (about 3.5 minutes
each, for the order complex of the product), and the transfer rule `product` supplies asphericity
and the π₁ coordinates it leaves undecided; they agree wherever both decide.

## 5. Decorations and the witnesses

**All 30 rows are witnessed. [computed]** The five base models settle one pattern each (K3 has an
abelian homeomorphism group; the other four have a nonabelian one). The other 25 come from
`finite_poset_decorate.py`, run through `finite_t0_fpp_models.py decorate`, which substitutes this
tool's fixed-point tests at run time and leaves the decoration tool unchanged. Its moves are beat
steps from a base or from its opposite order. A beat step keeps the core, hence the homotopy
coordinates and the FPP, and the opposite order has the same self-maps and the same homotopy type.
Each hit is rebuilt from its recipe and all 32 coordinates are evaluated again. `finite_t0_fpp_models.py verify` then rebuilt and re-evaluated all 30 witnesses once more, with no failure. Two passes were
needed. The semiregular decorations of the products have 348 to 380 points, more than the
decoration tool's default limit of 320, so the second pass raised the limit to 520.

| Key | nonabelian group | + semiregular | abelian group | + semiregular | rigid | + semiregular |
|---|---:|---:|---:|---:|---:|---:|
| K1 | 182 | 292 | 183 | 293 | 187 | 300 |
| K2 | 184 | 296 | 185 | 297 | 189 | 306 |
| K3 | 269 | 268 | 168 | 266 | 170 | 268 |
| K4 | 197 | 376 | 198 | 377 | 199 | 380 |
| K5 | 182 | 348 | 183 | 349 | 184 | 352 |

The entries are numbers of points, and "group" means the homeomorphism group. Every witness has the
homeomorphism fixed-point property. The witnesses, with their recipes, covers, values and value
sources, are in `work/finite-poset-study/M4-witnesses.json`, in the format of the earlier decoration
witnesses. The 30 rows are also unwitnessed in parcel M1's frontier `M1-frontier.json`, which removes
60 rows of dimension at most one and keeps these.

Trust: the homotopy coordinates are computed by the evaluator where it decides them (homology
always; π₁ partly) and otherwise derived by the transfer rules of the extension note, which are
paper arguments. The π₁ facts about 2I ∗ 2I and ℤ × ℤ/2 are standard group theory. The FPP is
decided by SAT (UNSAT answers, no proof certificate kept). For the product witnesses it is reduced
to the product by the two Lean theorems named in section 4. No witness is certified in Lean.

## 6. Small models: a census

Both the FPP (Barmak's book, Corollary 10.1.4; **[Lean]** `orderFixedPointProperty_erase_iff`) and
the weak homotopy type pass between a finite T₀ space and its beat-point core, so the least size of
an FPP model of a given type is attained by a core. `finite_t0_fpp_models.py small N` runs through
every poset with at most N points (one per isomorphism class, `posets_by_size`), keeps the
connected cores, and tests the FPP and the homotopy coordinates. **[computed]**

| Points | Posets | Connected cores | with the FPP | FPP, not rationally acyclic | FPP, not simply connected |
|---:|---:|---:|---:|---:|---:|
| 1 | 1 | 1 | 1 | 0 | 0 |
| 2–3 | 7 | 0 | 0 | 0 | 0 |
| 4 | 16 | 1 | 0 | 0 | 0 |
| 5 | 63 | 2 | 0 | 0 | 0 |
| 6 | 318 | 7 | 0 | 0 | 0 |
| 7 | 2,045 | 25 | 0 | 0 | 0 |
| 8 | 16,999 | 123 | 0 | 0 | 0 |
| 9 | 183,231 | 792 | 2 | 0 | 0 |
| 10 | 2,567,284 | 6,965 | 14 | 4 | 0 |

The four 10-point cores in the fifth column are simply connected and have the integral homology of
S². **[proved]** A simply connected space with the homology of S² is weakly equivalent to S²
(Hurewicz gives a map S² → |K| inducing an isomorphism on H₂; Whitehead's theorem for simply
connected CW complexes), so they are 10-point finite models of S² with the FPP. Their covers are in
`work/finite-poset-study/M4-small-10.json`; one of them has covers
0<3, 1<3, 0<4, 1<4, 0<5, 2<5, 1<6, 2<6, 3<7, 4<7, 3<8, 5<8, 6<8, 4<9, 5<9, 6<9.

**[Lean]** For this order the [four edge subdivisions](../deferred-proofs/ten-points.md)
give a homeomorphism of the order complex with the two-sphere. The proof also
checks the fixed-point certificate, transfers simple connectivity along the
McCord map and calculates the homology in every degree over any commutative
ring. See [the model](../../lean/TopologyByExample/Spaces/TenSphere/Model.lean)
and [the triangulation](../../lean/TopologyByExample/Spaces/TenSphere/Triangulation.lean).

The following two bounds were first obtained by the census. They are now **[Lean]**
by a [direct argument](../deferred-proofs/small-fixed.md). In
[`FinitePoset.SmallFixed`](../../lean/TopologyByExample/Theorems/SmallFixed/Sharp.lean),
`least_sphere` and `least_circle` give the exact minima, and `ten_le` and
`eleven_le` apply to all finite spaces without separation assumptions.

* A finite model of S² with the FPP has at least 10 points, and 10 are attained. (The minimal model
  of S² has 6 points and lacks the FPP. The Baclawski–Björner model of Barmak's Example 10.1.8 has
  18.) We have not searched the literature for this number and claim nothing about whether it is
  known.
* A finite T₀ space with the FPP that is not simply connected, in particular a finite model of S¹
  with the FPP, has at least 11 points. By C1 such a core has a point above at least three minimal
  points. Applying C1 to the opposite order, which has the same self-maps and the same homotopy
  type, it also has a point below at least three maximal points.

**An eleven-point circle with the FPP.** A random search looked at posets with three or four
levels and 11 to 13 points (`finite_t0_fpp_models.py random`; first run as the scratch script
`work/finite-poset-study/M4-random-circle.py`). It kept the connected cores with nonzero first
Betti number that have no fixed-point-free order-preserving map. **[computed]** It found such
posets with 12 points (two isomorphism classes) within half an hour. A run restricted to 11 points
(three seeds, 40 minutes each) found six, in two classes up to isomorphism and passage to the
opposite order. The simplest, `CIRCLE_ELEVEN_COVERS` in the tool, is an eight-point circle together
with three maximal points. The circle has minimal points 0–3 and points 4–7, where 4 lies above
0, 2; 5 above 0, 3; 6 above 1, 2; 7 above 1, 3. In the cyclic order 4, 6, 7, 5 of the points 4–7,
each maximal point lies above a run of three consecutive points: 8 above 4, 5, 6; 9 above 4, 5, 7;
10 above 4, 6, 7. Only one of the four runs, 6, 7, 5, has no maximal point above it.

* **[Lean]** It has the FPP and is not simply connected. Its fundamental group is presented by a
  free group of rank one, so it is infinite and abelian. See `Slices/FiniteT0/BundlePart11.lean`
  and `Slices/FiniteT0/Pi1CertificatesPart01.lean`; the summary theorem is
  `exists_card_eleven_fixedPointProperty_not_simplyConnected`. The FPP is a search-tree
  certificate of `tools/finite_t0_certificates.py` with nine tokens. The fundamental group is a
  Tietze certificate of `tools/finite_t0_pi1_certificates.py`. Both are checked by
  `decide +kernel`, and the axioms are `propext`, `Classical.choice` and `Quot.sound`.
* **[Lean]** Its order complex is homotopy equivalent to S¹, so the space is weakly equivalent
  to S¹ by the McCord comparison. Delete point 1, whose strict upper set has contractible
  realization, and dismantle the remainder to the four-point circle. See
  [the reduction and coordinates](../deferred-proofs/eleven-points.md) and
  `Spaces/ElevenCircle/Homotopy.lean`. The theorems `fixed_circle`, `low` and `higher` in
  `FinitePoset.ElevenCircle` give the comparison and singular homology with coefficients
  in any commutative ring. In particular H₂ vanishes.
* **[computed]** Four independent tests agree that the poset has no fixed-point-free
  order-preserving map: the two SAT encodings, the evaluator's backtracking search, and the
  propagation search. Lean confirms this independently.

Thus **the least number of points of a finite model of S¹ with the FPP is 11**.
The lower bound follows from simple connectivity through ten points. The smallest
model we knew before had 14 points (`circle_model`, and Barmak's Lemma 10). We have not searched the
literature for smaller models, and we claim nothing about whether an 11-point model is known. The
30 rows do not need these models, so the witnesses above still use the 14-point circle model. A
smaller circle would shrink the product models: C₁₁ × P(ℤ/2) has 143 points.

## 7. Reproduce

```sh
W=work/finite-poset-study
uv run pytest tests/test_finite_t0_fpp_models.py -n 0
uv run tools/finite_t0_fpp_models.py targets $W/deco-frontier-final.json     # the 30 rows
uv run tools/finite_t0_fpp_models.py bases -o $W/M4-bases.json               # about 8 minutes
uv run tools/finite_t0_fpp_models.py decorate --frontier $W/deco-frontier-final.json \
  --bases $W/M4-bases.json -o $W/M4-decorations.json --seconds 300 --jobs 5 --seed 1   # 24 rows
uv run tools/finite_t0_fpp_models.py decorate --frontier $W/deco-frontier-final.json \
  --bases $W/M4-bases.json -o $W/M4-decorations.json --seconds 400 --jobs 2 --seed 2 \
  --max-points 520                                                   # resumes; the last 6 rows
uv run tools/finite_t0_fpp_models.py collect $W/M4-bases.json $W/M4-decorations.json \
  --frontier $W/deco-frontier-final.json -o $W/M4-witnesses.json
uv run tools/finite_t0_fpp_models.py verify $W/M4-witnesses.json   # about 45 minutes
uv run tools/finite_t0_fpp_models.py small 10 -o $W/M4-small-10.json   # a few hours
uv run tools/finite_t0_fpp_models.py random --seconds 2400 --seed 11 --points 11 11 -o $W/M4-random-11.json
(cd lean && lake build --wfail TopologyByExample.Spaces.TenSphere.Model TopologyByExample.Spaces.ElevenCircle.Homotopy)
```

The decoration search is randomized and time-bounded, so a rerun may find different (equally
valid) decorations; `verify` checks whatever was found.

This note was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it. The verifications of the ten- and eleven-point
models were updated by Codex (OpenAI’s AI model) under the direction of David R. MacIver.
