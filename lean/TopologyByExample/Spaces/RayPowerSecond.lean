/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayPowerTightness

/-!
# Second countability in closed-ray powers

Every closed ray must occur in any base of the alphabet, an
open quotient of every nonempty power.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RayPowers

open Set Topology TopologicalSpace WithUpperSet

variable {I A : Type} [LinearOrder A]

theorem quotient (i : I) : IsOpenQuotientMap (fun x : Space I A ↦ x i) :=
  ⟨fun a ↦ ⟨fun _ ↦ a, rfl⟩, continuous_apply i, isOpenMap_eval i⟩

theorem second [Countable I] [Countable A] : SecondCountableTopology (Space I A) := by
  let _ := ClosedRayTopologies.secondCountableTopology (X := A)
  infer_instance

theorem countable_of_second (h : SecondCountableTopology (WithUpperSet A)) :
    Countable A := by
  obtain ⟨B, hc, -, hb⟩ := exists_countable_basis (WithUpperSet A)
  have hm (x : WithUpperSet A) : Ici x ∈ B := by
    have ho := Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)
    obtain ⟨U, hu, hx, hs⟩ := hb.mem_nhds_iff.mp (ho.mem_nhds self_mem_Ici)
    rwa [show Ici x = U from Set.Subset.antisymm
      (fun _ hy ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mp (hb.isOpen hu) hy hx) hs]
  let f (a : A) : B := ⟨Ici (toUpperSet a), hm _⟩
  have := hc.to_subtype
  have hi : Function.Injective f := fun x y hxy ↦ toUpperSet.injective
    (Ici_injective (congrArg Subtype.val hxy))
  exact hi.countable

theorem second_iff [Nonempty I] [Nontrivial A] :
    SecondCountableTopology (Space I A) ↔ Countable I ∧ Countable A := by
  refine ⟨fun h ↦ ?_, by rintro ⟨_, _⟩; exact second⟩
  obtain ⟨i⟩ := ‹Nonempty I›
  exact ⟨(first_iff (I := I) (A := A)).mp inferInstance,
    countable_of_second ((quotient i).secondCountableTopology)⟩

end TopologyByExample.RayPowers
