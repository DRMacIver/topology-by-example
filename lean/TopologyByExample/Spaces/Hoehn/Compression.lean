/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Hoehn.Traversal

/-!
# Deleting unused positions on a line

Keep the ranks occupied by the old vertices. A walk with distinct occupied
ends and no occupied intermediate position becomes a single step. Its direction
is determined by the first step of the original walk.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Hoehn

open Classical in
/-- Number of occupied ranks strictly below a given position. -/
def compress (S : ℕ → Prop) : ℕ → ℕ
  | 0 => 0
  | k + 1 => if S k then compress S k + 1 else compress S k

variable {S : ℕ → Prop} {q : ℕ → ℕ} {N a b : ℕ}

theorem compress_mono (S : ℕ → Prop) : Monotone (compress S) := by
  apply monotone_nat_of_le_succ
  intro k
  rw [compress]
  split <;> omega

theorem compress_strict (ha : S a) (h : a < b) : compress S a < compress S b := by
  have he : compress S (a + 1) = compress S a + 1 := by rw [compress, ite_eq_left ha]
  exact Nat.succ_le_iff.mp (he.symm.le.trans (compress_mono S h))

theorem compress_inj (ha : S a) (hb : S b) (h : compress S a = compress S b) : a = b := by
  rcases lt_trichotomy a b with he | he | he
  · exact False.elim ((compress_strict ha he).ne h)
  · exact he
  · exact False.elim ((compress_strict hb he).ne h.symm)

/-- A unit-step walk through a gap between occupied positions. -/
structure Gap (S : ℕ → Prop) (q : ℕ → ℕ) (N : ℕ) : Prop where
  long : 2 < N
  start : S (q 0)
  finish : S (q N)
  ne : q 0 ≠ q N
  empty : ∀ i, 0 < i → i < N → ¬ S (q i)
  step : ∀ i < N, Neighbor (q i) (q (i + 1))

namespace Gap

private theorem options (ha : S a) (hb : ¬ S b) (h : Neighbor a b) :
    (b = a + 1 ∧ compress S b = compress S a + 1) ∨
    (b + 1 = a ∧ compress S b = compress S a) := by
  rcases h with rfl | rfl
  · exact .inl ⟨rfl, by rw [compress, ite_eq_left ha]⟩
  · exact .inr ⟨rfl, by rw [compress, ite_eq_right hb]⟩

private theorem equal (ha : ¬ S a) (hb : ¬ S b) (h : Neighbor a b) :
    compress S a = compress S b := by
  rcases h with rfl | rfl
  · rw [compress, ite_eq_right ha]
  · rw [compress, ite_eq_right hb]

variable (g : Gap S q N)

include g

private theorem inside {i : ℕ} (hi : 1 ≤ i) (h : i < N) :
    compress S (q 1) = compress S (q i) := by
  induction i, hi using Nat.le_induction with
  | base => rfl
  | succ i hi ih =>
    exact (ih (by omega)).trans
      (equal (g.empty i hi (by omega)) (g.empty (i + 1) (by omega) h) (g.step _ (by omega)))

/-- The two possible orientations of the gap. The first two steps of the walk
point in the direction of the compressed step. -/
theorem sides :
    (q 1 = q 0 + 1 ∧ q 2 = q 0 + 2 ∧ compress S (q N) = compress S (q 0) + 1) ∨
    (q 1 + 1 = q 0 ∧ q 2 + 2 = q 0 ∧ compress S (q N) + 1 = compress S (q 0)) := by
  have hN := g.long
  have hne : compress S (q 0) ≠ compress S (q N) := fun h ↦
    g.ne (compress_inj g.start g.finish h)
  have h₂ : q 2 ≠ q 0 := fun h ↦ g.empty _ (by omega) hN (h.symm ▸ g.start)
  have ha : Neighbor (q 0) (q 1) := g.step 0 (by omega)
  have hb : Neighbor (q 1) (q 2) := g.step 1 (by omega)
  have hc := g.step (N - 1) (by omega)
  rw [Nat.sub_add_cancel (by omega)] at hc
  have he := g.inside (i := N - 1) (by omega) (by omega)
  have hx := options g.start (g.empty 1 (by omega) (by omega)) ha
  have hy := options g.finish (g.empty (N - 1) (by omega) (by omega)) hc.symm
  unfold Neighbor at hb
  omega

theorem adjacent : Neighbor (compress S (q 0)) (compress S (q N)) := by
  rcases g.sides with h | h
  · exact .inl h.2.2.symm
  · exact .inr h.2.2

end Gap

end TopologyByExample.Hoehn
