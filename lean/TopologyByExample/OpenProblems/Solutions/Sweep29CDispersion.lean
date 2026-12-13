/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CountableMetricHedgehog

/-!
# Countable dispersion sets from real functions with countable fibres

If `X` is completely regular Hausdorff and `f : X → ℝ` is continuous with countable fibres, the
preimage `D` of the rationals is countable, and its complement is totally disconnected: `f` maps a
connected subset of the complement onto a connected set of irrationals, which is a point, so the
subset lies in one countable fibre, and countable connected subsets of a completely regular
Hausdorff space are points.

We apply this to the figure-eight and the tadpole (with the tent function `min t (1 - t)` along
each loop) and to the countable metric hedgehog (with the norm). Short arguments; not claimed as
new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Sweep29CDispersion

open TopologyByExample Set Topology
open scoped unitInterval

/-- A continuous real function that takes no rational value on a preconnected set is constant on
it. -/
theorem eq_of_isPreconnected_image {X : Type*} [TopologicalSpace X] {f : X → ℝ}
    (hf : Continuous f) {s : Set X} (hs : IsPreconnected s)
    (hQ : ∀ z ∈ s, f z ∉ range ((↑) : ℚ → ℝ)) {a b : X} (ha : a ∈ s) (hb : b ∈ s) :
    f a = f b := by
  have hc : IsPreconnected (f '' s) := hs.image _ hf.continuousOn
  have key : ∀ u ∈ s, ∀ v ∈ s, ¬ f u < f v := by
    intro u hu v hv huv
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn huv
    obtain ⟨z, hz, hzq⟩ := hc.ordConnected.out ⟨u, hu, rfl⟩ ⟨v, hv, rfl⟩ ⟨hq1.le, hq2.le⟩
    exact hQ z hz ⟨q, hzq.symm⟩
  exact le_antisymm (not_lt.1 (key b hb a ha)) (not_lt.1 (key a ha b hb))

