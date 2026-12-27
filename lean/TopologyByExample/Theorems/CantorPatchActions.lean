/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorShifts
public import TopologyByExample.Theorems.CantorPatches
public import TopologyByExample.Theorems.ClopenActions

/-!
# Countable groups in stabilisers of finite sets

Any nonempty, totally disconnected open part without isolated
points in a locally compact second countable Hausdorff space
supports a faithful action of each countable group. The support
can be chosen to miss any finite set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {U : Set X}

/-- Every countable group embeds in the autohomeomorphism group
of a space with a clopen Cantor part, fixing its complement. -/
theorem exists_injective_action_of_isClopen_cantor (hu : IsClopen U)
    (he : Nonempty (U ≃ₜ (ℕ → Bool))) (G : Type*) [Group G] [Countable G] :
    ∃ F : G →* (X ≃ₜ X), Injective F ∧ ∀ g x, x ∉ U → F g x = x := by
  obtain ⟨e⟩ := he
  obtain ⟨s⟩ := nonempty_homeomorph_binaryShift_cantor G
  obtain ⟨f, hf, -, ht⟩ := exists_injective_clopen_homeomorphism_action hu (s.trans e.symm)
  exact ⟨f.comp (binaryShift G ℕ), hf.comp (injective_binaryShift G ℕ), fun _ ↦ ht _⟩

variable [LocallyCompactSpace X] [T2Space X] [SecondCountableTopology X] {S : Set X}

/-- Shrink the patch to a clopen Cantor space avoiding any given finite set. -/
theorem exists_isClopen_cantor_sdiff_finite (ho : IsOpen U) (hu : U.Nonempty)
    (ht : IsTotallyDisconnected U) (hn : ∀ y ∈ U, ¬IsOpen ({y} : Set X)) (hs : S.Finite) :
    ∃ W : Set X, IsClopen W ∧ W ⊆ U \ S ∧ Nonempty (W ≃ₜ (ℕ → Bool)) := by
  have hh : ¬U ⊆ S := by
    obtain ⟨x, hx⟩ := hu
    exact fun h ↦ hn x hx (isOpen_singleton_of_finite_mem_nhds x (ho.mem_nhds hx) (hs.subset h))
  obtain ⟨z, hz, hz'⟩ := not_subset.mp hh
  obtain ⟨W, hw, -, hw', he⟩ := exists_isClopen_cantor_of_open_totallyDisconnected
    ho ht hz (hs.isClosed.isOpen_compl.mem_nhds hz') hn
  exact ⟨W, hw, hw', he⟩

/-- The pointwise stabiliser of any finite subset contains a copy of
every countable group, acting trivially outside the open patch. -/
theorem exists_injective_action_of_open_totallyDisconnected (ho : IsOpen U) (hu : U.Nonempty)
    (ht : IsTotallyDisconnected U) (hn : ∀ y ∈ U, ¬IsOpen ({y} : Set X)) (hs : S.Finite)
    (G : Type*) [Group G] [Countable G] :
    ∃ F : G →* (X ≃ₜ X), Injective F ∧ ∀ g x, x ∈ S ∨ x ∉ U → F g x = x := by
  obtain ⟨W, hw, hw', he⟩ := exists_isClopen_cantor_sdiff_finite ho hu ht hn hs
  obtain ⟨f, hf, hh⟩ := exists_injective_action_of_isClopen_cantor hw he G
  exact ⟨f, hf, fun g x h ↦ hh g x fun hx ↦
    h.elim (hw' hx).2 (fun h' ↦ h' (hw' hx).1)⟩

end TopologyByExample
