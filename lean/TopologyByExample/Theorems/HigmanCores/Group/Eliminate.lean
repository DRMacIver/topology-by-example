/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Group.Words
public import TopologyByExample.Theorems.HigmanCores.Group.Table

/-!
# Eliminating edge labels by triangle equations

Order the edges by rank. A tree edge or locked edge contributes
the identity. A chosen generator edge contributes an inverse generator.
For every other edge the supplied third vertex gives a triangle whose
two remaining edge labels have already been found. The word equation
on this triangle holds freely, so cancellation determines the new label.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores.EdgeLabels

namespace Region

variable (r : Region) {G : Type*} [Group G]

/-- The assignment represented by the four distinguished edges. -/
def read (L : ℕ → ℕ → G) (i : Fin 4) : G :=
  (L (r.generators i).1 (r.generators i).2)⁻¹

/-- A label function normalized on the marked edges, satisfying the triangle rule. -/
structure Chart (L : ℕ → ℕ → G) : Prop where
  mul : ∀ {x y z}, link r.nodes x y = true → link r.nodes y z = true →
    L x y * L y z = L x z
  unit : ∀ {x y}, link r.nodes x y = true → r.forced x y = true → L x y = 1

/-- The edge exists and has rank less than k. -/
def earlier (k x y : ℕ) := link r.nodes x y && Nat.blt (r.rank x y) k

/-- The three words in a triangle satisfy the indicated equation freely. -/
def freeEq (x y z : ℕ) : Bool := free (r.word x y) (r.word y z) (r.word x z)

/-- The edge is either initial or obtained by eliminating a triangle. -/
def reduction (x y : ℕ) : Bool :=
  let k := r.rank x y
  let z := r.pivot x y
  (r.forced x y && Nat.beq (r.word x y) 0) ||
    someIndex (fun i ↦ triple x y (r.word x y) (r.generators i).1
      (r.generators i).2 (i.val + 1)) ||
    (r.earlier k z x && r.earlier k z y && r.freeEq z x y) ||
    (r.earlier k x z && r.earlier k z y && r.freeEq x z y) ||
    (r.earlier k x z && r.earlier k y z && r.freeEq x y z)

variable {r} {L : ℕ → ℕ → G}

theorem earlier_iff {k x y : ℕ} :
    r.earlier k x y = true ↔ link r.nodes x y = true ∧ r.rank x y < k := by
  rw [earlier, Bool.and_eq_true, Nat.blt_eq]

theorem Chart.step (h : r.Chart L) {x y : ℕ} (he : link r.nodes x y = true)
    (hr : r.reduction x y = true)
    (ih : ∀ u v, r.earlier (r.rank x y) u v = true →
      L u v = evaluate (r.read L) (r.word u v)) :
    L x y = evaluate (r.read L) (r.word x y) := by
  simp only [reduction, Bool.or_eq_true, Bool.and_eq_true, Nat.beq_eq] at hr
  rcases hr with (((⟨hu, hw⟩ | hg) | ⟨⟨hu, hv⟩, hw⟩) | ⟨⟨hu, hv⟩, hw⟩) |
      ⟨⟨hu, hv⟩, hw⟩
  · rw [h.unit he hu, hw, evaluate_one]
  · obtain ⟨i, hi⟩ := someIndex_sound hg
    simp only [triple, Bool.and_eq_true, Nat.beq_eq] at hi
    obtain ⟨⟨hx, hy⟩, hw⟩ := hi
    rw [hw, hx, hy, evaluate_gen, read, inv_inv]
  · apply mul_left_cancel (a := L (r.pivot x y) x)
    rw [h.mul (earlier_iff.mp hu).1 he, ih _ _ hv, ih _ _ hu]
    exact (free_sound _ hw).symm
  · rw [← h.mul (earlier_iff.mp hu).1 (earlier_iff.mp hv).1, ih _ _ hu, ih _ _ hv]
    exact free_sound _ hw
  apply mul_right_cancel (b := L y (r.pivot x y))
  rw [h.mul he (earlier_iff.mp hv).1, ih _ _ hu, ih _ _ hv]
  exact (free_sound _ hw).symm

theorem Chart.determined (h : r.Chart L) (hc : r.covers = true)
    (hr : r.every r.reduction = true) {x y : ℕ} (he : link r.nodes x y = true) :
    L x y = evaluate (r.read L) (r.word x y) := by
  suffices ∀ n x y, r.earlier n x y = true → L x y = evaluate (r.read L) (r.word x y) from
    this _ x y (earlier_iff.mpr ⟨he, Nat.lt_succ_self _⟩)
  intro n
  induction n with
  | zero =>
    intro x y hv
    exact (Nat.not_lt_zero _ (earlier_iff.mp hv).2).elim
  | succ n ih =>
    intro x y hv
    obtain ⟨hxy, hl⟩ := earlier_iff.mp hv
    apply h.step hxy (every_sound hc hr hxy)
    intro u v huv
    obtain ⟨huv, hm⟩ := earlier_iff.mp huv
    exact ih u v (earlier_iff.mpr ⟨huv, hm.trans_le (Nat.le_of_lt_succ hl)⟩)

end Region

end TopologyByExample.FinitePoset.HigmanCores.EdgeLabels