/-- A completely regular Hausdorff space with a continuous real function all of whose fibres are
countable has a countable dispersion set: the preimage of the rationals. -/
theorem hasCountableDispersionSet_of_countable_fibers {X : Type*} [TopologicalSpace X]
    [T35Space X] {f : X → ℝ} (hf : Continuous f) (hfib : ∀ r, (f ⁻¹' {r}).Countable) :
    HasCountableDispersionSet X := by
  refine ⟨f ⁻¹' range ((↑) : ℚ → ℝ), ?_, ?_⟩
  · refine (countable_iUnion fun q : ℚ ↦ hfib q).mono ?_
    rintro x ⟨q, hq⟩
    exact mem_iUnion.2 ⟨q, hq.symm⟩
  · intro s hs hsc a ha b hb
    have hsub : s ⊆ f ⁻¹' {f a} := fun z hz ↦
      eq_of_isPreconnected_image hf hsc (fun w hw ↦ hs hw) hz ha
    exact ((hfib (f a)).mono hsub).isTotallyDisconnected s subset_rfl hsc ha hb

/-- The tent function `t ↦ min t (1 - t)`. -/
noncomputable def tent (t : ℝ) : ℝ := min t (1 - t)

/-- The tent function takes each value at most twice. -/
theorem tent_fiber (s : ℝ) : tent ⁻¹' {s} ⊆ {s, 1 - s} := by
  intro t ht
  simp only [mem_preimage, mem_singleton_iff, tent] at ht
  rcases min_choice t (1 - t) with h | h
  · left; rw [← ht, h]
  · right; rw [← ht, h]; simp

/-- The height function on a bouquet of circles: the tent function along each petal. -/
noncomputable def bouquetHeight {ι : Type*} : Bouquet ι → ℝ
  | .center => 0
  | .pt _ r => tent r

/-- The bouquet height function is continuous. -/
theorem continuous_bouquetHeight {ι : Type*} : Continuous (bouquetHeight (ι := ι)) := by
  rw [Bouquet.continuous_iff]
  intro i
  have : bouquetHeight ∘ Bouquet.petal i = fun t : I ↦ tent t := by
    funext t
    by_cases h : 0 < t.val ∧ t.val < 1
    · simp [Function.comp, Bouquet.petal_of_mem_Ioo i h.1 h.2, bouquetHeight]
    · rw [Function.comp_apply, Bouquet.petal_of_not_mem_Ioo i h]
      simp only [bouquetHeight, tent]
      rcases not_and_or.1 h with h0 | h1
      · have : t.val = 0 := le_antisymm (not_lt.1 h0) t.property.1
        simp [this]
      · have : t.val = 1 := le_antisymm t.property.2 (not_lt.1 h1)
        simp [this]
  rw [this]
  unfold tent; fun_prop

/-- Over countably many petals, the bouquet height function has countable fibres. -/
theorem bouquetHeight_fiber {ι : Type*} [Countable ι] (s : ℝ) :
    (bouquetHeight (ι := ι) ⁻¹' {s}).Countable := by
  refine (((countable_iUnion fun i : ι ↦
    (((toFinite ({s, 1 - s} : Set ℝ)).countable.preimage Subtype.val_injective).image
      (Bouquet.pt i)))).insert Bouquet.center).mono ?_
  intro x hx
  cases x with
  | center => exact mem_insert _ _
  | pt i r =>
    exact Or.inr (mem_iUnion.2 ⟨i, r, tent_fiber s hx, rfl⟩)

/-- The height function on the tadpole: the tent function along the loop and the parameter
along the stem. -/
noncomputable def tadpoleHeight : Tadpole → ℝ
  | .branch => 0
  | .loopPt r => tent r
  | .stemPt r => r

/-- The tadpole height function is continuous. -/
theorem continuous_tadpoleHeight : Continuous tadpoleHeight := by
  rw [Tadpole.continuous_iff]
  constructor
  · have : tadpoleHeight ∘ Tadpole.loop = fun t : I ↦ tent t := by
      funext t
      by_cases h : 0 < t.val ∧ t.val < 1
      · simp [Function.comp, Tadpole.loop_of_mem_Ioo h.1 h.2, tadpoleHeight]
      · rw [Function.comp_apply, Tadpole.loop_of_not_mem_Ioo h]
        simp only [tadpoleHeight, tent]
        rcases not_and_or.1 h with h0 | h1
        · have : t.val = 0 := le_antisymm (not_lt.1 h0) t.property.1
          simp [this]
        · have : t.val = 1 := le_antisymm t.property.2 (not_lt.1 h1)
          simp [this]
    rw [this]
    unfold tent; fun_prop
  · have : tadpoleHeight ∘ Tadpole.stem = fun t : I ↦ (t : ℝ) := by
      funext t
      by_cases h : 0 < t.val
      · simp [Function.comp, Tadpole.stem_of_pos h, tadpoleHeight]
      · have : t.val = 0 := le_antisymm (not_lt.1 h) t.property.1
        have ht : t = 0 := Subtype.ext this
        subst ht
        simp [Tadpole.stem_zero, tadpoleHeight]
    rw [this]
    fun_prop

/-- The tadpole height function has countable (indeed finite) fibres. -/
theorem tadpoleHeight_fiber (s : ℝ) : (tadpoleHeight ⁻¹' {s}).Countable := by
  refine (((((toFinite ({s, 1 - s} : Set ℝ)).countable.preimage Subtype.val_injective).image
      Tadpole.loopPt).union
    (((toFinite ({s} : Set ℝ)).countable.preimage Subtype.val_injective).image
      Tadpole.stemPt)).insert Tadpole.branch).mono ?_
  intro x hx
  cases x with
  | branch => exact mem_insert _ _
  | loopPt r => exact Or.inr (Or.inl ⟨r, tent_fiber s hx, rfl⟩)
  | stemPt r => exact Or.inr (Or.inr ⟨r, hx, rfl⟩)

open TopologyByExample.Spaces.CountableMetricHedgehog in
/-- On the countable metric hedgehog the norm takes each value at most once on each spine, so
its fibres are countable. -/
theorem hedgehog_fiber (s : ℝ) :
    ((fun x : Hedgehog ↦ ‖(x : E)‖) ⁻¹' {s}).Countable := by
  refine (countable_iUnion fun i : ℕ ↦ Set.Subsingleton.countable
    (s := {x : Hedgehog | (x : E) = lp.single 1 i s})
    (fun x hx y hy ↦ Subtype.ext (hx.trans hy.symm))).mono ?_
  intro x hx
  simp only [mem_preimage, mem_singleton_iff] at hx
  have key : ∃ i, (x : E) = lp.single 1 i ((x : E) i) := by
    by_cases h : ∀ i, (x : E) i = 0
    · refine ⟨0, ?_⟩
      ext j
      rw [h 0, lp.single_zero]
      exact h j
    · push Not at h
      obtain ⟨i, hi⟩ := h
      refine ⟨i, ?_⟩
      ext j
      by_cases hji : j = i
      · subst hji; exact (lp.single_apply_self (E := fun _ : ℕ ↦ ℝ) 1 j _).symm
      · exact ((x.property.2 j i hji).resolve_right hi).trans
          (lp.single_apply_ne (E := fun _ : ℕ ↦ ℝ) 1 i _ hji).symm
  obtain ⟨i, hi⟩ := key
  have hn : ‖(x : E)‖ = (x : E) i := by
    conv_lhs => rw [hi]
    rw [lp.norm_single (by norm_num : (0 : ENNReal) < 1), Real.norm_eq_abs,
      abs_of_nonneg (x.property.1 i).1]
  refine mem_iUnion.2 ⟨i, ?_⟩
  change (x : E) = lp.single 1 i s
  rw [← hx, hn]; exact hi

end TopologyByExample.OpenProblems.Solutions.Sweep29CDispersion
