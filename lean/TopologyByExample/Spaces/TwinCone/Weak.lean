/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinCone.Slide
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Weak contractibility of the two cones

After sliding the image onto the central segments, move along these
segments to their common endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.TwinCone

private def slideBoth (s : I) (p : Space) : Space :=
  ⟨(slide s p.val.1, slide s p.val.2), by
    rcases p.property with h | h
    · exact Or.inl ((congrArg (slide s) h).trans (slide_foot s))
    · exact Or.inr ((congrArg (slide s) h).trans (slide_foot s))⟩

private def back (s : I) (x : Arm) := axis (σ (σ s * σ (radius x)))

private theorem back_foot (s : I) : back s foot = foot := by
  unfold back
  rw [show radius foot = 1 from rfl, unitInterval.symm_one, mul_zero, unitInterval.symm_zero]
  rfl

private theorem back_zero (x : Arm) : back 0 (slide 1 x) = slide 1 x := by
  simp only [back, unitInterval.symm_zero, one_mul, unitInterval.symm_symm]
  exact axis_radius (slide_end x)

private theorem back_one (x : Arm) : back 1 x = foot := by
  simp only [back, unitInterval.symm_one, zero_mul, unitInterval.symm_zero]
  rfl

private def backBoth (s : I) (p : Space) : Space :=
  ⟨(back s p.val.1, back s p.val.2), by
    rcases p.property with h | h
    · exact Or.inl ((congrArg (back s) h).trans (back_foot s))
    · exact Or.inr ((congrArg (back s) h).trans (back_foot s))⟩

private theorem continuous_back {Z : Type} [TopologicalSpace Z] {s : Z → I} {f : Z → Arm}
    (hs : Continuous s) (hf : Continuous f) : Continuous fun z ↦ back (s z) (f z) :=
  continuous_axis.comp (unitInterval.continuous_symm.comp
    ((unitInterval.continuous_symm.comp hs).mul
      (unitInterval.continuous_symm.comp (continuous_radius.comp hf))))

private theorem null {Z : Type} [TopologicalSpace Z] [SecondCountableTopology Z]
    [LocallyConnectedSpace Z] (f : C(Z, Space)) : f.Nullhomotopic := by
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have hs : Continuous (fun z : I × Z ↦ slideBoth z.1 (f z.2)) := by
    have h := continuous_subtypeVal.comp (f.continuous.comp (continuous_snd (X := I)))
    exact ((continuous_slide h.fst continuous_fst).prodMk
      (continuous_slide h.snd continuous_fst)).subtype_mk _
  let g : C(Z, Space) :=
    ⟨fun z ↦ slideBoth 1 (f z), hs.comp (continuous_const.prodMk continuous_id)⟩
  refine ⟨centre, ContinuousMap.Homotopic.trans (g := g) ?_ ?_⟩
  · exact ⟨⟨⟨_, hs⟩, fun z ↦ Subtype.ext (Prod.ext (slide_start _) (slide_start _)),
      fun _ ↦ rfl⟩⟩
  · have h := continuous_subtypeVal.comp (g.continuous.comp (continuous_snd (X := I)))
    have hb : Continuous (fun z : I × Z ↦ backBoth z.1 (g z.2)) :=
      ((continuous_back continuous_fst h.fst).prodMk
        (continuous_back continuous_fst h.snd)).subtype_mk _
    exact ⟨⟨⟨_, hb⟩, fun z ↦ Subtype.ext (Prod.ext (back_zero (f z).val.1) (back_zero (f z).val.2)),
      fun _ ↦ Subtype.ext (Prod.ext (back_one _) (back_one _))⟩⟩

private theorem sphere_local (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] :
    LocallyConnectedSpace (Metric.sphere (0 : E) 1) := by
  let U : Set E := {0}ᶜ
  have : LocallyConnectedSpace U :=
    (isClosed_singleton (x := (0 : E))).isOpen_compl.locallyConnectedSpace
  have nz (x : U) : ‖x.val‖ ≠ 0 := norm_ne_zero_iff.mpr x.property
  let r : U → Metric.sphere (0 : E) 1 := fun x ↦
    ⟨‖x.val‖⁻¹ • x.val, by
      rw [Metric.mem_sphere, dist_zero_right, norm_smul, Real.norm_eq_abs,
        abs_of_nonneg (inv_nonneg.mpr (norm_nonneg _)), inv_mul_cancel₀ (nz x)]⟩
  have hr : Continuous r :=
    ((continuous_subtypeVal.norm.inv₀ nz).smul continuous_subtypeVal).subtype_mk _
  let j : Metric.sphere (0 : E) 1 → U := fun x ↦
    ⟨x.val, norm_ne_zero_iff.mp ((norm_eq_of_mem_sphere x).symm ▸ one_ne_zero)⟩
  have hj : Continuous j := continuous_subtypeVal.subtype_mk _
  have he : r ∘ j = id := by
    funext x
    apply Subtype.ext
    change ‖x.val‖⁻¹ • x.val = x.val
    rw [norm_eq_of_mem_sphere x, inv_one, one_smul]
  have hq : IsCoinducing r := isCoinducing_iff.mpr fun s ↦
    ⟨fun h ↦ by simpa only [← preimage_comp, he, preimage_id] using h.preimage hj,
      fun h ↦ h.preimage hr⟩
  exact hq.locallyConnectedSpace

/-- Every map from a sphere is nullhomotopic. -/
theorem weak : LocalHomotopy.WeakContractible Space := by
  refine ⟨inferInstance, fun n f ↦ ?_⟩
  have := sphere_local (EuclideanSpace ℝ (Fin (n + 1)))
  exact null f

end TopologyByExample.TwinCone
