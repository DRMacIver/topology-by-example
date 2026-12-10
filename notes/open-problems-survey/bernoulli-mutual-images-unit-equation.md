# Mutual continuous images of Bernoulli measures: TBE-OP-1314 and the unit equation

Problem `TBE-OP-1314` of the catalogue (`catalogue.json`) asks whether each class `F(r)` of
Bernoulli parameters that are mutual continuous images of one another is finite. A Lean
development reduces the question to one arithmetic statement: finiteness of the solutions of the
unit equation `a + (1 - a) = 1` in the ring `ℤ[r, 1/r, 1/(1 - r)]`, for algebraic `r ∈ (0, 1)`.
That statement follows from the `S`-unit theorem for number fields, which is classical but absent
from the pinned Mathlib. So, if the short prose step in Section 3 is right, the question has a
positive answer for every `r`, and so does the companion question `TBE-OP-0569` for the
homeomorphism classes `E(r)`. Neither problem is proved in Lean. The reduction is proved in Lean
(`Wip/TbeOp1314Reduction.lean`, Section 2); the arithmetic input is not (Section 4). No problem
status is changed.

## 1. The problem

Write `μ(r)` for the product measure on `{0, 1}^ℕ` in which each coordinate is `1` with
probability `r`. The library's definitions (`OpenProblems/Opit1MobiOrderedCpMauldin.lean`):
`IsBernoulliPushforward r s f` says that `f` is continuous and that the preimage under `f` of every
finite union of cylinders of one length, which has `μ(r)`-measure `m`, is a finite union of
cylinders of `μ(s)`-measure `m`; that is, `f` pushes `μ(s)` forward to `μ(r)`.
`BernoulliContinuousImage r s` says that such an `f` exists, and `BernoulliHomeomorphic r s` says
that such an `f` exists among homeomorphisms.

| id | Lean declaration (`TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin.`…) | statement |
|---|---|---|
| `TBE-OP-1314` | `MauldinCantorMeasureMutualContClassFinite` | for every `r ∈ [0, 1]`, finitely many `s ∈ [0, 1]` have `BernoulliContinuousImage r s` and `BernoulliContinuousImage s r` |
| `TBE-OP-0569` | `MauldinCantorMeasureHomeoClassFinite` | for every `r ∈ [0, 1]`, finitely many `s ∈ [0, 1]` have `BernoulliHomeomorphic r s` |

Both come from Mauldin's chapter in *Open Problems in Topology* (1990), Problem 1067 there: is
there an infinite homeomorphism class, and is there an infinite class of mutual continuous images?
Only the two directions of continuous image are required in `1314`; the two maps need not be
related. A homeomorphism carrying `μ(s)` to `μ(r)` makes each measure a continuous image of the
other, so `E(r) ⊆ F(r)` and a positive answer to `1314` gives one to `0569`.

Merged neighbours: `Solutions/TbeOp2156` determines `F(r)` and `Solutions/TbeOp1750` determines
`E(r)` when `r` is the root in `(0, 1)` of `r³ + r² - 1 = 0`; both are `{r, 1 - r, r², 1 - r²}`.
That proof works inside the one cubic field (norms over the two non-real conjugates, a trace bound
and a congruence modulo `5`) and does not generalise directly.

## 2. The reduction

Let `f` push `μ(s)` forward to `μ(r)`. The preimage of the cylinder "first coordinate is `1`" is
clopen, so it is a finite union of cylinders, and its `μ(s)`-measure is `P(s)` for an integer
polynomial `P` built from the cylinder tree (`(1 - X)·P_left + X·P_right` at each node). Then:

- `P(s) = r`;
- `P(0), P(1) ∈ {0, 1}`, because at `s = 0` and `s = 1` the measure is a point mass and every
  clopen set has measure `0` or `1`.

So mutual images give `r = P(s)` and `s = Q(r)` for integer polynomials `P`, `Q` with both
endpoint values in `{0, 1}`. Three consequences follow.

