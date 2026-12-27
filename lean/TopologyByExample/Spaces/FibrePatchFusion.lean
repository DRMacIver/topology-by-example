/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchSplit

/-!
# Cantor selections in closures of code pairs

Nested compact closures give one choice per binary sequence.
The first differing bit makes both coordinate selections injective.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches

open Function Set Filter PiNat

namespace Large

/-- Follow the indicated bits through the successive splittings. -/
def chain (S : Large) (t : Code) : ℕ → Large :=
  Nat.rec S fun n E ↦ E.step (t n)

theorem first (S : Large) (t : Code) : S.chain t 0 = S := rfl

theorem next (S : Large) (t : Code) (n : ℕ) :
    S.chain t (n + 1) = (S.chain t n).step (t n) := rfl

theorem agree (S : Large) {t u : Code} {n : ℕ} (hn : n ≤ firstDiff t u) :
    S.chain t n = S.chain u n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    rw [next, next, ih (Nat.le_of_succ_le hn), apply_eq_of_lt_firstDiff hn]

theorem nested (S : Large) (t : Code) :
    (⋂ n, closure (S.chain t n).val).Nonempty :=
  IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed _
    (fun n ↦ closure_mono ((S.chain t n).step_subset _))
    (fun n ↦ by
      obtain ⟨x, hx, _⟩ := outside (S.chain t n).property.1 countable_empty
      exact ⟨x, subset_closure hx⟩) isClosed_closure.isCompact fun _ ↦ isClosed_closure

/-- Arbitrary limiting pair for a branch of the splitting. -/
def limit (S : Large) (t : Code) : Pair := (S.nested t).choose

theorem limit_mem (S : Large) (t : Code) (n : ℕ) :
    S.limit t ∈ closure (S.chain t n).val :=
  mem_iInter.mp (S.nested t).choose_spec n

theorem injective (S : Large) (b : Bool) : Injective (fun t ↦ S.limit t b) := by
  intro t u he
  by_contra h
  let n := firstDiff t u
  have ht := S.limit_mem t (n + 1)
  have hu := S.limit_mem u (n + 1)
  rw [next, S.agree (t := t) (u := u) (n := n) le_rfl] at ht
  rw [next] at hu
  exact (S.chain u n).step_separated (apply_firstDiff_ne h) ht hu b he

end Large

/-- A simultaneous injection into the two projections whose paired
values always belong to the given closure. -/
theorem fusion {S : Set Pair} (hu : ¬S.Countable) (hl : Light S) :
    ∃ g : Code → Pair, (∀ b, Injective fun t ↦ g t b) ∧ ∀ t, g t ∈ closure S :=
  let E : Large := ⟨S, hu, hl⟩
  ⟨E.limit, E.injective, fun t ↦ E.limit_mem t 0⟩

end TopologyByExample.FibrePatches
