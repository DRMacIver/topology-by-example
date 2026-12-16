/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov, Deklan Webster
-/
module

public import Mathlib.Topology.MetricSpace.Bounded
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer060
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer061
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer062
import TopologyByExample.OpenProblems.Resolved.Opit2Ch57To70
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ2
public import TopologyByExample.OpenProblems.Resolved.TkachukCpOpenProblems
public import TopologyByExample.OpenProblems.Resolved.TkachukCpVol4
public import TopologyByExample.Theorems.Consolidated.GeneralLayer026
public import TopologyByExample.Theorems.Consolidated.GeneralLayer032
public import TopologyByExample.Theorems.Consolidated.TreeLikePart02
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.PolishSpacesZeroDimChar

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer063`

DAG-level domain-clustered bundle of 9 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CpIntervalPseudocompact/Main.lean
section _Consolidated_001

/-!
# Cofinally Polish and pseudocomplete `C_p(X, [0, 1])` is pseudocompact

For a Tychonoff space `X` we prove that each of the following makes `C(X, [0, 1])` `ω`-full in
`[0, 1]^X` (every function on a countable subset of `X` extends continuously), and hence makes
`C_p(X, [0, 1])` pseudocompact:

* `C_p(X, [0, 1])` has a dense cofinally Polish subspace (`omegaFull_of_dense_isCofinallyPolish`);
* `C_p(X, [0, 1])` is cofinally Polish (`omegaFull_of_isCofinallyPolish`);
* `C_p(X, [0, 1])` is pseudocomplete (`omegaFull_of_isPseudocomplete`).

These are implications of Theorem 4.3 of A. V. Osipov, *On properties close to Polish cofinality
in spaces of Baire-one and continuous functions*, arXiv:2610.04487v1 (2026), an arXiv preprint,
read in full. Osipov's proof cites results we did not read (V. V. Tkachuk, RACSAM 115 (2021),
Theorem 3.3, for the dense cofinally Polish case; T. Banakh and O. Hryniv, Visnyk Lviv. Univ.
(2018), T. Banakh and S. Gabriyelyan, Topology Appl. 272 (2020), and Lemma 3.1 of another paper
of Osipov, for the pseudocomplete case). The proof here does not use them; it is the agents' own,
borrowing from Osipov's proof of the pseudocomplete case the idea of wrapping `[0, 1]` around the
circle: for a countable `A ⊆ X`, the map `f ↦ (2π f(a))_{a ∈ A}` into the torus `𝕋^A` sends open
sets of the dense subspace to somewhere dense sets, and a back-and-forth construction
(`exists_eq_of_isPseudocomplete`) then shows that every point of `𝕋^A` is a difference of two
such images; composing with `θ ↦ (1 - cos θ) / 2` extends any function on `A`. The results are
not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CpIntervalPseudocompact

open OpenProblems.QagtPartQ3 (CpUnitInterval IsCofinallyPolish)
open OpenProblems.TkachukCpOpenProblems (IsPseudocomplete)

/-- If a map `φ` from a nonempty regular pseudocomplete space to a metrizable topological group
is continuous, has dense range, and sends nonempty open sets to somewhere dense sets, then every
element `u` of the group satisfies `φ p = u + φ q` for some `p`, `q`. -/
theorem exists_eq_add_of_isPseudocomplete {P Y : Type*} [TopologicalSpace P] [RegularSpace P]
    [Nonempty P] [TopologicalSpace Y] [AddGroup Y] [IsTopologicalAddGroup Y] [MetrizableSpace Y]
    (hP : IsPseudocomplete P) {φ : P → Y} (hφ : Continuous φ)
    (sd : ∀ V : Set P, IsOpen V → V.Nonempty → (interior (closure (φ '' V))).Nonempty)
    (hd : DenseRange φ) (u : Y) : ∃ p q, φ p = u + φ q := by
  let τ := Homeomorph.addLeft u
  refine exists_eq_of_isPseudocomplete hP hP hφ (continuous_const.add hφ) sd
    (fun W hW hWn ↦ ?_) ?_
  · have himg : (fun q ↦ u + φ q) '' W = τ '' (φ '' W) := by
      rw [image_image]; rfl
    rw [himg, ← τ.image_closure, ← τ.image_interior]
    exact (sd W hW hWn).image _
  · have : (fun q ↦ u + φ q) = τ ∘ φ := rfl
    rw [this]
    exact τ.surjective.denseRange.comp hd τ.continuous

variable {X : Type} [TopologicalSpace X]

/-- The constant function `0` shows that `C_p(X, [0, 1])` is nonempty. -/
instance : Nonempty (CpUnitInterval X) := ⟨⟨fun _ ↦ 0, continuous_const⟩⟩

/-- If `C_p(X, [0, 1])` is pseudocomplete, then `C(X, [0, 1])` is `ω`-full in `[0, 1]^X`. -/
theorem omegaFull_of_isPseudocomplete [T35Space X] (h : IsPseudocomplete (CpUnitInterval X)) :
    OmegaFull X := by
  intro A hA s
  have : Countable A := hA.to_subtype
  refine exists_cp_eq_on_of_forall_angle A (fun u ↦ ?_) s
  obtain ⟨p, q, hpq⟩ := exists_eq_add_of_isPseudocomplete h (continuous_angleMap A)
    (fun V hV hVn ↦ by
      simpa using nonempty_interior_closure_angleMap dense_univ A hV (by simpa using hVn))
    (by simpa [DenseRange, image_univ] using dense_angleMap_image dense_univ A) u
  exact ⟨p, q, fun a ↦ congrFun hpq a⟩

/-- If `C_p(X, [0, 1])` has a dense cofinally Polish subspace, then `C(X, [0, 1])` is `ω`-full
in `[0, 1]^X`. -/
theorem omegaFull_of_dense_isCofinallyPolish [T35Space X] {D : Set (CpUnitInterval X)}
    (hD : Dense D) (hDc : IsCofinallyPolish D) : OmegaFull X := by
  intro A hA s
  have : Countable A := hA.to_subtype
  -- the restriction map to `A`, onto its range `M`
  let r : D → (A → Icc (0 : ℝ) 1) := fun d a ↦ d.val.val a
  have hr : Continuous r := continuous_pi fun a ↦
    ((continuous_apply (a : X)).comp continuous_subtypeVal).comp continuous_subtypeVal
  obtain ⟨P, _, g, h, hP, hg, hgs, hh, -, hhg⟩ :=
    hDc (range r) (rangeFactorization r) inferInstance inferInstance
      (hr.subtype_mk _) rangeFactorization_surjective
  have hP' : IsPseudocomplete P := isPseudocomplete_of_polishSpace
  have hDne : D.Nonempty := hD.nonempty
  have : Nonempty P := ⟨g ⟨hDne.some, hDne.some_mem⟩⟩
  let φ : P → A → Real.Angle := fun p a ↦ angleOf ((h p).val a)
  have hφ : Continuous φ := continuous_pi fun a ↦ continuous_angleOf.comp
    ((continuous_apply a).comp (continuous_subtypeVal.comp hh))
  have hφg : ∀ d : D, φ (g d) = angleMap A d.val := fun d ↦ by
    funext a
    simp only [φ, angleMap, hhg d]
    rfl
  -- images of open sets of `P` are images of relatively open sets of `D`
  have himg : ∀ V : Set P, φ '' V = angleMap A '' (Subtype.val '' (g ⁻¹' V)) := by
    intro V
    ext y
    constructor
    · rintro ⟨p, hp, rfl⟩
      obtain ⟨d, rfl⟩ := hgs p
      exact ⟨d.val, ⟨d, hp, rfl⟩, (hφg d).symm⟩
    · rintro ⟨_, ⟨d, hd, rfl⟩, rfl⟩
      exact ⟨g d, hd, hφg d⟩
  refine exists_cp_eq_on_of_forall_angle A (fun u ↦ ?_) s
  obtain ⟨p, q, hpq⟩ := exists_eq_add_of_isPseudocomplete hP' hφ (fun V hV hVn ↦ by
      obtain ⟨O, hO, hOV⟩ := isOpen_induced_iff.1 (hV.preimage hg)
      have hval : Subtype.val '' (g ⁻¹' V) = O ∩ D := by
        rw [← hOV]
        ext x
        simp [and_comm]
      obtain ⟨p, hp⟩ := hVn
      obtain ⟨d, rfl⟩ := hgs p
      rw [himg, hval]
      refine nonempty_interior_closure_angleMap hD A hO ⟨d.val, ?_, d.property⟩
      have : d.val ∈ Subtype.val '' (g ⁻¹' V) := ⟨d, hp, rfl⟩
      rw [hval] at this
      exact this.1)
    (by
      have : range φ = angleMap A '' D := by
        rw [← image_univ, himg, preimage_univ, image_univ, Subtype.range_coe]
      rw [DenseRange, this]
      exact dense_angleMap_image hD A) u
  obtain ⟨d₁, rfl⟩ := hgs p
  obtain ⟨d₂, rfl⟩ := hgs q
  rw [hφg, hφg] at hpq
  exact ⟨d₁.val, d₂.val, fun a ↦ congrFun hpq a⟩

/-- A cofinally Polish space is cofinally Polish as the subspace `univ` of itself. -/
theorem isCofinallyPolish_univ {Z : Type} [TopologicalSpace Z] (h : IsCofinallyPolish Z) :
    IsCofinallyPolish (univ : Set Z) := by
  intro M _ f hM hM' hf hfs
  obtain ⟨P, _, g, k, hP, hg, hgs, hk, hks, hkg⟩ :=
    h M (fun z ↦ f ⟨z, trivial⟩) hM hM' (hf.comp (continuous_id.subtype_mk _))
      (fun m ↦ by obtain ⟨⟨z, -⟩, rfl⟩ := hfs m; exact ⟨z, rfl⟩)
  exact ⟨P, inferInstance, g ∘ Subtype.val, k, hP, hg.comp continuous_subtypeVal,
    fun p ↦ by obtain ⟨z, rfl⟩ := hgs p; exact ⟨⟨z, trivial⟩, rfl⟩, hk, hks,
    fun z ↦ hkg z.val⟩

/-- If `C_p(X, [0, 1])` is cofinally Polish, then `C(X, [0, 1])` is `ω`-full in `[0, 1]^X`. -/
theorem omegaFull_of_isCofinallyPolish [T35Space X] (h : IsCofinallyPolish (CpUnitInterval X)) :
    OmegaFull X :=
  omegaFull_of_dense_isCofinallyPolish dense_univ (isCofinallyPolish_univ h)

end TopologyByExample.CpIntervalPseudocompact

end
end

end _Consolidated_001

-- Source: OkunevImage/Surjection.lean
section _Consolidated_002

/-!
# A surjection between pointwise function spaces

Let K be the double arrow and let D be the underlying set of the unit interval given the
discrete topology. From a sequence in Cₚ(K), reserve two terms for the offset and the scale.
The remaining pairs of terms specify positive and negative finite profiles via their jumps
across the split points of K. Their geometric series give the two parts of any function
in Cₚ(A(D)) after subtracting its value at infinity and normalizing its range. Since
Cₚ(ℕ × K) is the full sequence space of Cₚ(K), this gives a continuous surjection.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology Function _root_.OnePoint

namespace TopologyByExample.OpenProblems.Solutions.OkunevSeries

open FiniteCoordinates (Y)

variable {D : Type} [TopologicalSpace D] [DiscreteTopology D]

private abbrev Params (D : Type) := ℝ × ℝ × (Bool → ℕ → Y D)

private def flatten (p : Params D) : CpSpace (_root_.OnePoint D) :=
  ⟨fun x ↦ p.1 + p.2.1 * (decode (p.2.2 true) x - decode (p.2.2 false) x),
    continuous_const.add (continuous_const.mul
      ((continuous_decode_right _).sub (continuous_decode_right _)))⟩

private theorem continuous_flatten : Continuous (flatten (D := D)) := by
  refine (continuous_pi fun x ↦ continuous_fst.add (continuous_snd.fst.mul (?_ : Continuous
    fun p : Params D ↦ decode (p.2.2 true) x - decode (p.2.2 false) x))).subtype_mk _
  exact ((continuous_decode_left x).comp ((continuous_apply true).comp continuous_snd.snd)).sub
    ((continuous_decode_left x).comp ((continuous_apply false).comp continuous_snd.snd))

private theorem surjective_flatten : Surjective (flatten (D := D)) := by
  classical
  intro f
  let a := f.val ∞
  let g (x : _root_.OnePoint D) : ℝ := f.val x - a
  have hc : Continuous g := f.property.sub continuous_const
  obtain ⟨m, hm⟩ := (isCompact_range hc.abs).bddAbove
  let M := max m 1
  have hM : 0 < M := lt_of_lt_of_le zero_lt_one (le_max_right ..)
  have hm' (x) : |g x / M| ≤ 1 := by
    rw [abs_div, abs_of_pos hM, div_le_one hM]
    exact (hm (mem_range_self x)).trans (le_max_left ..)
  let h (d : D) := g d / M
  have ht : Tendsto h cofinite (𝓝 0) := by
    have hh := ((continuous_iff_from_discrete g).mp hc).div_const M
    simpa [g, a, h] using hh
  have hp (d) : max (h d) 0 ∈ Icc (0 : ℝ) 1 :=
    ⟨le_max_right .., max_le ((le_abs_self _).trans (hm' _)) zero_le_one⟩
  have hn (d) : max (-h d) 0 ∈ Icc (0 : ℝ) 1 :=
    ⟨le_max_right .., max_le ((neg_le_abs _).trans (hm' _)) zero_le_one⟩
  obtain ⟨v, hv⟩ := encode (fun d ↦ max (h d) 0) hp
    (by simpa using ht.max (tendsto_const_nhds (x := (0 : ℝ))))
  obtain ⟨w, hw⟩ := encode (fun d ↦ max (-h d) 0) hn
    (by simpa using ht.neg.max (tendsto_const_nhds (x := (0 : ℝ))))
  refine ⟨(a, M, fun b ↦ cond b v w), Subtype.ext (funext fun x ↦ ?_)⟩
  induction x using OnePoint.rec with
  | infty => simp [flatten, a]
  | coe d =>
    change a + M * (decode v d - decode w d) = f.val d
    rw [hv, hw]
    have hh : max (h d) 0 - max (-h d) 0 = h d := by by_cases h0 : 0 ≤ h d <;> grind
    rw [hh]
    dsimp [h, g]
    field_simp
    ring

/-- The discrete label set of cardinality continuum. -/
abbrev Labels := WithDiscreteTopology unitInterval

/-- A real-valued function on a countable sum packs a scale, an offset and two sequences
of finite-support jump profiles. -/
theorem cp_surjection :
    ∃ φ : CpSpace (ℕ × DoubleArrow) → CpSpace (_root_.OnePoint Labels),
      Continuous φ ∧ Surjective φ := by
  classical
  let e := WithTopology.equiv unitInterval ⊥
  obtain ⟨J, hJ, hsJ⟩ := FiniteCoordinates.double_surjection
  let lift (v : Y unitInterval) : Y Labels := ⟨fun d ↦ v.val (e d),
    v.property.preimage e.injective.injOn⟩
  have hl : Continuous lift := by
    apply Continuous.subtype_mk
    apply continuous_pi
    intro d
    exact (continuous_apply (e d)).comp
      (continuous_subtypeVal (p := fun z : unitInterval → unitInterval ↦ {i | z i ≠ 0}.Finite))
  have hsl : Surjective lift := by
    intro v
    exact ⟨⟨fun d ↦ v.val (e.symm d), v.property.preimage e.symm.injective.injOn⟩,
      Subtype.ext (funext fun d ↦ by simp [lift])⟩
  let Φ := lift ∘ J
  have hΦ := hl.comp hJ
  have hsΦ := hsl.comp hsJ
  let K := DoubleArrow
  let T := Bool ⊕ (Bool × ℕ)
  let : Denumerable T := Denumerable.ofEncodableOfInfinite T
  let idx : T ≃ ℕ := Denumerable.eqv T
  let k₀ : K := ⊥
  let sec (i : T) (f : CpSpace (ℕ × K)) : CpSpace K :=
    ⟨fun k ↦ f.val (idx i, k), f.property.comp (continuous_const.prodMk continuous_id)⟩
  have hsec (i : T) : Continuous (sec i) := by
    apply Continuous.subtype_mk
    apply continuous_pi
    intro k
    exact (continuous_apply (idx i, k)).comp continuous_subtypeVal
  let P (f : CpSpace (ℕ × K)) : Params Labels :=
    (f.val (idx (.inl true), k₀), f.val (idx (.inl false), k₀),
      fun b n ↦ Φ (sec (.inr (b, n)) f))
  have hP : Continuous P := by
    exact ((continuous_apply _).comp continuous_subtypeVal).prodMk
      (((continuous_apply _).comp continuous_subtypeVal).prodMk
        (continuous_pi fun b ↦ continuous_pi fun n ↦ hΦ.comp (hsec (.inr (b, n)))))
  have hsP : Surjective P := by
    rintro ⟨a, M, p⟩
    choose w hw using fun b n ↦ hsΦ (p b n)
    let F : T → CpSpace K := Sum.elim
      (fun b ↦ ⟨fun _ ↦ cond b a M, continuous_const⟩) (fun i ↦ w i.1 i.2)
    let f : CpSpace (ℕ × K) := ⟨fun x ↦ (F (idx.symm x.1)).val x.2,
      continuous_prod_of_discrete_left.mpr (fun j ↦ (F (idx.symm j)).property)⟩
    refine ⟨f, Prod.ext ?_ (Prod.ext ?_ ?_)⟩
    · simp [P, f, F, Sum.elim]
    · simp [P, f, F, Sum.elim]
    · funext b n
      apply (congrArg Φ ?_).trans (hw b n)
      exact Subtype.ext (funext fun k ↦ by simp [sec, f, F, Sum.elim])
  exact ⟨flatten ∘ P, continuous_flatten.comp hP, surjective_flatten.comp hsP⟩

end TopologyByExample.OpenProblems.Solutions.OkunevSeries

end

end _Consolidated_002

-- Source: TbeOp0502/Scalar.lean
section _Consolidated_003

/-!
# Scalar perturbations of the doubling map

We use the real line as a coordinate along the dense ray, with the two symmetries of
the fold. The last condition is an approximate nesting formulation of the crooked
iteration property in P. Minc, *A hereditarily indecomposable tree-like continuum
without the fixed point property*, §2.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502

/-- A perturbation of the doubling map that expands intervals and bends their images. -/
structure Scalar where
  /-- The perturbed map on the real line. -/
  u : ℝ → ℝ
  /-- Continuity before folding. -/
  cont : Continuous u
  /-- Reflection symmetry. -/
  odd : ∀ x, u (-x) = -u x
  /-- Translation rule. -/
  period : ∀ (k : ℤ) (x : ℝ), u (2 * k + x) = 4 * k + u x
  /-- Uniform bound on the perturbation. -/
  near : ∀ x, |u x - 2 * x| ≤ 1 / 8
  /-- Lower bound on the expansion of every compact interval. -/
  expands : ∀ I : Set ℝ, IsCompact I → IsConnected I →
    (3 / 2) * Metric.diam I ≤ Metric.diam (u '' I)
  /-- Intersecting intervals have approximately nested images under a common iterate
  whenever their combined image stays within the specified diameter bound. -/
  bends : ∀ μ δ : ℝ, 0 < μ → 0 < δ → ∃ n : ℕ, ∀ I J : Set ℝ,
    IsCompact I → IsConnected I → IsCompact J → IsConnected J → (I ∩ J).Nonempty →
    Metric.diam (u^[n] '' (I ∪ J)) ≤ μ →
    (∀ x ∈ u^[n] '' I, ∃ y ∈ u^[n] '' J, |x - y| ≤ δ) ∨
      (∀ x ∈ u^[n] '' J, ∃ y ∈ u^[n] '' I, |x - y| ≤ δ)

end TopologyByExample.OpenProblems.Solutions.TbeOp0502

end
end

end _Consolidated_003

-- Source: TbeOp0801.lean
section _Consolidated_004

/-!
# Failure of Michael's selection principle in complete metrizable vector spaces

TBE-OP-0801 and TBE-OP-1379 fail for the whole space of half-summable real sequences,
which also answers TBE-OP-0770 and TBE-OP-1001. The same compact test applied in an
arbitrary non-locally-convex metrizable vector space refutes TBE-OP-0771.

The construction uses the finite simplex obstruction suggested by Filippov's example
for Michael's question on convex Gδ sets. Here every face is compact in the ambient
space. The vertices become small while their convex hulls escape a fixed neighborhood.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.SelectionObstruction

open Half

/-- The general non-locally-convex absolute selector of TBE-OP-0771 cannot exist. -/
theorem disproved0771 :
    ¬ RecentProgress3Part2.RepovsSemenovNonLocallyConvexFSpaceAbsoluteSelector := by
  rintro ⟨E, ag, modE, top, hT, hcm, ha, hs, ⟨U, hU, hu, hbad⟩, hsel⟩
  let : ContinuousSMul ℝ E := ⟨hs⟩
  let : IsTopologicalAddGroup E := {
    continuous_add := ha
    continuous_neg := by
      have hneg : Continuous fun x : E => (-1 : ℝ) • x := continuous_const.smul continuous_id
      simpa only [neg_one_smul] using hneg }
  obtain ⟨X, t, F, hX, hm, hF, hopen, hno⟩ := counterexample U hU hu
    (fun V hV hv hc => hbad V hV hv fun _ hx _ hy _ ht ht' =>
      hc hx hy (sub_nonneg.mpr ht') ht (sub_add_cancel _ _))
  obtain ⟨f, hf, hf'⟩ := hsel X F inferInstance inferInstance (fun x =>
    ⟨(hF x).1, (hF x).2.1, fun _ hy _ hz _ ht ht' =>
      (hF x).2.2 hy hz (sub_nonneg.mpr ht') ht (sub_add_cancel _ _)⟩) hopen
  exact hno f hf hf'

private theorem half_test :
    ∃ (X : Type) (_ : TopologicalSpace X) (F : X → Set Space),
      CompactSpace X ∧ MetrizableSpace X ∧
      (∀ x, (F x).Nonempty ∧ IsClosed (F x) ∧ Convex ℝ (F x)) ∧
      (∀ V : Set Space, IsOpen V → IsOpen {x | (F x ∩ V).Nonempty}) ∧
      ∀ f : X → Space, Continuous f → (∀ x, f x ∈ F x) → False :=
  counterexample _ Metric.isOpen_ball (Metric.mem_ball_self one_pos) no_convex_nhds

/-- TBE-OP-1001 fails with the precise generated topology on half-summable sequences. -/
theorem disproved1001 :
    ¬ RecentProgress3Part2.DobrowolskiLHalfAbsoluteSelectorCompactMetric := by
  intro h
  obtain ⟨X, t, F, hX, hm, hF, hopen, hno⟩ := half_test
  have hp := h X F hX hm
  change (∀ x, (F x).Nonempty ∧ @IsClosed Space statedTopology (F x) ∧
    ∀ y ∈ F x, ∀ z ∈ F x, ∀ r : ℝ, 0 ≤ r → r ≤ 1 →
      ∃ u ∈ F x, ∀ i, coord u i = (1 - r) * coord y i + r * coord z i) →
    (∀ U : Set Space, @IsOpen Space statedTopology U → IsOpen {x | (F x ∩ U).Nonempty}) →
    ∃ f : X → Space, @Continuous X Space _ statedTopology f ∧ ∀ x, f x ∈ F x at hp
  rw [statedTopology_eq] at hp
  obtain ⟨f, hf, hf'⟩ := hp (fun x => ⟨(hF x).1, (hF x).2.1, fun y hy z hz r hr hr' =>
    ⟨(1 - r) • y + r • z, (hF x).2.2 hy hz (sub_nonneg.mpr hr') hr (sub_add_cancel _ _),
      fun _ => rfl⟩⟩) hopen
  exact hno f hf hf'

/-- TBE-OP-0770 already fails on compact metrizable spaces. -/
theorem disproved0770 :
    ¬ RecentProgress3Part2.DobrowolskiLHalfAbsoluteSelectorParacompact := by
  intro h
  apply disproved1001
  intro X t F hc hm
  exact h X F inferInstance inferInstance

/-- The compact metric variant of Michael's Question 3.4, TBE-OP-1379. -/
theorem disproved1379 :
    ¬ Opit1GeneralContinuaAlgCp.MichaelSelectionCompleteMetrizableTvsCompactMetric := by
  intro h
  obtain ⟨X, t, F, hX, hm, hF, hopen, hno⟩ := half_test
  let K : Set Space := univ
  let g (y : Space) : ↥K := ⟨y, mem_univ _⟩
  have hg : Continuous g := continuous_id.subtype_mk _
  let φ (x : X) := (Subtype.val : ↥K → Space) ⁻¹' F x
  have hl : Opit1GeneralContinuaAlgCp.IsLowerSemicontinuousMulti φ := by
    intro V hV
    have hhit : {x | (φ x ∩ V).Nonempty} = {x | (F x ∩ g ⁻¹' V).Nonempty} := by
      ext x
      exact ⟨fun ⟨y, hy, hyV⟩ => ⟨y.val, hy, hyV⟩, fun ⟨y, hy, hyV⟩ => ⟨g y, hy, hyV⟩⟩
    rw [hhit]
    exact hopen _ (hV.preimage hg)
  have hp := h X Space hX hm inferInstance continuous_add continuous_neg continuous_smul
    K isClosed_univ (fun _ _ _ _ _ _ _ => mem_univ _) φ hl
  have himage (x : X) : Subtype.val '' φ x = F x :=
    Subset.antisymm (image_preimage_subset _ _) fun y hy => ⟨g y, hy, rfl⟩
  have hp' : ∀ x, (φ x).Nonempty ∧ IsClosed (φ x) ∧
      Opit1GeneralContinuaAlgCp.IsRealConvex (Subtype.val '' φ x) := by
    intro x
    rw [himage]
    obtain ⟨⟨y, hy⟩, hcl, hc⟩ := hF x
    exact ⟨⟨g y, hy⟩, hcl.preimage continuous_subtypeVal, fun _ hz _ hw _ hr hr' =>
      hc hz hw hr (sub_nonneg.mpr hr') (add_sub_cancel _ _)⟩
  obtain ⟨f, hf, hf'⟩ := hp hp'
  exact hno _ (continuous_subtypeVal.comp hf) hf'

/-- Michael's selection question for complete metrizable real TVSs, TBE-OP-0801. -/
theorem disproved0801 :
    ¬ Opit1GeneralContinuaAlgCp.MichaelSelectionCompleteMetrizableTvs := by
  intro h
  apply disproved1379
  intro X Y tX a m tY hc hm
  exact h X Y inferInstance inferInstance

end TopologyByExample.OpenProblems.Solutions.SelectionObstruction

end

end _Consolidated_004

-- Source: TbeOp2326.lean
section _Consolidated_005

/-!
# Noncosmic σ-compact images of pointwise function spaces

These examples answer Problems 4.11–4.13 and 4.15 of V. V. Tkachuk, *Condensations of
Cₚ(X) onto σ-compact spaces*, Applied General Topology 10 (2009), 39–48, p. 47.
The Eberlein, Corson and perfectly normal cases are also Problems 71–73 on p. 36 of
his survey *Sixteen years of Cₚ-theory*.

For an uncountable discrete set, the differences from the value at infinity on its one-point
compactification vanish cofinitely. On the double arrow, jumps across adjacent pairs have
the same property. In both cases, thresholding the differences gives a continuous map
onto the finite-support cube. This cube is σ-compact and has no countable network.

This file was written by Codex (OpenAI's GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions

open FiniteCoordinates

/-- The Eberlein compact case of Tkachuk's question. -/
theorem TbeOp2326.disproved : ¬ TkachukCpVol4.EberleinCpSigmaCompactImageCosmic := not_eberlein

/-- The Corson compact case of the same question. -/
theorem TbeOp2769.disproved : ¬ TkachukCpVol4.CorsonCpSigmaCompactImageCosmic := not_corson

/-- Even the Lindelöf Σ hypothesis on the domain function space is insufficient. -/
theorem TbeOp2317.disproved :
    ¬ TkachukCpOpenProblems.LindelofSigmaCpSurjectionOntoSigmaCompactIsCosmic := by
  let D := WithDiscreteTopology ℝ
  have : Uncountable D := (WithTopology.equiv ℝ ⊥).uncountable_iff.mpr inferInstance
  obtain ⟨φ, hc, hs⟩ := fort_surjection D
  intro h
  exact no_network D (h (OnePoint D) (Y D) φ inferInstance
    (OnePointLindelofSigma.lindelofSigma_cp_onePoint D) inferInstance (sigmaCompact D) hc hs).2.2

/-- The perfectly normal compact case from the problem book. -/
theorem TbeOp1899.disproved :
    ¬ TkachukCpOpenProblems.PerfectlyNormalCompactCpSigmaCompactImageCountableNetwork :=
  not_perfect_countableNetwork

/-- The perfectly normal compact case from the survey. -/
theorem TbeOp3517.disproved : ¬ QagtPartQ2.TkachukPerfectlyNormalCompactCpOntoSigmaCompactCosmic :=
  not_perfect_cosmic

end TopologyByExample.OpenProblems.Solutions

end

end _Consolidated_005

-- Source: TbeOp2408.lean
section _Consolidated_006

/-!
# TBE-OP-2408: Polish `G`-completions need not preserve dimension

Megrelishvili asked (Open Problems in Topology II, Chapter 43, Question 2.10, Problem 995)
whether every second-countable `G`-Tychonoff space of covering dimension at most `n`, for a
Polish group `G`, embeds densely and equivariantly in a Polish `G`-space of covering dimension at
most `n`. J. van Mill, *On the `G`-compactifications of the rational numbers*, Monatsh. Math.
157 (2009) 257–266, answered this negatively: for a homogeneous metrizable compactum `X` such that
`X` minus any point is countable dense homogeneous, and a countable dense `D ⊆ X`, there is a
Polish group acting on `D` for which `X` is the only Čech-complete equivariant extension of `D`
in which `D` is dense; he takes `X` to be the Hilbert cube.

We formalize the case `n = 0` in an interval variant of van Mill's argument. The space is the
set `D` of rational points of `(0, 1)`, of covering dimension `0`; the group `Aut` is the group of
order automorphisms of `D` with the topology of pointwise convergence (a Polish group), acting
on `D` and, by increasing homeomorphisms, on the unit interval. We prove that every Polish space
`Y` containing `D` densely and equivariantly is connected (`connectedSpace_of_extension`), so
`Y` does not have covering dimension `0`. Van Mill proves more, that such a `Y` is equivalent
to `X`; the connectedness argument here, which uses the Baire category theorem on the set of
points where the embedding has a limit, and the use of the interval and of the order
automorphism group in place of van Mill's homeomorphism group with its Polish refinement, are
departures made for this formalization.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set Filter Topology Function unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2408

open Opit2Ch38To55

/-- The action of `Aut` on `D` is a continuous action. -/
theorem isGAction_actD : IsGAction actD :=
  ⟨continuous_actD₂, fun _ ↦ rfl, fun _ _ _ ↦ rfl⟩

/-- The action of `Aut` on the unit interval is a continuous action. -/
theorem isGAction_act : IsGAction act :=
  ⟨continuous_act₂, fun x ↦ by rw [act_one, id], fun g h x ↦ by rw [act_mul, comp_apply]⟩

/-- `D` is `Aut`-Tychonoff: it embeds equivariantly in the unit interval. -/
theorem isGTychonoff_actD : IsGTychonoff actD :=
  ⟨isGAction_actD, I, inferInstance, act, Subtype.val, inferInstance, inferInstance,
    isGAction_act, IsEmbedding.subtypeVal, fun g d ↦ (act_apply g d).symm⟩

/-- Every Polish space containing `D` densely and equivariantly is connected. -/
theorem connectedSpace_of_extension {Y : Type} [TopologicalSpace Y] [PolishSpace Y]
    {actY : Aut → Y → Y} (hact : IsGAction actY) {e : D → Y} (he : Continuous e)
    (hd : DenseRange e) (heq : ∀ g d, e (actD g d) = actY g (e d)) : ConnectedSpace Y := by
  have hcont : ∀ g, Continuous (actY g) := fun g ↦
    hact.1.comp (continuous_const.prodMk continuous_id)
  obtain ⟨S, hS, hDS, hSlim⟩ := exists_isGδ_tendsto he
  -- A point of `S` in `(0, 1)` outside `D`, by the Baire category theorem.
  set C : Set I := D ∪ {0, 1}
  have hC : C.Countable := countable_D.union (toFinite _).countable
  have hCd : Dense Cᶜ := by
    have := dense_biInter_of_isOpen (f := fun c : I ↦ ({c}ᶜ : Set I))
      (fun c _ ↦ isOpen_compl_singleton) hC fun c _ ↦ dense_compl_singleton c
    convert this using 1
    ext x
    simp only [mem_compl_iff, mem_iInter₂]
    exact ⟨fun hx c hc h ↦ hx (h ▸ hc), fun h hx ↦ h x hx rfl⟩
  obtain ⟨a, haS, haC⟩ := (Dense.inter_of_Gδ hS hC.isGδ_compl (dense_D.mono hDS) hCd).nonempty
  simp only [C, mem_compl_iff, mem_union, mem_insert_iff, mem_singleton_iff, not_or] at haC
  obtain ⟨haD, ha0, ha1⟩ := haC
  have ha0' : 0 < a := lt_of_le_of_ne nonneg' (Ne.symm ha0)
  have ha1' : a < 1 := lt_of_le_of_ne le_one' ha1
  obtain ⟨y, hy⟩ := hSlim a haS
  refine connectedSpace_of_tendsto he hd fun x hx0 hx1 ↦ ?_
  by_cases hx : x ∈ D
  · refine ⟨e ⟨x, hx⟩, ?_⟩
    have := he.continuousAt (x := ⟨x, hx⟩)
    rwa [ContinuousAt, nhds_subtype] at this
  · obtain ⟨g, rfl⟩ := exists_act_eq haD hx ha0' ha1' hx0 hx1
    exact ⟨actY g y, tendsto_act hcont heq hy g⟩

/-- **Megrelishvili's Problem 995 has a negative answer** (van Mill, 2009): the Polish group
`Aut` acts on the zero-dimensional second-countable `Aut`-Tychonoff space `D`, and every Polish
dense equivariant extension of `D` is connected, hence not of covering dimension `0`. -/
theorem disproved : ¬ Opit2Ch38To55.MegrelishviliPolishGroupMetricGCompletionSameDim := by
  intro hP
  obtain ⟨Y, _, actY, e, hY, hact, hemb, hd, heq, hdim⟩ :=
    hP Aut D actD 0 inferInstance inferInstance inferInstance inferInstance isGTychonoff_actD
      coveringDimLe_zero_D
  have := connectedSpace_of_extension hact hemb.continuous hd heq
  obtain ⟨d, hd⟩ := dense_D.nonempty
  obtain ⟨d', hd', -, hd'd⟩ := dense_D.exists_between (mem_D_pos hd)
  have hne : e ⟨d', hd'⟩ ≠ e ⟨d, hd⟩ := fun h ↦
    hd'd.ne (congr_arg Subtype.val (hemb.injective h))
  exact not_coveringDimLe_zero hne hdim

end TopologyByExample.OpenProblems.Solutions.TbeOp2408

end
end

end _Consolidated_006

-- Source: TbeOp4051.lean
section _Consolidated_007

/-!
# TBE-OP-4051: a metacompact countable-dimensional space without property `C`

We disprove `QagtPartQ1.FedorchukMetacompactCountableDimIsCSpace`, Fedorchuk's Question 4.6 in
*Questions on dimensions modulo simplicial complexes. II* (whether every weakly paracompact
countable-dimensional space is a `C`-space). Michael's subspace of Bing's Example G has covering
dimension zero (`TbeOp2915.michael_dim_zero`), so the whole space is a single finite-dimensional
piece, and it is not a `C`-space (`TbeOp2915.michael_not_c`).

The answer is elementary for the question as printed; no published source recording it was found.
It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4051

/-- Michael's subspace disproves the countable-dimensional implication. -/
theorem disproved : ¬ QagtPartQ1.FedorchukMetacompactCountableDimIsCSpace := by
  intro h
  let X := BingExampleG.Michael
  have hd : QagtPartQ1.IsCountableDimCovering X :=
    ⟨fun _ ↦ univ, eq_univ_of_forall (fun _ ↦ mem_iUnion.mpr ⟨0, trivial⟩),
      fun _ ↦ ⟨inferInstance, 0,
        TbeOp1242.coveringDimLe_of_homeomorph (Homeomorph.Set.univ X).symm
          TbeOp2915.michael_dim_zero⟩⟩
  have hc := h X inferInstance inferInstance hd
  exact TbeOp2915.michael_not_c fun U ho hessential ↦ hessential (hc U ho)

end TopologyByExample.OpenProblems.Solutions.TbeOp4051

end

end _Consolidated_007

-- Source: TreeLike/PeriodicPointFree/Main.lean
section _Consolidated_008

/-!
# A tree-like continuum with a self-map without periodic points

The continuum `Xm` of `MincInstance` is tree-like: the maps `σt k` onto finite trees descend to
`Xm` (they respect the identifications made by `Φ`, `Φ_eq_iff`), are surjective, each determines
the previous one, and together they separate the points of `Xm`; so `Xm` has tree covers
(`hasTreeCovers_of_separating`). Its self-map `fm` has no periodic points (`fm_no_periodic`).
This answers negatively three catalogue questions: whether every self-map of a tree-like
continuum has a periodic point (TBE-OP-0122 and TBE-OP-2075), and whether every homeomorphism of
one does (TBE-OP-2518, through the natural extension of `fm` restricted to its eventual image,
`not_all_three_of_ppf`).

These questions were answered negatively by P. Minc, *A periodic point free homeomorphism of a
tree-like continuum*, Trans. Amer. Math. Soc. 348 (1996), no. 4, 1487-1519, Theorem 5.32, whose
introduction cites them (pp. 1487-1493 and the final propositions were read directly). That
construction is not formalized here: its building blocks are quoted from P. Minc, *A tree-like
continuum admitting fixed point free maps with arbitrarily small trajectories*, Topology Appl. 46
(1992), 99-106, a modification of D. P. Bellamy, *A tree-like continuum without the fixed-point
property*, Houston J. Math. 6 (1980), 1-13, and neither of those papers was obtained. The proof
here follows instead the plan of the construction in P. Minc, *A weakly chainable tree-like
continuum without the fixed point property*, Trans. Amer. Math. Soc. 351 (1999), no. 3,
1109-1121, §§2-4 (read in full), which gives, for each `j`, a map with no periodic points of
period at most `j`. The bonds of varying degree of the base, the fibre (the itinerary space `Hm`
with its maps `rm` and `wm`, which replace ingredients quoted there from the 1992 paper), the
parametrisation of the space without quotients and the simplified tree maps are the agents' own;
they make the map free of periodic points of every period. They are not claimed as new and have
not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.TreeLike.PeriodicPointFree

open TopologyByExample.OpenProblems

/-- The map `σt k`, read on the fibre type `Hm`. -/
def σm (k : ℕ) : C(Hm × unitInterval × A, tmT k) := σt k

/-- The map `σm k` respects the identifications made by `Φ`. -/
theorem σm_respects (k : ℕ) (p p' : Hm × unitInterval × A) (h : Φ wm p = Φ wm p') :
    σm k p = σm k p' := by
  obtain ⟨z, s, a⟩ := p
  obtain ⟨z', s', a'⟩ := p'
  rcases (Φ_eq_iff wm).mp h with h | ⟨hs, hs', hd⟩ | ⟨hs, hs', hz, -, he, ha, hw⟩
  · rw [h]
  · exact σt_eq_of_dEnd k hs hs' hd
  · exact σt_eq_of_eEnd k hs hs' hz he ha hw

/-- The tree map `σt k` descended to `Xm`. -/
def σX (k : ℕ) : C(Xm, tmT k) := descend wm (σm k) (σm_respects k)

/-- `σX k` is `σt k` read through `Φ`. -/
theorem σX_Φx (k : ℕ) (p : Hm × unitInterval × A) : σX k (Φx wm p) = σt k p :=
  descend_Φx wm (σm k) (σm_respects k) p

/-- The continuum `Xm` has tree covers. -/
theorem hasTreeCovers_Xm : HasTreeCovers Xm := by
  refine hasTreeCovers_of_separating σX (fun k y ↦ ?_) (fun k x x' h ↦ ?_) (fun x x' hne ↦ ?_)
    tmT_hasTreeCovers
  · obtain ⟨p, rfl⟩ := σt_surjective k y
    exact ⟨Φx wm p, σX_Φx k p⟩
  · obtain ⟨p, rfl⟩ := Φx_surjective wm x
    obtain ⟨p', rfl⟩ := Φx_surjective wm x'
    rw [σX_Φx, σX_Φx] at h ⊢
    exact σt_mono h
  · obtain ⟨⟨z, s, a⟩, rfl⟩ := Φx_surjective wm x
    obtain ⟨⟨z', s', a'⟩, rfl⟩ := Φx_surjective wm x'
    by_contra hall
    push Not at hall
    refine hne ((Φx_eq_iff wm).mpr ((Φ_eq_iff wm).mpr (σt_sep fun k ↦ ?_)))
    exact (σX_Φx k _).symm.trans ((hall k).trans (σX_Φx k _))

/-- The continuum `Xm` is a tree-like continuum. -/
theorem isTreeLikeContinuum_Xm : Opit1GeneralContinuaAlgCp.IsTreeLikeContinuum Xm :=
  isTreeLikeContinuum_of_hasTreeCovers hasTreeCovers_Xm

/-- The three periodic-point questions all have negative answers. -/
theorem not_periodicPoint_questions :
    ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeHomeoHasPeriodicPoint ∧
      ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeSelfMapHasPeriodicPoint ∧
      ¬ Opit1GeneralContinuaAlgCp.CookIngramLelekTreeLikePeriodicPoint :=
  not_all_three_of_ppf isTreeLikeContinuum_Xm fm fm_no_periodic

/-- TBE-OP-0122: not every self-map of a tree-like continuum has a periodic point. -/
theorem not_cookIngramLelekTreeLikePeriodicPoint :
    ¬ Opit1GeneralContinuaAlgCp.CookIngramLelekTreeLikePeriodicPoint :=
  not_periodicPoint_questions.2.2

/-- TBE-OP-2075: not every self-map of a tree-like continuum has a periodic point. -/
theorem not_lewis35EdwardsTreeLikeSelfMapHasPeriodicPoint :
    ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeSelfMapHasPeriodicPoint :=
  not_periodicPoint_questions.2.1

/-- TBE-OP-2518: not every homeomorphism of a tree-like continuum has a periodic point. -/
theorem not_lewis35EdwardsTreeLikeHomeoHasPeriodicPoint :
    ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeHomeoHasPeriodicPoint :=
  not_periodicPoint_questions.1

end TopologyByExample.TreeLike.PeriodicPointFree

end
end

end _Consolidated_008

-- Source: WeakDimension/Signs.lean
section _Consolidated_009

/-!
# A single map for the zero-dimensional fiber question

Every light map of compact metrizable spaces embeds into coordinatewise absolute value
on real sequences. A clopen partition of one fiber gives a signed coordinate. Its
absolute value comes from a continuous function on the base that vanishes wherever
the sign can change. Countably many coordinates separate points in both spaces.

Thus TBE-OP-0699 is equivalent to preservation of weak infinite-dimensionality under
taking all possible coordinatewise signs of a compact subset of the Hilbert cube.
The absolute-value map from this signed space onto the original compact set admits
a continuous section through each prescribed domain point. Multiplying the domain by
Cantor space makes each fiber homeomorphic to Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

/-- Coordinatewise absolute value on real sequences. -/
noncomputable def coordAbs (x : ℕ → ℝ) : ℕ → ℝ := fun n ↦ |x n|

/-- Coordinatewise absolute value is continuous for the product topology. -/
theorem continuous_coordAbs : Continuous coordAbs :=
  continuous_pi fun n ↦ (continuous_apply n).abs

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private def signPairs (f : X → Y) : Set (C(X, ℝ) × C(Y, ℝ)) :=
  {p | (∀ x, |p.1 x| = p.2 (f x)) ∧ ∀ y, p.2 y ∈ Icc (0 : ℝ) 1}

variable [CompactSpace X] [MetrizableSpace X] [MetrizableSpace Y] {f : X → Y}

omit [CompactSpace X] [MetrizableSpace X] in
private theorem base_coordinate (hf : Continuous f) {a b : Y} (hab : a ≠ b) :
    ∃ p : signPairs f, p.val.2 a ≠ p.val.2 b := by
  obtain ⟨w, ha, hb, hw⟩ := exists_continuous_zero_one_of_isClosed
    isClosed_singleton isClosed_singleton (disjoint_singleton.mpr hab)
  refine ⟨⟨(⟨w ∘ f, w.continuous.comp hf⟩, w), fun x ↦ abs_of_nonneg (hw (f x)).1, hw⟩, ?_⟩
  change w a ≠ w b
  rw [show w a = 0 from ha (mem_singleton _), show w b = 1 from hb (mem_singleton _)]
  exact zero_ne_one

private theorem fiber_coordinate (hf : Continuous f) {a b : X} (hab : a ≠ b)
    (he : f a = f b) (hd : CoveringDimLe 0 ↥(f ⁻¹' {f a})) :
    ∃ p : signPairs f, p.val.1 a ≠ p.val.1 b := by
  classical
  let S := f ⁻¹' {f a}
  let x : S := ⟨a, rfl⟩
  let y : S := ⟨b, he.symm⟩
  have hxy : x ≠ y := fun e ↦ hab (congrArg Subtype.val e)
  obtain ⟨F, hF, hx, hy⟩ := Solutions.TbeOp2421.exists_isClopen_of_coveringDimLe_zero hd
    isClosed_singleton isClosed_singleton (disjoint_singleton.mpr hxy)
  have hs : IsClosed S := isClosed_singleton.preimage hf
  have hc := hs.isClosedEmbedding_subtypeVal.isClosedMap
  have hdis : Disjoint (Subtype.val '' F) (Subtype.val '' Fᶜ) :=
    disjoint_image_of_injective Subtype.val_injective disjoint_compl_right
  obtain ⟨U, V, hU, hV, hFU, hFV, hUV⟩ := normal_separation
    (hc _ hF.isClosed) (hc _ hF.compl.isClosed) hdis
  have ha : a ∈ U := hFU (mem_image_of_mem _ (hx (mem_singleton x)))
  have hb : b ∈ V := hFV ⟨y, disjoint_singleton_right.mp hy, rfl⟩
  have hmiss : f a ∉ f '' (U ∪ V)ᶜ := by
    rintro ⟨z, hz, hez⟩
    let q : S := ⟨z, hez⟩
    by_cases hq : q ∈ F
    · exact hz (Or.inl (hFU (mem_image_of_mem _ hq)))
    · exact hz (Or.inr (hFV (mem_image_of_mem _ (show q ∈ Fᶜ from hq))))
  obtain ⟨w, hw₀, hw₁, hw⟩ := exists_continuous_zero_one_of_isClosed
    (hf.isClosedMap _ (hU.union hV).isClosed_compl) isClosed_singleton
    (disjoint_singleton_right.mpr hmiss)
  let u (z : X) := if z ∈ U then w (f z) else -w (f z)
  have hu : Continuous u := by
    refine Continuous.if ?_ (w.continuous.comp hf) (w.continuous.comp hf).neg
    intro z hz
    change z ∈ frontier U at hz
    have hzc : z ∈ (U ∪ V)ᶜ := by
      rintro (h | h)
      · exact hz.2 (hU.interior_eq.symm ▸ h)
      · obtain ⟨t, htv, htu⟩ := mem_closure_iff.mp hz.1 V hV h
        exact disjoint_left.mp hUV htu htv
    have hz0 : w (f z) = 0 := hw₀ (mem_image_of_mem _ hzc)
    change w (f z) = -w (f z)
    rw [hz0, neg_zero]
  refine ⟨⟨(⟨u, hu⟩, w), fun z ↦ ?_, hw⟩, ?_⟩
  · change |u z| = w (f z)
    simp only [u]
    split <;> simp [abs_of_nonneg (hw (f z)).1]
  · change u a ≠ u b
    have hbu : b ∉ U := disjoint_left.mp hUV.symm hb
    have hw1 : w (f a) = 1 := hw₁ (mem_singleton _)
    norm_num [u, ha, hbu, ← he, hw1]


/-- A continuous map with zero-dimensional fibers between compact metrizable spaces
is the restriction of coordinatewise absolute value after embedding both spaces. -/
theorem exists_sign_embeddings [CompactSpace Y] (hf : Continuous f)
    (hd : ∀ y, CoveringDimLe 0 ↥(f ⁻¹' {y})) :
    ∃ (u : X → ℕ → ℝ) (w : Y → ℕ → ℝ), IsClosedEmbedding u ∧ IsClosedEmbedding w ∧
      (∀ y n, w y n ∈ Icc (0 : ℝ) 1) ∧ ∀ x, coordAbs (u x) = w (f x) := by
  have : Nonempty ↥(signPairs f) :=
    ⟨⟨(0, 0), fun _ ↦ abs_zero, fun _ ↦ ⟨le_rfl, zero_le_one⟩⟩⟩
  let P := (X × X) ⊕ (Y × Y)
  let S : Set P := {q | Sum.elim (fun r : X × X ↦ r.1 ≠ r.2)
    (fun r : Y × Y ↦ r.1 ≠ r.2) q}
  let O (p : signPairs f) : Set P := {q | Sum.elim
    (fun r : X × X ↦ p.val.1 r.1 ≠ p.val.1 r.2)
    (fun r : Y × Y ↦ p.val.2 r.1 ≠ p.val.2 r.2) q}
  have ho (p : signPairs f) : IsOpen (O p) := by
    refine isOpen_sum_iff.mpr ⟨?_, ?_⟩
    · exact (isClosed_eq (p.val.1.continuous.comp continuous_fst)
        (p.val.1.continuous.comp continuous_snd)).isOpen_compl
    · exact (isClosed_eq (p.val.2.continuous.comp continuous_fst)
        (p.val.2.continuous.comp continuous_snd)).isOpen_compl
  have hcover : S ⊆ ⋃ p, O p := by
    rintro (⟨a, b⟩ | ⟨a, b⟩) hab
    · by_cases he : f a = f b
      · exact mem_iUnion.mpr (fiber_coordinate hf hab he (hd _))
      obtain ⟨p, hp⟩ := base_coordinate hf he
      refine mem_iUnion.mpr ⟨p, fun e ↦ hp ?_⟩
      rw [← p.property.1 a, ← p.property.1 b, e]
    · exact mem_iUnion.mpr (base_coordinate hf hab)
  obtain ⟨p, hp⟩ := (HereditarilyLindelofSpace.isLindelof S).indexed_countable_subcover
    O ho hcover
  let u (x : X) (n : ℕ) := (p n).val.1 x
  let w (y : Y) (n : ℕ) := (p n).val.2 y
  have hu : Continuous u := continuous_pi fun n ↦ (p n).val.1.continuous
  have hw : Continuous w := continuous_pi fun n ↦ (p n).val.2.continuous
  refine ⟨u, w, hu.isClosedEmbedding ?_, hw.isClosedEmbedding ?_,
    fun y n ↦ (p n).property.2 y, fun x ↦ funext fun n ↦ (p n).property.1 x⟩
  · intro a b e
    by_contra hne
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hp (show Sum.inl (a, b) ∈ S from hne))
    exact hn (congrFun e n)
  · intro a b e
    by_contra hne
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hp (show Sum.inr (a, b) ∈ S from hne))
    exact hn (congrFun e n)

/-- Every fiber is totally disconnected since each coordinate has at most two values. -/
theorem coordAbs_fiber_totallyDisconnected (y : ℕ → ℝ) :
    IsTotallyDisconnected (coordAbs ⁻¹' {y}) := by
  intro C hc hconn x hx z hz
  funext n
  have he (a : ℕ → ℝ) (ha : a ∈ C) : |a n| = y n :=
    congrFun (mem_singleton_iff.mp (hc ha)) n
  rcases abs_eq_abs.mp ((he x hx).trans (he z hz).symm) with e | e
  · exact e
  have hzero : ∃ a ∈ C, a n = 0 := by
    rcases le_total (x n) 0 with h | h
    · exact hconn.intermediate_value hx hz (continuous_apply n).continuousOn
        (show (0 : ℝ) ∈ Icc (x n) (z n) from ⟨h, by linarith⟩)
    · exact hconn.intermediate_value hz hx (continuous_apply n).continuousOn
        (show (0 : ℝ) ∈ Icc (z n) (x n) from ⟨by linarith, h⟩)
  obtain ⟨a, ha, h⟩ := hzero
  have ey := he a ha
  rw [h, abs_zero] at ey
  exact (abs_eq_zero.mp ((he x hx).trans ey.symm)).trans
    (abs_eq_zero.mp ((he z hz).trans ey.symm)).symm

/-- Taking all coordinatewise signs of a compact subset of the Hilbert cube
gives a compact subset of the symmetric cube. -/
theorem isCompact_coordAbs_preimage {K : Set (ℕ → ℝ)} (hk : IsCompact K)
    (hbound : ∀ y ∈ K, ∀ n, y n ∈ Icc (0 : ℝ) 1) : IsCompact (coordAbs ⁻¹' K) := by
  have hc : IsCompact (univ.pi fun _ : ℕ ↦ Icc (-1 : ℝ) 1) :=
    isCompact_univ_pi fun _ ↦ isCompact_Icc
  refine hc.of_isClosed_subset (hk.isClosed.preimage continuous_coordAbs) ?_
  intro x hx n _
  exact abs_le.mp (hbound (coordAbs x) hx n).2

/-- The sign question for compact subsets of the Hilbert cube. -/
def SignsPreserveWeak : Prop :=
  ∀ K : Set (ℕ → ℝ), IsCompact K → (∀ y ∈ K, ∀ n, y n ∈ Icc (0 : ℝ) 1) →
    IsWeaklyInfiniteDimensional K → IsWeaklyInfiniteDimensional ↥(coordAbs ⁻¹' K)

/-- Restrict the light-map question to open surjections with Cantor fibers and a
continuous section through every point of the domain. -/
def OpenCantorPreservesWeak : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X]
    [MetrizableSpace X] [CompactSpace Y] [MetrizableSpace Y] (g : X → Y),
    Continuous g → Function.Surjective g → IsOpenMap g →
    (∀ x, ∃ s : Y → X, Continuous s ∧ Function.RightInverse s g ∧ s (g x) = x) →
    (∀ y, Nonempty (↥(g ⁻¹' {y}) ≃ₜ (ℕ → Bool))) →
    IsWeaklyInfiniteDimensional Y → IsWeaklyInfiniteDimensional X

private theorem openCantor_of_0699
    (h : ContinuaAndDimension.ZeroDimFiberMapOntoWeaklyInfiniteDim) :
    OpenCantorPreservesWeak := by
  intro X Y _ _ _ _ _ _ g hg hs _ _ hc hw
  refine weak_iff_partitions.mpr (h X Y inferInstance inferInstance inferInstance inferInstance
    g hg hs ?_ (weak_iff_partitions.mp hw))
  intro y
  obtain ⟨e⟩ := hc y
  have : TotallyDisconnectedSpace ↥(g ⁻¹' {y}) := e.symm.totallyDisconnectedSpace
  have : CompactSpace ↥(g ⁻¹' {y}) :=
    isCompact_iff_compactSpace.mp ((isClosed_singleton.preimage hg).isCompact)
  exact Solutions.TbeOp1242.coveringDimLe_of_coveringDimLe_shrink
    (PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero (X := ↥(g ⁻¹' {y})))

private theorem cantor_product_fiber {g : X → Y} (hg : Continuous g) (hs : Function.Surjective g)
    (y : Y) [TotallyDisconnectedSpace ↥(g ⁻¹' {y})] :
    Nonempty (↥((g ∘ Prod.fst : X × (ℕ → Bool) → Y) ⁻¹' {y}) ≃ₜ (ℕ → Bool)) := by
  let T := g ⁻¹' {y}
  have : CompactSpace T :=
    isCompact_iff_compactSpace.mp ((isClosed_singleton.preimage hg).isCompact)
  obtain ⟨x, hx⟩ := hs y
  have : Nonempty T := ⟨⟨x, hx⟩⟩
  let e : ↥((g ∘ Prod.fst : X × (ℕ → Bool) → Y) ⁻¹' {y}) ≃ₜ T × (ℕ → Bool) :=
    { toFun := fun p ↦ (⟨p.val.1, p.property⟩, p.val.2)
      invFun := fun p ↦ ⟨(p.1.val, p.2), p.1.property⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := ((continuous_fst.comp continuous_subtypeVal).subtype_mk _).prodMk
        (continuous_snd.comp continuous_subtypeVal)
      continuous_invFun :=
        ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd).subtype_mk _ }
  have hn : ¬HasIsolatedPoint (T × (ℕ → Bool)) :=
    fun hp ↦ PolishSpaces.piNat_not_hasIsolatedPoint
      (PolishSpaces.prod_hasIsolatedPoint_iff.mp hp).2
  obtain ⟨d⟩ :=
    PolishSpaces.nonempty_homeomorph_cantorSet_of_compact_zeroDimensional_noIsolatedPoint hn
  exact ⟨e.trans d⟩

private theorem weak_of_sections [CompactSpace Y] (h : OpenCantorPreservesWeak)
    (hf : Continuous f) (hs : Function.Surjective f)
    (hsec : ∀ x, ∃ s : Y → X, Continuous s ∧ Function.RightInverse s f ∧ s (f x) = x)
    (ht : ∀ y, TotallyDisconnectedSpace ↥(f ⁻¹' {y})) (hw : IsWeaklyInfiniteDimensional Y) :
    IsWeaklyInfiniteDimensional X := by
  have ho : IsOpenMap f := by
    intro U hu
    refine isOpen_iff_forall_mem_open.mpr ?_
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨s, hsc, he, hx'⟩ := hsec x
    exact ⟨s ⁻¹' U, fun y hy ↦ ⟨s y, hy, he y⟩, hu.preimage hsc, by
      change s (f x) ∈ U
      rwa [hx']⟩
  let g := (f ∘ Prod.fst : X × (ℕ → Bool) → Y)
  have hgs : Function.Surjective g := hs.comp Prod.fst_surjective
  have hsec' (x : X × (ℕ → Bool)) :
      ∃ s : Y → X × (ℕ → Bool), Continuous s ∧ Function.RightInverse s g ∧ s (g x) = x := by
    obtain ⟨s, hsc, he, hx⟩ := hsec x.1
    exact ⟨fun y ↦ (s y, x.2), hsc.prodMk continuous_const, he,
      Prod.ext hx rfl⟩
  have hp := h _ Y g (hf.comp continuous_fst) hgs (ho.comp isOpenMap_fst) hsec'
    (fun y ↦ @cantor_product_fiber X Y _ _ _ _ _ f hf hs y (ht y)) hw
  have := weak_iff_weaklyInfiniteDimensionalSpace.mp hp
  have hi : Continuous (fun x : X ↦ (x, fun _ : ℕ ↦ false)) := continuous_id.prodMk continuous_const
  exact weak_iff_weaklyInfiniteDimensionalSpace.mpr
    (PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding
      (hi.isClosedEmbedding fun _ _ e ↦ congrArg Prod.fst e))

private theorem signs_of_openCantor (h : OpenCantorPreservesWeak) : SignsPreserveWeak := by
  intro K hk hbound hw
  let S := coordAbs ⁻¹' K
  have : CompactSpace S := isCompact_iff_compactSpace.mp (isCompact_coordAbs_preimage hk hbound)
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let g : S → K := fun x ↦ ⟨coordAbs x.val, x.property⟩
  have hg : Continuous g := (continuous_coordAbs.comp continuous_subtypeVal).subtype_mk _
  have hsurj : Function.Surjective g := by
    intro y
    have he : coordAbs y.val = y.val := funext fun n ↦ abs_of_nonneg (hbound _ y.property n).1
    have hy : y.val ∈ S := show coordAbs y.val ∈ K by
      rw [he]
      exact y.property
    exact ⟨⟨y.val, hy⟩, Subtype.ext he⟩
  refine weak_of_sections h hg hsurj ?_ ?_ hw
  · intro x
    let v (y : K) (n : ℕ) := if 0 ≤ x.val n then y.val n else -y.val n
    have hv : Continuous v := by
      refine continuous_pi fun n ↦ ?_
      have hc : Continuous (fun y : K ↦ y.val n) :=
        (continuous_apply n).comp continuous_subtypeVal
      by_cases hn : 0 ≤ x.val n
      · simpa only [v, hn, ↓reduceIte] using hc
      · simpa only [v, hn, ↓reduceIte, Pi.neg_def] using hc.neg
    have he (y : K) : coordAbs (v y) = y.val := by
      funext n
      change |v y n| = y.val n
      unfold v
      split <;> simp [abs_of_nonneg (hbound _ y.property n).1]
    have hm (y : K) : v y ∈ S := by
      change coordAbs (v y) ∈ K
      rw [he]
      exact y.property
    refine ⟨fun y ↦ ⟨v y, hm y⟩, hv.subtype_mk _, fun y ↦ Subtype.ext (he y), Subtype.ext ?_⟩
    funext n
    change (if 0 ≤ x.val n then |x.val n| else -|x.val n|) = x.val n
    split
    · exact abs_of_nonneg ‹_›
    · rw [abs_of_neg (lt_of_not_ge ‹_›), neg_neg]
  intro y
  let T := g ⁻¹' {y}
  have hsub : Subtype.val '' T ⊆ coordAbs ⁻¹' {y.val} := by
    rintro _ ⟨x, hx, rfl⟩
    exact congrArg Subtype.val (mem_singleton_iff.mp hx)
  have htd : IsTotallyDisconnected (Subtype.val '' T) :=
    fun C hc ↦ coordAbs_fiber_totallyDisconnected y.val C (hc.trans hsub)
  exact totallyDisconnectedSpace_subtype_iff.mpr
    (IsEmbedding.subtypeVal.isTotallyDisconnected htd)

/-- TBE-OP-0699 implies the sign question by restricting the absolute-value map. -/
theorem signsPreserveWeak_of_0699 (h : ContinuaAndDimension.ZeroDimFiberMapOntoWeaklyInfiniteDim) :
    SignsPreserveWeak :=
  signs_of_openCantor (openCantor_of_0699 h)

/-- TBE-OP-0699 is equivalent to testing just the sign choices over compact subsets
of the Hilbert cube. -/
theorem tbe_op_0699_iff_signs :
    ContinuaAndDimension.ZeroDimFiberMapOntoWeaklyInfiniteDim ↔ SignsPreserveWeak := by
  refine ⟨signsPreserveWeak_of_0699, ?_⟩
  intro h X Y _ _ _ _ _ _ f hf _ hd hw
  obtain ⟨u, w, hu, hw', hb, he⟩ := exists_sign_embeddings hf hd
  have hK := (weak_iff_of_homeomorph hw'.isEmbedding.toHomeomorph).mp (weak_iff_partitions.mpr hw)
  have hS := h (range w) (isCompact_range hw'.continuous)
    (by rintro _ ⟨y, rfl⟩; exact hb y) hK
  let g : X → ↥(coordAbs ⁻¹' range w) := fun x ↦ ⟨u x, f x, (he x).symm⟩
  have hg : Continuous g := hu.continuous.subtype_mk _
  have hi : Function.Injective g := fun _ _ e ↦ hu.injective (congrArg Subtype.val e)
  have := weak_iff_weaklyInfiniteDimensionalSpace.mp hS
  exact weak_iff_partitions.mp (weak_iff_weaklyInfiniteDimensionalSpace.mpr
    (PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding (hg.isClosedEmbedding hi)))

/-- It suffices in TBE-OP-0699 to test open maps with Cantor fibers and a global
continuous section through every point. -/
theorem tbe_op_0699_iff_openCantor :
    ContinuaAndDimension.ZeroDimFiberMapOntoWeaklyInfiniteDim ↔ OpenCantorPreservesWeak :=
  ⟨openCantor_of_0699, fun h ↦ tbe_op_0699_iff_signs.mpr (signs_of_openCantor h)⟩

end TopologyByExample.OpenProblems.CoverTests

end

end _Consolidated_009
