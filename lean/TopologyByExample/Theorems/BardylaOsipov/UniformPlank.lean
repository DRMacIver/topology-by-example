/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.Theorems.BardylaOsipov.Eventual
import Mathlib.Topology.Order.Completion

/-!
# One deleted plank for all targets of bounded pseudocharacter

For infinite κ take the plank of lengths κ⁺⁺ and κ⁺⁺⁺. Continuity at
the top of each column forces eventual equality to its endpoint value.
There are fewer columns than the cofinality of the right edge.

Adapted from the plank construction in `Plank.lean`, whose original proof was written
by Claude (Anthropic's AI model) working under Lucas Wiman's direction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Cardinal Order

namespace TopologyByExample.BardylaOsipov

open Cardinals

variable {κ : Cardinal.{0}} {M N : Type} [CompleteLinearOrder M] [CompleteLinearOrder N]

/-- Suprema in the longer order bound the thresholds of neighbourhoods. -/
theorem bddAbove_of_supLtTop {ι : Type} (h : SupLtTop M ι) (v : ι → Iio (⊤ : M)) :
    BddAbove (range v) := by
  refine ⟨⟨⨆ i, (v i).val, h _ fun i ↦ (v i).property⟩, ?_⟩
  rintro _ ⟨i, rfl⟩
  exact le_iSup (fun j ↦ (v j).val) i

private theorem proj_lt_top {X : Type} (h : ∀ {ι : Type}, #ι ≤ κ → SupLtTop M ι)
    (f : X → M) {s : Set X} (hs : #s ≤ κ) : sSup (f '' s ∩ Iio ⊤) < ⊤ := by
  rw [sSup_eq_iSup']
  exact h ((mk_le_mk_of_subset inter_subset_left).trans (mk_image_le.trans hs)) _
    fun i ↦ i.property.2

variable [TopologicalSpace M] [TopologicalSpace N] [OrderTopology M] [OrderTopology N]

/-- Bounded nonterminal projections give κ-boundedness of the deleted plank. -/
theorem kappaBounded_plank (hM : ∀ {ι : Type}, #ι ≤ κ → SupLtTop M ι)
    (hN : ∀ {ι : Type}, #ι ≤ κ → SupLtTop N ι) : KappaBounded κ (Plank M N) :=
  fun s hs ↦ compact_closure_plank s (proj_lt_top hM _ hs) (proj_lt_top hN _ hs)

/-- The common tail value along the two edges of the deleted plank,
uniformly for T₁ targets of bounded pseudocharacter. -/
theorem plank_eventually_eq_of_pseudocharacter [Nontrivial M] [Nontrivial N]
    (hκ : ℵ₀ ≤ κ) (hlimM : TopIsLimit M) (hlimN : TopIsLimit N)
    (hM : ∀ {ι : Type}, #ι ≤ succ κ → SupLtTop M ι)
    (hN : ∀ {ι : Type}, #ι ≤ κ → SupLtTop N ι) (hNM : SupLtTop N (Iio (⊤ : M)))
    {R : Type} [TopologicalSpace R] [T1Space R] (hR : pseudocharacter R ≤ κ)
    {g : Plank M N → R} (hg : Continuous g) :
    ∃ y, (∀ᶠ p in topFilter M N, g p = y) ∧ (∀ᶠ p in rightFilter M N, g p = y) := by
  obtain ⟨y, hy⟩ := eventually_const_of_pseudocharacter hκ hM hR
    (hg.comp ((continuous_subtypeVal.prodMk continuous_const).subtype_mk _ :
      Continuous fun x : Iio (⊤ : M) ↦ colPt (N := N) x ⊤))
  have hcol (x : Iio (⊤ : M)) :
      ∃ i : Iio (⊤ : N), ∀ j ≥ i, g (colPt x j.val) = g (colPt x ⊤) :=
    eventually_atTop.1 (eventually_eq_of_tendsto hκ
      (fun {_} h ↦ bddAbove_of_supLtTop (hN h)) hR
      (((hg.comp (continuous_colPt x)).tendsto ⊤).comp (tendsto_val_atTop hlimN)))
  choose i hi using hcol
  obtain ⟨b, hb⟩ := bddAbove_of_supLtTop hNM i
  refine ⟨y, hy, eventually_map.2 (eventually_atTop.2 ⟨b, fun η hη ↦ ?_⟩)⟩
  have t : Tendsto (fun x : Iio (⊤ : M) ↦ g (rowPt η x.val)) atTop (𝓝 (g (rowPt η ⊤))) :=
    ((hg.comp (continuous_rowPt η)).tendsto ⊤).comp (tendsto_val_atTop hlimM)
  refine (tendsto_const_nhds_iff.mp (t.congr' ?_)).symm
  exact hy.mono fun x hx ↦ (hi x η ((hb (mem_range_self _)).trans hη)).trans hx

/-- There is a κ-bounded regular T₁ plank with two disjoint closed edges
that agree eventually for every continuous map into any T₁ target of
pseudocharacter at most κ. -/
noncomputable def uniformPlank (hκ : ℵ₀ ≤ κ) :
    Σ' (Y : Type) (_ : TopologicalSpace Y) (T K : Set Y) (FT FK : Filter Y),
      T1Space Y ∧ RegularSpace Y ∧ KappaBounded κ Y ∧ IsClosed T ∧ IsClosed K ∧ Disjoint T K ∧
      FT.NeBot ∧ FK.NeBot ∧ FT ≤ 𝓟 T ∧ FK ≤ 𝓟 K ∧
      ∀ (R : Type) [TopologicalSpace R] [T1Space R], pseudocharacter R ≤ κ →
        ∀ g : Y → R, Continuous g → ∃ y, (∀ᶠ p in FT, g p = y) ∧ (∀ᶠ p in FK, g p = y) := by
  set μ := succ (succ κ)
  set ν := succ μ
  have hμ : μ.IsRegular := isRegular_succ (hκ.trans (le_succ _))
  have hν : ν.IsRegular := isRegular_succ hμ.aleph0_le
  have : Nonempty μ.ord.ToType := nonempty_ord_toType hμ.ne_zero
  have : Nonempty ν.ord.ToType := nonempty_ord_toType hν.ne_zero
  have := noMaxOrder_toType hμ
  have := noMaxOrder_toType hν
  let : OrderBot μ.ord.ToType := WellFoundedLT.toOrderBot _
  let : OrderBot ν.ord.ToType := WellFoundedLT.toOrderBot _
  let := WellFoundedLT.conditionallyCompleteLinearOrderBot μ.ord.ToType
  let := WellFoundedLT.conditionallyCompleteLinearOrderBot ν.ord.ToType
  let : TopologicalSpace (WithTop μ.ord.ToType) := Preorder.topology _
  let : TopologicalSpace (WithTop ν.ord.ToType) := Preorder.topology _
  have : OrderTopology (WithTop μ.ord.ToType) := ⟨rfl⟩
  have : OrderTopology (WithTop ν.ord.ToType) := ⟨rfl⟩
  have hM : ∀ {ι : Type}, #ι ≤ succ κ → SupLtTop (WithTop μ.ord.ToType) ι :=
    fun {_} h ↦ supLtTop_withTop (bddAbove_range_toType hμ (h.trans_lt (lt_succ _)))
  have hN : ∀ {ι : Type}, #ι ≤ κ → SupLtTop (WithTop ν.ord.ToType) ι :=
    fun {_} h ↦ supLtTop_withTop (bddAbove_range_toType hν
      (((h.trans (le_succ _)).trans (le_succ _)).trans_lt (lt_succ _)))
  have hNM : SupLtTop (WithTop ν.ord.ToType) (Iio (⊤ : WithTop μ.ord.ToType)) :=
    supLtTop_withTop (bddAbove_range_toType hν
      ((mk_Iio_top_withTop_le.trans (mk_ord_toType μ).le).trans_lt (lt_succ μ)))
  refine ⟨Plank (WithTop μ.ord.ToType) (WithTop ν.ord.ToType), inferInstance, topEdge _ _,
    rightEdge _ _, topFilter _ _, rightFilter _ _, inferInstance, inferInstance,
    kappaBounded_plank (fun {_} h ↦ hM (h.trans (le_succ _))) hN, isClosed_topEdge _ _,
    isClosed_rightEdge _ _, disjoint_topEdge_rightEdge _ _, inferInstance, inferInstance,
    topFilter_le _ _, rightFilter_le _ _, fun R _ _ hR g hg ↦ ?_⟩
  exact plank_eventually_eq_of_pseudocharacter hκ topIsLimit_withTop topIsLimit_withTop
    hM hN hNM hR hg

end TopologyByExample.BardylaOsipov
