/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchMatch
public import TopologyByExample.Spaces.ThinBranchCentres

/-!
# A countable subfamily covering every sum with finite recorded part

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP

variable {I : Type} [Nonempty I] {B : Set (ℕ → I)}

/-- Points supported on finitely many nodes over the given alphabet. -/
def short (B : Set (ℕ → I)) (S : Set I) :=
  {x : Space B | x.val.Finite ∧ x.val ⊆ over S}

theorem short_small {S : Set I} (h : S.Countable) : (short B S).Countable :=
  Set.MapsTo.countable_of_injOn (f := Row.val) (fun _ hx ↦ hx)
    (fun _ _ _ _ he ↦ Row.ext he) (countable_ofPred_finite_subset (over_countable h))

theorem short_closed (L : Space B → Set I) (hc : ∀ x, (L x).Countable) :
    ∃ S : Set I, S.Countable ∧ ∀ x ∈ short B S, L x ⊆ S := by
  let f (S : Set I) := ⋃ x ∈ short B S, L x
  have h (n : ℕ) : (stage f n).Countable := by
    induction n using Nat.strong_induction_on with
    | ind n ih =>
      rw [stage_eq]
      have hb : (before f n).Countable := countable_iUnion fun j : Iio n ↦ ih _ j.property
      exact hb.union ((short_small hb).biUnion fun _ _ ↦ hc _)
  refine ⟨⋃ n : ℕ, stage f n, countable_iUnion h, fun x hx ↦ ?_⟩
  have hm : Monotone (stage f : ℕ → Set I) := stage_mono
  have ho : Monotone (fun n : ℕ ↦ over (stage f n)) := fun _ _ he ↦ over_mono (hm he)
  obtain ⟨n, hn⟩ := finite_stage ho hx.1 fun _ ht ↦ mem_iUnion.mpr (over_stage hm (hx.2 ht))
  have hs : x ∈ short B (before f (n + 1)) :=
    ⟨hx.1, hn.trans (over_mono (stage_prior n.lt_succ_self))⟩
  apply Subset.trans _ (subset_iUnion (stage f) (n + 1))
  rw [stage_eq]
  exact fun _ hi ↦ Or.inr (mem_biUnion hs hi)

theorem cover_short {J : Type} (U : J → Set (Space B)) (ho : ∀ j, IsOpen (U j))
    (hc : ∀ x, ∃ j, x ∈ U j) :
    ∃ (S : Set I) (C : Set J), S.Countable ∧ C.Countable ∧
      ∀ x : Space B, (x.val ∩ over S).Finite → ∃ j ∈ C, x ∈ U j := by
  choose j hj using hc
  choose L hl hs using fun x ↦ alphabet_nhds ((ho _).mem_nhds (hj x))
  obtain ⟨S, hS, he⟩ := short_closed L hl
  refine ⟨S, j '' short B S, hS, (short_small hS).image _, fun x hx ↦ ?_⟩
  let y : Space B := ⟨x.val ∩ over S, finite_mem hx⟩
  have hy : y ∈ short B S := ⟨hx, inter_subset_right⟩
  exact ⟨_, mem_image_of_mem j hy, hs y fun _ h ↦
    ⟨fun ht ↦ ⟨ht, over_mono (he y hy) h⟩, And.left⟩⟩

end TopologyByExample.ThinBranch
