/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Algebra.BigOperators.Group.List.Basic
public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic

/-!
# Cyclic words of up and down steps

We consider words in the letters `1` and `-1`. The inverse of a word is obtained by reading it
backwards and changing the signs. Let `P` be a property of words which does not change if the word
is rotated, and which holds for `V W` if and only if it holds for `V W W⁻¹ W`, where `V` is not
empty. If `P` holds for all words without the letter `-1`, it holds for all words whose sum is at
least two. For the proof a shortest block of equal letters is cancelled with parts of the two
neighbouring blocks. This leads to a word with two blocks, and the length of its second block can
be increased step by step.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open List

namespace TopologyByExample.OpenProblems.Resolved.CyclicWords

/-- The inverse word. -/
@[expose] public noncomputable def inv (w : List ℝ) : List ℝ := (w.map fun x ↦ -x).reverse

/-- A block of letters `1`. -/
@[expose] public noncomputable def up (n : ℕ) : List ℝ := replicate n 1

/-- A block of letters `-1`. -/
@[expose] public noncomputable def down (n : ℕ) : List ℝ := replicate n (-1)

/-- The word given by the lengths of its blocks. -/
@[expose] public noncomputable def blocks (l : List (ℕ × ℕ)) : List ℝ :=
  l.flatMap fun p ↦ up p.1 ++ down p.2

theorem inv_append (v w : List ℝ) : inv (v ++ w) = inv w ++ inv v := by
  simp [inv]

theorem inv_up (n : ℕ) : inv (up n) = down n := by simp [inv, up, down]

theorem inv_down (n : ℕ) : inv (down n) = up n := by simp [inv, up, down]

theorem up_add (m n : ℕ) : up (m + n) = up m ++ up n := replicate_add ..

theorem down_add (m n : ℕ) : down (m + n) = down m ++ down n := replicate_add ..

theorem up_zero : up 0 = [] := rfl

theorem down_zero : down 0 = [] := rfl

theorem blocks_cons (p : ℕ × ℕ) (l : List (ℕ × ℕ)) :
    blocks (p :: l) = up p.1 ++ down p.2 ++ blocks l := by simp [blocks]

theorem blocks_append (l l' : List (ℕ × ℕ)) : blocks (l ++ l') = blocks l ++ blocks l' := by
  simp [blocks]

/-- The closure properties of a set of cyclic words. -/
public structure Stable (P : List ℝ → Prop) : Prop where
  /-- Words can be rotated. -/
  rotate : ∀ v w, P (v ++ w) → P (w ++ v)
  /-- A part can be run through three times. -/
  fold : ∀ v w, v ≠ [] → P (v ++ w) → P (v ++ w ++ inv w ++ w)
  /-- A part which is run through three times can be replaced by one passage. -/
  unfold : ∀ v w, v ≠ [] → P (v ++ w ++ inv w ++ w) → P (v ++ w)

variable {P : List ℝ → Prop}

