/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FilterWords.ClosureFilter
public import TopologyByExample.Theorems.FilterWords.FiniteChoices

/-!
# Pytkeev networks without countable fan tightness

In a second countable Hausdorff alphabet the infinite traces of
basic open sets form Pytkeev networks. Shrinking neighbourhoods
of a condensation point give the opposing fan test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FilterTree

namespace CountableClosure

variable {ι : Type} [TopologicalSpace ι]

/-- For a set with uncountable closure, the infinite traces on
members of a countable base suffice for the Pytkeev property. -/
theorem pytkeev [SecondCountableTopology ι] [T1Space ι] :
    PytkeevSpace (Tree (countableClosure ι)) := by
  refine pytkeevSpace fun K hk ↦ ?_
  obtain ⟨B,hb,-,hbase⟩ := exists_countable_basis ι
  let C := {b ∈ B | (K ∩ b).Infinite}
  have aux (S : Set ι) (hs : S ∈ countableClosure ι) : ∃ b ∈ C, b ⊆ S := by
    by_contra! hn
    let D := {b ∈ B | b ⊆ (closure Sᶜ)ᶜ}
    have hd (b) (hm : b ∈ D) : (K ∩ b).Finite :=
      not_not.mp fun hi ↦ hn b ⟨hm.1,hi⟩ (hm.2.trans
        (by simpa using compl_subset_compl.mpr (subset_closure (s := Sᶜ))))
    have hc : (⋃ b ∈ D, K ∩ b).Countable :=
      (hb.mono (sep_subset _ _)).biUnion fun b hm ↦ (hd b hm).countable
    refine positive_iff.mp hk (((show (closure Sᶜ).Countable from hs).union hc).mono ?_)
    intro x hx
    by_cases hh : x ∈ closure Sᶜ
    · exact Or.inl hh
    obtain ⟨b,hb',hx',hs'⟩ := hbase.mem_nhds_iff.mp (isClosed_closure.isOpen_compl.mem_nhds hh)
    have h' : x ∈ closure (K ∩ b) := (hbase.isOpen hb').closure_inter ⟨hx,hx'⟩
    have hm : b ∈ D := ⟨hb',hs'⟩
    exact Or.inr (mem_iUnion₂.mpr ⟨b,hm,(hd b hm).isClosed.closure_eq ▸ h'⟩)
  obtain ⟨b,hb',-⟩ := aux univ univ_mem
  obtain ⟨a,he⟩ := (hb.mono (show C ⊆ B from sep_subset _ _)).exists_eq_range ⟨b,hb'⟩
  refine ⟨fun n ↦ K ∩ a n,fun n ↦ ⟨inter_subset_left,?_⟩,fun S hs ↦ ?_⟩
  · exact (show a n ∈ C from he.symm ▸ mem_range_self n).2
  obtain ⟨b,hb',hs'⟩ := aux S hs
  obtain ⟨n,rfl⟩ := (show b ∈ range a from he ▸ hb')
  exact ⟨n,inter_subset_right.trans hs'⟩

/-- In an uncountable Lindelöf alphabet some point has no
countable open neighbourhood. -/
theorem condensation [LindelofSpace ι] [Uncountable ι] : ∃ z : ι, ∀ U : Set ι, IsOpen U → z ∈ U →
    ¬ U.Countable := by
  by_contra! hn
  choose U ho hu hc using hn
  obtain ⟨D,hd,hs⟩ := isLindelof_univ.elim_countable_subcover U ho fun x _ ↦
    mem_iUnion.mpr ⟨x,hu x⟩
  exact not_countable_univ (α := ι) ((hd.biUnion fun x _ ↦ hc x).mono hs)

/-- Any finite selections from a decreasing local base have only
countably many points in their closure. -/
theorem countable_selection [T2Space ι] {z : ι} {U : ℕ → Set ι} (hu : HasAntitoneBasis (𝓝 z) U)
    {B : ℕ → Set ι} (hb : ∀ n, B n ⊆ U n) (hf : ∀ n, (B n).Finite) :
    (closure (⋃ n, B n)).Countable := by
  refine ((countable_iUnion fun n ↦ (hf n).countable).insert z).mono ?_
  intro x hx
  by_cases he : x = z
  · exact Or.inl he
  obtain ⟨V,W,hv,hw,hx',hz,hd⟩ := t2_separation he
  obtain ⟨m,hm⟩ := hu.mem_iff.mp (hw.mem_nhds hz)
  let D := ⋃ n ∈ Iio m, B n
  have hfin : D.Finite := (finite_Iio m).biUnion fun n _ ↦ hf n
  have hsub : (⋃ n, B n) ∩ V ⊆ D := by
    rintro y ⟨hy,hv'⟩
    obtain ⟨n,hn⟩ := mem_iUnion.mp hy
    have hlt : n < m := lt_of_not_ge fun hh ↦
      disjoint_left.mp hd hv' (hm (hu.antitone hh (hb n hn)))
    exact mem_iUnion₂.mpr ⟨n,hlt,hn⟩
  have hm' := closure_minimal hsub hfin.isClosed (hv.closure_inter ⟨hx,hx'⟩)
  obtain ⟨n,-,hn⟩ := mem_iUnion₂.mp hm'
  exact Or.inr (mem_iUnion.mpr ⟨n,hn⟩)

/-- Countable fan tightness fails already at the first level. -/
theorem not_fan [SecondCountableTopology ι] [T2Space ι] [Uncountable ι] :
    ¬ FanTightness .fin (Tree (countableClosure ι)) := by
  intro hf
  obtain ⟨z,hz⟩ := condensation (ι := ι)
  obtain ⟨U,ho,hu⟩ := (nhds_basis_opens z).exists_antitone_subbasis
  obtain ⟨B,hb,hfin,hp⟩ := fan_iff.mp hf U fun n ↦ positive_iff.mpr fun hc ↦
    hz _ (ho n).2 (ho n).1 (hc.mono subset_closure)
  exact positive_iff.mp hp (countable_selection hu hb hfin)

end CountableClosure

end TopologyByExample.FilterTree
