/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColourGraph.Weight
public import TopologyByExample.Theorems.LocalCountability

/-!
# Continuum many disjoint clopen sets meeting each nonempty open

Countably many spare bits split the whole graph into open pieces, all
meeting any one prescribed nonempty open set. Representatives give a
closed discrete set of size continuum inside it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

open Cardinal hiding univ

/-- A continuous map to the discrete set of binary sequences which
assumes every value on the prescribed open set. -/
theorem all_codes {U : Set Space} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ f : Space → (ℕ → Bool), (∀ t, IsOpen (f ⁻¹' {t})) ∧ ∀ t, ∃ x ∈ U, f x = t := by
  obtain ⟨S,hs,hf⟩ := free_outside ho hn
  have hi : Sᶜ.Infinite := by
    intro hfin
    have h := le_aleph0_iff_set_countable.mpr (hs.union hfin.countable)
    rw [union_compl_self,mk_univ,stage_cardinality] at h
    exact (cantor _).not_ge (h.trans aleph0_le_continuum)
  let e : ℕ ↪ Stage := (hi.natEmbedding _).trans (Embedding.subtype _)
  let f := fun (x : Space) (n : ℕ) ↦ test (e n) x
  refine ⟨f,fun t ↦ ?_,fun t ↦ ?_⟩
  · have he : f ⁻¹' {t} = graph.base ⁻¹' ⋂ n,
        {d : Base | construction.bit (spare (e n)) d = t n} := by
      ext x
      exact ⟨fun h ↦ mem_iInter.mpr fun n ↦ congrFun (show f x = t from h) n,
        fun h ↦ funext fun n ↦ mem_iInter.mp h n⟩
    rw [he]
    apply IsOpen.preimage graph.continuous_base
    exact PSpace.isOpen_iInter _ fun n ↦
      coordinate_open initial construction.bit univ (.inr (spare (e n)))
        (mem_univ (spare (e n))) (t n)
  obtain ⟨x,hx,ht⟩ := hf e (fun n ↦ (hi.natEmbedding _ n).property) t
  exact ⟨x,hx,funext ht⟩

/-- The set of binary sequences has cardinality continuum. -/
theorem codes_cardinality : #(ℕ → Bool) = 𝔠 := by
  rw [mk_arrow,mk_bool,mk_nat,lift_id,lift_id,two_power_aleph0]

/-- Every nonempty open contains a closed discrete subset of size continuum. -/
theorem large_discrete {U : Set Space} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ R ⊆ U, IsClosed R ∧ IsDiscrete R ∧ 𝔠 ≤ #R := by
  obtain ⟨f,hf,hs⟩ := all_codes ho hn
  choose x hx he using hs
  have hi : Injective x := LeftInverse.injective (f := x) (g := f) he
  refine ⟨range x,range_subset_iff.mpr hx,?_,?_,?_⟩
  · apply isOpen_compl_iff.mp
    refine isOpen_iff_forall_mem_open.mpr fun y hy ↦ ?_
    have hne : y ≠ x (f y) := fun h ↦ hy ⟨_,h.symm⟩
    refine ⟨_,?_,(hf (f y)).sdiff isClosed_singleton,rfl,hne⟩
    rintro _ ⟨h,h'⟩ ⟨i,rfl⟩
    exact h' (congrArg x ((he i).symm.trans h))
  · refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨t,rfl⟩
    refine ⟨_,hf t,subset_antisymm ?_
      (singleton_subset_iff.mpr ⟨he t,mem_range_self t⟩)⟩
    rintro _ ⟨h,⟨i,rfl⟩⟩
    exact congrArg x ((he i).symm.trans h)
  exact codes_cardinality.symm.le.trans (mk_le_of_injective
    (show Injective (rangeFactorization x) from fun _ _ h ↦ hi (congrArg Subtype.val h)))

/-- There is a closed discrete set as large as the graph. -/
theorem closed_discrete : ∃ S : Set Space, IsClosed S ∧ IsDiscrete S ∧ 𝔠 ≤ #S := by
  obtain ⟨S,-,h⟩ := large_discrete isOpen_univ univ_nonempty
  exact ⟨S,h⟩

/-- Every neighbourhood fails the countable chain condition. -/
theorem not_ccc_neighbourhood {x : Space} {A : Set Space} (ha : A ∈ 𝓝 x) :
    ¬ HasCountableChainCondition A := by
  obtain ⟨f,hf,hs⟩ := all_codes isOpen_interior ⟨x,mem_interior_iff_mem_nhds.mpr ha⟩
  let V (t : ℕ → Bool) := (Subtype.val : A → Space) ⁻¹' (f ⁻¹' {t})
  have hv (t : ℕ → Bool) : (V t).Nonempty := by
    obtain ⟨y,hy,he⟩ := hs t
    exact ⟨⟨y,interior_subset hy⟩,he⟩
  have hd : Pairwise fun i j ↦ Disjoint (V i) (V j) := by
    intro i j hij
    exact disjoint_left.mpr fun y hi hj ↦ hij ((show f y.val = i from hi).symm.trans hj)
  have hi : Injective V := by
    intro i j h
    obtain ⟨y,hy⟩ := hv i
    exact Classical.byContradiction fun hne ↦ disjoint_left.mp (hd hne) hy (h ▸ hy)
  intro hc
  have hn := hc (range V) (forall_mem_range.mpr
    fun i ↦ ⟨(hf i).preimage continuous_subtypeVal,hv i⟩)
    (by rintro _ ⟨i,rfl⟩ _ ⟨j,rfl⟩ hne; exact hd (fun h ↦ hne (congrArg V h)))
  have hh : Countable (ℕ → Bool) := countable_univ_iff.mp
    ((hn.preimage hi).mono (fun i _ ↦ mem_range_self (f := V) i))
  exact aleph0_lt_continuum.not_ge (codes_cardinality.symm.le.trans (mk_le_aleph0_iff.mpr hh))

/-- The graph is nowhere locally ccc. -/
theorem not_locally_ccc : ¬ LocallyCCCSpace Space := by
  intro h
  obtain ⟨A,ha,hc⟩ := h.out (Classical.arbitrary _)
  exact not_ccc_neighbourhood ha hc

end TopologyByExample.ColourGraph