/-- The two-block words. -/
theorem Stable.two_blocks (hP : Stable P) (hup : ∀ n, 0 < n → P (up n)) {n : ℕ} (hn : 2 ≤ n)
    (d : ℕ) : P (up (n + d) ++ down d) := by
  induction d with
  | zero => simpa [down_zero] using hup n (by omega)
  | succ a ih =>
    rcases Nat.eq_zero_or_pos a with rfl | ha
    · -- one down step
      have h1 := hP.fold (up (n - 1)) (up 1) (by simp [up]; omega) (by
        rw [← up_add, show n - 1 + 1 = n by omega]
        exact hup n (by omega))
      rw [inv_up, ← up_add, show n - 1 + 1 = n by omega] at h1
      have h2 := hP.rotate _ _ h1
      rwa [← append_assoc, ← up_add, show 1 + n = n + (0 + 1) by omega] at h2
    · -- the word `up (n + a) ++ down a`, with a fold around its highest point
      let W := up (a + 1) ++ down (a - 1)
      have e1 : up (n + a) ++ down a = up (n - 1) ++ W ++ down 1 := by
        simp only [W]
        rw [show n + a = n - 1 + (a + 1) by omega, up_add, show down a = down (a - 1) ++ down 1 by
          rw [← down_add, show a - 1 + 1 = a by omega]]
        simp only [append_assoc]
      rw [e1] at ih
      have h1 := hP.rotate _ _ ih
      rw [← append_assoc] at h1
      have h2 := hP.fold _ _ (by simp [down]) h1
      have e2 : inv W = up (a - 1) ++ down (a + 1) := by
        simp only [W]
        rw [inv_append, inv_down, inv_up]
      rw [e2] at h2
      -- cancel the block of length `a - 1`
      have h3 := hP.unfold (down (a + 1) ++ W ++ down 1 ++ up (n - 1) ++ up 2) (up (a - 1))
        (by simp [down]) (by
          rw [inv_up]
          have h4 := hP.rotate (down 1 ++ up (n - 1) ++ W ++ up (a - 1)) (down (a + 1) ++ W)
            (by simpa only [append_assoc] using h2)
          have e3 : W = up 2 ++ up (a - 1) ++ down (a - 1) := by
            simp only [W]
            rw [← up_add, show 2 + (a - 1) = a + 1 by omega]
          rw [show down 1 ++ up (n - 1) ++ W ++ up (a - 1) =
            down 1 ++ up (n - 1) ++ (up 2 ++ up (a - 1) ++ down (a - 1)) ++ up (a - 1) by
              rw [← e3]] at h4
          simpa only [append_assoc] using h4)
      -- cancel the block of length `a`
      have e4 : down (a + 1) ++ W ++ down 1 ++ up (n - 1) ++ up 2 ++ up (a - 1) =
          down (a + 1) ++ up 1 ++ up a ++ down a ++ up a ++ up n := by
        simp only [W]
        rw [show up (a + 1) = up 1 ++ up a by rw [← up_add, Nat.add_comm],
          show down a = down (a - 1) ++ down 1 by rw [← down_add, show a - 1 + 1 = a by omega]]
        simp only [append_assoc, ← up_add]
        rw [show n - 1 + 2 + (a - 1) = a + n by omega]
      rw [e4] at h3
      have h5 := hP.rotate (down (a + 1) ++ up 1 ++ up a ++ down a ++ up a) (up n) h3
      have h6 := hP.unfold (up n ++ down (a + 1) ++ up 1) (up a) (by simp [down]) (by
        rw [inv_up]
        simpa only [append_assoc] using h5)
      have h7 := hP.rotate (up n ++ down (a + 1)) (up 1 ++ up a)
        (by simpa only [append_assoc] using h6)
      rw [← up_add, ← append_assoc, ← up_add] at h7
      rwa [show n + (a + 1) = 1 + a + n by omega]

