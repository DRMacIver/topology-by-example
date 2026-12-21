/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NumberedCopies
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Data.Fintype.EquivFin

/-!
# Homeomorphisms of numbered copies

The fibre sizes distinguish the inseparability classes, so every
homeomorphism preserves each fibre. Thus all the homeomorphisms
are indistinguishable in the compact-open topology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.NumberedCopies

variable {X : Type} [Countable X]

private noncomputable def fibre (x : X) : Fin (d X x + 2) ≃ {z : Space X // project z = x} where
  toFun i := ⟨⟨x, i⟩, rfl⟩
  invFun z := Fin.cast (congrArg (fun y ↦ d X y + 2) z.property) z.val.2
  left_inv _ := rfl
  right_inv := by
    rintro ⟨⟨y, i⟩, hy⟩
    change y = x at hy
    subst y
    rfl

variable [TopologicalSpace X] [T0Space X]

theorem same_fibre {x y : Space X} : project x = project y ↔ Inseparable x y :=
  inseparable_iff_eq.symm.trans inducing.inseparable_iff

/-- The size of a fibre determines its image under a homeomorphism. -/
theorem project_apply (e : Space X ≃ₜ Space X) (x : Space X) : project (e x) = project x := by
  let w : {z : Space X // project z = project x} ≃
      {z : Space X // project z = project (e x)} := e.toEquiv.subtypeEquiv fun _ ↦
    same_fibre.trans (e.isInducing.inseparable_iff.symm.trans same_fibre.symm)
  apply injective X
  apply Nat.add_right_cancel (m := 2)
  exact Fin.equiv_iff_eq.mp ⟨(fibre _).trans (w.symm.trans (fibre _).symm)⟩

/-- In the compact-open topology all homeomorphisms are indistinguishable. -/
theorem indiscrete :
    @IndiscreteTopology (Space X ≃ₜ Space X) (compactOpenHomeoTopology (Space X)) := by
  let : TopologicalSpace (Space X ≃ₜ Space X) := compactOpenHomeoTopology (Space X)
  have hi : Topology.IsInducing
      (Homeomorph.toContinuousMap : (Space X ≃ₜ Space X) → C(Space X, Space X)) := ⟨rfl⟩
  refine IndiscreteTopology.of_forall_inseparable fun e f ↦ hi.inseparable_iff.mp ?_
  exact ContinuousMap.inseparable_coe.mp (inseparable_pi.mpr fun x ↦
    same_fibre.mp ((project_apply e x).trans (project_apply f x).symm))

theorem compactOpen : CompactOpenHomeoGroup (Space X) := by
  let : TopologicalSpace (Space X ≃ₜ Space X) := compactOpenHomeoTopology (Space X)
  have : IndiscreteTopology (Space X ≃ₜ Space X) := indiscrete
  exact ⟨continuous_of_indiscreteTopology, continuous_of_indiscreteTopology⟩

end TopologyByExample.NumberedCopies
