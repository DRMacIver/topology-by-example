/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import Mathlib.Topology.MetricSpace.HausdorffDistance
import TopologyByExample.Theorems.SeparatedRealSubsets
import Mathlib.Algebra.Group.TransferInstance
import Mathlib.Topology.Algebra.Group.Basic

/-!
# Embedding a cube with its inner box on a prescribed slice

Use a continuous scalar vanishing precisely on the inner box. Record this scalar in
the first output coordinate. On the box, expand the remaining coordinates affinely to
fill the whole slice. Outside the box, add a positive multiple of each input coordinate
to the corresponding clipped affine value, restoring strict monotonicity and injectivity.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.HilbertCubeSlices

private abbrev Q := ℕ → I
private def core : Set Q := {x | ∀ i, (x i : ℝ) ∈ Icc (1 / 3) (2 / 3)}

private theorem zero_parameter : ∃ t : Q → I, Continuous t ∧ ∀ x, t x = 0 ↔ x ∈ core := by
  let _ : MetricSpace Q := metrizableSpaceMetric Q
  have hc : IsClosed core := by
    simp only [core, ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_Icc.preimage
      (continuous_subtypeVal.comp (continuous_apply i))
  have hn : core.Nonempty := ⟨fun _ ↦ ⟨1 / 2, by constructor <;> norm_num⟩, fun _ ↦ by
    constructor <;> norm_num⟩
  let t (x : Q) : I := ⟨min (Metric.infDist x core) 1,
    le_min Metric.infDist_nonneg zero_le_one, min_le_right _ _⟩
  refine ⟨t, ((Metric.continuous_infDist_pt core).min continuous_const).subtype_mk _, fun x ↦ ?_⟩
  rw [hc.mem_iff_infDist_zero hn, Subtype.ext_iff]
  change min (Metric.infDist x core) 1 = 0 ↔ _
  constructor
  · intro h
    rcases le_total (Metric.infDist x core) 1 with h'|h'
    · simpa [min_eq_left h'] using h
    · simp [min_eq_right h'] at h
  · intro h
    simp [h]

private def stretch (u : I) : ℝ := max 0 (min 1 (3 * u.val - 1))
private def blend (t u : I) : I := ⟨(1 - t.val) * stretch u + t.val * u.val, by
  have h0 : 0 ≤ stretch u := le_max_left _ _
  have h1 : stretch u ≤ 1 := max_le zero_le_one (min_le_left _ _)
  constructor
  · exact add_nonneg (mul_nonneg (sub_nonneg.mpr t.property.2) h0)
      (mul_nonneg t.property.1 u.property.1)
  · nlinarith [mul_nonneg (sub_nonneg.mpr t.property.2) (sub_nonneg.mpr h1),
      mul_nonneg t.property.1 (sub_nonneg.mpr u.property.2)]⟩

private theorem stretch_on_core (u : I) (hu : (u : ℝ) ∈ Icc (1 / 3) (2 / 3)) :
    stretch u = 3 * u.val - 1 := by
  rcases hu with ⟨h₁,h₂⟩
  rw [stretch, min_eq_right (by linarith), max_eq_right (by linarith)]

private theorem blend_strict {t : I} (ht : 0 < t.val) : StrictMono (blend t) := by
  intro u v huv
  have hlt : u.val < v.val := huv
  have hm : stretch u ≤ stretch v := max_le_max_left _ (min_le_min_left _ (by linarith))
  exact add_lt_add_of_le_of_lt (mul_le_mul_of_nonneg_left hm (sub_nonneg.mpr t.property.2))
    (mul_lt_mul_of_pos_left hlt ht)

/-- The image of the open-coordinate cube under an embedding can contain a whole specified
positive-coordinate slice. -/
theorem exists_embedding (c : I) (hc : 0 < c.val) :
    ∃ f : (ℕ → I) → (ℕ → I), IsEmbedding f ∧
      {z : ℕ → I | z 0 = c} ⊆ f '' {x : ℕ → I | ∀ i, 0 < (x i : ℝ) ∧ (x i : ℝ) < 1} := by
  obtain ⟨t, ht, hz⟩ := zero_parameter
  let lead (x : Q) : I := ⟨c.val * (1 - (t x).val), by
    constructor
    · exact mul_nonneg hc.le (sub_nonneg.mpr (t x).property.2)
    · nlinarith [c.property.2, mul_nonneg hc.le (t x).property.1]⟩
  let f (x : Q) : Q := Nat.rec (lead x) (fun i _ ↦ blend (t x) (x i))
  have hf : Continuous f := by
    apply continuous_pi
    intro i
    cases i with
    | zero => exact (continuous_const.mul (continuous_const.sub
        (continuous_subtypeVal.comp ht))).subtype_mk _
    | succ i =>
      change Continuous fun x ↦ blend (t x) (x i)
      dsimp only [blend, stretch]
      fun_prop
  have inj : Function.Injective f := by
    intro x y hxy
    have e := congrArg (fun z : Q ↦ (z 0).val) hxy
    change c.val * (1 - (t x).val) = c.val * (1 - (t y).val) at e
    have et : t x = t y := Subtype.ext (by
      have := mul_left_cancel₀ hc.ne' e
      linarith)
    funext i
    have hi := congrFun hxy (i + 1)
    change blend (t x) (x i) = blend (t y) (y i) at hi
    rw [← et] at hi
    by_cases h0 : t x = 0
    · have ex := stretch_on_core _ (((hz x).mp h0) i)
      have ey := stretch_on_core _ (((hz y).mp (et.symm.trans h0)) i)
      have hv := congrArg Subtype.val hi
      rw [h0] at hv
      change (1 - (0 : ℝ)) * stretch (x i) + 0 * _ = (1 - 0) * stretch (y i) + 0 * _ at hv
      rw [ex, ey] at hv
      simp at hv
      exact Subtype.ext (by linarith)
    · exact (blend_strict (lt_of_le_of_ne (t x).property.1
        (fun he ↦ h0 (Subtype.ext he.symm)))).injective hi
  refine ⟨f, (hf.isClosedEmbedding inj).isEmbedding, ?_⟩
  intro z h
  let x (i : ℕ) : I := ⟨((z (i + 1)).val + 1) / 3, by
    constructor <;> linarith [(z (i + 1)).property.1, (z (i + 1)).property.2]⟩
  have hcore : x ∈ core := fun i ↦ by
    change 1 / 3 ≤ ((z (i + 1)).val + 1) / 3 ∧ ((z (i + 1)).val + 1) / 3 ≤ 2 / 3
    constructor <;> linarith [(z (i + 1)).property.1, (z (i + 1)).property.2]
  have h0 := (hz x).mpr hcore
  refine ⟨x, fun i ↦ ⟨lt_of_lt_of_le (by norm_num) (hcore i).1,
    lt_of_le_of_lt (hcore i).2 (by norm_num)⟩, ?_⟩
  funext i
  cases i with
  | zero =>
    change lead x = z 0
    rw [show z 0 = c from h]
    exact Subtype.ext (by simp [lead, h0])
  | succ i =>
    apply Subtype.ext
    change (1 - (t x).val) * stretch (x i) + (t x).val * (x i).val = _
    rw [h0, stretch_on_core _ (hcore i)]
    simp [x]
    ring

private theorem compatible_group_on_range {G X : Type} [TopologicalSpace G] [Group G]
    [IsTopologicalGroup G] [TopologicalSpace X] {j : G → X} (hj : IsEmbedding j) :
    ∃ (_ : Group (range j)), IsTopologicalGroup (range j) := by
  let h := hj.toHomeomorph.symm
  let _ : Group (range j) := h.toEquiv.group
  exact ⟨inferInstance, h.isInducing.isTopologicalGroup h.toEquiv.mulEquiv⟩

/-- The image of the pseudo-interior of an embedded Hilbert cube carries a compatible group. -/
theorem groupwiseEmbedded_pseudoInterior {X : Type} [TopologicalSpace X]
    (e : (ℕ → unitInterval) → X) (he : IsEmbedding e) :
    OpenProblems.QagtPartQ3.IsGroupwiseEmbedded
      (e '' {x : ℕ → unitInterval | ∀ i, 0 < (x i : ℝ) ∧ (x i : ℝ) < 1}) := by
  let h := (SeparatedRealSubsets.intervalReal 0 1 zero_lt_one).symm
  let inc : Ioo (0 : ℝ) 1 → unitInterval := Set.inclusion Ioo_subset_Icc_self
  let g : Multiplicative ℝ → unitInterval := inc ∘ h
  have hg : IsEmbedding g := (IsEmbedding.inclusion Ioo_subset_Icc_self).comp h.isEmbedding
  let j : (ℕ → Multiplicative ℝ) → X := e ∘ Pi.map (fun _ ↦ g)
  have hj : IsEmbedding j := he.comp (IsEmbedding.piMap (fun _ : ℕ ↦ hg))
  refine ⟨range j, ?_, compatible_group_on_range hj⟩
  rintro _ ⟨x, hx, rfl⟩
  refine ⟨fun i ↦ h.symm ⟨x i, hx i⟩, ?_⟩
  apply congrArg e
  funext i
  change inc (h (h.symm ⟨_, _⟩)) = x i
  rw [h.apply_symm_apply]

end TopologyByExample.OpenProblems.Solutions.HilbertCubeSlices
