/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Theorems.StarClosedSets
public import TopologyByExample.Theorems.Pracompactness
public import TopologyByExample.Theorems.DenseSets

/-!
# A dense interval with ℵ₁ added points

The neighbourhoods of an added point have dense open trace on the
interval. The added points form a closed discrete subspace, while the
open dense interval supplies compact neighbourhoods and selections.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ
open scoped unitInterval

namespace TopologyByExample.DenseIntervalTips

/-- The labels of the added points. -/
abbrev Index := (ℵ₁ : Cardinal.{0}).out

/-- The disjoint union of the two underlying sets. -/
inductive Space
  /-- An interval point. -/
  | old (x : I)
  /-- An added point. -/
  | tip (i : Index)

open Space

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ ∀ i, tip i ∈ U → Dense (old ⁻¹' U)
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ dense_univ⟩
  isOpen_inter U V hu hv := ⟨hu.1.inter hv.1, fun i h ↦
    (hu.2 i h.1).inter_of_isOpen_left (hv.2 i h.2) hu.1⟩
  isOpen_sUnion S h := by
    refine ⟨?_, fun i hi ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (h U hU).1
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hi
    exact ((h U hu).2 i hx).mono (preimage_mono (subset_sUnion_of_mem hu))

instance : Nontrivial Space := ⟨old 0, old 1, fun e ↦ zero_ne_one (old.inj e)⟩

theorem old_injective : Injective old := fun _ _ h ↦ old.inj h

theorem tip_injective : Injective tip := fun _ _ h ↦ tip.inj h

theorem embedding : IsOpenEmbedding old := by
  refine .of_continuous_injective_isOpenMap ⟨fun _ h ↦ h.1⟩ old_injective
    fun U hu ↦ ⟨?_, ?_⟩
  · rwa [old_injective.preimage_image]
  rintro i ⟨x, _, he⟩
  cases he

theorem dense : DenseRange old := by
  intro y
  refine mem_closure_iff.mpr fun U hu hy ↦ ?_
  cases y with
  | old x => exact ⟨old x, hy, mem_range_self x⟩
  | tip i =>
    obtain ⟨x, hx⟩ := (hu.2 i hy).nonempty
    exact ⟨old x, hx, mem_range_self x⟩

instance : T1Space Space where
  t1 z := by
    refine isOpen_compl_iff.mp ?_
    cases z with
    | old x =>
      have he : old ⁻¹' {old x}ᶜ = {x}ᶜ := by ext y; simp
      refine ⟨?_, fun i _ ↦ ?_⟩
      · rw [he]
        exact isClosed_singleton.isOpen_compl
      rw [he]
      exact dense_compl_singleton x
    | tip i =>
      have he : old ⁻¹' {tip i}ᶜ = univ := by ext y; simp
      exact ⟨he.symm ▸ isOpen_univ, fun _ _ ↦ he.symm ▸ dense_univ⟩

theorem open_insert (z : Space) : IsOpen (insert z (range old)) := by
  have he : old ⁻¹' insert z (range old) = univ :=
    eq_univ_of_forall fun x ↦ mem_insert_of_mem _ (mem_range_self x)
  exact ⟨he.symm ▸ isOpen_univ, fun _ _ ↦ he.symm ▸ dense_univ⟩

/-- The added points. -/
def extra := (range old)ᶜ

theorem extra_eq : extra = range tip := by
  ext z
  cases z <;> simp [extra]

theorem closed_extra : IsClosed extra := embedding.isOpen_range.isClosed_compl

theorem discrete_extra : IsDiscrete extra := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun y hy ↦ ⟨_, open_insert y, ?_⟩
  ext z
  simp only [extra, mem_inter_iff, mem_insert_iff, mem_compl_iff, mem_singleton_iff] at *
  grind

theorem mk_extra : #extra = ℵ₁ := by
  rw [extra_eq, mk_range_eq _ tip_injective]
  exact mk_out _

theorem cardinality : #Space = 𝔠 := by
  have he : range old ∪ extra = univ := union_compl_self _
  refine le_antisymm ?_ (mk_unitInterval.symm.le.trans (mk_le_of_injective old_injective))
  rw [← mk_univ (α := Space), ← he]
  refine (mk_union_le _ _).trans (add_le_of_le aleph0_le_continuum ?_ ?_)
  · rw [mk_range_eq _ old_injective, mk_unitInterval]
  rw [mk_extra]
  exact aleph_one_le_continuum

theorem not_countableExtent : ¬∀ s : Set Space, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  intro h
  have he := (countableExtent_iff.mp h _ closed_extra discrete_extra).le_aleph0
  rw [mk_extra] at he
  exact aleph0_lt_aleph_one.not_ge he

instance : SeparableSpace Space := dense.separableSpace embedding.continuous

instance : WeaklyLocallyCompactSpace Space where
  exists_compact_mem_nhds z := ⟨_, (isCompact_range embedding.continuous).insert z,
    (open_insert z).mem_nhds (mem_insert _ _)⟩

theorem countablyPracompact : CountablyPracompactSpace Space :=
  CountablyPracompactSpace.of_countablyCompact.dense_image embedding.continuous dense

theorem selectivelySequentiallyPseudocompact : SelectivelySequentiallyPseudocompactSpace Space :=
  SelectivelySequentiallyPseudocompactSpace.of_seqCompact.dense_image embedding.continuous dense

theorem crowded_interval : ¬ HasIsolatedPoint I := by
  rintro ⟨x, hx⟩
  exact dense_compl_singleton_iff_not_open.mp (dense_compl_singleton x) hx

theorem nonempty_index : Nonempty Index :=
  mk_ne_zero_iff.mp (by rw [show #Index = ℵ₁ from mk_out _]; exact (aleph_pos _).ne')

theorem not_gdeltaPoints : ¬ ∀ y : Space, IsGδ ({y} : Set Space) := by
  intro h
  obtain ⟨i⟩ := nonempty_index
  obtain ⟨U, hu, he⟩ := (h (tip i)).eq_iInter_nat
  have hm (n) : tip i ∈ U n := mem_iInter.mp (he.subset (mem_singleton _)) n
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen (fun n ↦ (hu n).1)
    (fun n ↦ (hu n).2 i (hm n))).nonempty
  have : old x = tip i := he.symm.subset <| mem_iInter.mpr fun n ↦ mem_iInter.mp hx n
  cases this

end TopologyByExample.DenseIntervalTips
