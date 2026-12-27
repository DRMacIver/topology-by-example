/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubeTies

/-!
# Defeating any given number of point probes

Use a separate row for each point supplied by the probes. Each point
violates one requirement on its own row. The conjunction therefore
vanishes on every probe, while its extension takes a large value at the
specified argument. Even when the ambient cube has many more coordinates,
only countably many need to be prescribed.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Function

namespace TopologyByExample.OpenProblems.Resolved.Cube

/-- The input function whose extension we compare with those of the predicates. -/
@[expose] public def blank (κ : Type) : CpSpace (Face κ) :=
  ⟨fun _ ↦ 0, continuous_const⟩

variable {n : ℕ} {κ : Type} {T : Ext κ}

private theorem blank_small (H : Pattern (Slots n) Rows T)
    (z : κ → unitInterval) (hz : ∀ i ∈ H.W, i ∉ range H.s → z i = 0)
    (j : ℕ) (hj : ∀ i : ℕ, z (H.s (toLex (i, j))) = 1 ∧ z (H.s (toLex (i, j + 1))) = 1) :
    |(T.e (blank κ)).val z| < 1 / 8 := by
  let u := pair (n := n) (fun _ ↦ j) (fun _ ↦ j + 1)
  have hu : StrictMono u := pair_mono (fun _ ↦ Nat.lt_succ_self _)
  have h := H.close u hu (fun _ ↦ false) (corner ∘ (fun _ ↦ true)) z hz (by
    rintro ⟨i, b⟩
    cases b
    · change dist (z (H.s (toLex (i.val, j)))) 1 < H.δ
      rw [(hj _).1, dist_self]
      exact H.pos
    · change dist (z (H.s (toLex (i.val, j + 1)))) 1 < H.δ
      rw [(hj _).2, dist_self]
      exact H.pos)
  rw [H.corner_value] at h
  simpa [test, blank] using h

private theorem large_test (H : Pattern (Slots n) Rows T)
    (z : κ → unitInterval) (hz : ∀ i ∈ H.W, i ∉ range H.s → z i = 0)
    (x : Fin n → Face κ) (k : Fin n → ℕ) (c : Fin n → Option Bool)
    (t : Fin n → unitInterval) (ht : ∀ i b, c i = some b → t i = corner b)
    (he : ∀ i, ¬ holds (c i) (bit (x i) (H.s (toLex (i.val, k i))))
      (bit (x i) (H.s (toLex (i.val, k i + 1)))))
    (h₁ : ∀ i, dist (z (H.s (toLex (i.val, k i)))) (t i) < H.δ)
    (h₂ : ∀ i, dist (z (H.s (toLex (i.val, k i + 1)))) (t i) < H.δ) :
    ∃ f : CpSpace (Face κ), (∀ i, f.val (x i) = 0) ∧ |(T.e f).val z - 1| < 1 / 2 := by
  let a := pair k (fun i ↦ k i + 1)
  have ha : StrictMono a := pair_mono (fun _ ↦ Nat.lt_succ_self _)
  refine ⟨test (H.s ∘ a) (check true c), ?_, ?_⟩
  · intro i
    have h : ¬ check true c (bit (x i) ∘ (H.s ∘ a)) = true :=
      fun h ↦ he i ((check_iff _ _ _).mp h i (.inl rfl))
    exact ite_eq_right h
  · have h := H.close a ha (check true c) (fun j ↦ t (ofLex j).1) z hz (by
      rintro ⟨i, b⟩
      cases b
      · exact h₁ i
      · exact h₂ i)
    have h' := H.ties c t ht
    rw [abs_lt] at h h' ⊢
    constructor <;> linarith

/-- A block of this size defeats n probes simultaneously. Values off the
countable set W can be assigned arbitrarily. -/
public theorem grid (n : ℕ) :
    ∃ K : Type, ∀ {κ : Type} (p : K ↪ κ) (T : Ext κ),
      ∃ (W : Set κ) (y : κ → unitInterval), W.Countable ∧
        (∀ i, i ∉ range p → y i = 0) ∧
        ∀ z : κ → unitInterval, EqOn z y W →
          |(T.e (blank κ)).val z| < 1 / 8 ∧
          ∀ x : Fin n → Face κ, ∃ f : CpSpace (Face κ),
            (∀ i, f.val (x i) = 0) ∧ |(T.e f).val z - 1| < 1 / 2 := by
  classical
  let a₀ := pair (n := n) (fun _ ↦ 0) (fun _ ↦ 1)
  obtain ⟨K, hK⟩ := find_pattern (Slots n) Rows a₀ (pair_mono (fun _ ↦ zero_lt_one))
  refine ⟨K, ?_⟩
  intro κ p T
  obtain ⟨H, hH⟩ := hK p T
  obtain ⟨q, j, hj, hj', hq⟩ := row H.δ H.pos
  let y := paint H.s (fun i ↦ q (ofLex i).2)
  refine ⟨H.W, y, H.small, fun _ h ↦ paint_zero _ (fun hi ↦ h (hH hi)), ?_⟩
  intro z he
  have hz (i : κ) (hi : i ∈ H.W) (hr : i ∉ range H.s) : z i = 0 :=
    (he hi).trans (paint_zero _ hr)
  have hz' (i l : ℕ) : z (H.s (toLex (i, l))) = q l :=
    (he (H.covers ⟨_, rfl⟩)).trans (paint_apply H.inj (fun i ↦ q (ofLex i).2) (toLex (i, l)))
  refine ⟨blank_small H z hz j (fun i ↦ ⟨(hz' i _).trans hj, (hz' i _).trans hj'⟩), ?_⟩
  intro x
  choose k c t hn ht ha hb using fun i ↦ hq (fun l ↦ bit (x i) (H.s (toLex (i.val, l))))
  apply large_test H z hz x k c t ht hn
  · intro i
    rw [hz']
    exact ha i
  · intro i
    rw [hz']
    exact hb i

end TopologyByExample.OpenProblems.Resolved.Cube
