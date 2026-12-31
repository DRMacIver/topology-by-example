/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle030
public import TopologyByExample.Theorems.GroupCellularity
import all TopologyByExample.Theorems.GroupCellularity
import all TopologyByExample.Theorems.TinyBundle030
import Mathlib.Topology.Algebra.GroupCompletion

/-!
# Pseudocompact uniquely homogeneous groups

Inversion fixes the identity, so a uniquely homogeneous topological group
has exponent at most two. We pass the same identity to its compact completion
and use separation by characters as in the compact case.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function
open scoped Pointwise

namespace TopologyByExample.Alpha.SemitopologicalGroups

variable {G : Type*} [TopologicalSpace G] [PseudocompactSpace G]

/-- A nontrivial Hausdorff pseudocompact Boolean topological group is disconnected. -/
theorem boolean_disconnected [T2Space G] [CommGroup G] [IsTopologicalGroup G] [Nontrivial G]
    (h : ∀ x : G, x⁻¹ = x) : ¬PreconnectedSpace G := by
  intro hc
  let _ : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  have _ : IsUniformGroup G := isUniformGroup_of_commGroup
  have _ : IsUniformAddGroup (Additive G) :=
    ⟨(uniformContinuous_div : UniformContinuous fun p : G × G ↦ p.1 / p.2)⟩
  have _ : T0Space (Additive G) := inferInstanceAs (T0Space G)
  let C := UniformSpace.Completion (Additive G)
  have ht : TotallyBounded (univ : Set (Additive G)) := by
    apply (totallyBounded_iff_subset_finite_iUnion_nhds_one (α := G)).mpr
    intro U hu
    obtain ⟨V, hv, ho, h₁⟩ := mem_nhds_iff.mp hu
    obtain ⟨F, hF⟩ := GroupCellularity.finite_cover V ho ⟨1, h₁⟩
    refine ⟨F, F.finite_toSet, fun x _ ↦ ?_⟩
    obtain ⟨y, hy, he⟩ := hF x
    exact mem_iUnion₂.mpr ⟨y, hy, y⁻¹ * x, hv he, mul_inv_cancel_left _ _⟩
  have hb : TotallyBounded (univ : Set C) := by
    have hb' := (ht.image (UniformSpace.Completion.uniformContinuous_coe (Additive G))).closure
    rwa [image_univ, UniformSpace.Completion.denseRange_coe.closure_range] at hb'
  have _ : CompactSpace C :=
    ⟨isCompact_iff_totallyBounded_isComplete.mpr ⟨hb, isComplete_univ⟩⟩
  have _ : T2Space (Multiplicative C) := inferInstanceAs (T2Space C)
  let e : G →* Multiplicative C :=
    { toFun := fun g ↦ Multiplicative.ofAdd ((Additive.ofMul g : Additive G) : C)
      map_one' := congrArg Multiplicative.ofAdd UniformSpace.Completion.coe_zero
      map_mul' := fun a b ↦ congrArg Multiplicative.ofAdd
        (UniformSpace.Completion.coe_add (Additive.ofMul a) (Additive.ofMul b)) }
  have he : Continuous e := (UniformSpace.Completion.uniformContinuous_coe (Additive G)).continuous
  have hi : Injective e := (UniformSpace.Completion.isUniformEmbedding_coe (Additive G)).injective
  have hd : DenseRange e := UniformSpace.Completion.denseRange_coe
  have := hi.nontrivial
  apply HomeoGroups.disconnected_of_exponent_two (X := Multiplicative C) _ (hd.preconnectedSpace he)
  intro x
  exact hd.induction_on x (isClosed_eq continuous_inv continuous_id)
    fun g ↦ (map_inv e g).symm.trans (congrArg e (h g))

/-- A pseudocompact Hausdorff topological group with sharp homogeneity
has the discrete topology. -/
theorem discrete_unique [T2Space G] [UniquelyHomogeneousSpace G]
    [AdmitsTopologicalGroupStructure G] : DiscreteTopology G := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := G)
  have hi : Homeomorph.inv G = Homeomorph.refl G :=
    (UniquelyHomogeneousSpace.out 1 1).unique inv_one rfl
  have h (x : G) : x⁻¹ = x := DFunLike.congr_fun hi x
  rcases subsingleton_or_nontrivial G with _ | _
  · infer_instance
  have hcomm (x y : G) : x * y = y * x := by rw [← h (x * y), mul_inv_rev, h, h]
  let : CommGroup G := { g with mul_comm := hcomm }
  exact HomeoGroups.uniquelyHomogeneous_disconnected_discrete (boolean_disconnected h)

end TopologyByExample.Alpha.SemitopologicalGroups
