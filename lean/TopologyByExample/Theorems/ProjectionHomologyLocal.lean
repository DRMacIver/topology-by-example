/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionHomologyComb
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.ProjectionHomologyComb
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Contractible neighbourhoods in the line with copies attached

Off the line we can take small contractible neighbourhoods in the attached
copies. The line itself has one open neighbourhood which deformation retracts
to the line by contracting the neighbourhood of the basepoint in each copy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.IndependentProjection.LineWedge

variable {X : Type} [TopologicalSpace X] {b : X} (g : CountableWedge.GoodBasepoint X b)

private def tube : Set (LineWedge b) := {p | p.val.2 ∈ g.nbhd}

private def contract (t : I) (p : tube g) : tube g :=
  ⟨⟨(p.val.val.1, (g.homotopy (t, ⟨p.val.val.2, p.property⟩)).val), by
    rcases p.val.property with h | h
    · left
      have e : (⟨p.val.val.2, p.property⟩ : g.nbhd) = ⟨b, g.mem⟩ := Subtype.ext h
      rw [e, g.fixes_base]
    exact Or.inr h⟩, (g.homotopy _).property⟩

private def tubeEquiv : ContinuousMap.HomotopyEquiv (tube g) ℝ where
  toFun := ⟨fun p ↦ p.val.val.1, by fun_prop⟩
  invFun := ⟨fun t ↦ ⟨spine b t, g.mem⟩, by fun_prop⟩
  left_inv := ContinuousMap.Homotopic.symm ⟨{
    toFun := fun p ↦ contract g p.1 p.2
    continuous_toFun := by
      unfold contract
      have := g.continuous_homotopy
      fun_prop
    map_zero_left := fun p ↦ by
      apply Subtype.ext
      apply Subtype.ext
      exact Prod.ext rfl (congrArg Subtype.val (g.map_zero ⟨_, p.property⟩))
    map_one_left := fun p ↦ by
      apply Subtype.ext
      apply Subtype.ext
      exact Prod.ext rfl (congrArg Subtype.val (g.map_one ⟨_, p.property⟩))
  }⟩
  right_inv := .refl _

/-- The line with copies attached has a contractible neighbourhood at each point. -/
theorem weakLocal [T1Space X] (g : CountableWedge.GoodBasepoint X b)
    (h : LocalHomotopy.LocalContractible X) :
    LocalHomotopy.WeakLocalContractible (LineWedge b) := by
  intro p
  by_cases hp : p.val.2 = b
  · have ho : IsOpen (tube g) := g.isOpen.preimage (continuous_snd.comp continuous_subtypeVal)
    have hm : p ∈ tube g := by
      change p.val.2 ∈ g.nbhd
      rw [hp]
      exact g.mem
    exact ⟨_, ho.mem_nhds hm, (tubeEquiv g).contractibleSpace⟩
  obtain ⟨n, hn⟩ := p.property.resolve_left hp
  obtain ⟨U, hU, ho, hs, hc⟩ := h _ {b}ᶜ (isOpen_compl_singleton.mem_nhds hp)
  have ht : IsEmbedding (tooth b n) :=
    IsEmbedding.of_comp (continuous_tooth b n) (continuous_snd.comp continuous_subtypeVal)
      IsEmbedding.id
  have hb : b ∉ U := fun hu ↦ hs hu rfl
  exact ⟨tooth b n '' U,
    (open_tooth b n ho hb).mem_nhds ⟨_, mem_of_mem_nhds hU, Subtype.ext (Prod.ext hn rfl)⟩,
    (ht.homeomorphImage U).symm.contractibleSpace⟩

end TopologyByExample.IndependentProjection.LineWedge
