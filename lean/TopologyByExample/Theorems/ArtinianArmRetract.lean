/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianGenericFixed
import TopologyByExample.Theorems.ArtinianAlgebraFixed

/-!
# Retraction to an upper summand with a generic point

If a component of the upper space has a generic point, the complementary
part of the ordinal sum can collapse to that point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.GenericRoot

open ArtinianEnds End

universe u

variable {Z U V : Type u} [TopologicalSpace Z] [TopologicalSpace U] [TopologicalSpace V]

/-- An upper arm with a generic point inherits the fixed-point property. -/
theorem fixed_of_arm [hg : HasGenericPoint V] [FixedPointProperty (End Z (U ⊕ V))] :
    FixedPointProperty V := by
  obtain ⟨p, hp⟩ := hg.out
  let a : U ⊕ V → V := Sum.elim (fun _ ↦ p) id
  have ha : Continuous a := continuous_sum_dom.mpr ⟨continuous_const, continuous_id⟩
  let r : End Z (U ⊕ V) → V
    | low _ => p
    | high x => a x
  have hr : Continuous r := continuous_def.mpr fun S hs ↦
    ⟨hs.preimage (continuous_const (y := p)), hs.preimage ha, fun x hx _ ↦
      (hp (a x)).mem_open hs hx⟩
  exact FixedPointProperty.of_retraction ⟨r, hr⟩
    ⟨high ∘ Sum.inr, high_closed.continuous.comp continuous_inr⟩ (fun _ ↦ rfl)

end TopologyByExample.GenericRoot
