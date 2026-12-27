/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DowkerBounded.Collision
public import TopologyByExample.Theorems.DowkerBounded.Late

/-!
# The collision obstruction for a regressive choice of tails

An unbounded set of later ordinals carrying one fixed system already supplies all the
deleting traces needed for a collision. A regressive choice is constant on such a set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.DowkerBounded

open OpenProblems.Solutions.MooreLSpace

variable {e : Ω → Ω → ℕ} {L : Ω → Ω → Finset Ω} {I : Ω → Set UnitAddCircle}
    {z : Ω → UnitAddCircle} {U B S : Set Ω} {r : Ω}

/-- A common tail rule on an unbounded upper family suffices to obstruct club hits. -/
theorem tail_collision (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    (hz : LinearIndependent ℤ z) (ho : ∀ x, IsOpen (I x)) (hn : ∀ x, (I x).Nonempty)
    (hu : ¬BddAbove U) (hb : ¬BddAbove B) (hs : IsStationary S)
    {A : Ω → Set Ω} (ha : ∀ d, A d ⊆ Iio d)
    (hB : ∀ b ∈ B, family e L z I r b ⊆ A b) :
    ∃ V ⊆ U, ¬BddAbove V ∧ ∃ T ⊆ S, IsStationary T ∧ ∀ d ∈ T, ¬Hits A d V := by
  obtain ⟨V, hv, huv, T, ht, hs', h⟩ := collision_on (restrict_coherent he r) hL hz ho hn
    (unbounded_preimage hu r) (unbounded_preimage hb r) (stationary_inter hs (up_fixed_club r))
  let A' (d : Ω) := up r ⁻¹' A (up r d)
  have hA' (d : Ω) : A' d ⊆ Iio d := fun _ hm ↦
    (up_mono r).lt_iff_lt.mp (ha _ hm)
  have hB' (b : Ω) (hb : b ∈ up r ⁻¹' B) : selected (restrict e r) L z I b ⊆ A' b := by
    intro a hm
    apply hB (up r b) hb
    rw [family, push_up]
    exact mem_image_of_mem _ hm
  refine ⟨up r '' V, image_subset_iff.mpr hv, unbounded_image huv r, T, fun _ hd ↦ (ht hd).1,
    hs', fun d hd hh ↦ h A' hA' hB' d hd ?_⟩
  have hfixed : up r d = d := (ht hd).2
  exact Hits.pull (show Hits A (up r d) (up r '' V) from hfixed.symm ▸ hh)

/-- Choosing the tail separately by a regressive map cannot give a club of successes
for each unbounded test set. -/
theorem regressive_collision (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    (hz : LinearIndependent ℤ z) (ho : ∀ x, IsOpen (I x)) (hn : ∀ x, (I x).Nonempty)
    (hu : ¬BddAbove U) (hs : IsStationary S)
    (f : Ω → Ω) (hf : ∀ b ∈ S, f b < b) :
    ∃ V ⊆ U, ¬BddAbove V ∧ ∃ T ⊆ S, IsStationary T ∧
      ∀ d ∈ T, ¬Hits (fun b ↦ family e L z I (f b) b) d V := by
  obtain ⟨r, hr⟩ := press hs (P := fun b r ↦ f b = r) fun b hb ↦ ⟨_, hf b hb, rfl⟩
  refine tail_collision (r := r) he hL hz ho hn hu (unbounded hr) hs
    (fun b ↦ family_below e L z I (f b) b) ?_
  intro b hb
  exact (hb.2.2 ▸ Subset.rfl : family e L z I r b ⊆ family e L z I (f b) b)

end TopologyByExample.DowkerBounded
