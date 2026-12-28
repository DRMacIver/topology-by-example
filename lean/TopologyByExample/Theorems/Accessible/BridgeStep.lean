/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Accessible.Bridge
public import TopologyByExample.Theorems.Accessible.Excursion

/-!
# Neighboring values after bridging

As the spanned depth increases by one, the set of available labels
gains at most the label of the lower endpoint. This is exactly the
compatibility relation needed by the inverse formula.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Accessible

variable {p : ℕ → ℤ} {t : ℤ → ℤ} {j k d e x y : ℤ} {l r i a b : ℕ}

private theorem upper_step (ht : Shape t l r) (m : ℕ) (hxy : (x - y).natAbs ≤ 1) :
    ((if x ≤ m then (back (right t) m (t x) : ℤ) else x) -
      (if y ≤ m then (back (right t) m (t y) : ℤ) else y)).natAbs ≤ 1 := by
  split_ifs with hx hy hy
  · exact back_step _ _ (ht.walk.step _ _ hxy)
  · have he : x = m := by omega
    rw [show back (right t) m (t x) = m by rw [he]; exact back_self _ _]
    omega
  · have he : y = m := by omega
    rw [show back (right t) m (t y) = m by rw [he]; exact back_self _ _]
    omega
  exact hxy

private theorem rolled_increase (ht : Shape t l r) (h : Ready t j k)
    (hd : 0 ≤ d) (hk : d ≤ k) (he : d ≤ e) (h' : d < e → y = -e ∧ e ≤ d + 1)
    (hxy : (x - y).natAbs ≤ 1) :
    (rolled t j k d x - rolled t j k e y).natAbs ≤ 1 := by
  unfold rolled
  dsimp only
  split
  · exact upper_step ht _ hxy
  · exact ht.right.readBack_step h.available.fresh (h.ranges _ hd hk)
      (window_mono t he le_rfl) (by
        rcases he.eq_or_lt with rfl | he
        · exact subset_insert _ _
        obtain ⟨hy, he'⟩ := h' he
        rw [hy]
        exact window_add t he' j) (ht.walk.step _ _ hxy)

theorem Band.rolled_step (h : Band p l r) (ht : Shape t l r)
    (hp : peak p a = j) (hq : peak p b = j) (ha : a ≤ b + 1) (hb : b ≤ a + 1)
    (k : ℤ) (hk : depth p j = k) (hr : Ready t j k) :
    (rolled t j k (spanDepth p a) (p a) - rolled t j k (spanDepth p b) (p b)).natAbs ≤ 1 := by
  have hu (i : ℕ) (hi : peak p i = j) : spanDepth p i ≤ k := by
    rw [← hk, ← hi]
    exact (h.span_bounds i).2
  rcases le_total (spanDepth p a) (spanDepth p b) with hab | hba
  · exact rolled_increase ht hr (h.span_nonneg a) (hu a hp) hab
      (h.span_step ha hb (hp.trans hq.symm)) (h.close ha hb)
  have := rolled_increase ht hr (h.span_nonneg b) (hu b hq) hba
    (h.span_step hb ha (hq.trans hp.symm)) (h.close hb ha)
  omega

end TopologyByExample.Accessible
