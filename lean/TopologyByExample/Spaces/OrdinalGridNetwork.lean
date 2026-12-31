/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalGridTests
public import TopologyByExample.Theorems.NetworkValues

/-!
# A countable network on the ordinal grid

The grid points are a continuous image of a countable stack of
Cantor spaces. On the ordinal part, use the auxiliary labelling
to obtain a second-countable source.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace Topology Filter Cardinal

namespace TopologyByExample.OrdinalGrid

noncomputable section

theorem cell_continuous : Continuous cell := by
  refine continuous_prod_of_discrete_left.mpr fun n ↦ ?_
  let f : Label → Space := fun y ↦ cell (n, y)
  have hf : Function.Injective f := fun _ _ h ↦ congrArg Prod.snd (cell_inj h)
  change Continuous f
  apply presentation.continuous
  intro i
  by_cases he : i = Sum.inl n
  · subst i
    have he : f ⁻¹' block (.inl n) = Set.univ :=
      eq_univ_of_forall fun _ ↦ mem_horizontal.mpr rfl
    rw [he]
    exact isClosed_univ
  have hi : (block i ∩ block (.inl n)).Finite := presentation.small he
  exact ((hi.preimage hf.injOn).subset fun _ hx ↦ ⟨hx, mem_horizontal.mpr rfl⟩).isClosed

/-- The labelling identifies the ordinal part with a set in Cantor space. -/
def codes := Equiv.ofInjective label label.injective

private theorem base_continuous : Continuous (base ∘ codes.symm) := by
  have hf : Function.Injective (base ∘ codes.symm) := base_inj.comp codes.symm.injective
  apply presentation.continuous
  rintro (n | y | x)
  · have he : (base ∘ codes.symm) ⁻¹' horizontal n = ∅ := by
      refine eq_empty_of_forall_notMem fun a ↦ ?_
      rintro ⟨z, -, hz⟩
      exact cell_ne_base z _ hz
    rw [block, he]
    exact isClosed_empty
  · obtain ⟨C, hc, he⟩ := (ord_good y).2.2
    have he' : (base ∘ codes.symm) ⁻¹' vertical y =
        (Subtype.val : range label → Label) ⁻¹' C := by
      ext a
      change base (codes.symm a) ∈ vertical y ↔ a.val ∈ C
      rw [base_mem_vertical, he]
      change (codes (codes.symm a)).val ∈ C ↔ _
      rw [Equiv.apply_symm_apply]
    rw [block, he']
    exact hc.preimage continuous_subtypeVal
  · exact ((finite_singleton x).preimage hf.injOn).isClosed

/-- The grid has a countable network. -/
theorem network : CountableNetwork Space := by
  let f : range label ⊕ Unit → Space := Sum.elim (base ∘ codes.symm) fun _ ↦ top
  have hf : Continuous f := continuous_sum_dom.mpr ⟨base_continuous, continuous_const⟩
  apply CountableNetwork.of_two_pieces hf cell_continuous
  refine eq_univ_of_forall fun x ↦ ?_
  rcases cases x with rfl | ⟨a, rfl⟩ | ⟨z, rfl⟩
  · exact .inl ⟨.inr (), rfl⟩
  · refine .inl ⟨.inl (codes a), ?_⟩
    exact congrArg base (codes.symm_apply_apply a)
  · exact .inr (mem_range_self _)

/-- Each basic closed block contains only countably many of the ordinals. -/
private theorem countable_block (i : Index) : (base ⁻¹' block i).Countable := by
  rcases i with (n | y | x)
  · refine countable_empty.mono ?_
    rintro a ⟨z, -, hz⟩
    exact (cell_ne_base z a hz).elim
  · exact (ord_good y).1.mono fun _ h ↦ base_mem_vertical.mp h
  · exact (countable_singleton x).preimage base_inj

/-- Each nonempty open set contains all but countably many ordinals. -/
theorem large {U : Set Space} (hu : IsOpen U) (hn : U.Nonempty) :
    (base ⁻¹' U)ᶜ.Countable := by
  obtain ⟨F, hf, -, hs⟩ := presentation.basic hu hn.choose_spec
  refine (hf.countable.biUnion fun i _ ↦ countable_block i).mono ?_
  intro a ha
  obtain ⟨i, hi, he⟩ := mem_iUnion₂.mp (hs ha)
  exact mem_iUnion₂.mpr ⟨i, hi, he⟩

private theorem meet {U V : Set Space}
    (hu : (base ⁻¹' U)ᶜ.Countable) (hv : (base ⁻¹' V)ᶜ.Countable) :
    (U ∩ V).Nonempty := by
  have he : (base ⁻¹' U)ᶜ ∪ (base ⁻¹' V)ᶜ ≠ Set.univ := by
    intro he
    exact not_countable (α := OmegaOne) (countable_univ_iff.mp (he ▸ hu.union hv))
  obtain ⟨a, ha⟩ := nonempty_compl.mpr he
  exact ⟨base a, by simpa using ha⟩

instance : PreirreducibleSpace Space where
  isPreirreducible_univ _ _ hu hv hn hm := by
    obtain ⟨a, ha, hb⟩ := meet (large hu (hn.mono inter_subset_right))
      (large hv (hm.mono inter_subset_right))
    exact ⟨a, trivial, ha, hb⟩

instance : BaireSpace Space where
  baire_property U ho hd := by
    refine dense_iff_inter_open.mpr fun V hv hn ↦ meet (large hv hn) ?_
    rw [preimage_iInter, compl_iInter]
    exact countable_iUnion fun n ↦ large (ho n) (hd n).nonempty

/-- The grid already has size continuum, and the ordinal part is no larger. -/
theorem cardinality : #Space = 𝔠 := by
  have hl : #Label = 𝔠 := by simp [Label]
  apply le_antisymm
  · have ho : #(OnePoint OmegaOne) ≤ 𝔠 := by
      change #(Option OmegaOne) ≤ _
      rw [Cardinal.mk_option]
      exact (add_le_add mk_ordinals (one_le_aleph0.trans aleph0_le_continuum)).trans_eq
        continuum_add_self
    have hg : #Grid ≤ 𝔠 := by
      rw [mk_prod, lift_id, lift_id, hl, mk_nat]
      exact (mul_le_mul' aleph0_le_continuum le_rfl).trans_eq continuum_mul_self
    change #(OnePoint OmegaOne ⊕ Grid) ≤ _
    rw [mk_sum, lift_id, lift_id]
    exact (add_le_add ho hg).trans_eq continuum_add_self
  · rw [← hl]
    exact mk_le_of_injective (f := fun y ↦ cell (0, y)) fun _ _ h ↦
      congrArg Prod.snd (cell_inj h)

end

end TopologyByExample.OrdinalGrid
