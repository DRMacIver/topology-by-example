/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IsolatedTwinRecolour

/-!
# Two subspaces for each chosen part of the reserve

Restriction before assembly makes the subspace open. Restriction
after assembly leaves the original selection principle intact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IsolatedTwins

open Set TwinPatches

variable {A : Set Code} (ha : A ⊆ range reserve)

/-- Deletion after the original assembly. -/
def after (ha : A ⊆ range reserve) : Data where
  system := scheduled.system
  extra := A
  free a h b := by
    obtain ⟨d, rfl⟩ := ha h
    exact scheduled.singleton (assign_reserve d)

/-- Change the children before assembling the patches, then restrict. -/
def before (ha : A ⊆ range reserve) : Data where
  system := (restricted A).system
  extra := A
  free a h b := by
    obtain ⟨d, rfl⟩ := ha h
    exact (restricted A).singleton (restricted_free _ d)

theorem after_selective : (after ha).Selective :=
  (after ha).selective (original_selection _)

theorem before_preserves : Preserves (restricted A) (before ha).region := by
  intro a q hq
  refine ⟨updated A q, ?_, fun _ h ↦ move_fixed A h⟩
  change assigned A a = _
  rw [assigned, hq]
  rfl

theorem before_selective : (before ha).Selective :=
  (before ha).selective (before_preserves ha).selects

theorem kept_patch {x y : Point} (hy : y ∈ (restricted A).patch x)
    (hx : x.2 = false ∨ x.1 ∈ A) : y.2 = false ∨ y.1 ∈ A := by
  change (restricted A).Reaches x y at hy
  induction hy with
  | refl => exact hx
  | step h _ _ _ ih =>
    obtain ⟨q, _, rfl⟩ := assigned_some A h
    exact ih (move_mem A _)

theorem before_open : IsOpen (before ha).region := by
  refine (before ha).system.open_iff.mpr fun x hx ↦ ⟨0, ?_⟩
  rintro _ ⟨⟨y, hy, rfl⟩, -⟩
  exact kept_patch (A := A) hy hx

end TopologyByExample.IsolatedTwins
