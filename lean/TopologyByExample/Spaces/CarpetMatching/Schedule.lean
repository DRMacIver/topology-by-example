/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetMatching.Placement

/-!
# Alternating the choice of a largest remaining hole

To guarantee exhaustion, at the designated stages choose a largest unallocated
hole on that side. Finiteness above any threshold gives a maximum and ensures
that each hole is eventually chosen.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetMatching

open Metric CarpetPlane CarpetPolygon CarpetHoles

variable {M N Z : Set P} {n : ℕ} {A : Level M n} {B : Level N n} {F G : P → P}

/-- The left side chooses at the even stages, the right side at the odd stages. -/
def due (left : Bool) (n : ℕ) : Prop := if left then n % 2 = 0 else n % 2 ≠ 0

/-- A step with the order requirement imposed when it is this side's turn. -/
def Scheduled (A : Level M n) (A' : Level M (n + 1)) (left : Bool) : Prop :=
  ∃ D, A.Progress A' D ∧ (due left n → ∀ E ∈ A.todo, E.r ≤ D.r)

theorem Native.largest (L : Native M) :
    ∃ D ∈ L.todo, ∀ E ∈ L.todo, E.r ≤ D.r := by
  obtain ⟨T, ht⟩ := L.remaining
  let S := {D ∈ L.todo | 2 * T.r ≤ 2 * D.r}
  have hs : S.Finite := (finite_large (mul_pos (by norm_num) T.positive)).subset
    fun _ h ↦ ⟨h.1.1, h.2⟩
  have ht' : T ∈ hs.toFinset := hs.mem_toFinset.mpr ⟨ht, le_rfl⟩
  obtain ⟨D, hd, hm⟩ := hs.toFinset.exists_max_image Square.r ⟨T, ht'⟩
  refine ⟨D, (hs.mem_toFinset.mp hd).1, ?_⟩
  intro E he
  rcases le_total T.r E.r with h | h
  · exact hm E (hs.mem_toFinset.mpr ⟨he, by linarith⟩)
  · exact h.trans (hm T ht')

/-- Match the next pair, taking turns choosing the largest remaining native hole. -/
theorem Placement.advance (L : Placement A Z F) (R : Placement B Z G)
    (ho : IsOpen Z) {τ : ℝ} (hτ : 0 < τ) :
    ∃ (C : Square) (A' : Level M (n + 1)) (B' : Level N (n + 1)),
      C.disk ⊆ Z ∧ C.r < τ ∧ Scheduled A A' true ∧ Scheduled B B' false ∧
      A'.image = A.image \ F '' C.hole ∧ B'.image = B.image \ G '' C.hole := by
  by_cases h : n % 2 = 0
  · obtain ⟨D, hd, hm⟩ := A.largest
    obtain ⟨C, E, A', B', hc, hr, ha, hb, he, he'⟩ := L.match_left R ho hd hτ
    exact ⟨C, A', B', hc, hr, ⟨D, ha, fun _ ↦ hm⟩, ⟨E, hb, fun hn ↦ (hn h).elim⟩, he, he'⟩
  · obtain ⟨D, hd, hm⟩ := B.largest
    obtain ⟨C, E, B', A', hc, hr, hb, ha, he', he⟩ := R.match_left L ho hd hτ
    exact ⟨C, A', B', hc, hr, ⟨E, ha, fun hn ↦ (h hn).elim⟩, ⟨D, hb, fun _ ↦ hm⟩, he, he'⟩

/-- A sequence of controlled allocations on one side. -/
structure Run (M : Set P) where
  /-- Designated stages. -/
  left : Bool
  /-- The successive maps and their native records. -/
  level : ∀ n, Level M n
  step : ∀ n, Scheduled (level n) (level (n + 1)) left

namespace Run

variable (R : Run M)

/-- The square chosen in the indicated step. -/
def choice (n : ℕ) : Square := (R.step n).choose

theorem progress (n : ℕ) : (R.level n).Progress (R.level (n + 1)) (R.choice n) :=
  (R.step n).choose_spec.1

theorem monotone : Monotone fun n ↦ (R.level n).I :=
  monotone_nat_of_le_succ fun n ↦ (R.progress n).mono

theorem todo_anti {n m : ℕ} (h : n ≤ m) : (R.level m).todo ⊆ (R.level n).todo :=
  fun _ hd ↦ ⟨hd.1, fun h' ↦ hd.2 (R.monotone h h')⟩

theorem choice_injective : Injective R.choice := by
  have h {m n : ℕ} (hmn : m < n) : R.choice m ≠ R.choice n := by
    intro e
    apply (R.progress n).chosen.2
    apply R.monotone (Nat.succ_le_of_lt hmn)
    change R.choice n ∈ (R.level (m + 1)).I
    rw [(R.progress m).allocated, e]
    exact mem_insert _ _
  intro m n he
  exact le_antisymm (le_of_not_gt (fun hu ↦ h hu he.symm)) (le_of_not_gt (fun hu ↦ h hu he))

/-- Every hole is allocated at some finite stage. -/
theorem exhaustive {D : Square} (hd : D ∈ holes) : ∃ n, D ∈ (R.level n).I := by
  by_contra! hn
  let t (n : ℕ) := if R.left then 2 * n else 2 * n + 1
  have ht : Injective t := by
    intro m n h
    unfold t at h
    split at h <;> omega
  have hv (n) : due R.left (t n) := by
    unfold t due
    split <;> omega
  have hi := Set.infinite_range_of_injective (R.choice_injective.comp ht)
  apply hi
  apply (finite_large (mul_pos (by norm_num : (0 : ℝ) < 2) D.positive)).subset
  rintro _ ⟨n, rfl⟩
  have hle : D.r ≤ (R.choice (t n)).r :=
    (R.step (t n)).choose_spec.2 (hv n) D ⟨hd, hn _⟩
  exact ⟨(R.progress _).chosen.1, mul_le_mul_of_nonneg_left hle (by norm_num)⟩

end Run

end TopologyByExample.CarpetMatching
