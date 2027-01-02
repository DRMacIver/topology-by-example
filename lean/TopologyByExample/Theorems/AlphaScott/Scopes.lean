/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaScott.Windows

/-!
# Finite sets closed at a specified level

A scope holds at most as many labels as its level, together with every
predecessor required by that level. Given any finite set of labels and
a lower bound on the level there is a least scope meeting both demands.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.Alpha.SpectralModel

open Window

/-- The information recorded before specifying outcomes of the tests. -/
@[ext]
structure Scope where
  /-- The finite list of labels observed. -/
  labels : Set OmegaOne
  /-- The precision of the observation. -/
  level : ℕ
  /-- Only finitely many labels occur. -/
  finite : labels.Finite
  /-- The number of labels is bounded by the level. -/
  size : labels.ncard ≤ level
  /-- An observation includes the required predecessors of each label. -/
  closed : ∀ i ∈ labels, window i level ⊆ labels

namespace Scope

instance : PartialOrder Scope where
  le a b := a.labels ⊆ b.labels ∧ a.level ≤ b.level
  le_refl _ := ⟨Subset.rfl, le_rfl⟩
  le_trans _ _ _ ha hb := ⟨ha.1.trans hb.1, ha.2.trans hb.2⟩
  le_antisymm _ _ ha hb := Scope.ext (Subset.antisymm ha.1 hb.1) (le_antisymm ha.2 hb.2)

instance : OrderBot Scope where
  bot := ⟨∅, 0, finite_empty, by simp, fun _ hi ↦ (notMem_empty _ hi).elim⟩
  bot_le _ := ⟨empty_subset _, Nat.zero_le _⟩

/-- An extension retains all labels. -/
theorem labels_mono {a b : Scope} (h : a ≤ b) : a.labels ⊆ b.labels := h.1

/-- An extension has at least the original precision. -/
theorem level_mono {a b : Scope} (h : a ≤ b) : a.level ≤ b.level := h.2

/-- The closure requirements at a level are met by a finite union of windows. -/
def cover (F : Set OmegaOne) (n : ℕ) := ⋃ i ∈ F, window i n

/-- Taking this union adds only finitely many labels to a finite set. -/
theorem cover_finite {F : Set OmegaOne} (hf : F.Finite) (n : ℕ) : (cover F n).Finite :=
  hf.biUnion fun i _ ↦ (good i).finite n

/-- The union contains the original labels. -/
theorem subset_cover (F : Set OmegaOne) (n : ℕ) : F ⊆ cover F n :=
  fun i hi ↦ mem_iUnion₂.mpr ⟨i, hi, (good i).self n⟩

/-- The union is closed under windows at its level. -/
theorem cover_closed (F : Set OmegaOne) (n : ℕ) (j : OmegaOne) (hj : j ∈ cover F n) :
    window j n ⊆ cover F n := by
  obtain ⟨i, hi, hij⟩ := mem_iUnion₂.mp hj
  exact fun _ h ↦ mem_iUnion₂.mpr ⟨i, hi, (good i).closed n j hij h⟩

/-- A sufficiently precise scope containing a given set must contain its cover. -/
theorem cover_subset {F : Set OmegaOne} {a : Scope} (h : F ⊆ a.labels) {n : ℕ}
    (hn : n ≤ a.level) : cover F n ⊆ a.labels :=
  iUnion₂_subset fun i hi ↦ ((good i).mono hn).trans (a.closed i (h hi))

/-- Any finite list together with a requested precision has a least extension. -/
theorem least {F : Set OmegaOne} (hf : F.Finite) (m : ℕ) :
    ∃ a : Scope, F ⊆ a.labels ∧ m ≤ a.level ∧
      ∀ b : Scope, F ⊆ b.labels → m ≤ b.level → a ≤ b := by
  classical
  have hs : Sparse (cover F) := Sparse.biUnion hf fun i _ ↦ (good i).sparse
  have he : ∃ n, m ≤ n ∧ (cover F n).ncard ≤ n := by
    obtain ⟨n, hn, hn'⟩ := ((eventually_ge_atTop m).and (hs 1)).exists
    exact ⟨n, hn, by simpa using hn'⟩
  let n := Nat.find he
  obtain ⟨hm, hn⟩ := Nat.find_spec he
  let a : Scope := ⟨cover F n, n, cover_finite hf n, hn, cover_closed F n⟩
  refine ⟨a, subset_cover F n, hm, fun b hb hmb ↦ ?_⟩
  have hk : n ≤ b.level := Nat.find_min' he ⟨hmb,
    (ncard_le_ncard (cover_subset hb le_rfl) b.finite).trans b.size⟩
  exact ⟨cover_subset hb hk, hk⟩

/-- Any two scopes have a least upper bound. -/
theorem join (a b : Scope) :
    ∃ c : Scope, a ≤ c ∧ b ≤ c ∧ ∀ d, a ≤ d → b ≤ d → c ≤ d := by
  obtain ⟨c, hc, hn, ht⟩ := least (a.finite.union b.finite) (max a.level b.level)
  refine ⟨c, ⟨subset_union_left.trans hc, (le_max_left _ _).trans hn⟩,
    ⟨subset_union_right.trans hc, (le_max_right _ _).trans hn⟩, fun d ha hb ↦ ?_⟩
  exact ht d (union_subset ha.1 hb.1) (max_le ha.2 hb.2)

/-- Every label is visible in some scope. -/
theorem visible (i : OmegaOne) : ∃ a : Scope, i ∈ a.labels := by
  obtain ⟨a, ha, -⟩ := least (finite_singleton i) 0
  exact ⟨a, ha rfl⟩

end Scope

end TopologyByExample.Alpha.SpectralModel
