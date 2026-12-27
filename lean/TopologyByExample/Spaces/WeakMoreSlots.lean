/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakProductLines

/-!
# Finite changes of activity in a mixed weak power

The activity at any single position is a clopen test. Finite sets of
positions admit tuples reversing precisely these tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

variable {I G : Type} [One G] {L : Set I}

variable (G L) in
/-- The tuples with different activity from the centre at `i`. -/
def moved (i : I) : Set (Mixed G L) :=
  {x | active (x.val i) ≠ baseBit L i}

variable (G L) in
/-- Reverse the activity on the given set of coordinates, retaining
the identity value in any newly active coordinate. -/
def flipped {S : Set I} (hf : S.Finite) : Mixed G L :=
  fill (base G L) hf fun i ↦ slot (!(baseBit L i.val)) 1

variable {S : Set I} {i : I}

theorem flipped_in (hf : S.Finite) (hi : i ∈ S) :
    (flipped G L hf).val i = slot (!(baseBit L i)) 1 :=
  fill_in hf _ hi

theorem flipped_out (hf : S.Finite) (hi : i ∉ S) :
    (flipped G L hf).val i = base G L i :=
  fill_out hf _ hi

theorem flipped_moved (hf : S.Finite) :
    flipped G L hf ∈ moved G L i ↔ i ∈ S := by
  change active _ ≠ _ ↔ _
  by_cases h : i ∈ S
  · rw [flipped_in hf h, active_slot]
    exact iff_of_true (fun he ↦ (Bool.not_eq_self _).mp he) h
  rw [flipped_out hf h, active_base]
  exact iff_of_false (fun hn ↦ hn rfl) h

theorem centre_not_moved : centre G L ∉ moved G L i :=
  fun h ↦ h (active_base _ _)

variable [TopologicalSpace G]

theorem moved_clopen (i : I) : IsClopen (moved G L i) :=
  (isClopen_discrete ({baseBit L i} : Set Bool)ᶜ).preimage
    (active_continuous.comp (continuous_coord (b := base G L) i))

theorem tendsto_of_eventually_equal {D : Type} {l : Filter D} {u : D → Mixed G L}
    {x : Mixed G L} (h : ∀ i, ∀ᶠ d in l, (u d).val i = x.val i) : Tendsto u l (𝓝 x) := by
  rw [nhds_subtype_eq_comap, tendsto_comap_iff]
  exact tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ((h i).mono fun _ he ↦ he.symm)

end TopologyByExample.WeakProduct.Switch
