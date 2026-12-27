/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPatchRows
public import Mathlib.Topology.Sequences

/-!
# Choosing ladder stages

At an eligible stage infinitely many entries fix the ladder points
eventually. These entries leave room to complete the next row.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OrdinalPatches.Construction

open Set Filter Topology

/-- A strictly increasing sequence tending to its stage from below. -/
structure Ladder (a : OmegaOne) where
  /-- Ladder points. -/
  seq : ℕ → OmegaOne
  below : ∀ n, seq n < a
  inc : StrictMono seq
  tends : Tendsto seq atTop (𝓝 a)

variable {a : OmegaOne}

/-- Thin out a ladder without changing its endpoint. -/
def Ladder.thin (L : Ladder a) (k : ℕ → ℕ) (hk : StrictMono k) : Ladder a :=
  ⟨L.seq ∘ k, fun n ↦ L.below (k n), L.inc.comp hk, L.tends.comp hk.tendsto_atTop⟩

/-- At an eligible stage some ladder in the guessed set has infinitely many
coordinates each of which eventually fixes its ladder points. -/
def Possible (F : Rows) (a : OmegaOne) (S : Set OmegaOne) : Prop :=
  ∃ L : Ladder a, range L.seq ⊆ S ∧ ∃ I : Set ℕ, I.Infinite ∧
    ∀ i ∈ I, ∀ᶠ n in atTop, (F (L.seq n)).val i = L.seq n

/-- A ladder whose row entries converge, with limits below the apex
retained at the apex, and fast convergence in the remaining coordinates. -/
structure Match (F : Rows) (a : OmegaOne) (r : Row a) where
  /-- The chosen ladder. -/
  ladder : Ladder a
  /-- The limiting entries along the ladder. -/
  limit : ℕ → OmegaOne
  le : ∀ i, limit i ≤ a
  retains : ∀ i, limit i ≠ a → r.val i = limit i
  conv : ∀ i, Tendsto (fun n ↦ (F (ladder.seq n)).val i) atTop (𝓝 (limit i))
  jump : ∀ n, ∀ i ≤ n + 1, limit i = a → ladder.seq n < (F (ladder.seq (n + 1))).val i

/-- A suitable row allows matching the guess whenever the stage is eligible. -/
def Compatible (F : Rows) (a : OmegaOne) (S : Set OmegaOne) (r : Row a) : Prop :=
  Possible F a S → ∃ M : Match F a r, range M.ladder.seq ⊆ S

theorem subsequence (F : Rows) (L : Ladder a) :
    ∃ t : ℕ → OmegaOne, (∀ i, t i ≤ a) ∧ ∃ k : ℕ → ℕ, StrictMono k ∧
      ∀ i, Tendsto (fun n ↦ (F (L.seq (k n))).val i) atTop (𝓝 (t i)) := by
  have : CompactSpace (Iic a) := isCompact_iff_compactSpace.mp (OmegaOne.isCompact_Iic a)
  let u : ℕ → ℕ → Iic a := fun n i ↦
    ⟨(F (L.seq n)).val i, ((F _).le i).trans (L.below n).le⟩
  obtain ⟨v, k, hk, hv⟩ := CompactSpace.tendsto_subseq u
  refine ⟨fun i ↦ (v i).val, fun i ↦ (v i).property, k, hk, fun i ↦ ?_⟩
  exact (continuous_subtypeVal.tendsto _).comp (tendsto_pi_nhds.mp hv i)

theorem rapid (F : Rows) (L : Ladder a) (t : ℕ → OmegaOne)
    (ht : ∀ i, Tendsto (fun n ↦ (F (L.seq n)).val i) atTop (𝓝 (t i))) :
    ∃ k : ℕ → ℕ, StrictMono k ∧
      ∀ n, ∀ i ≤ n + 1, t i = a → L.seq (k n) < (F (L.seq (k (n + 1)))).val i := by
  have hex (n m : ℕ) : ∃ p > m, ∀ i ≤ n + 1, t i = a →
      L.seq m < (F (L.seq p)).val i := by
    apply Eventually.exists (f := (atTop : Filter ℕ))
    refine (eventually_gt_atTop m).and ((eventually_all_finite (finite_Iic (n + 1))).mpr ?_)
    intro i _
    by_cases hi : t i = a
    · have h : L.seq m < t i := hi.symm ▸ L.below m
      exact ((ht i).eventually (Ioi_mem_nhds h)).mono fun _ h _ ↦ h
    exact Eventually.of_forall fun _ h ↦ (hi h).elim
  choose f hf using hex
  let k : ℕ → ℕ := Nat.rec 0 f
  exact ⟨k, strictMono_nat_of_lt_succ fun n ↦ (hf n (k n)).1, fun n ↦ (hf n (k n)).2⟩

end TopologyByExample.OrdinalPatches.Construction
