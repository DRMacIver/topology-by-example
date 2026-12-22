/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwinDenseExpansion
public import Mathlib.SetTheory.Cardinal.Continuum
import TopologyByExample.Theorems.SeparationVariants
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# The Cantor set with two dense countable sets declared open

Declare open the set of eventually zero binary sequences and the set of eventually one binary
sequences. The same construction on the countable set of sequences which are eventually
constant or eventually equal to a fixed alternating sequence gives a countable space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TwinCantor

/-- The binary sequences which agree with `z` from some index on. -/
def tail (z : ℕ → Bool) : Set (ℕ → Bool) := {x | ∃ n, ∀ k ≥ n, x k = z k}

/-- The alternating binary sequence. -/
def alternating : ℕ → Bool := Nat.bodd

theorem countable_tail (z : ℕ → Bool) : (tail z).Countable := by
  let f : (Σ n : ℕ, Fin n → Bool) → ℕ → Bool := fun p k ↦
    if h : k < p.1 then p.2 ⟨k, h⟩ else z k
  refine (countable_range f).mono ?_
  rintro x ⟨n, hn⟩
  refine ⟨⟨n, fun k ↦ x k⟩, funext fun k ↦ ?_⟩
  by_cases h : k < n
  · simp [f, h]
  · simp [f, h, hn k (not_lt.1 h)]

theorem dense_tail (z : ℕ → Bool) : Dense (tail z) := by
  intro x
  refine mem_closure_of_tendsto (b := atTop) (f := fun n k ↦ if k < n then x k else z k)
    (tendsto_pi_nhds.2 fun k ↦ tendsto_const_nhds.congr' ?_) (.of_forall fun n ↦ ⟨n, fun k hk ↦
      ite_eq_right (not_lt.2 hk)⟩)
  filter_upwards [eventually_gt_atTop k] with n hn using (ite_eq_left hn).symm

theorem disjoint_tail {y z : ℕ → Bool} (h : ∀ n, ∃ k ≥ n, y k ≠ z k) :
    Disjoint (tail y) (tail z) := by
  refine disjoint_left.2 fun x ⟨m, hm⟩ ⟨n, hn⟩ ↦ ?_
  obtain ⟨k, hk, hyz⟩ := h (max m n)
  exact hyz ((hm k (le_of_max_le_left hk)).symm.trans (hn k (le_of_max_le_right hk)))

theorem disjoint_const : Disjoint (tail fun _ ↦ false) (tail fun _ ↦ true) :=
  disjoint_tail fun n ↦ ⟨n, le_rfl, Bool.false_ne_true⟩

theorem disjoint_alternating (i : Bool) : Disjoint (tail alternating) (tail fun _ ↦ i) := by
  refine disjoint_tail fun n ↦ ?_
  cases i
  · exact ⟨2 * n + 1, by lia, by simp [alternating]⟩
  · exact ⟨2 * n, by lia, by simp [alternating]⟩

theorem tail_alternating_subset : tail alternating ⊆ (⋃ i, tail fun _ ↦ i)ᶜ :=
  fun _ hx h ↦ let ⟨i, hi⟩ := mem_iUnion.1 h
    disjoint_left.1 (disjoint_alternating i) hx hi

/-- The eventually zero and the eventually one sequences in the Cantor set. -/
def data : TwinDense (ℕ → Bool) where
  part i := tail fun _ ↦ i
  disjoint := disjoint_const
  dense_part _ := dense_tail _
  dense_rest := (dense_tail alternating).mono tail_alternating_subset

/-- The Cantor set with the eventually zero and the eventually one sequences declared open. -/
abbrev Space := data.Space

instance : SemiregularSpace (ℕ → Bool) := semiregularSpace_of_regularSpace

instance : Nonempty Space := ⟨data.forget.symm fun _ ↦ false⟩

theorem countable_part (i : Bool) : (data.part i).Countable := countable_tail _

theorem isMeagre_univ : IsMeagre (univ : Set Space) := data.isMeagre_univ countable_part

theorem not_regularSpace : ¬RegularSpace Space := data.not_regularSpace

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace Space :=
  data.not_sigmaCompactSpace countable_part

theorem pseudocompactSpace : PseudocompactSpace Space :=
  data.pseudocompactSpace_iff.2 ⟨fun f ↦
    ⟨(isCompact_range f.continuous).bddAbove, (isCompact_range f.continuous).bddBelow⟩⟩

