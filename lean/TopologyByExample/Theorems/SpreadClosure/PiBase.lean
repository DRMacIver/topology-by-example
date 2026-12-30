/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TightNovak
public import TopologyByExample.Theorems.PiBases

/-!
# Local π-bases after countable modification

A countable family of nonempty open sets cannot cease to be a
local π-base after countable modification. Otherwise one omitted
point from each set would contradict preservation of countable
closures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

open Sapirovskii CountableModification

variable {X : Type*} [TopologicalSpace X]

/-- The countable modification preserves every countable local π-base. -/
theorem local_piBase {x : X} {B : Set (Set X)} (h : IsLocalPiBase x B) (hc : B.Countable) :
    IsLocalPiBase (of x) ((of.symm ⁻¹' ·) '' B) := by
  refine ⟨?_,fun U hu hx ↦ ?_⟩
  · rintro _ ⟨b,hb,rfl⟩
    exact ⟨(h.1 b hb).1.preimage continuous_symm,(h.1 b hb).2.preimage of.symm.surjective⟩
  by_contra! hn
  have hbad (b : B) : ∃ y ∈ b.val, of y ∉ U := by
    obtain ⟨z,hz,hzn⟩ := not_subset.mp (hn _ (mem_image_of_mem _ b.property))
    exact ⟨of.symm z,hz,hzn⟩
  choose y hy hn using hbad
  have := hc.to_subtype
  have ha : x ∈ closure (range y) := by
    refine mem_closure_iff.mpr fun V hv hxv ↦ ?_
    obtain ⟨b,hb,hbv⟩ := h.2 V hv hxv
    exact ⟨y ⟨b,hb⟩,hbv (hy ⟨b,hb⟩),mem_range_self _⟩
  have he : range y ⊆ of ⁻¹' Uᶜ := by
    rintro _ ⟨b,rfl⟩
    exact hn b
  exact hu _ (countable_range y) he ha hx

/-- Countable π-character is preserved by countable modification. -/
theorem modified_piCharacter [h : CountablePiCharacter X] :
    CountablePiCharacter (CountableModification X) := by
  constructor
  intro x
  obtain ⟨B,hb,hc⟩ := h.out ((of (X := X)).symm x)
  exact ⟨_,local_piBase (X := X) hb hc,hc.image ((of (X := X)).symm ⁻¹' ·)⟩

/-- Countable modification preserves countable local π-bases, hence countable π-character. -/
theorem preserves_piBases :
    (∀ (x : X) (B : Set (Set X)), IsLocalPiBase x B → B.Countable →
      IsLocalPiBase (of x) ((of.symm ⁻¹' ·) '' B)) ∧
      (CountablePiCharacter X → CountablePiCharacter (CountableModification X)) :=
  ⟨fun _ _ hb hc ↦ local_piBase hb hc, fun _ ↦ modified_piCharacter⟩

end TopologyByExample.SpreadClosure
