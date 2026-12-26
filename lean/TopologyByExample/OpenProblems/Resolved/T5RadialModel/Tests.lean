/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Topology.NatEmbedding

/-!
# Open tests for countable samples in completely normal compacta

Adapt the shrinking argument in the CompactRadiality section of
`FrontierMinedCompactHausdorff`, related to the superdensity lemma of Nyikos,
Shapirovskii, Szentmiklóssy and Veličković, *Complete normality and countable compactness*.
The disjoint family is supplied directly, so no collectionwise separation axiom is needed.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CompactHausdorff.Radiality

variable {X : Type} [TopologicalSpace X] [CompletelyNormalSpace X]

private theorem shrink {I : Type} (d : I → X) (V : I → Set X)
    (hv : ∀ i, IsOpen (V i) ∧ d i ∈ V i) (hp : Pairwise fun i j ↦ Disjoint (V i) (V j)) :
    ∃ W : I → Set X, (∀ i, IsOpen (W i) ∧ d i ∈ W i) ∧
      ∀ K : Set X, IsCompact K → Disjoint K (closure (range d)) →
        {i | (W i ∩ K).Nonempty}.Finite := by
  let T := (closure (range d) ∪ ⋃ i, V i)ᶜ
  have ht : Disjoint (closure (range d)) T :=
    disjoint_left.mpr fun _ hz hm ↦ hm (.inl hz)
  have ht' : Disjoint (range d) (closure T) := by
    apply disjoint_left.mpr
    rintro _ ⟨i, rfl⟩ hm
    obtain ⟨z, hz, hzt⟩ := mem_closure_iff.mp hm _ (hv i).1 (hv i).2
    exact hzt (.inr (mem_iUnion.mpr ⟨i, hz⟩))
  obtain ⟨U, hu, W, hw, hdw⟩ := Filter.disjoint_iff.mp (completely_normal ht ht')
  refine ⟨fun i ↦ V i ∩ interior U, fun i ↦ ⟨(hv i).1.inter isOpen_interior,
    (hv i).2, mem_interior_iff_mem_nhds.mpr
      (mem_nhdsSet_iff_forall.mp hu _ (mem_range_self i))⟩, ?_⟩
  intro K hk hdis
  have hs : K ∩ closure U ⊆ ⋃ i, V i := by
    rintro z ⟨hz, hzu⟩
    by_contra hn
    have hzt : z ∈ T := not_or.mpr ⟨disjoint_left.mp hdis hz, hn⟩
    obtain ⟨a, haw, hau⟩ :=
      mem_closure_iff_nhds.mp hzu W (mem_nhdsSet_iff_forall.mp hw z hzt)
    exact disjoint_left.mp hdw hau haw
  obtain ⟨t, ht⟩ := (hk.inter_right isClosed_closure).elim_finite_subcover V (fun i ↦ (hv i).1) hs
  apply t.finite_toSet.subset
  rintro i ⟨z, ⟨hz, hzu⟩, hzk⟩
  obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.mp (ht ⟨hzk, subset_closure (interior_subset hzu)⟩)
  have hij : i = j := Classical.byContradiction fun hn ↦ disjoint_left.mp (hp hn) hz hzj
  exact hij.symm ▸ hj

/-- A countable compact cover avoiding a closed set bounds disjoint open families
whose members meet that closed set in the closure of the covered points. -/
theorem countable_disjoint {A F : Set X} (hf : IsClosed F)
    {I : Type} [Countable I] (P : I → Set X) (hk : ∀ i, IsCompact (P i))
    (hd : ∀ i, Disjoint (P i) F) (ha : A ⊆ ⋃ i, P i)
    {J : Type} (V : J → Set X) (hv : ∀ j, IsOpen (V j))
    (hm : ∀ j, (V j ∩ (F ∩ closure A)).Nonempty)
    (hp : Pairwise fun i j ↦ Disjoint (V i) (V j)) : Countable J := by
  choose d h using hm
  obtain ⟨W, hw, hfin⟩ := shrink d V (fun j ↦ ⟨hv j, (h j).1⟩) hp
  have hc : closure (range d) ⊆ F :=
    closure_minimal (range_subset_iff.mpr fun j ↦ (h j).2.1) hf
  apply countable_univ_iff.mp
  apply (countable_iUnion fun i ↦ (hfin _ (hk i) ((hd i).mono_right hc)).countable).mono
  intro j _
  obtain ⟨a, haw, haa⟩ := mem_closure_iff.mp (h j).2.2 _ (hw j).1 (hw j).2
  obtain ⟨i, hai⟩ := mem_iUnion.mp (ha haa)
  exact mem_iUnion.mpr ⟨i, a, haw, hai⟩

variable [CompactSpace X] [T2Space X]

/-- Some countable part of any infinite set admits a sequence of ambient open sets
meeting that part and eventually lying in every neighbourhood of its closure. -/
theorem open_tests {S : Set X} (hs : S.Infinite) :
    ∃ D ⊆ S, D.Countable ∧ ∃ V : ℕ → Set X, (∀ n, IsOpen (V n) ∧ (V n ∩ D).Nonempty) ∧
      ∀ U : Set X, IsOpen U → closure D ⊆ U → ∀ᶠ n in atTop, V n ⊆ U := by
  classical
  have := hs.to_subtype
  obtain ⟨e, h⟩ := exists_topology_isEmbedding_nat S
  let d : ℕ → X := Subtype.val ∘ e
  have he : IsEmbedding d := IsEmbedding.subtypeVal.comp h
  have aux (i : ℕ) : ∃ U : Set X, IsOpen U ∧ d i ∈ U ∧ ∀ j, d j ∈ closure U → j = i := by
    obtain ⟨O, ho, hu⟩ := he.isInducing.isOpen_iff.mp (isOpen_discrete ({i} : Set ℕ))
    have hi : d i ∈ O := show i ∈ d ⁻¹' O from hu.symm ▸ mem_singleton i
    obtain ⟨U, hU, hdi, hsub⟩ := normal_exists_closure_subset
      (isClosed_singleton (x := d i)) ho (singleton_subset_iff.mpr hi)
    exact ⟨U, hU, hdi rfl, fun j hj ↦ show j ∈ ({i} : Set ℕ) from
      hu ▸ (show j ∈ d ⁻¹' O from hsub hj)⟩
  choose U ho hm hu using aux
  let V (i) := U i \ ⋃ j < i, closure (U j)
  have hv (i) : IsOpen (V i) ∧ d i ∈ V i := by
    refine ⟨(ho i).sdiff ((finite_lt_nat i).isClosed_biUnion fun _ _ ↦ isClosed_closure),
      hm i, ?_⟩
    intro h'
    obtain ⟨j, hj, hd⟩ := mem_iUnion₂.mp h'
    exact hj.ne' (hu j i hd)
  have dis (i j) (hij : i < j) : Disjoint (V i) (V j) :=
    disjoint_left.mpr fun _ hx hy ↦ hy.2 (mem_iUnion₂.mpr ⟨i, hij, subset_closure hx.1⟩)
  obtain ⟨W, hw, hf⟩ := shrink d V hv fun i j hij ↦
    (lt_or_gt_of_ne hij).elim (dis i j) (fun h ↦ (dis j i h).symm)
  refine ⟨range d, range_subset_iff.mpr fun i ↦ (e i).property, countable_range d, W,
    fun i ↦ ⟨(hw i).1, d i, (hw i).2, mem_range_self i⟩, fun O hO hs' ↦ ?_⟩
  have fin := hf Oᶜ hO.isClosed_compl.isCompact (disjoint_compl_left.mono_right hs')
  obtain ⟨a, ha⟩ := fin.bddAbove
  filter_upwards [eventually_gt_atTop a] with i hi x hx
  exact by_contra fun hn ↦ hi.not_ge (ha (show i ∈ _ from ⟨x, hx, hn⟩))

/-- Every infinite closed part of the closure meets the closure of a countable sample. -/
theorem sample {A F : Set X} (hc : IsClosed F) (hs : F ⊆ closure A) (hi : F.Infinite) :
    ∃ B ⊆ A, B.Countable ∧ (F ∩ closure B).Nonempty := by
  obtain ⟨D, hd, -, V, hv, href⟩ := open_tests hi
  have ex (n) : (V n ∩ A).Nonempty := by
    obtain ⟨x, hx, hx'⟩ := (hv n).2
    exact mem_closure_iff.mp (hs (hd hx')) _ (hv n).1 hx
  choose a ha using ex
  refine ⟨range a, range_subset_iff.mpr fun i ↦ (ha i).2, countable_range a, ?_⟩
  by_contra hn
  obtain ⟨n, h⟩ := (href _ (isClosed_closure (s := range a)).isOpen_compl
    (fun x hx hx' ↦ hn ⟨x, closure_minimal hd hc hx, hx'⟩)).exists
  exact h (ha n).1 (subset_closure (mem_range_self _))

end TopologyByExample.CompactHausdorff.Radiality
