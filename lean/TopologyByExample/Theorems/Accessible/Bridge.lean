/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Accessible.Window

/-!
# Bridging an excursion along the right contour

The new lift reads the current label back from the first unused
right label. The available depth bounds how far any changed value
can go. Above this bound we leave the old lift alone.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Accessible

/-- The labels through level `j` and down to depth `k` can be lifted
on the right. -/
structure Ready (t : ℤ → ℤ) (j k : ℤ) : Prop where
  /-- Nonnegative level. -/
  level : 0 ≤ j
  /-- Nonnegative depth. -/
  size : 0 ≤ k
  /-- Every left label through this depth occurs on the right. -/
  available : Available t k
  /-- Every intermediate window occurs in the right trace. -/
  ranges : ∀ d, 0 ≤ d → d ≤ k → window t d j ∈ trace (right t)

/-- A replacement for one value `x` when the excursion spans depth `d`. -/
def rolled (t : ℤ → ℤ) (j k d x : ℤ) : ℤ :=
  let m := reach t k
  if (m : ℤ) ≤ j then
    if x ≤ m then back (right t) m (t x) else x
  else readBack (right t) m (window t d j) (t x)

variable {t : ℤ → ℤ} {j k d x : ℤ} {l r : ℕ}

theorem Ready.reach_le (h : Ready t j k) (ht : Shape t l r) : reach t k ≤ r :=
  ht.right.fresh_le h.available.fresh

theorem Ready.cover (h : Ready t j k) (hd : 0 ≤ d) (hk : d ≤ k) (hj : j ≤ reach t k) :
    window t d j ⊆ seen (right t) (reach t k) := by
  rw [window_union t h.level hd]
  have := h.level
  exact union_subset ((window_mono t hk le_rfl).trans h.available.covers)
    (seen_mono _ (by omega))

theorem Ready.rolled_value (h : Ready t j k) (ht : Shape t l r)
    (hd : 0 ≤ d) (hk : d ≤ k) (hx : -d ≤ x) (hx' : x ≤ j) :
    t (rolled t j k d x) = t x := by
  unfold rolled
  dsimp only
  split
  · split
    · rename_i hm hxm
      apply ht.right.value_back h.available.fresh
      rcases le_total x 0 with ha | ha
      · exact h.available.covers ⟨x, ⟨by omega, ha⟩, rfl⟩
      exact seen_iff.mpr ⟨x.toNat, by omega, by unfold right; rw [Int.toNat_of_nonneg ha]⟩
    rfl
  · rename_i hm
    exact ht.right.value_readBack h.available.fresh (h.ranges _ hd hk)
      (h.cover hd hk (by omega)) ⟨x, ⟨hx, hx'⟩, rfl⟩

theorem rolled_bound (ht : Shape t l r) (k : ℤ)
    (hd : 0 ≤ d) (hx : x ≤ j) :
    0 ≤ rolled t j k d x ∧ x ≤ rolled t j k d x ∧
      (rolled t j k d x ≠ x → rolled t j k d x ≤ reach t k) := by
  unfold rolled
  dsimp only
  split
  · split
    · rename_i hm hxm
      refine ⟨by omega, ?_, fun _ ↦ Int.ofNat_le.mpr (back_le _ _ _)⟩
      rcases le_total x 0 with ha | ha
      · omega
      have hu := ht.right.le_back (show x.toNat ≤ reach t k by omega)
      rw [show right t x.toNat = t x by unfold right; rw [Int.toNat_of_nonneg ha]] at hu
      omega
    exact ⟨by omega, le_rfl, fun hh ↦ (hh rfl).elim⟩
  · rename_i hm
    refine ⟨by omega, ?_, fun _ ↦ Int.ofNat_le.mpr (readBack_le _ _ _ _)⟩
    rcases le_total x 0 with ha | ha
    · omega
    have hl : x.toNat ≤ cap (right t) (reach t k) (window t d j) := by
      rcases cap_spec (right t) (reach t k) (window t d j) with he | he
      · omega
      by_contra! hn
      exact he ⟨_, ⟨by omega, by omega⟩, rfl⟩
    have hu := ht.right.le_back hl
    rw [show right t x.toNat = t x by unfold right; rw [Int.toNat_of_nonneg ha]] at hu
    unfold readBack
    omega

theorem Ready.rolled_peak (h : Ready t j k) (ht : Shape t l r) :
    rolled t j k 0 j = j := by
  unfold rolled
  dsimp only
  split
  · split
    · have he : j = reach t k := by omega
      rw [he]
      exact congrArg Nat.cast (back_self (right t) (reach t k))
    rfl
  · have hj := h.level
    have he := ht.right.readBack_seen h.available.fresh (show j.toNat ≤ reach t k by omega)
    rw [window_zero t hj, show t j = right t j.toNat by unfold right; rw [Int.toNat_of_nonneg hj],
      he, Int.toNat_of_nonneg hj]

theorem Ready.rolled_last (h : Ready t j k) (hd : 0 ≤ d) (hk : d ≤ k)
    (hx : x ≤ 0) (hx' : -d ≤ x) (he : t x = right t (reach t k)) :
    rolled t j k d x = reach t k := by
  unfold rolled
  dsimp only
  rw [he]
  split
  · rw [ite_eq_left (by omega), back_self]
  have hs : seen (right t) (reach t k) ⊆ window t d j := by
    obtain ⟨i, hi⟩ := h.ranges _ hd hk
    have hmem : right t (reach t k) ∈ seen (right t) i := by
      rw [hi, ← he]
      exact ⟨x, ⟨hx', hx.trans h.level⟩, rfl⟩
    rw [← hi]
    exact seen_mono _ (h.available.fresh.le_of_seen hmem)
  rw [readBack, cap_eq_end hs, back_self]

end TopologyByExample.Accessible
