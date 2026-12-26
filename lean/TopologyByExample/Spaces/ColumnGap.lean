/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwoSidedGapProperties
public import Mathlib.Data.Nat.Pairing

/-!
# Adjoining countably many column limits to a two-sided gap space

Pairing identifies the natural points with an array. Assume every layer
has finite intersection with each column. We adjoin the limit of each
column. The old subspace remains open and dense, and the convergent
sequences are clopen.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ColumnGap

/-- The heights of points of a set in column n. -/
def sectionAt (A : Set ℕ) (n : ℕ) : Set ℕ := Nat.pair n ⁻¹' A

/-- A two-sided gap whose layers have finite sections in each column. -/
structure Data where
  /-- The original gap. -/
  gap : TwoSidedGap.Data
  /-- Each column meets each layer in a finite set. -/
  finite : ∀ s a n, (sectionAt (gap.layer s a) n).Finite

namespace Data

variable (C : Data)

/-- Coverage permits a column or a layer increment to catch the infinite set. -/
def Covers : Prop :=
  ∀ D : Set ℕ, D.Infinite → (∃ n, (sectionAt D n).Infinite) ∨
    ∃ s a, (D ∩ (C.gap.layer s a \ C.gap.layer s ⊥)).Infinite

/-- Add a limit point for each column. -/
inductive Space (C : Data)
  /-- A point of the original gap space. -/
  | base : C.gap.Space → Space C
  /-- The limit of one column. -/
  | limit : ℕ → Space C

/-- The original open subspace. -/
abbrev old : C.gap.Space → C.Space := Space.base

/-- The new limits. -/
abbrev tip : ℕ → C.Space := Space.limit

/-- The isolated natural points. -/
abbrev pt (k : ℕ) : C.Space := C.old (C.gap.pt k)

/-- The natural points in a column. -/
abbrev col (n m : ℕ) : C.Space := C.pt (Nat.pair n m)

instance : Nontrivial C.Space := ⟨C.tip 0, C.pt 0, by nofun⟩

instance : TopologicalSpace C.Space where
  IsOpen U := IsOpen (C.old ⁻¹' U) ∧ ∀ n, C.tip n ∈ U → ∀ᶠ m in atTop, C.col n m ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ Eventually.of_forall fun _ ↦ mem_univ _⟩
  isOpen_inter _ _ hu hv := ⟨hu.1.inter hv.1, fun n h ↦ (hu.2 n h.1).and (hv.2 n h.2)⟩
  isOpen_sUnion U h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_iUnion fun V ↦ isOpen_iUnion fun hv ↦ (h V hv).1
    rintro n ⟨V, hv, hn⟩
    exact ((h V hv).2 n hn).mono fun _ hm ↦ mem_sUnion_of_mem hm hv

/-- The original space embeds as an open subspace. -/
theorem isOpenEmbedding_old : IsOpenEmbedding C.old := by
  have hinj : Function.Injective C.old := fun _ _ h ↦ Space.base.inj h
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.1) hinj ?_
  intro U hu
  refine ⟨by rwa [preimage_image_eq _ hinj], ?_⟩
  rintro n ⟨_, _, he⟩
  cases he

