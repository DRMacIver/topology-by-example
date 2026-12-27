/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic

/-!
# Cellularity under continuous maps with dense range

Pull back a pairwise disjoint family of open sets. Density of the range
keeps each member nonempty. The domain and target may belong to different
universes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal Topology TopologicalSpace Filter

namespace TopologyByExample.Cardinals

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

theorem lift_cellularity_le_of_denseRange {f : X → Y} (hf : Continuous f)
    (hd : DenseRange f) : lift.{u} (cellularity Y) ≤ lift.{v} (cellularity X) := by
  let C := {κ : Cardinal.{v} | ∃ U : Set (Set Y),
    (∀ u ∈ U, IsOpen u ∧ u.Nonempty) ∧ U.PairwiseDisjoint id ∧ #U = κ}
  have hb : BddAbove C := by
    refine ⟨#(Set Y), ?_⟩
    rintro _ ⟨U, -, -, rfl⟩
    exact mk_set_le U
  have hn : C.Nonempty := ⟨0, ∅, by simp, by simp, by simp⟩
  change lift.{u} (max ℵ₀ (sSup C)) ≤ _
  rw [lift_max, lift_aleph0, lift_sSup hb]
  refine max_le (aleph0_le_lift.mpr (aleph0_le_cellularity _))
    (csSup_le (hn.image _) ?_)
  rintro _ ⟨_, ⟨U, ho, hdisj, rfl⟩, rfl⟩
  let V (a : U) := f ⁻¹' a.val
  have hv (a : U) : (V a).Nonempty :=
    hd.exists_mem_open (ho _ a.property).1 (ho _ a.property).2
  have hs (a b : U) (hne : a ≠ b) : Disjoint (V a) (V b) :=
    (hdisj a.property b.property (fun e ↦ hne (Subtype.ext e))).preimage f
  have hi : Function.Injective V := by
    intro a b e
    obtain ⟨x, hx⟩ := hv a
    by_contra he
    exact disjoint_left.mp (hs a b he) hx (e ▸ hx)
  rw [← mk_range_eq_of_injective hi]
  apply lift_le.mpr
  apply mk_le_cellularity
  · rintro _ ⟨a, rfl⟩
    exact ⟨(ho _ a.property).1.preimage hf, hv a⟩
  rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ h
  exact hs a b (fun e ↦ h (congrArg V e))

theorem lift_cellularity_homeomorph (e : X ≃ₜ Y) :
    lift.{v} (cellularity X) = lift.{u} (cellularity Y) :=
  le_antisymm (lift_cellularity_le_of_denseRange e.symm.continuous e.symm.surjective.denseRange)
    (lift_cellularity_le_of_denseRange e.continuous e.surjective.denseRange)

end TopologyByExample.Cardinals
