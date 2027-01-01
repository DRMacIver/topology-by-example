/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaLabels.Sequence
public import TopologyByExample.Theorems.AlphaLabels.Upper
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Three independent parts of one assignment of compact labels

One column concentrates on infinity, one runs along the first
sequence, and all others run along the entire remaining array.
Their ideals test the ordinary, moving and proper image profiles.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function OnePoint

namespace TopologyByExample.Alpha.Labels.Base

open RowSpectrum Triple Timing

/-- The three parts of the assignment. -/
def assign (n : ℕ) : Base :=
  match n.unpair with
  | (0, _) => ∞
  | (1, j) => entry 0 j
  | (_ + 2, j) => remaining j

theorem covers (a : Base) (ha : IsOpen ({a} : Set Base)) : a ∈ range assign := by
  cases a using OnePoint.rec with
  | infty => exact ⟨Nat.pair 0 0, by rw [assign, Nat.unpair_pair]⟩
  | coe b =>
    obtain ⟨i, t⟩ := b
    cases t using OnePoint.rec with
    | infty =>
      obtain ⟨j, hj⟩ := ((tends i).eventually (ha.mem_nhds (mem_singleton _))).exists
      exact (coe_ne_infty j ((embeds i).injective hj)).elim
    | coe j =>
      cases i with
      | zero => exact ⟨Nat.pair 1 j, by rw [assign, Nat.unpair_pair]; rfl⟩
      | succ i =>
        refine ⟨Nat.pair 2 (Nat.pair i j), ?_⟩
        simp only [assign, Nat.unpair_pair, remaining]
        rfl

/-- Place a system of ideals on each part of the assignment. -/
def parts (Q M P : Kind → Set (Set ℕ)) : ℕ → Kind → Set (Set ℕ)
  | 0 => Q
  | 1 => M
  | _ + 2 => P

variable {Q M P : Kind → Set (Set ℕ)}

theorem part_laws (hq : Laws Q) (hm : Laws M) (hp : Laws P) :
    Laws (product (parts Q M P)) := by
  apply Laws.product
  rintro (_ | _ | i)
  · exact hq
  · exact hm
  exact hp

/-- The exact three conditions checked on any subset of labels. -/
theorem parts_iff (hq : Laws Q) (F : Set Base) (k : Kind) :
    assign ⁻¹' F ∈ product (parts Q M P) k ↔
      (∞ ∈ F → univ ∈ Q k) ∧ entry 0 ⁻¹' F ∈ M k ∧ remaining ⁻¹' F ∈ P k := by
  have h₀ : Nat.pair 0 ⁻¹' (assign ⁻¹' F) = {j : ℕ | ∞ ∈ F} :=
    Set.ext fun j ↦ by simp only [mem_ofPred_eq, mem_preimage, assign, Nat.unpair_pair]
  have h₁ : Nat.pair 1 ⁻¹' (assign ⁻¹' F) = entry 0 ⁻¹' F :=
    Set.ext fun j ↦ by simp only [mem_preimage, assign, Nat.unpair_pair]
  have h₂ (i : ℕ) : Nat.pair (i + 2) ⁻¹' (assign ⁻¹' F) = remaining ⁻¹' F :=
    Set.ext fun j ↦ by simp only [mem_preimage, assign, Nat.unpair_pair]
  constructor
  · intro h
    refine ⟨fun hi ↦ (hq.ideal k).lower ?_ (h 0), ?_, ?_⟩
    · rw [h₀]
      exact fun _ _ ↦ hi
    · rw [← h₁]
      exact h 1
    rw [← h₂ 0]
    exact h 2
  rintro ⟨ha, hb, hc⟩ (_ | _ | i)
  · rw [h₀]
    by_cases he : ∞ ∈ F
    · exact (hq.ideal k).lower (subset_univ _) (ha he)
    exact (hq.ideal k).finite (finite_empty.subset fun _ hh ↦ (he hh).elim)
  · rwa [h₁]
  rwa [h₂]

end TopologyByExample.Alpha.Labels.Base
