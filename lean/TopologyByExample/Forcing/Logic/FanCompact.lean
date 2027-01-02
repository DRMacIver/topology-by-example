/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.FanTopology

/-!
# Compactness of the fan

An open set containing infinity leaves finitely many branches to
cover. The corresponding argument at each of their centres leaves
only finitely many tips. Both appeals to finiteness use internal
induction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology

namespace Fan

open scoped SetNotation

variable {M : MembershipModel.{u}}
variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]
variable {w A E D x y p q U V S T : M.Domain}

variable {C : M.Domain}

theorem branch_cover (hw : M.Naturals w) (he : E ∈ A) (hc : C ⊆ opens w A)
    (h : Covers M (carrier A) C) :
    ∃ D, FinitePart M w C D ∧ ∀ p, On E p → ∃ U ∈ D, p ∈ U := by
  obtain ⟨U, hu, hcu⟩ := h _ ((centre_on E).in_carrier he)
  obtain ⟨F, ⟨hs, hf⟩, near⟩ := (mem_opens.mp (hc _ hu)).2.2 E he hcu
  have each : ∀ x ∈ F, ∃ D, FinitePart M w C D ∧ ∃ V ∈ D, tip E x ∈ V := by
    intro x hx
    obtain ⟨V, hv, ht⟩ := h _ ((tip_on (hs _ hx)).in_carrier he)
    exact ⟨_, FinitePart.single hw hv, V, (M.mem_single _ _).mpr rfl, ht⟩
  obtain ⟨D, hd, k⟩ := hf.gather hw C (fun x D => ∃ V ∈ D, tip E x ∈ V) each (by
    rintro _ _ _ _ s ⟨V, hv, ht⟩
    exact ⟨V, s _ hv, ht⟩)
  refine ⟨_, hd.insert hw hu, ?_⟩
  rintro _ (rfl | ⟨x, hx, rfl⟩)
  · exact ⟨U, mem_insert.mpr (.inl rfl), hcu⟩
  by_cases hx' : x ∈ F
  · obtain ⟨V, hv, ht⟩ := k _ hx'
    exact ⟨V, mem_insert.mpr (.inr hv), ht⟩
  exact ⟨U, mem_insert.mpr (.inl rfl), near _ hx hx'⟩

theorem compact (hw : M.Naturals w) (A : M.Domain) :
    Compact M w (carrier A) (opens w A) := by
  intro C hc h
  obtain ⟨U, hu, ho⟩ := h _ (infinite_point A)
  obtain ⟨F, ⟨hs, hf⟩, near⟩ := (mem_opens.mp (hc _ hu)).2.1 ho
  obtain ⟨D, hd, k⟩ := hf.gather hw C (fun E D => ∀ p, On E p → ∃ V ∈ D, p ∈ V)
    (fun _ he => branch_cover hw (hs _ he) hc h) (by
      intro E _ _ _ s a p hp
      obtain ⟨V, hv, ht⟩ := a _ hp
      exact ⟨V, s _ hv, ht⟩)
  have hD := hd.insert hw hu
  refine ⟨_, hD.1, hD.2, ?_⟩
  intro p hp
  rcases mem_carrier.mp hp with rfl | hpt
  · exact ⟨U, mem_insert.mpr (.inl rfl), ho⟩
  obtain ⟨E, he, hep⟩ := mem_total.mp hpt
  by_cases he' : E ∈ F
  · obtain ⟨V, hv, ht⟩ := k _ he' _ hep
    exact ⟨V, mem_insert.mpr (.inr hv), ht⟩
  exact ⟨U, mem_insert.mpr (.inl rfl), near _ he he' _ hep⟩

end Fan

end Topology

end TopologyByExample.Forcing.MembershipModel
