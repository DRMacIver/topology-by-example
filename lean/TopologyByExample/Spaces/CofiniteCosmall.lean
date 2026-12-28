/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalDiscreteTest
public import TopologyByExample.Theorems.CompletelyBaire
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import Mathlib.Order.Filter.Cocardinal
public import Mathlib.Analysis.Real.Cardinality

/-!
# Cofinite and co-small traces of nonempty open sets

The cofinite part supplies decreasing compact saturated sets with
empty intersection. The larger part supplies both Baireness and
uncountable closed discrete subsets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.CofiniteCosmall

/-- A countably infinite set together with the power set of the reals. -/
inductive Space
  /-- A point in the cofinite part. -/
  | core : ℕ → Space
  /-- A point in the larger part. -/
  | outer : Set ℝ → Space

open Space

instance : Nontrivial Space := ⟨core 0, outer ∅, by simp⟩

/-- On the larger part nonempty open sets omit at most continuum many points. -/
abbrev large := cocardinal (Set ℝ) (isRegular_succ aleph0_le_continuum)

private instance : CountableInterFilter large :=
  CardinalInterFilter.toCountableInterFilter large (Order.lt_succ_iff.mpr aleph0_le_continuum)

private instance : large.NeBot := by
  apply forall_mem_nonempty_iff_neBot.mp
  intro S hs
  by_contra h
  have hm := mem_cocardinal.mp hs
  rw [not_nonempty_iff_eq_empty.mp h, compl_empty, mk_univ, mk_set, mk_real,
    Order.lt_succ_iff] at hm
  exact (cantor _).not_ge hm

instance : TopologicalSpace Space where
  IsOpen U := U.Nonempty → core ⁻¹' U ∈ cofinite ∧ outer ⁻¹' U ∈ large
  isOpen_univ _ := ⟨univ_mem, univ_mem⟩
  isOpen_inter _ _ hu hv hn := by
    obtain ⟨a, b⟩ := hu (hn.mono inter_subset_left)
    obtain ⟨c, d⟩ := hv (hn.mono inter_subset_right)
    exact ⟨inter_mem a c, inter_mem b d⟩
  isOpen_sUnion S hs := by
    rintro ⟨x, U, hu, hx⟩
    obtain ⟨a, b⟩ := hs U hu ⟨x, hx⟩
    exact ⟨mem_of_superset a (preimage_mono (subset_sUnion_of_mem hu)),
      mem_of_superset b (preimage_mono (subset_sUnion_of_mem hu))⟩

instance : T1Space Space where
  t1 x := by
    refine isOpen_compl_iff.mp fun _ ↦ ?_
    rw [preimage_compl, preimage_compl]
    exact ⟨((finite_singleton x).preimage
      (show Injective core from fun _ _ ↦ core.inj).injOn).compl_mem_cofinite,
      ((finite_singleton x).preimage
      (show Injective outer from fun _ _ ↦ outer.inj).injOn).compl_mem_cocardinal⟩

instance : PreirreducibleSpace Space where
  isPreirreducible_univ _ _ hu hv hn hm := by
    obtain ⟨d, hd, he⟩ := Filter.nonempty_of_mem (inter_mem
      (hu (hn.mono inter_subset_right)).2 (hv (hm.mono inter_subset_right)).2)
    exact ⟨outer d, trivial, hd, he⟩

instance : BaireSpace Space where
  baire_property U ho hd := by
    have h : outer ⁻¹' (⋂ n, U n) ∈ large := by
      rw [preimage_iInter]
      exact countable_iInter_mem.mpr fun n ↦ (ho n (hd n).nonempty).2
    refine dense_iff_inter_open.mpr fun V hv hn ↦ ?_
    obtain ⟨d, hd, he⟩ := Filter.nonempty_of_mem (inter_mem (hv hn).2 h)
    exact ⟨outer d, hd, he⟩

/-- Every subset of a proper closed set is closed. -/
theorem discrete_of_closed {F : Set Space} (hf : IsClosed F) (h : F ≠ univ) :
    IsDiscrete F := by
  obtain ⟨a, b⟩ := hf.isOpen_compl (nonempty_compl.mpr h)
  refine isDiscrete_iff_forall_mem_exists_isClosed.mpr fun S hs ↦
    ⟨S, isOpen_compl_iff.mp (fun _ ↦ ?_), inter_eq_left.mpr hs⟩
  exact ⟨mem_of_superset a (preimage_mono (compl_subset_compl.mpr hs)),
    mem_of_superset b (preimage_mono (compl_subset_compl.mpr hs))⟩

/-- All closed subspaces are Baire. -/
theorem completelyBaire : CompletelyBaire Space := by
  intro F hf
  by_cases he : F = univ
  · subst F
    exact isOpen_univ.isOpenEmbedding_subtypeVal.baireSpace
  have := (discrete_of_closed hf he).to_subtype
  exact CompletelyBaire.of_scattered.baire