theorem mk_space : Cardinal.mk Space = Cardinal.continuum := by
  rw [Cardinal.mk_congr data.forget]
  simp

/-- The countable set of eventually constant sequences and
those eventually equal to `alternating`. -/
def points : Set (ℕ → Bool) := tail alternating ∪ ⋃ i, tail fun _ ↦ i

theorem dense_preimage {s : Set (ℕ → Bool)} (hs : Dense s) (h : s ⊆ points) :
    Dense ((↑) ⁻¹' s : Set points) := by
  refine dense_iff_inter_open.2 fun U hU ⟨x, hx⟩ ↦ ?_
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨y, hy, hys⟩ := hs.inter_open_nonempty O hO ⟨x, hx⟩
  exact ⟨⟨y, h hys⟩, hy, hys⟩

/-- The eventually zero and the eventually one sequences in the countable space. -/
def countableData : TwinDense points where
  part i := (↑) ⁻¹' tail fun _ ↦ i
  disjoint := disjoint_const.preimage _
  dense_part i := dense_preimage (dense_tail _) fun _ hx ↦ .inr (mem_iUnion.2 ⟨i, hx⟩)
  dense_rest := (dense_preimage (dense_tail alternating) subset_union_left).mono fun _ hx h ↦
    tail_alternating_subset hx (by simpa only [mem_iUnion, mem_preimage] using h)

/-- The countable analogue of the Cantor set with two dense sets declared open. -/
abbrev CountableSpace := countableData.Space

instance : SemiregularSpace points := semiregularSpace_of_regularSpace

instance instNonemptyPoints : Nonempty points := ⟨⟨alternating, .inl ⟨0, fun _ _ ↦ rfl⟩⟩⟩

instance : Nonempty CountableSpace := instNonemptyPoints.map countableData.forget.symm

theorem countable_points : points.Countable :=
  (countable_tail alternating).union (countable_iUnion fun i ↦ countable_tail fun _ ↦ i)

instance : Countable points :=
  countable_points.to_subtype

instance : Countable CountableSpace :=
  countableData.forget.injective.countable

theorem countable_not_pseudocompactSpace : ¬PseudocompactSpace CountableSpace := by
  rw [countableData.pseudocompactSpace_iff]
  intro _
  obtain ⟨w, hw⟩ : ∃ w, w ∉ points := by
    by_contra! h
    have : Uncountable (ℕ → Bool) :=
      Cardinal.aleph0_lt_mk_iff.1 (by simpa using Cardinal.cantor Cardinal.aleph0)
    exact not_countable_univ ((eq_univ_of_forall h) ▸ countable_points)
  let _ := metrizableSpaceMetric (ℕ → Bool)
  have hpos : ∀ x : points, 0 < dist (x : ℕ → Bool) w := fun x ↦
    dist_pos.2 fun h ↦ hw (h ▸ x.property)
  let f : C(points, ℝ) := ⟨fun x ↦ (dist (x : ℕ → Bool) w)⁻¹,
    (continuous_subtypeVal.dist continuous_const).inv₀ fun x ↦ (hpos x).ne'⟩
  obtain ⟨B, hB⟩ := (PseudocompactSpace.bddAbove_and_bddBelow_range f).1
  have hB0 : 0 < B :=
    (inv_pos.2 (hpos (Classical.arbitrary _))).trans_le (hB ⟨Classical.arbitrary _, rfl⟩)
  obtain ⟨x, hx, hxw⟩ := (dense_tail alternating).exists_dist_lt w (inv_pos.2 hB0)
  have hle : (dist x w)⁻¹ ≤ B := hB ⟨⟨x, .inl hx⟩, rfl⟩
  have hlt : B < (dist x w)⁻¹ :=
    (lt_inv_comm₀ hB0 (hpos ⟨x, .inl hx⟩)).2 (dist_comm w x ▸ hxw)
  exact hlt.not_ge hle

theorem countable_isMeagre_univ : IsMeagre (univ : Set CountableSpace) :=
  countableData.isMeagre_univ fun _ ↦
    (countable_univ (α := CountableSpace)).mono (subset_univ _)

theorem countable_not_regularSpace : ¬RegularSpace CountableSpace :=
  countableData.not_regularSpace

end TopologyByExample.TwinCantor
