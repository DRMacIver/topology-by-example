/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.RigidPseudoArcTree.Stages

/-!
# Singleton fibres of stable truncations

An extra active coordinate in a truncation fibre produces a later attachment
at the point defining that fibre. Once all attachments at a retained point have
appeared, its fibre is a singleton.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open Set

namespace TopologyByExample.RigidPseudoArcTree

variable {P : Type*} {o : P} {parent : ℕ → ℕ} {attachment : ℕ → P}

/-- The fibre over a retained point is a singleton if there are no later attachments at it. -/
theorem fibre_of_no_late_attachment (hp : ∀ n ≠ 0, parent n < n)
    (ha : ∀ n ≠ 0, attachment n ≠ o) {N : ℕ} {c : Attached o parent attachment}
    (hLate : ∀ i, N ≤ i → stagePiece hp o attachment i o ≠ c)
    (x : Attached o parent attachment) (hx : trunc hp N x = c) : x = c := by
  classical
  by_contra hne
  have hex : ∃ i, N ≤ i ∧ x.val i ≠ o := by
    by_contra! hall
    exact hne ((trunc_eq_self hp (show x ∈ finiteStage N from hall)).symm.trans hx)
  let i := Nat.find hex
  have hi : N ≤ i := (Nat.find_spec hex).1
  have hActive : x.val i ≠ o := (Nat.find_spec hex).2
  have hy : trunc hp i x ∈ finiteStage N := by
    intro j hj
    by_cases hji : j < i
    · have hjo : x.val j = o := by
        by_contra hn
        exact Nat.find_min hex (show j < Nat.find hex from hji) ⟨hj, hn⟩
      simp [trunc, hji, hjo]
    · simp [trunc, hji]
  have he : trunc hp i x = c := by
    calc
      trunc hp i x = trunc hp N (trunc hp i x) := (trunc_eq_self hp hy).symm
      _ = trunc hp N x := trunc_trunc hp hi x
      _ = c := hx
  let y := trunc hp (i + 1) x
  have hyi : y.val i ≠ o := by simpa [y, trunc] using hActive
  have hPiece := eq_stagePiece_of_active hp ha
    (trunc_mem_finiteStage hp (i + 1) x) hyi
  apply hLate i hi
  calc
    stagePiece hp o attachment i o = trunc hp i (stagePiece hp o attachment i (y.val i)) :=
      (trunc_stagePiece hp i _).symm
    _ = trunc hp i y := congrArg (trunc hp i) hPiece.symm
    _ = trunc hp i x := trunc_trunc hp (Nat.le_succ i) x
    _ = c := he

/-- Membership of a stage persists when its cutoff increases. -/
theorem mem_later_stage {N M : ℕ} (h : N ≤ M) {x : Attached o parent attachment}
    (hx : x ∈ finiteStage N) : x ∈ finiteStage M :=
  finiteStage_mono h hx

end TopologyByExample.RigidPseudoArcTree