/-- Every nowhere dense set has proper closed discrete closure. -/
theorem nodec : NodecSpace Space := by
  intro A ha
  have h : closure A ≠ univ := by
    intro he
    rw [IsNowhereDense, he, interior_univ] at ha
    exact univ_nonempty.ne_empty ha
  exact isClosed_of_subset_discrete_closed subset_closure
    (discrete_of_closed isClosed_closure h) isClosed_closure

/-- Every uncountable set contains a closed discrete subset of size ℵ₁. -/
theorem smallDiagonal : SmallDiagonal Space := by
  apply SmallDiagonal.of_closedDiscrete
  intro S hu
  have he : ¬ (outer ⁻¹' S).Countable := by
    intro hc
    refine hu (((countable_range core).union (hc.image outer)).mono ?_)
    rintro (n | d) hp
    · exact .inl (mem_range_self _)
    exact .inr ⟨d, hp, rfl⟩
  have hb : #((ℵ₁).ord.ToType) ≤ #(outer ⁻¹' S) := by
    rw [mk_ord_toType, aleph_one_le_iff]
    exact lt_of_not_ge fun hc ↦ he (le_aleph0_iff_set_countable.mp hc)
  obtain ⟨f⟩ := hb
  let g := Subtype.val ∘ f
  have hi : Injective g := Subtype.val_injective.comp f.injective
  have hc : #(range g) = ℵ₁ := (mk_range_eq g hi).trans (mk_ord_toType _)
  have hO : Injective outer := fun _ _ ↦ outer.inj
  let D := outer '' range g
  have hm : IsClosed D := by
    refine isOpen_compl_iff.mp fun _ ↦ ⟨mem_of_superset univ_mem ?_, ?_⟩
    · rintro n _ ⟨_, _, h⟩
      cases h
    rw [preimage_compl, show outer ⁻¹' D = range g from preimage_image_eq _ hO]
    exact compl_mem_cocardinal_of_card_lt
      (Order.lt_succ_iff.mpr (hc.le.trans aleph_one_le_continuum))
  have hn : D ≠ univ := fun h ↦ by
    obtain ⟨_, _, he⟩ := h.symm.subset (mem_univ (core 0))
    cases he
  refine ⟨D, image_subset_iff.mpr (range_subset_iff.mpr fun i ↦ (f i).property),
    discrete_of_closed hm hn, hm, fun hd ↦ ?_⟩
  have hcount := countable_of_injective_of_countable_image hO.injOn hd
  exact aleph0_lt_aleph_one.not_ge (hc.symm.trans_le hcount.le_aleph0)

private theorem compact_tail (k : ℕ) : IsCompact (core '' Ici k) := by
  have ht : Tendsto core cofinite (𝓝 (core k)) := by
    intro U hu
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    exact mem_of_superset (ho ⟨_, hx⟩).1 (preimage_mono hv)
  have hc := (ht.comp (Subtype.val_injective (p := (· ∈ Ici k))).tendsto_cofinite
    ).isCompact_insert_range_of_cofinite
  change IsCompact (core '' {x | k ≤ x})
  simpa [range_comp, insert_eq_of_mem (mem_image_of_mem core (self_mem_Ici : k ∈ Ici k))] using hc

/-- Tails of the cofinite part have empty intersection. -/
theorem not_wellFiltered : ¬ WellFilteredSpace Space := by
  intro h
  let K (k : ℕ) := core '' Ici k
  have hd : DirectedOn (· ⊇ ·) (range K) := by
    rintro _ ⟨k, rfl⟩ _ ⟨l, rfl⟩
    exact ⟨K (max k l), mem_range_self _, image_mono (Ici_subset_Ici.mpr (le_max_left _ _)),
      image_mono (Ici_subset_Ici.mpr (le_max_right _ _))⟩
  have hm : ⋂₀ range K ⊆ ∅ := by
    intro x hx
    obtain ⟨k, _, rfl⟩ := hx _ (mem_range_self 0)
    obtain ⟨j, hj, he⟩ := hx _ (mem_range_self (k + 1))
    exact Nat.not_succ_le_self _ (le_trans hj (core.inj he).le)
  obtain ⟨_, ⟨k, rfl⟩, he⟩ := h.exists_subset_of_sInter_subset (range K)
    (range_nonempty _) hd (by
      rintro _ ⟨k, rfl⟩
      exact ⟨compact_tail k, SmythPowerdomain.isSaturated_of_t1Space _⟩) ∅ isOpen_empty hm
  exact he (mem_image_of_mem core (self_mem_Ici : k ∈ Ici k))

end TopologyByExample.CofiniteCosmall