/-- All words with sum at least two. -/
public theorem Stable.blocks (hP : Stable P) (hup : ∀ n, 0 < n → P (up n)) (k : ℕ) :
    ∀ l : List (ℕ × ℕ), l.length = k → (l.map Prod.snd).sum + 2 ≤ (l.map Prod.fst).sum →
      P (blocks l) := by
  induction k with
  | zero =>
    intro l hl h
    rw [length_eq_zero_iff.1 hl] at h
    simp at h
  | succ k ih =>
    intro l hl h
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · obtain ⟨⟨u, d⟩, rfl⟩ := length_eq_one_iff.1 hl
      simp only [map_cons, map_nil, sum_cons, sum_nil, add_zero] at h
      have h1 := hP.two_blocks hup (n := u - d) (by omega) d
      rw [Nat.sub_add_cancel (by omega)] at h1
      simpa [CyclicWords.blocks] using h1
    -- the shortest block
    have hrot : ∀ l₁ l₂ : List (ℕ × ℕ), P (CyclicWords.blocks (l₁ ++ l₂)) →
        P (CyclicWords.blocks (l₂ ++ l₁)) := fun l₁ l₂ h ↦ by
      rw [blocks_append] at h ⊢
      exact hP.rotate _ _ h
    obtain ⟨⟨u, d⟩, hm, hmin⟩ : ∃ p ∈ l, ∀ q ∈ l, min p.1 p.2 ≤ min q.1 q.2 := by
      have hne : l.toFinset.Nonempty := by
        rw [toFinset_nonempty_iff]
        exact length_pos_iff.1 (by omega)
      obtain ⟨p, hp, h1⟩ := l.toFinset.exists_min_image (fun p ↦ min p.1 p.2) hne
      exact ⟨p, mem_toFinset.1 hp, fun q hq ↦ h1 q (mem_toFinset.2 hq)⟩
    obtain ⟨l₁, l₂, rfl⟩ := append_of_mem hm
    refine hrot ((u, d) :: l₂) l₁ ?_
    have hlen : (l₂ ++ l₁).length = k := by simp at hl ⊢; omega
    have hsum : ((l₂ ++ l₁).map Prod.snd).sum + d + 2 ≤ ((l₂ ++ l₁).map Prod.fst).sum + u := by
      simp only [map_append, map_cons, sum_append, sum_cons] at h ⊢
      omega
    have hmin' : ∀ q ∈ l₂ ++ l₁, min u d ≤ min q.1 q.2 := fun q hq ↦ hmin q (by
      simp only [mem_append, mem_cons] at hq ⊢
      tauto)
    rw [cons_append]
    generalize hl' : l₂ ++ l₁ = l' at hlen hsum hmin' ⊢
    clear hl hm hmin h hl'
    rcases le_total d u with hdu | hdu
    · -- a short down block, the next block goes up
      obtain ⟨⟨u', d'⟩, m, rfl⟩ := exists_cons_of_length_pos (l := l') (by omega)
      have h1 := hmin' (u', d') (by simp)
      rw [min_eq_right hdu] at h1
      have h2 : d ≤ u' := h1.trans (min_le_left _ _)
      have h3 : d ≤ d' := h1.trans (min_le_right _ _)
      simp only [map_cons, sum_cons] at hsum
      have h4 := ih ((u + u' - d, d') :: m) (by simpa using hlen) (by
        simp only [map_cons, sum_cons]
        omega)
      rcases Nat.eq_zero_or_pos d with rfl | hd
      · simpa [blocks_cons, up_add, down_zero] using h4
      have h5 := hP.rotate (up (u - d) ++ up d) (up (u' - d) ++ down d' ++ CyclicWords.blocks m) (by
        rw [blocks_cons, show u + u' - d = u - d + d + (u' - d) by omega, up_add, up_add] at h4
        simpa only [append_assoc] using h4)
      rw [← append_assoc] at h5
      have h6 := hP.fold _ _ (by simp [down]; omega) h5
      rw [inv_up] at h6
      have h7 := hP.rotate (up (u' - d) ++ down d' ++ CyclicWords.blocks m)
        (up (u - d) ++ up d ++ down d ++ up d) (by simpa only [append_assoc] using h6)
      rw [blocks_cons, blocks_cons]
      dsimp only
      rw [show up u = up (u - d) ++ up d by rw [← up_add, Nat.sub_add_cancel hdu],
        show up u' = up d ++ up (u' - d) by rw [← up_add, show d + (u' - d) = u' by omega]]
      simpa only [append_assoc] using h7
    · -- a short up block, the block before it goes down
      obtain ⟨m, ⟨u', d'⟩, rfl⟩ := (eq_nil_or_concat l').resolve_left (by
        rintro rfl
        simp at hlen
        omega)
      rw [concat_eq_append] at hlen hsum hmin' ⊢
      have h1 := hmin' (u', d') (by simp)
      rw [min_eq_left hdu] at h1
      have h2 : u ≤ u' := h1.trans (min_le_left _ _)
      have h3 : u ≤ d' := h1.trans (min_le_right _ _)
      simp only [map_append, map_cons, map_nil, sum_append, sum_cons, sum_nil, add_zero] at hsum
      have h4 := ih ((u', d' + d - u) :: m) (by simpa using hlen) (by
        simp only [map_cons, sum_cons]
        omega)
      refine hrot [(u', d')] ((u, d) :: m) ?_
      rw [singleton_append]
      rcases Nat.eq_zero_or_pos u with rfl | hu
      · simpa [blocks_cons, down_add, up_zero] using h4
      have h5 := hP.rotate (up u' ++ down (d' - u) ++ down u)
        (down (d - u) ++ CyclicWords.blocks m) (by
        rw [blocks_cons, show d' + d - u = d' - u + u + (d - u) by omega, down_add, down_add] at h4
        simpa only [append_assoc] using h4)
      rw [← append_assoc] at h5
      have h6 := hP.fold _ _ (by simp [up]; omega) h5
      rw [inv_down] at h6
      have h7 := hP.rotate (down (d - u) ++ CyclicWords.blocks m)
        (up u' ++ down (d' - u) ++ down u ++ up u ++ down u)
        (by simpa only [append_assoc] using h6)
      rw [blocks_cons, blocks_cons]
      dsimp only
      rw [show down d' = down (d' - u) ++ down u by rw [← down_add, Nat.sub_add_cancel h3],
        show down d = down u ++ down (d - u) by rw [← down_add, show u + (d - u) = d by omega]]
      simpa only [append_assoc] using h7

end TopologyByExample.OpenProblems.Resolved.CyclicWords
