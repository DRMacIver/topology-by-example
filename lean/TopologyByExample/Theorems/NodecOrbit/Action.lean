/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecOrbit.Direction
public import TopologyByExample.Theorems.SparseTwin042

/-!
# The translated refinement on an arbitrary Boolean subgroup

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecOrbit

open RigidTraces (Branch Free)
open BooleanLuzin

variable {S : Set Branch} (r : Free)

namespace Subgroup

variable (hs : Subgroup S)

/-- Translation on the underlying set of the refinement. -/
def translate (a : S) (x : Lift r S) : Lift r S :=
  ⟨⟨a.val ⊕ₙ project x, hs.add _ a.property _ x.val.property⟩⟩

theorem translate_continuous (a : S) : Continuous (hs.translate r a) := by
  refine continuous_def.mpr fun U hu ↦ (model _ _).isOpen_iff.mpr fun x hx ↦ ?_
  obtain ⟨V, hv, hm, ht⟩ := (model _ _).isOpen_iff.mp hu (hs.translate r a x) hx
  exact ⟨_, hv.preimage (shift a).continuous, (equivariant r a (project x) V).mp hm,
    fun y hy ↦ ht ((equivariant r a (project y) V).mpr hy)⟩

theorem involutive (a : S) : Involutive (hs.translate r a) := fun x ↦
  project_injective (cancel a.val (project x))

/-- Every translation is an involutive homeomorphism. -/
def move (a : S) : Lift r S ≃ₜ Lift r S where
  toFun := hs.translate r a
  invFun := hs.translate r a
  left_inv := hs.involutive r a
  right_inv := hs.involutive r a
  continuous_toFun := hs.translate_continuous r a
  continuous_invFun := hs.translate_continuous r a

include hs

theorem transitive (x y : Lift r S) : ∃ e : Lift r S ≃ₜ Lift r S, e x = y := by
  let a : S := ⟨project y ⊕ₙ project x, hs.add _ y.val.property _ x.val.property⟩
  refine ⟨hs.move r a, project_injective ?_⟩
  change (project y ⊕ₙ project x) ⊕ₙ project x = project y
  rw [assoc, self, zero_right]

theorem homogeneous : HomogeneousSpace (Lift r S) := ⟨hs.transitive r⟩

theorem strongly_locally_homogeneous : StronglyLocallyHomogeneousSpace (Lift r S) :=
  OpenProblems.Solutions.ClopenTranslationSwap.stronglyLocallyHomogeneousSpace_of_zeroDimensional
    (hs.transitive r)

/-- Refinements of subgroups are homogeneous, also locally. -/
theorem homogeneity :
    HomogeneousSpace (Lift r S) ∧ StronglyLocallyHomogeneousSpace (Lift r S) :=
  ⟨hs.homogeneous r, hs.strongly_locally_homogeneous r⟩

theorem uncountable_patch (hn : ¬ S.Countable) (hd : seed ⊆ S) (U : Set Branch)
    (ho : IsOpen U) (hu : U.Nonempty) : ¬ (S ∩ U).Countable := by
  intro hc
  apply hn
  refine (seed_countable.biUnion fun a _ ↦ hc.image (plus a)).mono ?_
  intro x hx
  obtain ⟨a, ha, hs'⟩ := seed_dense.inter_open_nonempty _ (ho.preimage (shift x).continuous)
    ((shift x).surjective.nonempty_preimage.mpr hu)
  exact mem_iUnion₂.mpr ⟨a, hs', x ⊕ₙ a, ⟨hs.add _ hx _ (hd hs'), ha⟩,
    by rw [comm x a, cancel]⟩

end Subgroup

end TopologyByExample.NodecOrbit
