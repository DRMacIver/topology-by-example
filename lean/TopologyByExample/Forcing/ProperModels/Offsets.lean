/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperModels.LimitStages
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Reserving finitely many stages in each block of length `ω`

The stage `λ + n`, where `λ` is zero or a limit, has offset `n`. Each offset occurs cofinally
below `ω₂`. Specifying one offset at which an iteration agrees with a given iterand suffices
to use that iterand's cofinal consequences. This also works inside the schedule in which
limit stages and odd stages have already been assigned.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

variable {M : CTM.{u}} {α β : ZFSet.{u}}

/-- The stages `λ + n` for `λ` zero or a limit. -/
def offsets (M : CTM.{u}) : ℕ → ZFSet.{u}
  | 0 => ZFSet.sep (fun x ↦ ∀ y ∈ x, ∃ z ∈ x, y ∈ z) (aleph2In M.carrier)
  | n + 1 => ZFSet.sep (fun x ↦ ∃ y ∈ offsets M n, y ∈ x ∧ ∀ z ∈ x, z = y ∨ z ∈ y)
      (aleph2In M.carrier)

/-- Every schedule of this form belongs to the ground model. -/
theorem offsets_mem (M : CTM.{u}) (n : ℕ) : offsets M n ∈ M.carrier := by
  induction n with
  | zero => exact sep_mem_of_definable (by zfdef) aleph2In_mem
  | succ n ih =>
    rw [offsets]
    exact sep_mem_of_definable (by zfdef) aleph2In_mem

theorem succ_notMem_offsets_zero : insert β β ∉ offsets M 0 := by
  rw [offsets]
  intro h
  obtain ⟨z, hz, hβz⟩ := (ZFSet.mem_sep.mp h).2 β (ZFSet.mem_insert _ _)
  rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
  · exact ZFSet.mem_irrefl _ hβz
  · exact ZFSet.mem_asymm hz hβz

theorem succ_mem_offsets (h : insert β β ∈ aleph2In M.carrier) (n : ℕ) :
    insert β β ∈ offsets M (n + 1) ↔ β ∈ offsets M n := by
  rw [offsets]
  refine ZFSet.mem_sep.trans ((and_iff_right h).trans ⟨?_, fun hb ↦
    ⟨β, hb, ZFSet.mem_insert _ _, fun _ h ↦ ZFSet.mem_insert_iff.mp h⟩⟩)
  rintro ⟨x, hx, hxb, ht⟩
  rcases ZFSet.mem_insert_iff.mp hxb with rfl | hxb
  · exact hx
  · rcases ht β (ZFSet.mem_insert _ _) with h | h
    exacts [h ▸ hx, (ZFSet.mem_asymm h hxb).elim]

/-- A limit stage has precisely offset zero. -/
theorem offsets_limit (hα : α ∈ aleph2In M.carrier) (hl : IsLimitOrdinal α) :
    ∀ k, α ∈ offsets M k ↔ 0 = k := by
  rintro (_ | k)
  · rw [offsets]
    exact iff_of_true (ZFSet.mem_sep.mpr ⟨hα, fun y hy ↦
      ⟨_, hl.2.2 y hy, ZFSet.mem_insert _ _⟩⟩) rfl
  · rw [offsets]
    refine iff_of_false (fun h ↦ ?_) (Nat.zero_ne_add_one _)
    obtain ⟨y, -, hy, hm⟩ := (ZFSet.mem_sep.mp h).2
    rcases hm _ (hl.2.2 y hy) with he | he
    · exact ZFSet.mem_irrefl y (he.subset (ZFSet.mem_insert y y))
    · exact ZFSet.mem_asymm he (ZFSet.mem_insert y y)

/-- The unique offset increases by one at a successor. -/
theorem offsets_succ {n : ℕ} (h : insert α α ∈ aleph2In M.carrier)
    (ho : ∀ k, α ∈ offsets M k ↔ n = k) :
    ∀ k, insert α α ∈ offsets M k ↔ n + 1 = k := by
  rintro (_ | k)
  · exact iff_of_false succ_notMem_offsets_zero (Nat.succ_ne_zero _)
  · exact (succ_mem_offsets h k).trans ((ho k).trans Nat.succ_inj.symm)

/-- All offsets are cofinal, with the expected parity. -/
theorem exists_offset (hα : α ∈ aleph2In M.carrier) (n : ℕ) :
    ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ (∀ k, β ∈ offsets M k ↔ n = k) ∧
      (β ∈ evens (aleph2In M.carrier) ↔ n % 2 = 0) := by
  induction n with
  | zero =>
    obtain ⟨β, hβ, hαβ, hl⟩ := exists_limit_stage hα
    exact ⟨β, hβ, hαβ, offsets_limit hβ hl, iff_of_true (mem_evens_of_isLimitOrdinal hβ hl) rfl⟩
  | succ n ih =>
    obtain ⟨β, hβ, hs, ho, he⟩ := ih
    have h := isLimitOrdinal_aleph2In.2.2 β hβ
    refine ⟨_, h, fun x hx ↦ ZFSet.mem_insert_of_mem _ (hs hx), offsets_succ h ho, ?_⟩
    rw [succ_mem_evens hβ h, he]
    omega

variable {A B C D : CSIterSpec M (aleph2In M.carrier)}
  {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}

/-- Use a designated positive even offset when the limit stages and the odd stages are reserved. -/
theorem Supplies.cofinally_offset (h : Supplies D Φ) (n : ℕ) (hp : 0 < n) (he : n % 2 = 0)
    (hs : ∀ β ∈ aleph2In M.carrier, (∀ k, β ∈ offsets M k ↔ n = k) → SameStage B D β) :
    Cofinally (alternate (limitMix A B) C) Φ := by
  intro α hα
  obtain ⟨β, hβ, hαβ, ho, hbe⟩ := exists_offset hα n
  have hn : β ∉ limits (aleph2In M.carrier) := by
    intro hh
    have hl := (ZFSet.mem_sep.mp hh).2
    apply hp.ne'
    apply (ho 0).mp
    rw [offsets]
    exact ZFSet.mem_sep.mpr ⟨hβ, fun y hy ↦ ⟨_, hl.2.2 y hy, ZFSet.mem_insert _ _⟩⟩
  exact ⟨β, hβ, hαβ, fun hβ _ hK ↦ SameStage.stage
    (.trans (.mix_left _ (hbe.mpr he)) (.trans (.mix_right _ hn) (hs _ hβ ho))) h hβ hK⟩

end TopologyByExample.Forcing.ProperIteration
