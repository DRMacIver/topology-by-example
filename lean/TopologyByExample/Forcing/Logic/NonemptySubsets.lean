/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.SelectorsOnSets

/-!
# Choosing on a single power set

Choice restricted to subsets of X amounts to a single selector on
the nonempty part of the power set. No axiom of choice is used in
passing between the two formulations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


variable [M.Has .separation] [M.Has .powerset] {X E g : M.Domain}

/-- The nonempty subsets of a single set. -/
def parts (X : M.Domain) : M.Domain :=
  M.cut (M.power X) fun E => ∃ x, x ∈ E

theorem mem_parts : E ∈ parts X ↔ E ⊆ X ∧ ∃ x, x ∈ E :=
  mem_cut.trans (and_congr mem_power Iff.rfl)

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union]

/-- A specified selector on the nonempty subsets of X. -/
abbrev Selector (M : MembershipModel.{u}) [M.Has .separation] [M.Has .powerset]
    (X g : M.Domain) : Prop :=
  M.Maps (parts X) X g ∧ ∀ E x, M.Edge g E x → x ∈ E

theorem SelectsIn.graph (h : M.SelectsIn X) : ∃ g, M.Selector X g := by
  obtain ⟨F, hF, k⟩ := h (parts X) (fun _ e => (mem_parts.mp e).1)
    (fun _ e => (mem_parts.mp e).2)
  obtain ⟨g, hg, eg⟩ := hF.graph (b := X)
    (fun E he x e => (mem_parts.mp he).1 _ (k E he x e))
  have hm := maps_iff.mpr hg
  refine ⟨g, hm, fun E x e => ?_⟩
  exact k E (hm.source e) x ((eg E (hm.source e) x).mp (edge_iff.mp e))

omit [M.Has .union] in
theorem Selector.selectsIn (h : M.Selector X g) : M.SelectsIn X := by
  intro D hs he
  refine ⟨M.Edge g, ⟨h.1.functionOn.definable, fun E hE => ?_,
    fun _ => h.1.unique⟩, fun E _ => h.2 E⟩
  exact h.1.functionOn.total _ (mem_parts.mpr ⟨hs E hE, he E hE⟩)

end TopologyByExample.Forcing.MembershipModel
