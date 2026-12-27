/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.Accessible.Back

/-!
# Lifting by the next fresh label

Read a path whose successive ranges occur on a contour. At each stage
look ahead to the next fresh label, or stop at a prescribed last fresh
depth if there is no next one. Reading backwards from this cap gives a
lift. The formulas on consecutive straight stretches agree at their
common endpoint, so the lift still takes unit steps.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Accessible

theorem cap_exists (p : ℕ → ℤ) (m : ℕ) (s : Set ℤ) :
    ∃ i, i = m ∨ p i ∉ s := ⟨m, Or.inl rfl⟩

/-- The first visit to a label outside a set, capped at `m`. -/
def cap (p : ℕ → ℤ) (m : ℕ) (s : Set ℤ) : ℕ := by
  classical
  exact Nat.find (cap_exists p m s)

variable {p : ℕ → ℤ} {i j n m : ℕ} {x y : ℤ} {s t : Set ℤ}

theorem cap_spec (p : ℕ → ℤ) (m : ℕ) (s : Set ℤ) :
    cap p m s = m ∨ p (cap p m s) ∉ s := by
  classical
  exact Nat.find_spec (cap_exists p m s)

theorem cap_min (h : i < cap p m s) : p i ∈ s := by
  classical
  exact not_not.mp fun hn ↦ Nat.find_min (cap_exists p m s) h (Or.inr hn)

theorem cap_le (p : ℕ → ℤ) (m : ℕ) (s : Set ℤ) : cap p m s ≤ m := by
  classical
  exact Nat.find_min' (cap_exists p m s) (Or.inl rfl)

theorem cap_mono (p : ℕ → ℤ) (m : ℕ) (h : s ⊆ t) : cap p m s ≤ cap p m t := by
  by_contra! hn
  have he := cap_min hn
  have := cap_le p m s
  exact ((cap_spec p m t).resolve_left (by omega)) (h he)

theorem cap_fresh (h : Fresh p m) (s : Set ℤ) : Fresh p (cap p m s) := by
  rcases cap_spec p m s with he | he
  · rwa [he]
  exact fun i hi hi' ↦ he (hi' ▸ cap_min hi)

theorem cap_eq_end (hs : seen p m ⊆ s) : cap p m s = m :=
  (cap_spec p m s).resolve_right (not_not.mpr (hs (mem_seen (cap_le p m s))))

theorem cap_covers (hs : s ∈ trace p) (hm : s ⊆ seen p m) : s ⊆ seen p (cap p m s) := by
  rcases cap_spec p m s with he | he
  · rwa [he]
  obtain ⟨i, rfl⟩ := hs
  exact seen_mono p (le_of_not_ge fun h ↦ he (mem_seen h))

/-- The inverse along the straight stretch ending at the cap. -/
def readBack (p : ℕ → ℤ) (m : ℕ) (s : Set ℤ) (x : ℤ) :=
  back p (cap p m s) x

theorem readBack_le (p : ℕ → ℤ) (m : ℕ) (s : Set ℤ) (x : ℤ) :
    readBack p m s x ≤ m := (back_le _ _ _).trans (cap_le _ _ _)

theorem Contour.value_readBack (h : Contour p n) (hf : Fresh p m) (hs : s ∈ trace p)
    (hm : s ⊆ seen p m) (hx : x ∈ s) : p (readBack p m s x) = x :=
  h.value_back (cap_fresh hf s) (cap_covers hs hm hx)

theorem Contour.readBack_seen (h : Contour p n) (hf : Fresh p m) (hi : i ≤ m) :
    readBack p m (seen p i) (p i) = i := by
  have hle : i ≤ cap p m (seen p i) := by
    rcases cap_spec p m (seen p i) with he | he
    · rwa [he]
    exact le_of_not_ge fun hh ↦ he (mem_seen hh)
  exact h.back_eq (cap_fresh hf _) hle
    (Or.inl fun k hk h' hfk ↦ hfk.not_seen hk (cap_min h'))

theorem Contour.readBack_change (h : Contour p n) (hf : Fresh p m) (hs : s ∈ trace p)
    (ht : s ⊆ t) (he : t ⊆ insert y s) : readBack p m s y = readBack p m t y := by
  rcases (cap_mono p m ht).eq_or_lt with heq | hl
  · unfold readBack
    rw [heq]
  have hh := cap_le p m t
  have hn := (cap_spec p m s).resolve_left (by omega)
  have hy : p (cap p m s) = y := (he (cap_min hl)).resolve_right hn
  have hc : ∀ k, cap p m s < k → k < cap p m t → ¬ Fresh p k := by
    intro k h₁ h₂ hfk
    rcases he (cap_min h₂) with hky | hks
    · exact hfk _ h₁ (hy.trans (mem_singleton_iff.mp hky).symm)
    obtain ⟨i, hi⟩ := hs
    rw [← hi] at hks
    have hmem := mem_seen (p := p) (h₁.le.trans (hfk.le_of_seen hks))
    exact hn (hi ▸ hmem)
  unfold readBack
  rw [← hy, back_self, h.back_eq (cap_fresh hf t) hl.le (Or.inl hc)]

theorem Contour.readBack_step (h : Contour p n) (hf : Fresh p m) (hs : s ∈ trace p)
    (ht : s ⊆ t) (he : t ⊆ insert y s) (hxy : (x - y).natAbs ≤ 1) :
    ((readBack p m s x : ℤ) - readBack p m t y).natAbs ≤ 1 := by
  rw [← h.readBack_change hf hs ht he]
  exact back_step _ _ hxy

end TopologyByExample.Accessible
