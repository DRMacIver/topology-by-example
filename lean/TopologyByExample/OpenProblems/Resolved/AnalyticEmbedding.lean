/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
import TopologyByExample.OpenProblems.Resolved.PointwiseExtender
import Mathlib.Analysis.Normed.Group.Tannery
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Instances.Nat
import Mathlib.Topology.Metrizable.Basic

/-!
# Countable spaces as closed subspaces of `C_p(ℝ^ω)`

Let `Y` be a countable Tychonoff space such that the set of continuous functions on `Y` is an
analytic subset of `ℝ^Y`. Then `Y` is homeomorphic to a closed subspace of `C_p(ℝ^ω)`.

Write the set of continuous functions as the image of the space of all sequences of natural numbers
under a continuous map `φ`. A point `y` defines the function `ν ↦ φ ν y` on this closed subspace of
`ℝ^ω`, and Dugundji's linear extension operator extends it to `ℝ^ω`. The image is closed: if a limit
point is different from all points of `Y`, one finds a positive continuous function on `Y` which
tends to zero along a filter on `Y`, while its reciprocal has a finite limit.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.AnalyticEmbedding

/-- The sequences of natural numbers among the real sequences. -/
private def incl : (ℕ → ℕ) → ℕ → ℝ := Pi.map fun _ n ↦ (n : ℝ)

private theorem isClosedEmbedding_incl : IsClosedEmbedding incl :=
  IsClosedEmbedding.piMap fun _ ↦ Nat.isClosedEmbedding_coe_real

variable {Y : Type} [TopologicalSpace Y]

/-- The data for the embedding: a parametrisation of the continuous functions and an extender. -/
private structure Data (Y : Type) [TopologicalSpace Y] where
  /-- The parametrisation. -/
  φ : (ℕ → ℕ) → Y → ℝ
  continuous_φ : Continuous φ
  range_φ : range φ = {f | Continuous f}
  /-- The extender. -/
  E : ((ℕ → ℝ) → ℝ) → (ℕ → ℝ) → ℝ
  continuous_E : Continuous E
  E_apply : ∀ f ν, E f (incl ν) = f (incl ν)
  continuous_E_apply : ∀ f, Continuous (f ∘ incl) → Continuous (E f)
  E_congr : ∀ f g, f ∘ incl = g ∘ incl → E f = E g

