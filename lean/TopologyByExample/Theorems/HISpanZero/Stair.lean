/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HISpanZero.Pit

/-!
# Finite selection on hereditarily indecomposable compacta

A stairwell is a finite sequence of sheets. Two neighbours have a closed set on
which they must be mutually compatible. These successive closed sets are disjoint,
and each sheet is available away from its two prescribed sets.

For an odd number of sheets, a compact space with nested subcontinua has a single
choice available everywhere. We adapt the stairwell reduction of Hoehn and
Oversteegen to this purely closed-set formulation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HISpanZero

variable {X ι : Type*} [TopologicalSpace X] {P : ι → Set X} {R : ι → ι → Prop}

/-- A stairwell of length n to the right of a specified sheet and its right hole.
The final hole is empty. -/
def Stair : ℕ → Set X → Sheet P R → Prop
  | 0, A, _ => A = ∅
  | n + 1, A, V => ∃ (W : Sheet P R) (B : Set X), IsClosed B ∧ Disjoint A B ∧
      A ⊆ V.compatible W ∧ W.Available (A ∪ B) ∧ Stair n B W

variable [T2Space X] [CompactSpace X] [Finite ι]

/-- The new fold avoids the outgoing hole at its second turn. -/
theorem Pit.fold (hn : HasNestedSubcontinua X)
    {V S T W : Sheet P R} {C A B D : Set X} (h : Pit C A B D V S T W) :
    Nonempty (Fold A B (S.compatible T) (T.compatible W ∩ Dᶜ)) :=
  exists_fold hn h.ha h.hb h.ab (S.isOpen_compatible T)
    ((T.isOpen_compatible W).inter h.hd.isOpen_compl) h.st
    (subset_inter h.tw (subset_compl_iff_disjoint_right.mpr h.bd))

/-- Move the extra pair along a stairwell until it can be removed at the last step. -/
theorem Pit.reduce (hn : HasNestedSubcontinua X)
    {V S T W : Sheet P R} {C A B D : Set X} {n : ℕ}
    (h : Pit C A B D V S T W) (t : Stair n D W) : Stair (n + 1) C V := by
  induction n generalizing V S T W C A B D with
  | zero =>
    obtain ⟨F⟩ := h.fold hn
    exact ⟨_, F.right ∩ D, F.hr.inter h.hd, h.cd.mono_right inter_subset_right, h.stitch_left F,
      h.stitch_available F, (inter_subset_right.trans (show D = ∅ from t).le).antisymm
        (empty_subset _)⟩
  | succ n ih =>
    obtain ⟨F⟩ := h.fold hn
    obtain ⟨Y, E, he, hde, hw, hy, t'⟩ := t
    exact ⟨_, F.right ∩ D, F.hr.inter h.hd, h.cd.mono_right inter_subset_right, h.stitch_left F,
      h.stitch_available F, ih (h.advance F he hde hy hw) t'⟩

/-- The first two sheets can be treated as an extra branch on the third level. -/
theorem Stair.reduce (hn : HasNestedSubcontinua X) {n : ℕ} {V : Sheet P R}
    (h : Stair (n + 3) ∅ V) : Stair (n + 1) ∅ V := by
  obtain ⟨S, A, ha, -, -, hs, T, B, hb, hab, hst, ht, W, D, hd, hbd, htw, hw, t⟩ := h
  have hp : Pit ∅ A B D V S T W := ⟨isClosed_empty, ha, hb, hd, empty_subset _, hab, hbd,
    empty_disjoint _, by simpa using hs, ht, by simpa using hw, empty_subset _, hst, htw⟩
  exact hp.reduce hn t

/-- An odd stairwell with empty outer holes admits a sheet available everywhere. -/
theorem Stair.select (hn : HasNestedSubcontinua X) {n : ℕ} {V : Sheet P R}
    (h : Stair (2 * n + 1) ∅ V) : ∃ W : Sheet P R, W.Available ∅ := by
  induction n with
  | zero =>
    rw [Nat.mul_zero] at h
    obtain ⟨W, A, -, -, -, hw, hA⟩ := h
    have : A = ∅ := hA
    exact ⟨W, by simpa [this] using hw⟩
  | succ n ih =>
    apply ih
    rw [Nat.mul_succ] at h
    exact h.reduce hn

end TopologyByExample.HISpanZero