1. **Endpoints.** If `r ∈ {0, 1}`, then `r = P(s)` and the endpoint conditions on `Q` force
   `s ∈ {0, 1}`.
2. **Transcendental `r`.** `P ∘ Q` is an integer polynomial vanishing at `r` after subtracting
   `X`, so `P ∘ Q = X`, both degrees are `1`, and an affine integer polynomial with both endpoint
   values in `{0, 1}` and non-zero slope is `X` or `1 - X`. Hence `s ∈ {r, 1 - r}`.
3. **Algebraic `r ∈ (0, 1)`.** Put `R = ℤ[r, 1/r, 1/(1 - r)] ⊆ ℝ`. Then `r` and `1 - r` are units
   of `R`, and `s = Q(r) ∈ R`. In `R[X]`, `X - c` divides `P(X) - P(c)`, so `s` divides
   `P(s) - P(0)` and `s - 1` divides `P(s) - P(1)` in `R`. Each difference is `r` or `r - 1`, a
   unit; a divisor of a unit is a unit. Hence **`s` and `1 - s` are both units of `R`**: `s` is a
   solution of the unit equation in `R`.

Dougherty and Mauldin give an argument close to point 2, showing that non-trivial classes occur
only at algebraic `r` (Section 5); they do not discuss point 3. The cubic proof of `2156` uses the
observation of point 3 in the ring `ℤ[r]`.

**What is in Lean.** `lean/TopologyByExample/Wip/TbeOp1314Reduction.lean` (namespace
`TopologyByExample.Wip.TbeOp1314Reduction`, about 190 lines) proves:

- `transcendental_bound`: point 2;
- `factorRing r`, defined as `Subring.closure {r, r⁻¹, (1 - r)⁻¹}` in `ℝ`, and `mutual_units`:
  for `0 < r < 1` and mutual images `s`, there is `a ∈ factorRing r` with `a = s` and both `a`
  and `1 - a` units of `factorRing r`;
- `finite_of_unit_equation`: if, for every `r` algebraic over `ℤ` with `0 < r < 1`, the set
  `{a ∈ factorRing r | IsUnit a ∧ IsUnit (1 - a)}` is finite, then
  `MauldinCantorMeasureMutualContClassFinite` holds;
- `homeo_finite_of_unit_equation`: the same hypothesis gives
  `MauldinCantorMeasureHomeoClassFinite`, using `E(r) ⊆ F(r)` (`TbeOp1750.preserves_symm`).

It imports `Solutions/TbeOp1750/Upper.lean` (and through it the finite-test machinery
`TbeOp1750.pushforward_iff` of `Pullback.lean`). It builds with `lake build --wfail
TopologyByExample.Wip.TbeOp1314Reduction`, passes `lake lint -- --no-build` for that module, and
its theorems use only `propext`, `Classical.choice` and `Quot.sound`. As a `Wip/` module it is
not imported by the library root, so the default build and CI do not build it.

## 3. From the unit equation in `R` to the `S`-unit theorem (prose, unverified in Lean)

Let `K = ℚ(r)`, a number field since `r` is algebraic, embedded in `ℝ`. Let `S` consist of the
archimedean places of `K` and the finitely many prime ideals `𝔭` of `𝓞_K` with `v_𝔭(r) ≠ 0` or
`v_𝔭(1 - r) ≠ 0`. (If `v_𝔭(r) < 0` then `v_𝔭(1 - r) = v_𝔭(r)`, so the primes in the
denominator of `r` are included.) For `𝔭 ∉ S` the three generators `r`, `1/r`, `1/(1 - r)` have
`v_𝔭 = 0`, so `R ⊆ 𝓞_{K,S}`, the `S`-integers. A unit `a` of `R` has `a, a⁻¹ ∈ 𝓞_{K,S}`, so `a`
is an `S`-unit. Each solution of the unit equation in `R` is therefore a solution of

