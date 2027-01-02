/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlap.Split
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# The first failing incidence rank

At the first infinite rank the test is arbitrary row bounds. At the
first uncountable rank the test is compact incidence. Between these
two, ordinal addition implies that only powers of ω can be new tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter
open scoped Ordinal

namespace TopologyByExample.Alpha.Overlap

variable {X : Type*} [TopologicalSpace X] {x : X} {κ α β : Ordinal.{0}}

/-- No array of nonempty rows can have rank zero. -/
theorem halfFor_zero : HalfFor x (Ranked 0) := by
  rintro s hs ⟨r, -, hr, -⟩
  obtain ⟨z, hz⟩ := (hs 0).2.1.nonempty
  exact ((hr 0 z hz).not_ge zero_le).elim

/-- Rank one recovers exactly the disjoint version of α₁.₅. -/
theorem halfFor_one : HalfFor x (Ranked 1) ↔ Selects .half x := by
  refine ⟨fun h ↦ ?_, fun h ↦ finite_success h Ordinal.one_lt_omega0⟩
  have hh : HalfFor x (RowBound (fun _ ↦ 1)) := h.mono fun _ hs ↦ by
    simpa using (ranked_nat_iff 1).mpr hs
  exact hh.half (fun _ ↦ Nat.one_pos)

/-- At ω one recovers selection under all row bounds. -/
theorem halfFor_omega :
    HalfFor x (Ranked ω) ↔ ∀ g : ℕ → ℕ, HalfFor x (RowBound g) := by
  refine ⟨fun h g ↦ h.mono fun _ hs ↦ ranked_omega_iff.mpr ⟨g, hs⟩, ?_⟩
  intro h s hs hr
  obtain ⟨g, hg⟩ := ranked_omega_iff.mp hr
  exact h g s hs hg

/-- Allow the row bounds to depend on the entire array. -/
theorem halfFor_rowBounded : HalfFor x (Ranked ω) ↔ HalfFor x RowBounded :=
  ⟨fun h ↦ h.mono fun _ hs ↦ ranked_omega_iff.mpr hs,
    fun h ↦ h.mono fun _ hs ↦ ranked_omega_iff.mp hs⟩

/-- At ω₁ one recovers compact incidence. -/
theorem halfFor_omega_one :
    HalfFor x (Ranked ω₁) ↔ HalfFor x CompactIncidence := by
  refine ⟨fun h ↦ h.mono ?_, fun h ↦ h.mono fun _ hs ↦ hs.compactIncidence⟩
  intro s hs
  obtain ⟨α, ha, hr⟩ := compact_iff_ranked.mp hs
  exact hr.mono ha.le

/-- Selection on all compact incidences is the conjunction of
selection at each countable rank. -/
theorem halfFor_compact_iff :
    HalfFor x CompactIncidence ↔ ∀ α < ω₁, HalfFor x (Ranked α) := by
  refine ⟨fun h _ _ ↦ h.mono fun _ hs ↦ hs.compactIncidence, ?_⟩
  intro h s hs hc
  obtain ⟨α, ha, hr⟩ := compact_iff_ranked.mp hc
  exact h α ha s hs hr

/-- Every positive rank gives precisely the selection condition
at the largest power of ω below or equal to it. -/
theorem halfFor_log (hα : α ≠ 0) :
    HalfFor x (Ranked α) ↔ HalfFor x (Ranked (ω ^ Ordinal.log ω α)) := by
  refine ⟨fun h ↦ h.mono fun _ hs ↦ hs.mono (Ordinal.opow_log_le_self _ hα), ?_⟩
  intro h
  have hm (n : ℕ) : HalfFor x (Ranked (ω ^ Ordinal.log ω α * n)) := by
    induction n with
    | zero => simpa using (halfFor_zero (x := x))
    | succ n ih =>
      rw [Nat.cast_succ, mul_add_one]
      exact halfFor_add ih h
  obtain ⟨n, hn⟩ := Ordinal.lt_omega0_opow_succ.mp
    (Ordinal.lt_opow_succ_log_self Ordinal.one_lt_omega0 α)
  exact (hm n).mono fun _ hs ↦ hs.mono hn.le

/-- A first failure determines all successes and failures. -/
theorem FirstFailure.profile (h : FirstFailure κ x) :
    HalfFor x (Ranked α) ↔ α < κ :=
  ⟨fun hs ↦ lt_of_not_ge fun he ↦ h.2 (hs.mono fun _ hr ↦ hr.mono he), h.1 α⟩

/-- A first failure, if it exists, is unique. -/
theorem FirstFailure.unique (h : FirstFailure α x) (h' : FirstFailure β x) : α = β :=
  le_antisymm (le_of_not_gt fun hl ↦ h'.2 (h.1 _ hl)) (le_of_not_gt fun hl ↦ h.2 (h'.1 _ hl))

/-- There is a first failing rank exactly when the compact-incidence
selection condition fails. -/
theorem exists_firstFailure :
    (∃ κ, FirstFailure κ x) ↔ ¬ HalfFor x CompactIncidence := by
  constructor
  · rintro ⟨κ, h⟩ hc
    exact h.2 (hc.mono fun _ hs ↦ hs.compactIncidence)
  rw [halfFor_compact_iff]
  push Not
  rintro ⟨α, -, hn⟩
  let B := {β : Ordinal.{0} | ¬ HalfFor x (Ranked β)}
  have he : sInf B ∈ B := csInf_mem ⟨α, hn⟩
  exact ⟨sInf B, fun β h ↦ by_contra fun hn ↦ h.not_ge
    (csInf_le (OrderBot.bddBelow B) (show β ∈ B from hn)), he⟩

/-- Every first failure occurs strictly below ω₁. -/
theorem FirstFailure.countable (h : FirstFailure κ x) : κ < ω₁ :=
  lt_of_not_ge fun he ↦ exists_firstFailure.mp ⟨κ, h⟩
    (halfFor_compact_iff.mpr fun α ha ↦ h.1 α (ha.trans_le he))

/-- Every first failure is a power of ω. -/
theorem FirstFailure.power (h : FirstFailure κ x) : ∃ ξ : Ordinal.{0}, ω ^ ξ = κ := by
  rcases Ordinal.isPrincipal_add_iff_zero_or_omega0_opow.mp h.principal with rfl | hx
  · exact (h.2 halfFor_zero).elim
  exact hx

end TopologyByExample.Alpha.Overlap