/-- A relatively closed subset meeting each column finitely remains closed. -/
theorem isClosed_old_image {S : Set C.gap.Space} (hs : IsClosed S)
    (hf : ∀ n, (sectionAt (C.gap.pt ⁻¹' S) n).Finite) : IsClosed (C.old '' S) := by
  apply isOpen_compl_iff.mp
  refine ⟨by rwa [preimage_compl, preimage_image_eq _ C.isOpenEmbedding_old.injective,
    isOpen_compl_iff], ?_⟩
  intro n _
  rw [← Nat.cofinite_eq_atTop]
  refine (hf n).eventually_cofinite_notMem.mono fun m hm h ↦ ?_
  obtain ⟨x, hx, he⟩ := h
  cases C.isOpenEmbedding_old.injective he
  exact hm hx

/-- A neighbourhood of a limit obtained by omitting an initial segment. -/
def tail (n k : ℕ) : Set C.Space := insert (C.tip n) (C.col n '' Ici k)

/-- Membership of a column limit in a tail. -/
theorem tip_mem_tail {i n k : ℕ} : C.tip i ∈ C.tail n k ↔ i = n := by
  constructor
  · rintro (h | ⟨_, _, h⟩)
    · exact Space.limit.inj h
    cases h
  rintro rfl
  exact mem_insert _ _

/-- Membership of a natural point in a tail. -/
theorem col_mem_tail {i m n k : ℕ} : C.col i m ∈ C.tail n k ↔ i = n ∧ k ≤ m := by
  constructor
  · rintro (h | ⟨j, hj, h⟩)
    · cases h
    obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp
      (TwoSidedGap.Data.Space.point.inj (Space.base.inj h))
    exact ⟨rfl, hj⟩
  rintro ⟨rfl, hm⟩
  exact .inr ⟨m, hm, rfl⟩

/-- A column tail is open. -/
theorem isOpen_tail (n k : ℕ) : IsOpen (C.tail n k) := by
  constructor
  · rintro s a _ (h | ⟨m, _, h⟩) <;> cases h
  intro i hi
  exact (eventually_ge_atTop k).mono fun _ hm ↦ C.col_mem_tail.mpr ⟨C.tip_mem_tail.mp hi, hm⟩

/-- A column tail is closed by finiteness of the layer sections. -/
theorem isClosed_tail (n k : ℕ) : IsClosed (C.tail n k) := by
  apply isOpen_compl_iff.mp
  constructor
  · intro s a ha _
    have hf := (C.finite s a n).image (Nat.pair n)
    refine ⟨⊥, ha, hf.toFinset, ?_⟩
    rintro x hx (h | ⟨m, _, h⟩)
    · cases h
    cases Space.base.inj h
    obtain ⟨hm, _, hF⟩ := C.gap.pt_mem_block.mp hx
    exact hF (hf.mem_toFinset.mpr ⟨m, hm, rfl⟩)
  intro i h
  exact Eventually.of_forall fun _ hm ↦ h (C.tip_mem_tail.mpr (C.col_mem_tail.mp hm).1)

/-- The tails give a countable local base at each new point. -/
theorem nhds_basis_tip (n : ℕ) :
    (𝓝 (C.tip n)).HasBasis (fun _ : ℕ ↦ True) (C.tail n) := by
  rw [hasBasis_iff]
  intro U
  constructor
  · intro hu
    obtain ⟨V, hVU, hV, hv⟩ := mem_nhds_iff.mp hu
    obtain ⟨k, hk⟩ := eventually_atTop.1 (hV.2 n hv)
    refine ⟨k, trivial, ?_⟩
    rintro x (rfl | ⟨m, hm, rfl⟩)
    · exact hVU hv
    exact hVU (hk m hm)
  rintro ⟨k, _, hk⟩
  exact mem_of_superset ((C.isOpen_tail n k).mem_nhds (mem_insert _ _)) hk

/-- Each column converges to its assigned limit. -/
theorem tendsto_col (n : ℕ) : Tendsto (C.col n) atTop (𝓝 (C.tip n)) := by
  refine (C.nhds_basis_tip n).tendsto_right_iff.mpr fun k _ ↦ ?_
  exact (eventually_ge_atTop k).mono fun _ hm ↦ C.col_mem_tail.mpr ⟨rfl, hm⟩

/-- A column with its limit is compact. -/
theorem isCompact_column (n : ℕ) : IsCompact (C.tail n 0) := by
  have hz : Ici (0 : ℕ) = univ := eq_univ_of_forall Nat.zero_le
  simpa only [tail, hz, image_univ] using (C.tendsto_col n).isCompact_insert_range

instance : FirstCountableTopology C.Space where
  nhds_generated_countable x := by
    cases x with
    | base p =>
      rw [← C.isOpenEmbedding_old.map_nhds_eq p]
      infer_instance
    | limit n => exact (C.nhds_basis_tip n).isCountablyGenerated

instance : WeaklyLocallyCompactSpace C.Space where
  exists_compact_mem_nhds x := by
    cases x with
    | base p =>
      obtain ⟨K, hk, hp⟩ := exists_compact_mem_nhds p
      exact ⟨_, hk.image C.isOpenEmbedding_old.continuous,
        C.isOpenEmbedding_old.image_mem_nhds.mpr hp⟩
    | limit n => exact ⟨_, C.isCompact_column n, (C.isOpen_tail n 0).mem_nhds (mem_insert _ _)⟩

/-- The new copy of each natural point remains isolated. -/
theorem isOpen_pt (n : ℕ) : IsOpen {C.pt n} := by
  simpa only [image_singleton] using C.isOpenEmbedding_old.isOpenMap _ (C.gap.isOpen_pt n)

instance : T1Space C.Space where
  t1 x := by
    cases x with
    | base p =>
      rw [← image_singleton (f := C.old)]
      refine C.isClosed_old_image isClosed_singleton fun n ↦ ?_
      have hi : Function.Injective (C.gap.pt ∘ Nat.pair n) :=
        fun _ _ e ↦ (Nat.pair_eq_pair.mp (TwoSidedGap.Data.Space.point.inj e)).2
      exact (finite_singleton p).preimage (f := C.gap.pt ∘ Nat.pair n) hi.injOn
    | limit n =>
      apply isOpen_compl_iff.mp
      have h : C.old ⁻¹' {C.tip n} = ∅ := by
        rw [eq_empty_iff_forall_notMem]
        intro p hp
        cases mem_singleton_iff.mp hp
      refine ⟨by rw [preimage_compl, h, compl_empty]; exact isOpen_univ, ?_⟩
      exact fun _ _ ↦ Eventually.of_forall fun _ e ↦ by cases mem_singleton_iff.mp e

/-- The old clopen blocks remain clopen. -/
theorem isClopen_block (s : Bool) (a b : OmegaOne) (F : Finset ℕ) :
    IsClopen (C.old '' C.gap.block s a b F) := by
  refine ⟨C.isClosed_old_image (C.gap.isClosed_block s a b F) ?_,
    C.isOpenEmbedding_old.isOpenMap _ (C.gap.isOpen_block s a b F)⟩
  exact fun n ↦ (C.finite s a n).subset fun _ h ↦ (C.gap.pt_mem_block.mp h).1

instance : ZeroDimensionalSpace C.Space := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_
  intro x U hx hU
  have isolated (z : C.Space) (hz : z ∈ U) (ho : IsOpen {z}) :
      ∃ V : Set C.Space, IsClopen V ∧ z ∈ V ∧ V ⊆ U :=
    ⟨{z}, ⟨isClosed_singleton, ho⟩, rfl, singleton_subset_iff.mpr hz⟩
  cases x with
  | limit n =>
    obtain ⟨k, _, hk⟩ := (C.nhds_basis_tip n).mem_iff.mp (hU.mem_nhds hx)
    exact ⟨_, ⟨C.isClosed_tail n k, C.isOpen_tail n k⟩, mem_insert _ _, hk⟩
  | base y =>
    cases y with
    | point n => exact isolated _ hx (C.isOpen_pt n)
    | index s a =>
      rcases (bot_le : ⊥ ≤ a).eq_or_lt with rfl | ha
      · apply isolated _ hx
        simpa only [image_singleton] using
          C.isOpenEmbedding_old.isOpenMap _ (C.gap.isOpen_bottom s)
      obtain ⟨b, hb, F, hF⟩ := hU.1 s a ha hx
      exact ⟨_, C.isClopen_block s a b F,
        mem_image_of_mem _ (C.gap.edge_mem_block.mpr ⟨rfl, hb, le_rfl⟩),
        image_subset_iff.mpr hF⟩

/-- The old natural points and the two bottom ordinal points are dense. -/
theorem dense_isolated :
    Dense (range C.pt ∪ range (fun s ↦ C.old (C.gap.edge s ⊥))) := by
  apply dense_iff_inter_open.mpr
  rintro U hu ⟨x, hx⟩
  cases x with
  | limit n =>
    obtain ⟨m, hm⟩ := (hu.2 n hx).exists
    exact ⟨_, hm, .inl ⟨Nat.pair n m, rfl⟩⟩
  | base p =>
    obtain ⟨y, hy, h⟩ := dense_iff_inter_open.mp C.gap.dense_isolated _ hu.1 ⟨p, hx⟩
    refine ⟨C.old y, hy, ?_⟩
    rcases h with (⟨n, rfl⟩ | ⟨s, rfl⟩)
    · exact .inl ⟨n, rfl⟩
    exact .inr ⟨s, rfl⟩

instance : SeparableSpace C.Space :=
  ⟨⟨_, (countable_range _).union (countable_range _), C.dense_isolated⟩⟩

/-- Adjoining countably many limits preserves cardinality ℵ₁. -/
theorem cardinality : Cardinal.mk C.Space = Cardinal.aleph 1 := by
  let e : C.Space ≃ ℕ ⊕ C.gap.Space :=
    { toFun := fun
        | .limit n => .inl n
        | .base p => .inr p
      invFun := Sum.elim C.tip C.old
      left_inv := by rintro (p | n) <;> rfl
      right_inv := by rintro (n | p) <;> rfl }
  rw [Cardinal.mk_congr e, Cardinal.mk_sum, C.gap.cardinality, Cardinal.mk_nat]
  simp only [Cardinal.lift_id]
  rw [Cardinal.add_eq_right (Cardinal.aleph0_le_aleph _) (Cardinal.aleph0_le_aleph _)]

end Data
end TopologyByExample.ColumnGap
