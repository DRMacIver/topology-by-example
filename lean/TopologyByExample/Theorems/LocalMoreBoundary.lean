/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import Mathlib.Analysis.Normed.Module.Normalize
public import TopologyByExample.Spaces.ClosedHalfPlane
public import TopologyByExample.Spaces.CWManifoldLandmarks

/-!
# Euclidean charts cannot cross a boundary

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LocalMore

open LocalModels Metric

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]

private theorem retract_contra {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [ContractibleSpace Y] (i : X → Y) (r : Y → X) (hi : Continuous i) (hr : Continuous r)
    (hri : Function.LeftInverse r i) : ContractibleSpace X := by
  rw [contractible_iff_id_nullhomotopic]
  let f : C(X, Y) := ⟨i, hi⟩
  let g : C(Y, X) := ⟨r, hr⟩
  have he : g.comp ((ContinuousMap.id Y).comp f) = ContinuousMap.id X :=
    ContinuousMap.ext fun x ↦ hri x
  rw [← he]
  exact ((id_nullhomotopic Y).comp_left f).comp_right g

private def half (f : E →L[ℝ] ℝ) := {x : E | 0 ≤ f x}

private def origin (f : E →L[ℝ] ℝ) : half f := ⟨0, by simp [half]⟩

private theorem inside (f : E →L[ℝ] ℝ) {w : E} (hw : 0 < f w) {r : ℝ} (hr : 0 < r) :
    ∃ z ∈ ball (0 : E) r, 0 < f z := by
  have h : Continuous (fun t : ℝ ↦ t • w) := by fun_prop
  have ht := h.continuousAt (x := 0)
  obtain ⟨t, ht', ht''⟩ := Filter.nonempty_of_mem (inter_mem self_mem_nhdsWithin
    (mem_nhdsWithin_of_mem_nhds (ht (isOpen_ball.mem_nhds
      (show (0 : ℝ) • w ∈ ball (0 : E) r by simpa using hr)))) :
    Ioi (0 : ℝ) ∩ _ ∈ 𝓝[>] (0 : ℝ))
  exact ⟨t • w, ht'', by simpa using mul_pos (show 0 < t from ht') hw⟩

private theorem chart_interior (f : E →L[ℝ] ℝ) {x : half f} (hx : 0 < f x.val) : At x E := by
  let U := {z : E | 0 < f z}
  let g : U → half f := fun z ↦ ⟨z.val, (show 0 < f z.val from z.property).le⟩
  have ho : IsOpen U := isOpen_lt continuous_const f.continuous
  have hg : IsOpenEmbedding g := by
    refine ⟨IsEmbedding.of_comp (continuous_subtypeVal.subtype_mk _) continuous_subtypeVal
      IsEmbedding.subtypeVal, ?_⟩
    rw [show range g = Subtype.val ⁻¹' U by
      ext z
      exact ⟨by rintro ⟨w, rfl⟩; exact w.property, fun h ↦ ⟨⟨z, h⟩, rfl⟩⟩]
    exact ho.preimage continuous_subtypeVal
  exact (At.pull (x := (⟨x, hx⟩ : U)) ho.isOpenEmbedding_subtypeVal
    (LocalModels.self _)).push hg

private theorem ball_source (f : E →L[ℝ] ℝ) {U : Set (half f)} (hU : U ∈ 𝓝 (origin f)) :
    ∃ r > 0, ∀ x : half f, x.val ∈ ball (0 : E) r → x ∈ U := by
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp hU
  exact ⟨r, hr, fun _ hx ↦ hs hx⟩

private theorem move_chart (f : E →L[ℝ] ℝ) {w : E} (hw : 0 < f w)
    (h : Variable false (half f)) : At (origin f) E := by
  obtain ⟨n, hn⟩ := h.out (origin f)
  simp only [ModelAt, Bool.false_eq_true, ↓reduceIte] at hn
  obtain ⟨e, he⟩ := hn
  obtain ⟨r, hr, hs⟩ := ball_source f (e.open_source.mem_nhds he)
  obtain ⟨z, hz, hz'⟩ := inside f hw hr
  let y : half f := ⟨z, hz'.le⟩
  have hy := hs y hz
  obtain ⟨d, hd⟩ := chart_interior f (x := y) hz'
  let T := Homeomorph.addRight (e y - e (origin f))
  have hT : T (e (origin f)) = e y := add_sub_cancel _ _
  refine ⟨(e.transHomeomorph T).trans (e.symm.trans d), ?_⟩
  rw [OpenPartialHomeomorph.trans_source]
  refine ⟨he, ?_⟩
  change T (e (origin f)) ∈ (e.symm.trans d).source
  rw [hT, OpenPartialHomeomorph.trans_source]
  exact ⟨e.map_source hy, by simpa only [mem_preimage, e.left_inv hy] using hd⟩


open NormedSpace

private theorem obstruction (f : E →L[ℝ] ℝ) {w : E} (hw : 0 < f w)
    (hn : ¬ContractibleSpace (sphere (0 : E) 1)) : ¬Variable false (half f) := by
  intro h
  obtain ⟨e, he⟩ := move_chart f hw h
  obtain ⟨r, hr, hs⟩ := ball_source f (e.open_source.mem_nhds he)
  let P := {z : E | z ∈ ball (0 : E) r ∧ 0 ≤ f z ∧ z ≠ 0}
  obtain ⟨u, hu, hu'⟩ := inside f hw hr
  have hP : StarConvex ℝ u P := by
    intro y hy a b ha hb hab
    refine ⟨convex_ball (0 : E) r hu hy.1 ha hb hab, ?_, ?_⟩
    · simp only [map_add, map_smul, smul_eq_mul]
      exact add_nonneg (mul_nonneg ha hu'.le) (mul_nonneg hb hy.2.1)
    · rcases ha.eq_or_lt with h | h
      · simp [← h, show b = 1 by linarith, hy.2.2]
      · intro heq
        have hpos : 0 < f (a • u + b • y) := by
          simp only [map_add, map_smul, smul_eq_mul]
          exact add_pos_of_pos_of_nonneg (mul_pos h hu') (mul_nonneg hb hy.2.1)
        simp [heq] at hpos
  have : ContractibleSpace P := hP.contractibleSpace
    ⟨u, hu, hu'.le, fun hz ↦ by simp [hz] at hu'⟩
  let g : P → half f := fun z ↦ ⟨z.val, z.property.2.1⟩
  have hg : Continuous g := continuous_subtypeVal.subtype_mk _
  have hgs (z : P) : g z ∈ e.source := hs _ z.property.1
  let c := e (origin f)
  have hne (z : P) : e (g z) - c ≠ 0 :=
    sub_ne_zero.mpr fun heq ↦ z.property.2.2
      (congrArg Subtype.val (e.injOn (hgs z) he heq))
  let R : P → sphere (0 : E) 1 := fun z ↦ ⟨normalize (e (g z) - c), by
    rw [mem_sphere, dist_zero_right, norm_normalize (hne z)]⟩
  have hR : Continuous R := by
    have hh : Continuous (fun z ↦ e (g z) - c) :=
      (e.continuousOn.comp_continuous hg hgs).sub continuous_const
    exact ((hh.norm.inv₀ (fun z ↦ norm_ne_zero_iff.mpr (hne z))).smul hh).subtype_mk _
  have hct : c ∈ e.target := e.map_source he
  have hnear : {z | z ∈ e.target ∧ (e.symm z).val ∈ ball (0 : E) r} ∈ 𝓝 c := by
    change e.target ∩ (Subtype.val ∘ e.symm) ⁻¹' ball (0 : E) r ∈ 𝓝 c
    refine inter_mem (e.open_target.mem_nhds hct) ?_
    have ha := (continuous_subtypeVal.continuousAt.comp (e.symm.continuousAt hct))
    apply ha
    change ball (0 : E) r ∈ 𝓝 (e.symm (e (origin f))).val
    rw [e.left_inv he]
    exact ball_mem_nhds _ hr
  obtain ⟨δ, hδ, hd⟩ := Metric.mem_nhds_iff.mp hnear
  obtain ⟨t, ht, ht'⟩ := exists_between hδ
  let j (z : sphere (0 : E) 1) := c + t • z.val
  have hj (z) : dist (j z) c = t := by
    simp [j, dist_eq_norm, norm_smul, abs_of_pos ht, mem_sphere_zero_iff_norm.mp z.property]
  have htgt (z) : j z ∈ e.target := (hd ((mem_ball).mpr ((hj z).trans_lt ht'))).1
  let i : sphere (0 : E) 1 → P := fun z ↦ ⟨(e.symm (j z)).val,
    (hd ((mem_ball).mpr ((hj z).trans_lt ht'))).2, (e.symm (j z)).property, by
      intro hz
      have heq : e.symm (j z) = origin f := Subtype.ext hz
      have hjc : j z = c := (e.right_inv (htgt z)).symm.trans (congrArg e heq)
      exact ht.ne (by simpa [hjc] using hj z)⟩
  have hi : Continuous i := by
    have h' : Continuous j := continuous_const.add (continuous_const.smul continuous_subtypeVal)
    exact (continuous_subtypeVal.comp (e.continuousOn_symm.comp_continuous h' htgt)).subtype_mk _
  apply hn
  refine retract_contra i R hi hR fun z ↦ Subtype.ext ?_
  change normalize (e (e.symm (j z)) - c) = z.val
  rw [e.right_inv (htgt z)]
  simp only [j, add_sub_cancel_left, normalize_smul_of_pos ht]
  exact normalize_eq_self_of_norm_eq_one (mem_sphere_zero_iff_norm.mp z.property)


/-- The unit circle obstructs a chart at the edge of the closed half-plane. -/
theorem closedPlane : ¬Variable false (ℝ × Ico (0 : ℝ) 1) := by
  let e : half Complex.imCLM ≃ₜ {p : ℝ × ℝ | 0 ≤ p.2} :=
    Complex.equivRealProdCLM.toHomeomorph.subtype fun _ ↦ Iff.rfl
  have hn : ¬ContractibleSpace (sphere (0 : ℂ) 1) := CWManifolds.circle_not_contractible
  intro h
  exact obstruction Complex.imCLM (w := Complex.I) (by simp) hn
    ((variable_iff e).mpr ((variable_iff ClosedHalfPlane.homeomorphUpper).mp h))

private theorem real_sphere : ¬ContractibleSpace (sphere (0 : ℝ) 1) := by
  intro h
  have hc : IsPreconnected (sphere (0 : ℝ) 1) := isPreconnected_iff_preconnectedSpace.mpr
    inferInstance
  have hm : (-1 : ℝ) ∈ sphere (0 : ℝ) 1 := by simp
  have hp : (1 : ℝ) ∈ sphere (0 : ℝ) 1 := by simp
  have hz := hc.Icc_subset hm hp (show (0 : ℝ) ∈ Icc (-1) 1 by norm_num)
  simp at hz

/-- A chart at the undoubled endpoint would give an open real interval
there, impossible since the punctured interval has two components. -/
theorem telophase : ¬Variable false Telophase := by
  intro h
  let g : Ico (0 : ℝ) 1 → unitInterval := fun z ↦ ⟨z.val, z.property.1, z.property.2.le⟩
  have hg : IsOpenEmbedding g := by
    refine ⟨IsEmbedding.of_comp (continuous_subtypeVal.subtype_mk _) continuous_subtypeVal
      IsEmbedding.subtypeVal, ?_⟩
    rw [show range g = Iio (1 : unitInterval) by
      ext z
      exact ⟨by rintro ⟨w, rfl⟩; exact w.property.2, fun h ↦ ⟨⟨z, z.property.1, h⟩, rfl⟩⟩]
    exact isOpen_Iio
  have he : IsOpenEmbedding (fun z : Ici (0 : ℝ) ↦
      (WithOrigins.chart false (g (HalfOpenInterval.homeomorphIci.symm z)) : Telophase)) :=
    (WithOrigins.isOpenEmbedding_chart false).comp
      (hg.comp HalfOpenInterval.homeomorphIci.symm.isOpenEmbedding)
  apply obstruction (ContinuousLinearMap.id ℝ ℝ) (w := 1) (by simp) real_sphere
  constructor
  intro x
  obtain ⟨n, hn⟩ := h.out (WithOrigins.chart false (g (HalfOpenInterval.homeomorphIci.symm x)))
  refine ⟨n, ?_⟩
  simp only [ModelAt, Bool.false_eq_true, ↓reduceIte] at hn ⊢
  exact At.pull he hn

end TopologyByExample.LocalMore