private theorem exists_data (h : MeasureTheory.AnalyticSet {f : Y → ℝ | Continuous f}) :
    Nonempty (Data Y) := by
  obtain ⟨β, _, _, f, hf, hr⟩ := MeasureTheory.analyticSet_iff_exists_polishSpace_range.mp h
  have : Nonempty β := by
    have : (fun _ ↦ 0 : Y → ℝ) ∈ {f : Y → ℝ | Continuous f} := continuous_const
    rw [← hr] at this
    exact ⟨this.choose⟩
  obtain ⟨g, hg, hgs⟩ := PolishSpace.exists_nat_nat_continuous_surjective β
  have hφ : Continuous (f ∘ g) := hf.comp hg
  have hr : range (f ∘ g) = {f | Continuous f} := by rw [hgs.range_comp, hr]
  let := TopologicalSpace.metrizableSpaceMetric (ℕ → ℝ)
  obtain ⟨E, h1, h2, h3⟩ := PointwiseExtender.exists_extender isClosedEmbedding_incl.isClosed_range
  refine ⟨⟨f ∘ g, hφ, hr, E, E.continuous, fun f ν ↦ h1 f _ (mem_range_self ν), fun f hf ↦ h2 f ?_,
    fun f g hfg ↦ ?_⟩⟩
  · rw [continuousOn_iff_continuous_domRestrict,
      ← isClosedEmbedding_incl.isEmbedding.toHomeomorph.comp_continuous_iff']
    exact hf
  · rw [← sub_eq_zero, ← map_sub]
    ext x
    have := h3 (f - g) 0 le_rfl (by
      rintro _ ⟨ν, rfl⟩
      simpa [sub_eq_zero] using congrFun hfg ν) x
    simpa using this

namespace Data

variable (d : Data Y)

/-- The function given by a point, extended by zero. -/
private noncomputable def pre (y : Y) : (ℕ → ℝ) → ℝ :=
  Function.extend incl (fun ν ↦ d.φ ν y) 0

private theorem pre_incl (y : Y) (ν : ℕ → ℕ) : d.pre y (incl ν) = d.φ ν y :=
  isClosedEmbedding_incl.injective.extend_apply _ _ _

private theorem continuous_φ_apply (ν : ℕ → ℕ) : Continuous (d.φ ν) :=
  d.range_φ.subset (mem_range_self ν)

private theorem continuous_pre : Continuous d.pre := by
  refine continuous_pi fun x ↦ ?_
  by_cases hx : ∃ ν, incl ν = x
  · obtain ⟨ν, rfl⟩ := hx
    simpa only [pre_incl] using d.continuous_φ_apply ν
  · have : (fun y ↦ d.pre y x) = fun _ ↦ 0 := by
      ext y
      exact Function.extend_apply' _ _ _ hx
    rw [this]
    exact continuous_const

/-- The embedding. -/
private noncomputable def emb (y : Y) : CpSpace (ℕ → ℝ) :=
  ⟨d.E (d.pre y), d.continuous_E_apply _ (by
    have : d.pre y ∘ incl = fun ν ↦ d.φ ν y := funext fun ν ↦ d.pre_incl y ν
    rw [this]
    exact (continuous_apply y).comp d.continuous_φ)⟩

private theorem emb_incl (y : Y) (ν : ℕ → ℕ) : (d.emb y).val (incl ν) = d.φ ν y :=
  (d.E_apply _ ν).trans (d.pre_incl y ν)

private theorem continuous_emb : Continuous d.emb :=
  continuous_induced_rng.mpr (d.continuous_E.comp d.continuous_pre)

private theorem exists_param {f : Y → ℝ} (hf : Continuous f) : ∃ ν, d.φ ν = f :=
  d.range_φ.symm.subset hf

private theorem injective_emb [T35Space Y] : Function.Injective d.emb := by
  intro y z h
  by_contra hne
  obtain ⟨f, hf, h0, h1⟩ := CompletelyRegularSpace.completely_regular y {z} isClosed_singleton hne
  obtain ⟨ν, hν⟩ := d.exists_param (continuous_subtypeVal.comp hf)
  have h2 : d.φ ν y = d.φ ν z := by rw [← d.emb_incl, ← d.emb_incl, h]
  rw [hν] at h2
  have h3 : f z = 1 := h1 rfl
  simp [h0, h3] at h2

private theorem continuous_eval (x : ℕ → ℝ) : Continuous fun g : CpSpace (ℕ → ℝ) ↦ g.val x :=
  (continuous_apply x).comp continuous_subtypeVal

/-- A limit of points is determined by its values at sequences of natural numbers. -/
private theorem eq_of_incl {F : Set Y} {G : CpSpace (ℕ → ℝ)} (hG : G ∈ closure (d.emb '' F)) {y : Y}
    (h : ∀ ν, G.val (incl ν) = d.φ ν y) : G = d.emb y := by
  have hc : IsClosed {g : CpSpace (ℕ → ℝ) | d.E g.val = g.val} := by
    have : {g : CpSpace (ℕ → ℝ) | d.E g.val = g.val} = ⋂ x, {g | d.E g.val x = g.val x} := by
      ext g
      simp [funext_iff]
    rw [this]
    exact isClosed_iInter fun x ↦ isClosed_eq ((continuous_apply x).comp
      (d.continuous_E.comp continuous_subtypeVal)) (continuous_eval x)
  have h1 : d.E G.val = G.val := by
    refine closure_minimal ?_ hc hG
    rintro _ ⟨z, -, rfl⟩
    exact d.E_congr _ _ (funext fun ν ↦ d.E_apply _ ν)
  refine Subtype.ext ?_
  rw [← h1]
  exact d.E_congr _ _ (funext fun ν ↦ (h ν).trans (d.pre_incl y ν).symm)

private theorem isClosedMap_emb [T35Space Y] [Countable Y] : IsClosedMap d.emb := by
  intro F hF
  refine isClosed_of_closure_subset fun G hG ↦ ?_
  by_contra hGF
  have hsep (y : Y) : ∃ ν, G.val (incl ν) ≠ d.φ ν y := by
    by_contra! h
    have hy := d.eq_of_incl hG h
    by_cases hyF : y ∈ F
    · exact hGF ⟨y, hyF, hy.symm⟩
    · obtain ⟨f, hf, h0, h1⟩ := CompletelyRegularSpace.completely_regular y F hF hyF
      obtain ⟨ν, hν⟩ := d.exists_param (continuous_subtypeVal.comp hf)
      have hG1 : G.val (incl ν) = 1 := by
        refine closure_minimal (t := {g : CpSpace (ℕ → ℝ) | g.val (incl ν) = 1}) ?_
          (isClosed_eq (continuous_eval _) continuous_const) hG
        rintro _ ⟨z, hz, rfl⟩
        have h3 : f z = 1 := h1 hz
        change (d.emb z).val (incl ν) = 1
        rw [d.emb_incl, hν]
        simp [h3]
      rw [h ν, hν] at hG1
      simp [h0] at hG1
  choose ν hν using hsep
  have : Nonempty Y := by
    by_contra hY
    have := not_nonempty_iff.mp hY
    rw [F.eq_empty_of_isEmpty, image_empty, closure_empty] at hG
    exact hG
  obtain ⟨u, hu⟩ := exists_surjective_nat Y
  -- a filter on `Y` that converges to the limit point
  let l : Filter Y := comap d.emb (𝓝 G)
  have hl : l.NeBot := by
    refine comap_neBot fun t ht ↦ ?_
    obtain ⟨_, h1, y, -, rfl⟩ := mem_closure_iff_nhds.mp hG t ht
    exact ⟨y, h1⟩
  have hlim (μ : ℕ → ℕ) : Tendsto (fun y ↦ d.φ μ y) l (𝓝 (G.val (incl μ))) := by
    have h1 : Tendsto (fun y ↦ (d.emb y).val (incl μ)) l (𝓝 (G.val (incl μ))) :=
      ((continuous_eval (incl μ)).tendsto G).comp tendsto_comap
    simpa only [d.emb_incl] using h1
  let t : ℕ → Y → ℝ := fun n y ↦
    (1 / 2 : ℝ) ^ n * min 1 |d.φ (ν (u n)) y - G.val (incl (ν (u n)))|
  have hb (n : ℕ) (y : Y) : ‖t n y‖ ≤ (1 / 2 : ℝ) ^ n := by
    rw [Real.norm_of_nonneg (by positivity)]
    exact mul_le_of_le_one_right (by positivity) (min_le_left _ _)
  have hsum : Summable fun n : ℕ ↦ (1 / 2 : ℝ) ^ n := summable_geometric_two
  let h : Y → ℝ := fun y ↦ ∑' n, t n y
  have hcont : Continuous h := by
    refine continuous_tsum (fun n ↦ ?_) hsum hb
    exact continuous_const.mul (continuous_const.min
      ((d.continuous_φ_apply _).sub continuous_const).abs)
  have hpos (y : Y) : 0 < h y := by
    obtain ⟨n, rfl⟩ := hu y
    refine (Summable.of_norm_bounded hsum (hb · _)).tsum_pos (fun m ↦ by positivity) n ?_
    refine mul_pos (by positivity) (lt_min one_pos (abs_pos.mpr (sub_ne_zero.mpr ?_)))
    exact (hν (u n)).symm
  have hzero : Tendsto h l (𝓝 0) := by
    have : Tendsto h l (𝓝 (∑' _ : ℕ, (0 : ℝ))) := by
      refine tendsto_tsum_of_dominated_convergence hsum (fun n ↦ ?_)
        (Eventually.of_forall fun y n ↦ hb n y)
      have h1 := ((hlim (ν (u n))).sub_const (G.val (incl (ν (u n))))).abs
      rw [sub_self, abs_zero] at h1
      have h2 := ((tendsto_const_nhds (x := (1 : ℝ))).min h1).const_mul ((1 / 2 : ℝ) ^ n)
      simpa [t] using h2
    simpa using this
  obtain ⟨μ, hμ⟩ := d.exists_param (hcont.inv₀ fun y ↦ (hpos y).ne')
  have h1 := (hlim μ).mul hzero
  have h2 : (fun y ↦ d.φ μ y * h y) = fun _ ↦ 1 := by
    ext y
    rw [hμ]
    exact inv_mul_cancel₀ (hpos y).ne'
  rw [h2, mul_zero] at h1
  exact one_ne_zero (tendsto_nhds_unique tendsto_const_nhds h1)

end Data

/-- A countable Tychonoff space whose continuous functions form an analytic set is homeomorphic to a
closed subspace of `C_p(ℝ^ω)`. -/
public theorem exists_isClosedEmbedding [T35Space Y] [Countable Y]
    (h : MeasureTheory.AnalyticSet {f : Y → ℝ | Continuous f}) :
    ∃ j : Y → CpSpace (ℕ → ℝ), IsClosedEmbedding j := by
  obtain ⟨d⟩ := exists_data h
  exact ⟨d.emb, IsClosedEmbedding.of_continuous_injective_isClosedMap d.continuous_emb
    d.injective_emb d.isClosedMap_emb⟩

end TopologyByExample.OpenProblems.Resolved.AnalyticEmbedding
