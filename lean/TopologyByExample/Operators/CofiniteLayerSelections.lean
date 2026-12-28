/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofiniteLayerTransfers
public import TopologyByExample.Theorems.CompactBounded
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.Subspaces.Refinements
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Tactic.TypeStar

/-!
# Selections and cardinality in cofinite layer extensions

The fresh points form a compact, sequentially compact dense set whenever
there are infinitely many of them. Keeping their number countable
preserves all uncountable cardinalities.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.CofiniteLayer

variable {X Y : Type*}

/-- The cardinality of the extension by a countably infinite layer. -/
theorem mk_countable_layer (X : Type*) : #(CofiniteLayer X ℕ) = max #X ℵ₀ := by
  let e : CofiniteLayer X ℕ ≃ X ⊕ ℕ := {
    toFun := fun z ↦ match z with
      | .old x => .inl x
      | .fresh n => .inr n
    invFun := Sum.elim old fresh
    left_inv := by rintro (_ | _) <;> rfl
    right_inv := by rintro (_ | _) <;> rfl }
  rw [mk_congr e, mk_sum, mk_nat, lift_aleph0, lift_uzero, add_eq_max' le_rfl]

theorem countable_iff : Countable (CofiniteLayer X ℕ) ↔ Countable X := by
  rw [← mk_le_aleph0_iff, ← mk_le_aleph0_iff, mk_countable_layer]
  simp

private theorem mk_eq {c : Cardinal} (hc : ℵ₀ < c) :
    #(CofiniteLayer X ℕ) = c ↔ #X = c := by
  rw [mk_countable_layer]
  by_cases h : ℵ₀ ≤ #X
  · rw [max_eq_left h]
  rw [max_eq_right (not_le.mp h).le]
  exact iff_of_false hc.ne ((not_le.mp h).trans hc).ne

theorem continuum_iff : #(CofiniteLayer X ℕ) = 𝔠 ↔ #X = 𝔠 :=
  mk_eq aleph0_lt_continuum

theorem alephOne_iff : #(CofiniteLayer X ℕ) = ℵ₁ ↔ #X = ℵ₁ :=
  mk_eq aleph0_lt_aleph_one

theorem powerContinuum_iff : #(CofiniteLayer X ℕ) = 2 ^ 𝔠 ↔ #X = 2 ^ 𝔠 :=
  mk_eq (aleph0_le_continuum.trans_lt (cantor _))

variable [TopologicalSpace X]

theorem alphaFour (h : Alpha.Space .four (CofiniteLayer X Y)) : Alpha.Space .four X :=
  Alpha.of_embedding (closed_old (Y := Y)).isEmbedding

theorem gdeltaDiagonal (h : IsGδ (diagonal (CofiniteLayer X Y))) : IsGδ (diagonal X) := by
  have he : Prod.map old old ⁻¹' diagonal (CofiniteLayer X Y) = diagonal X := by
    ext ⟨x, y⟩
    exact closed_old.injective.eq_iff
  exact he ▸ h.preimage (closed_old.continuous.prodMap closed_old.continuous)

theorem submetacompact (h : SubmetacompactSpace (CofiniteLayer X Y)) : SubmetacompactSpace X :=
  Subspaces.submetacompact closed_old h

variable [Infinite Y]

private theorem dense_fresh' : Dense (range (fresh : Y → CofiniteLayer X Y)) := by
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  obtain ⟨y, hy⟩ := (misses_finite hu hn).exists_notMem
  exact ⟨fresh y, not_not.mp hy, mem_range_self y⟩

theorem compactBounded : CompactBoundedSpace (CofiniteLayer X Y) :=
  CompactBoundedSpace.of_compact_dense
    (by simpa using compact_fresh (X := X) (univ : Set Y)) dense_fresh'

theorem countablyPracompact : CountablyPracompactSpace (CofiniteLayer X Y) := by
  refine ⟨_, dense_fresh', fun _ hu ↦ ?_⟩
  obtain ⟨x, -, φ, hφ, ht⟩ := isSeqCompact_fresh hu
  exact ⟨x, MapClusterPt.of_comp hφ.tendsto_atTop ht.mapClusterPt⟩

theorem selectivelySequentiallyPseudocompact :
    SelectivelySequentiallyPseudocompactSpace (CofiniteLayer X Y) := by
  intro U ho hn
  choose u hu hm using fun n ↦ dense_fresh'.inter_open_nonempty _ (ho n) (hn n)
  obtain ⟨x, -, φ, hφ, ht⟩ := isSeqCompact_fresh hm
  exact ⟨u, hu, x, φ, hφ, ht⟩

end TopologyByExample.CofiniteLayer
