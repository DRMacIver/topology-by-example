/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rotation.Hilbert
public import TopologyByExample.Theorems.Banach.Rotation.Finite
public import TopologyByExample.Theorems.Banach.Rotation.WeakRotation

/-!
# Weak-ball extensions characterize Hilbert norms under transitivity

For separable reflexive real spaces with transitive unit sphere it is
equivalent to ask for extensions of all bounded right uniformly continuous
functions, or just of the distances to fixed points of the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Rotation

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The extension property for the strong action of the full isometry group. -/
def SphereExtension (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] : Prop :=
  ∀ f : Sphere E → ℝ, SphereRUC f → ExtendsWeakly f

theorem sphereExtension_of_innerProductSpaceable (h : InnerProductSpaceable E) :
    SphereExtension E := by
  let := InnerProductSpace.ofNorm ℝ h.parallelogram_identity
  exact fun _ hf ↦ hf.extendsWeakly

theorem SphereExtension.normExtends (h : SphereExtension E) : NormExtends E :=
  fun x b ↦ h _ (sphereRUC_norm_add x b)

theorem normExtends_of_dist
    (h : ∀ x : E, ExtendsWeakly (fun v : Sphere E ↦ dist v.val x)) : NormExtends E := by
  intro x b
  by_cases hb : b = 0
  · subst b
    exact ⟨fun _ ↦ ‖x‖, @continuous_const _ _ (weakBallTopology E) _ _, fun _ ↦ by simp⟩
  obtain ⟨F, hF, he⟩ := h (-(b⁻¹ • x))
  let : TopologicalSpace (Ball E) := weakBallTopology E
  refine ⟨fun u ↦ ‖b‖ * F u, continuous_const.mul hF, fun v ↦ ?_⟩
  change ‖b‖ * F ⟨v.val, v.property.le⟩ = ‖x + b • v.val‖
  simp only [he, dist_eq_norm, sub_neg_eq_add]
  rw [← norm_smul, smul_add, smul_inv_smul₀ hb, add_comm]

variable [TopologicalSpace.SeparableSpace E]

theorem SphereTransitive.innerProductSpaceable (ht : SphereTransitive E)
    (hr : IsReflexive E) (h : NormExtends E) : InnerProductSpaceable E := by
  by_cases hi : FiniteDimensional ℝ E
  · exact ht.innerProductSpaceable_finite
  have : Nontrivial E := not_subsingleton_iff_nontrivial.mp (fun _ ↦ hi inferInstance)
  obtain ⟨v, hv⟩ := exists_norm_eq E (show (0 : ℝ) ≤ 1 from zero_le_one)
  exact (Geometry.mk hi ht h v hv).innerProductSpaceable hr

/-- The extension statement on a transitive sphere is equivalent to
the parallelogram identity for the given norm. -/
theorem sphereExtension_iff (ht : SphereTransitive E) (hr : IsReflexive E) :
    SphereExtension E ↔ InnerProductSpaceable E :=
  ⟨fun h ↦ ht.innerProductSpaceable hr h.normExtends, sphereExtension_of_innerProductSpaceable⟩

theorem sphereExtension_iff_dist (ht : SphereTransitive E) (hr : IsReflexive E) :
    SphereExtension E ↔ ∀ x : E, ExtendsWeakly (fun v : Sphere E ↦ dist v.val x) := by
  refine ⟨fun h x ↦ ?_, fun h ↦ (sphereExtension_iff ht hr).mpr
    (ht.innerProductSpaceable hr (normExtends_of_dist h))⟩
  simpa only [dist_eq_norm, sub_eq_add_neg, one_smul, add_comm] using h.normExtends (-x) 1

end TopologyByExample.Banach.Rotation
