/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.CompactHausdorffBatch12GruenhageKoszmider
import all TopologyByExample.OpenProblems.Resolved.Helpers.MaMetaLindelof
import all TopologyByExample.Theorems.CompactHausdorffBatch12GruenhageKoszmider

/-!
# Paracompactness from separation of closed discrete sets of size `ℵ₁`

Every normal, locally compact, metalindelöf Hausdorff space in which each closed discrete set of
size at most `ℵ₁` can be separated by disjoint open sets is paracompact. This is a theorem of ZFC of
Gruenhage and Koszmider. The proof is their cardinal induction, as formalised in
`TopologyByExample.OpenProblems.Resolved.Helpers.MaMetaLindelof`. That version uses the property
`SepProp ℵ₁`, which follows from `MA(ℵ₁)`. Here the hypothesis on closed discrete sets, which passes
to closed subspaces, takes its place for covers of size at most `ℵ₁`, and larger cardinals only need
`SepProp κ` for regular `κ > ℵ₁`, which holds in ZFC.

## References

* G. Gruenhage and P. Koszmider, *The Arkhangel'skiĭ–Tall problem under Martin's Axiom*,
  Fund. Math. 149 (1996), 275–285.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver. It adapts proofs written by Claude (Anthropic's AI model) working under the
direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology Cardinal Ordinal TopologicalSpace Function Order
open TopologyByExample.OpenProblems TopologyByExample.CompactHausdorff

namespace TopologyByExample.MaMetaLindelof

universe u

/-- Each closed discrete set of size at most `ℵ₁` can be separated by disjoint open sets. -/
@[expose] def AlephOneCWH (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ D : Set X, IsClosed D → DiscreteTopology D → #D ≤ ℵ₁ →
    ∃ O : D → Set X, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
      Pairwise fun d₁ d₂ ↦ Disjoint (O d₁) (O d₂)

private theorem AlephOneCWH.of_isClosed {X : Type u} [TopologicalSpace X] (h : AlephOneCWH X)
    {F : Set X} (hF : IsClosed F) : AlephOneCWH F := fun D hD hd hc ↦
  closed_subtype_alephOneCWH hF (fun D hD hd hc ↦ h D hD hd (by simpa using hc)) D hD hd
    (by simpa using hc)

/-- The hypothesis supplied by the cardinal induction: spaces with small covers in which closed
discrete sets of size at most `ℵ₁` can be separated are paracompact. -/
private def SmallCoverParacompact' (κ : Cardinal.{u}) : Prop :=
  ∀ (Y : Type u) [TopologicalSpace Y] [NormalSpace Y] [T2Space Y] [LocallyCompactSpace Y]
    {ι : Type u} {U : ι → Set Y}, (∀ i, IsOpen (U i)) → (∀ i, IsCompact (closure (U i))) →
    (∀ x : Y, {i : ι | x ∈ U i}.Countable) → (⋃ i, U i) = Set.univ → #ι < κ →
    IsMetaLindelof Y → AlephOneCWH Y → ParacompactSpace Y

/-- A closed discrete set of fewer than `κ` points is separated, given the hypothesis above. -/
private theorem separate_small {X : Type u} [TopologicalSpace X] [NormalSpace X]
    [T2Space X] [LocallyCompactSpace X] {ι : Type u} {U : ι → Set X} {κ : Cardinal.{u}}
    (hgen : SmallCoverParacompact' κ) (hUo : ∀ i, IsOpen (U i))
    (hUcomp : ∀ i, IsCompact (closure (U i))) (hUpc : ∀ x : X, {i : ι | x ∈ U i}.Countable)
    (hUcov : (⋃ i, U i) = Set.univ) (hml : IsMetaLindelof X) (hcwh : AlephOneCWH X)
    {D : Set X} (hDc : IsClosed D)
    [DiscreteTopology D] (hD : #D < κ) :
    ∃ O : D → Set X, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
      Pairwise fun d₁ d₂ ↦ Disjoint (O d₁) (O d₂) := by
  classical
  have hcov : ∀ d : D, ∃ i, d.val ∈ U i := fun d ↦ mem_iUnion.1 (hUcov.symm ▸ Set.mem_univ _)
  choose i hi using hcov
  let B : Set ι := range i
  have hB : #B < κ := Cardinal.mk_range_le.trans_lt hD
  have hDB : D ⊆ ⋃ j ∈ B, U j := fun d hd ↦ mem_iUnion₂.2 ⟨i ⟨d, hd⟩, mem_range_self _, hi _⟩
  obtain ⟨G, hGo, hDG, hGcl⟩ :=
    normal_exists_closure_subset hDc (isOpen_biUnion fun j _ ↦ hUo j) hDB
  let F := closure G
  have hFc : IsClosed F := isClosed_closure
  have : NormalSpace F := hFc.isClosedEmbedding_subtypeVal.normalSpace
  have : LocallyCompactSpace F := hFc.isClosedEmbedding_subtypeVal.locallyCompactSpace
  obtain ⟨h1, h2, h3, h4⟩ := restrict_cover hUo hUcomp hUpc hFc (Subtype.val : B → ι)
    Subtype.val_injective fun x hx ↦ by
      obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (hGcl hx)
      exact mem_iUnion.2 ⟨⟨j, hj⟩, hxj⟩
  have : ParacompactSpace F := hgen F h1 h2 h3 h4 hB (isMetaLindelof_of_isClosed hml hFc)
    (hcwh.of_isClosed hFc)
  have : CollectionwiseNormalSpace F := collectionwiseNormalSpace_of_paracompactSpace
  let pt : D → F := fun d ↦ ⟨d.val, subset_closure (hDG d.property)⟩
  have hdisc : IsDiscreteFamily fun d : D ↦ ({pt d} : Set F) := by
    intro z
    obtain ⟨W, hWo, hzW, hWD⟩ := exists_nhds_inter_subsingleton hDc z.val
    refine ⟨Subtype.val ⁻¹' W, hWo.preimage continuous_subtypeVal, hzW, ?_⟩
    rintro d₁ d₂ ⟨y₁, hy₁W, hy₁⟩ ⟨y₂, hy₂W, hy₂⟩
    rw [mem_singleton_iff] at hy₁ hy₂
    subst hy₁ hy₂
    exact Subtype.ext (hWD ⟨hy₁W, d₁.property⟩ ⟨hy₂W, d₂.property⟩)
  obtain ⟨O', hO'o, hO'pt, hO'disj⟩ := CollectionwiseNormalSpace.disjoint_open_expansion
    (fun d : D ↦ ({pt d} : Set F)) (fun _ ↦ isClosed_singleton) hdisc
  have hext : ∀ d, ∃ t : Set X, IsOpen t ∧ Subtype.val ⁻¹' t = O' d :=
    fun d ↦ isOpen_induced_iff.1 (hO'o d)
  choose t ht hteq using hext
  refine ⟨fun d ↦ G ∩ t d, fun d ↦ hGo.inter (ht d), fun d ↦ ⟨hDG d.property, ?_⟩, ?_⟩
  · have : pt d ∈ Subtype.val ⁻¹' t d := by rw [hteq]; exact hO'pt d rfl
    exact this
  · intro d₁ d₂ hne
    refine disjoint_left.2 fun x hx₁ hx₂ ↦ ?_
    let p : F := ⟨x, subset_closure hx₁.1⟩
    have hp₁ : p ∈ O' d₁ := by rw [← hteq]; exact hx₁.2
    have hp₂ : p ∈ O' d₂ := by rw [← hteq]; exact hx₂.2
    exact disjoint_left.1 (hO'disj hne) hp₁ hp₂

/-- A closed discrete subset of the closure of fewer than `κ` cover members has fewer than `κ`
points. -/
private theorem card_closure_lt {X : Type u} [TopologicalSpace X] [NormalSpace X]
    [T2Space X] [LocallyCompactSpace X] (hml : IsMetaLindelof X)
    (hsep : ∀ κ' : Cardinal.{u}, ℵ₁ < κ' → κ'.IsRegular → SepProp κ' X)
    {ι : Type u} {U : ι → Set X} (hUcomp : ∀ i, IsCompact (closure (U i)))
    {κ : Cardinal.{u}} (hκ : ℵ₁ < κ) {S : Set ι} (hS : #S < κ) {D : Set X} (hDc : IsClosed D)
    [DiscreteTopology D] (hDV : D ⊆ closure (⋃ i ∈ S, U i)) : #D < κ := by
  classical
  let μ : Cardinal.{u} := max #S ℵ₁
  have hμ' : ℵ₁ ≤ μ := le_max_right _ _
  have hμ : ℵ₀ ≤ μ := aleph0_lt_aleph_one.le.trans hμ'
  have hμl : μ < Order.succ μ := Order.lt_succ μ
  have hl : ℵ₀ < Order.succ μ := hμ.trans_lt hμl
  have hSl : #S < Order.succ μ := (le_max_left _ _).trans_lt hμl
  let V := ⋃ i ∈ S, U i
  have hD2 := isClosed_discrete_of_subset hDc (show D \ V ⊆ D from sdiff_subset)
  have : DiscreteTopology ↥(D \ V) := hD2.2
  have h2 : #↥(D \ V) < Order.succ μ :=
    card_closedDiscrete_frontier_lt (X := X) hml hl (Cardinal.isRegular_succ hμ)
      (hsep _ (hμ'.trans_lt hμl) (Cardinal.isRegular_succ hμ)) (fun j : S ↦ closure (U j.val))
      (fun j ↦ hUcomp j.val) hSl
      (fun x hx ↦ by
        obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 hx
        exact mem_iUnion.2 ⟨⟨j, hj⟩, subset_closure hxj⟩)
      hD2.1 fun x hx ↦ ⟨hDV hx.1, hx.2⟩
  have hcov : ∀ d : ↥(D ∩ V), ∃ j : S, d.val ∈ U j.val := fun d ↦ by
    obtain ⟨j, hj, hdj⟩ := mem_iUnion₂.1 d.property.2
    exact ⟨⟨j, hj⟩, hdj⟩
  choose f hf using hcov
  have h1 : #↥(D ∩ V) ≤ #S * ℵ₀ := Cardinal.mk_le_mk_mul_of_mk_preimage_le f fun j ↦ by
    have hfin : (D ∩ closure (U j.val)).Finite := by
      have := isClosed_discrete_of_subset hDc (show D ∩ closure (U j.val) ⊆ D from
        inter_subset_left)
      exact ((hUcomp j.val).inter_left hDc).finite ⟨this.2⟩
    refine Cardinal.le_aleph0_iff_set_countable.2 ((hfin.preimage
      Subtype.val_injective.injOn).subset fun d hd ↦ ?_).countable
    simp only [mem_preimage, mem_singleton_iff] at hd
    exact ⟨d.property.1, subset_closure (hd ▸ hf d)⟩
  have h1' : #↥(D ∩ V) < Order.succ μ :=
    (h1.trans ((mul_le_mul' (le_max_left _ _) hμ).trans (Cardinal.mul_eq_self hμ).le)).trans_lt
      hμl
  have hD : #D < Order.succ μ := by
    calc #D = #↥(D ∩ V ∪ D \ V) := by rw [inter_union_sdiff]
      _ ≤ #↥(D ∩ V) + #↥(D \ V) := Cardinal.mk_union_le _ _
      _ < Order.succ μ := Cardinal.add_lt_of_lt hl.le h1' h2
  exact hD.trans_le (Order.succ_le_of_lt (max_lt hS hκ))

/-- The cardinal induction: a normal, locally compact, metalindelöf and `ℵ₁`-collectionwise
Hausdorff `T₂` space with a point-countable open cover of size at most `κ` by sets with compact
closures is paracompact. -/
private theorem induction_of_alephOneCWH (κ : Cardinal.{u}) :
    ∀ {X : Type u} [TopologicalSpace X] [NormalSpace X] [T2Space X] [LocallyCompactSpace X]
      {ι : Type u} {U : ι → Set X},
      (∀ i, IsOpen (U i)) → (∀ i, IsCompact (closure (U i))) →
      (∀ x : X, {i : ι | x ∈ U i}.Countable) → (⋃ i, U i) = Set.univ → #ι ≤ κ →
      IsMetaLindelof X → AlephOneCWH X → ParacompactSpace X := by
  induction κ using WellFoundedLT.induction with
  | ind κ ih =>
    intro X _ _ _ _ ι U hUo hUcomp hUpc hUcov hι hml hcwh
    by_cases hcnt : κ ≤ (ℵ₁ : Cardinal.{u})
    · refine paracompact_of_pointCountable_compactClosure_card_of_cwh κ hUo hUcomp hUpc hUcov hι
        fun D hDc _ ↦ hcwh D hDc inferInstance ?_
      choose f hf using fun d : D ↦ mem_iUnion.1 (hUcov.symm ▸ Set.mem_univ d.val)
      have : #D ≤ #ι * ℵ₀ := Cardinal.mk_le_mk_mul_of_mk_preimage_le f fun j ↦ by
        have h := isClosed_discrete_of_subset hDc (show D ∩ closure (U j) ⊆ D from
          inter_subset_left)
        have hfin := ((hUcomp j).inter_left hDc).finite ⟨h.2⟩
        refine Cardinal.le_aleph0_iff_set_countable.2 ((hfin.preimage
          Subtype.val_injective.injOn).subset fun d hd ↦ ?_).countable
        simp only [mem_preimage, mem_singleton_iff] at hd
        exact ⟨d.property, subset_closure (hd ▸ hf d)⟩
      exact this.trans ((mul_le_mul' (hι.trans hcnt) aleph0_lt_aleph_one.le).trans
        (Cardinal.mul_eq_self aleph0_lt_aleph_one.le).le)
    · have hκ1 : (ℵ₁ : Cardinal.{u}) < κ := lt_of_not_ge hcnt
      have hκinf : (ℵ₀ : Cardinal.{u}) < κ := aleph0_lt_aleph_one.trans hκ1
      have hgen : SmallCoverParacompact' κ := fun Y _ _ _ _ ι' U' h1 h2 h3 h4 h5 h6 h7 ↦
        ih #ι' h5 h1 h2 h3 h4 le_rfl h6 h7
      have hIH : ∀ (F : Set X), IsClosed F →
          ∀ (B : Set ι), #B < κ → F ⊆ (⋃ i ∈ B, U i) → ParacompactSpace F := by
        intro F hFc B hB hFB
        have : NormalSpace F := hFc.isClosedEmbedding_subtypeVal.normalSpace
        have : LocallyCompactSpace F := hFc.isClosedEmbedding_subtypeVal.locallyCompactSpace
        obtain ⟨h1, h2, h3, h4⟩ := restrict_cover hUo hUcomp hUpc hFc (Subtype.val : B → ι)
          Subtype.val_injective fun x hx ↦ by
            obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (hFB hx)
            exact mem_iUnion.2 ⟨⟨j, hj⟩, hxj⟩
        exact hgen F h1 h2 h3 h4 hB (isMetaLindelof_of_isClosed hml hFc)
          (hcwh.of_isClosed hFc)
      have hcl : ∀ S : Set ι, ∃ B : Set ι, closure (⋃ i ∈ S, U i) ⊆ ⋃ i ∈ B, U i ∧
          #B ≤ max #S (ℵ₀ : Cardinal.{u}) := by
        intro S
        by_cases hS : #S < κ
        · let F := closure (⋃ i ∈ S, U i)
          have hFc : IsClosed F := isClosed_closure
          have : NormalSpace F := hFc.isClosedEmbedding_subtypeVal.normalSpace
          have : LocallyCompactSpace F := hFc.isClosedEmbedding_subtypeVal.locallyCompactSpace
          obtain ⟨h1, h2, h3, h4⟩ := restrict_cover hUo hUcomp hUpc hFc id injective_id
            fun x _ ↦ hUcov.symm ▸ Set.mem_univ x
          have hmlF := isMetaLindelof_of_isClosed hml hFc
          have hdense : closure (⋃ i ∈ S, (Subtype.val ⁻¹' U (id i) : Set F)) = Set.univ := by
            refine eq_univ_of_forall fun x ↦ closure_subtype.2 (closure_mono ?_ x.property)
            intro y hy
            obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.1 hy
            exact ⟨⟨y, subset_closure hy⟩, mem_iUnion₂.2 ⟨j, hj, hyj⟩, rfl⟩
          have hcwhF : ∀ D : Set F, IsClosed D → DiscreteTopology D →
              ∃ O : D → Set F, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
                Pairwise fun d₁ d₂ ↦ Disjoint (O d₁) (O d₂) := fun D hDc _ ↦
            separate_small hgen h1 h2 h3 h4 hmlF (hcwh.of_isClosed hFc) hDc
              (card_closure_lt hmlF (fun _ h h' ↦ sepProp_of_aleph1_lt h h' F) h2 hκ1 hS hDc
                (hdense.symm ▸ Set.subset_univ _))
          obtain ⟨B, hB, hBc⟩ := normal_metalindelof_closure_cover_le_of_cwh h1 h2 h3 h4 hcwhF S
          refine ⟨B, fun x hx ↦ ?_, hBc⟩
          have hxF : (⟨x, hx⟩ : F) ∈ closure (⋃ i ∈ S, (Subtype.val ⁻¹' U (id i) : Set F)) :=
            hdense.symm ▸ Set.mem_univ _
          obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hB hxF)
          exact mem_iUnion₂.2 ⟨i, hi, hxi⟩
        · refine ⟨Set.univ, fun x _ ↦ ?_, ?_⟩
          · obtain ⟨i, hi⟩ := mem_iUnion.1 (hUcov.symm ▸ Set.mem_univ x)
            exact mem_iUnion₂.2 ⟨i, Set.mem_univ i, hi⟩
          · rw [Cardinal.mk_univ]
            exact (hι.trans (le_of_not_gt hS)).trans (le_max_left _ _)
      rcases Cardinal.isRegular_or_isSingular hκinf.le with hreg | hsing
      · exact regular_step hκinf hreg hUo hUcomp hUpc hUcov hι hcl
          hml (sepProp_of_aleph1_lt hκ1 hreg X) hIH
      · exact singular_step hκinf hsing hUo hUcomp hUcov hι hcl hIH

/-- **A theorem of Gruenhage and Koszmider.** Every normal, locally compact, metalindelöf Hausdorff
space in which each closed discrete set of size at most `ℵ₁` can be separated by disjoint open sets
is paracompact. -/
theorem paracompactSpace_of_alephOneCWH (X : Type u) [TopologicalSpace X] [NormalSpace X]
    [LocallyCompactSpace X] [T2Space X] (hml : IsMetaLindelof X) (hcwh : AlephOneCWH X) :
    ParacompactSpace X := by
  obtain ⟨ι, W, hWo, -, hWcl, -, hWpc, hWcov⟩ :=
    exists_pointCountable_sigmaCompact_refinement hml {Set.univ} (by simp) (by simp)
  exact induction_of_alephOneCWH #ι hWo hWcl hWpc hWcov le_rfl hml hcwh

end TopologyByExample.MaMetaLindelof