> `x + y = 1`, `x, y ∈ 𝓞_{K,S}^×`,

and the theorem needed is:

> **`S`-unit theorem.** For a number field `K` and a finite set `S` of places containing the
> archimedean ones, the equation `x + y = 1` has only finitely many solutions in `S`-units.

This is classical, usually attributed to Siegel (units), Mahler (`S`-units over `ℚ`) and Lang
(finitely generated subgroups of the multiplicative group of a field of characteristic `0`). The
monograph J.-H. Evertse and K. Győry, *Unit Equations in Diophantine Number Theory*, Cambridge
Studies in Advanced Mathematics 146 (2015), is the standard reference. **None of these sources was
read for this note**; the attributions are from memory and from the survey literature named in
Section 4. With the theorem, `{a ∈ R | a, 1 - a ∈ R^×}` is finite, which is the hypothesis of
`finite_of_unit_equation`, and both `1314` and `0569` would follow for every `r`.

Only the weakest case is needed: two terms, coefficients `1`, solutions in the fixed group
`R^×`. A proof for finitely generated subgroups of `ℝ^×` (Lang's form) would serve directly and
would avoid setting up `𝓞_{K,S}`, at the price of a harder theorem. No special feature of `R` or
of `s` was found that bypasses the theorem in general (`s` and `r` have the same degree, and
`r` is an algebraic integer exactly when `s` is, but neither fact bounds the solutions).

The prose of this section was written by AI agents and checked by a second AI agent; no human has
checked it.

## 4. What a formalisation of the arithmetic input would need

**What Mathlib has at the pin** (`d747d5237e0ed5c590edf2e8a9bf17702373c0a4`), checked by search of
the pinned sources: number fields, their places and completions; the product formula
(`NumberTheory/NumberField/ProductFormula.lean`); Dirichlet's unit theorem for `𝓞_K`
(`NumberTheory/NumberField/Units/DirichletTheorem.lean`); `S`-integers and `S`-units of the
fraction field of a Dedekind domain (`RingTheory/DedekindDomain/SInteger.lean`, whose docstring
lists finite generation of the `S`-units and Dirichlet's `S`-unit theorem as TODO); heights on
number fields and a Northcott theorem (`NumberTheory/Height/`); Siegel's lemma
(`NumberTheory/SiegelsLemma.lean`); Mahler measure; the house of an algebraic integer; Liouville's
theorem on approximation. Nothing was found on Thue's theorem, the Thue–Siegel–Roth theorem or its
`p`-adic forms, the subspace theorem, linear forms in logarithms (Baker), or the unit or `S`-unit
equation. One web search in mathematical terms found no formalisation of the `S`-unit theorem or
of Thue's theorem in another proof assistant; this is not an exhaustive survey.

**Routes, from the literature as summarised in surveys** (the original papers were not read):

- *Siegel's route.* Reduce `x + y = 1` in `S`-units to finitely many Thue–Mahler equations, and
  prove those finite by a Thue–Siegel–Roth-type approximation theorem at finitely many places,
  archimedean and `p`-adic. Ineffective. Needs a Roth or Thue–Siegel theorem over a number field
  with non-archimedean places, the hardest single component.
- *Baker's route.* Effective bounds from lower bounds for linear forms in logarithms, archimedean
  and `p`-adic (Baker; Baker–Wüstholz; Yu for the `p`-adic case). Each lower bound is a long
  transcendence argument. It would also give, for a fixed `r`, a computable list (algorithms and a
  SageMath implementation for the `S`-unit equation exist: A. Alvarado, A. Koutsianas,
  B. Malmskog, C. Rasmussen, C. Vincent and M. West, arXiv:1903.00977), but a Lean proof would still
  need the bound.
- *Padé / hypergeometric route.* F. Beukers and H. P. Schlickewei, *The equation x + y = 1 in
  finitely generated groups*, Acta Arith. 78 (1996), bound the number of solutions in a finitely
  generated subgroup of rank `n` explicitly, by Padé approximation to binomial functions and a
  gap principle, without Roth's theorem or the subspace theorem. A recent refinement in the same
  style is N. Hirata-Kohno, M. Kawashima, A. Poëls and Y. Washio, arXiv:2211.14399. Of the routes
  known to us this looks the most self-contained, and Mathlib's heights, product formula and
  Siegel's lemma are relevant ingredients. This judgement is an AI agent's, made without reading
  either paper.
- *Survey.* J.-H. Evertse, K. Győry, C. L. Stewart and R. Tijdeman, *S-unit equations and their
  applications*, in *New Advances in Transcendence Theory* (1988).

**Special cases that do not need the theorem.** For a fixed field, ad hoc arithmetic may suffice,
as in `2156`. When `R^×` has rank `1` modulo `±1` (generated by one real `ε` with `|ε| ≠ 1`), the
equation `±εᵃ ± εᵇ = 1` has finitely many solutions by an elementary comparison of sizes at the real place; this
covers few `r` (for example `r = 1/2`), all already known. Skolem's `p`-adic method handles some
fields where the rank is small compared with the degree; it was not examined. None of these gives
all `r`.

**Size.** A rough guess by an AI agent, not a measurement: some thousands of lines for the
connection to `𝓞_{K,S}` and finite generation of the `S`-units, and of the order of ten thousand
or more for the `S`-unit theorem itself by any of the routes above.

## 5. Literature

- **Dougherty and Mauldin.** R. Dougherty and R. D. Mauldin, *On homeomorphic product measures on
  the Cantor set*, arXiv:math/0411301 (v2, 2005). Read. Their Theorem 1, attributed to several
  authors (Navarro-Bermudez for rational and transcendental `r`; Huang for algebraic integers of
  degree `2`), says that for those `r` both classes are `{r, 1 - r}`; they record the degree
  argument of point 2 above, and that mutually reducible `r`, `s` have the same degree and are
  algebraic integers together. They cite Huang and Pinch for classes with at least four elements
  in every degree `n ≥ 3`, and at least `2ᵏ` elements in degree `2ᵏ + 1`. Their closing list
  repeats Mauldin's question whether there is an infinite class of either kind as open. The paper
  contains no unit-equation argument.
- **Austin** (cited by Dougherty and Mauldin) showed that the two equivalences differ, so `E(r)`
  can be smaller than `F(r)`. Not read.
- **The `S`-unit literature**: Section 4. Not read for this note.
- One web search, in mathematical terms only, for Bernoulli measures on the Cantor set together
  with the `S`-unit equation found nothing relevant. Later literature on Mauldin's question was
  not searched further. The argument of Sections 2–3 is short and may well be known; it is not
  claimed as new.

## 6. Status

What is **Lean-checked**: the reduction of `1314` and of `0569` to finiteness of the unit equation
in `ℤ[r, 1/r, 1/(1 - r)]` for algebraic `r ∈ (0, 1)`, and the endpoint and transcendental cases
outright (`Wip/TbeOp1314Reduction.lean`). It was written by OpenAI's Codex (GPT-6.2 Astra),
rebuilt by a Claude agent, and moved into `Wip/` against current `main`, with the corollary for
`0569` added, by Claude in the session that wrote this note.

What is **prose checked only by AI agents**: Section 3, that the units of that ring are `S`-units
for the stated `S`.

What is **taken from the literature without reading it here**: the `S`-unit theorem and the
attributions and routes of Section 4.

No solution record was added and the catalogue is unchanged. The two problems remain open in the
repository. If the prose step is right, both have positive answers given the `S`-unit theorem,
and the gap is that theorem's absence from Mathlib; this note records the gap and leaves it.

This note was written by Claude (Anthropic's AI model) working under the direction of Lucas
Wiman (lucaswiman).
