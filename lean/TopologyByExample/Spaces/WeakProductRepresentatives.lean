/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakProductSplitting

/-!
# Representatives of components with prescribed entries

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Switch

variable {I G : Type} [One G] {L : Set I}

/-- Use the entries of the given tuple wherever the requested mask is active.
An entry missing in that tuple is read as the identity. -/
def represent (x : Mixed G L) (m : Status L) : Mixed G L :=
  ⟨fun i ↦ slot (m.val i) (value (x.val i)), ((supp_finite x).union (supp_finite m)).subset (by
    intro i hi
    by_contra hn
    obtain ⟨h₁, h₂⟩ := not_or.mp hn
    apply hi
    change slot (m.val i) (value (x.val i)) = base G L i
    rw [show x.val i = base G L i from not_not.mp h₁, value_base,
      show m.val i = baseBit L i from not_not.mp h₂]
    rfl)⟩

@[simp] theorem status_represent (x : Mixed G L) (m : Status L) :
    status (represent x m) = m :=
  Subtype.ext (funext fun i ↦ active_slot (m.val i) (value (x.val i)))

@[simp] theorem represent_self (x : Mixed G L) : represent x (status x) = x :=
  Subtype.ext (funext fun i ↦ recover (x.val i))

variable [TopologicalSpace G]

theorem continuous_represent (x : Mixed G L) : Continuous (represent x) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  have hc : Continuous (fun t : Bool ↦ slot t (value (x.val i))) := continuous_of_discreteTopology
  exact hc.comp (continuous_coord i)

end Switch

end TopologyByExample.WeakProduct
