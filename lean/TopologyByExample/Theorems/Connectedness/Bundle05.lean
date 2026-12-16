/-
Copyright (c) 2026 Deklan Webster, David R. MacIver, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver, Evgenii Pavlov
-/
module

public import Mathlib.Order.Interval.Set.Infinite
public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.Maps.Basic
public import Mathlib.Topology.Order.IsLUB
public import Mathlib.Topology.Order.OrderClosed
public import Mathlib.Topology.Order.Separable
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.CompactHausdorff.Bundle01
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle05
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.RealAndMetric.Bundle08
public import TopologyByExample.Spaces.General.Bundle02
public import TopologyByExample.Spaces.General.Bundle16
public import TopologyByExample.Spaces.General.Bundle15
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle02
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle02
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.General.Bundle03
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.IndecomposableInverseLimits
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SetTheoretic.Bundle05
public import TopologyByExample.Theorems.SmallClasses

/-!
# `TopologyByExample.Theorems.Connectedness.Bundle05`

Consolidated from 30 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.HereditarilyLindelofPSpaceLocallyConnected
section _Consolidated_001

/-!
# Hereditarily Lindelöf P-spaces are locally connected

Let `U` be an open neighbourhood of `x` in a hereditarily Lindelöf P-space, and let `R` be the
union of all open sets `B ⊆ U` with `U \ B` open and `x ∉ B`. Since `R` is Lindelöf, countably many
such sets `B` already cover `R`, so `C = U \ R` is a countable intersection of open sets, hence
open. If `C` were split by two open sets with `x` in the first, the part of `C` in the second would
be one of the sets `B` above, so it would lie in `R` and hence be empty. Thus `C` is a connected
open neighbourhood of `x` inside `U`. No separation axiom is used.

Main result: `TopologyByExample.locallyConnectedSpace_of_hereditarilyLindelof_pSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A hereditarily Lindelöf P-space is locally connected. -/
theorem locallyConnectedSpace_of_hereditarilyLindelof_pSpace [HereditarilyLindelofSpace X]
    [PSpace X] : LocallyConnectedSpace X := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro x N hN
  obtain ⟨U, hUN, hUo, hxU⟩ := mem_nhds_iff.1 hN
  let F : Set (Set X) := {B | IsOpen B ∧ B ⊆ U ∧ IsOpen (U \ B) ∧ x ∉ B}
  let R := ⋃₀ F
  have hRo : IsOpen R := isOpen_sUnion fun B hB ↦ hB.1
  obtain ⟨r, hrc, hr⟩ := (HereditarilyLindelofSpace.isLindelof R).elim_countable_subcover
    (fun B : F ↦ (B : Set X)) (fun B ↦ B.property.1) (by
      rintro y ⟨B, hB, hyB⟩
      exact mem_iUnion.2 ⟨⟨B, hB⟩, hyB⟩)
  have hC : U \ R = U ∩ ⋂ B : r, (U \ (B.val : Set X)) := by
    ext y
    constructor
    · rintro ⟨hyU, hyR⟩
      exact ⟨hyU, mem_iInter.2 fun B ↦ ⟨hyU, fun hyB ↦ hyR ⟨B.val, B.val.property, hyB⟩⟩⟩
    · rintro ⟨hyU, hy⟩
      refine ⟨hyU, fun hyR ↦ ?_⟩
      obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.1 (hr hyR)
      exact (mem_iInter.1 hy ⟨i, hi⟩).2 hyi
  have := hrc.to_subtype
  have hCo : IsOpen (U \ R) := by
    rw [hC]
    exact hUo.inter (PSpace.isOpen_iInter _ fun B ↦ B.val.property.2.2.1)
  have hxC : x ∈ U \ R := ⟨hxU, fun ⟨_, hB, hxB⟩ ↦ hB.2.2.2 hxB⟩
  have key : ∀ P Q : Set X, IsOpen P → IsOpen Q → U \ R ⊆ P ∪ Q → x ∈ P →
      (U \ R) ∩ (P ∩ Q) = ∅ → (U \ R) ∩ Q = ∅ := by
    intro P Q hP hQ hPQ hxP hPQe
    have hdiff : U \ ((U \ R) ∩ Q) = (U ∩ R) ∪ ((U \ R) ∩ P) := by
      ext y
      constructor
      · rintro ⟨hyU, hy⟩
        by_cases hyR : y ∈ R
        · exact Or.inl ⟨hyU, hyR⟩
        · refine Or.inr ⟨⟨hyU, hyR⟩, ?_⟩
          rcases hPQ ⟨hyU, hyR⟩ with h | h
          · exact h
          · exact (hy ⟨⟨hyU, hyR⟩, h⟩).elim
      · rintro (⟨hyU, hyR⟩ | ⟨hyC, hyP⟩)
        · exact ⟨hyU, fun h ↦ h.1.2 hyR⟩
        · refine ⟨hyC.1, fun h ↦ ?_⟩
          have hy : y ∈ (U \ R) ∩ (P ∩ Q) := ⟨hyC, hyP, h.2⟩
          rw [hPQe] at hy
          exact hy
    have hBF : (U \ R) ∩ Q ∈ F := by
      refine ⟨hCo.inter hQ, fun y hy ↦ hy.1.1, ?_, fun hx ↦ ?_⟩
      · rw [hdiff]
        exact (hUo.inter hRo).union (hCo.inter hP)
      · have hx' : x ∈ (U \ R) ∩ (P ∩ Q) := ⟨hxC, hxP, hx.2⟩
        rw [hPQe] at hx'
        exact hx'
    exact eq_empty_iff_forall_notMem.2 fun y hy ↦ hy.1.2 ⟨_, hBF, hy⟩
  refine ⟨U \ R, sdiff_subset.trans hUN, hCo, hxC, ⟨x, hxC⟩, ?_⟩
  intro P Q hP hQ hPQ ⟨y, hyC, hyP⟩ ⟨z, hzC, hzQ⟩
  rw [← ne_empty_iff_nonempty]
  intro hPQe
  rcases hPQ hxC with hxP | hxQ
  · have h := key P Q hP hQ hPQ hxP hPQe
    exact (eq_empty_iff_forall_notMem.1 h) z ⟨hzC, hzQ⟩
  · have h := key Q P hQ hP (by rwa [union_comm]) hxQ (by rwa [inter_comm Q P])
    exact (eq_empty_iff_forall_notMem.1 h) y ⟨hyC, hyP⟩

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.IndecomposableContinua
section _Consolidated_002

/-!
# Proper subcontinua of indecomposable continua

Closed covers with connected intersection yield the complement criterion.
Consequently proper subcontinua of an indecomposable continuum are nowhere
dense, and a nondegenerate indecomposable continuum is not locally connected.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A Hausdorff continuous image of a compact locally connected space is locally connected. -/
theorem locallyConnectedSpace_of_compact_surjective
    {D : Type*} [TopologicalSpace D] [CompactSpace D] [LocallyConnectedSpace D] [T2Space X]
    {f : D → X} (hf : Continuous f) (hs : Function.Surjective f) : LocallyConnectedSpace X :=
  (Topology.IsQuotientMap.of_surjective_continuous hs hf).isCoinducing.locallyConnectedSpace

/-- A two-set closed cover of a connected space with connected intersection has connected pieces. -/
theorem isPreconnected_left_of_closed_cover [PreconnectedSpace X] {M N : Set X}
    (hM : IsClosed M) (hN : IsClosed N) (hcover : M ∪ N = univ)
    (hMN : IsPreconnected (M ∩ N)) : IsPreconnected M := by
  apply (isPreconnected_iff_subset_of_fully_disjoint_closed hM).mpr
  intro A B hA hB hcov hdis
  have hinter := (isPreconnected_iff_subset_of_fully_disjoint_closed (hM.inter hN)).mp
    hMN A B hA hB (inter_subset_left.trans hcov) hdis
  suffices aux : ∀ A B : Set X, IsClosed A → IsClosed B → M ⊆ A ∪ B →
      Disjoint A B → M ∩ N ⊆ A → M ⊆ A ∨ M ⊆ B by
    rcases hinter with h | h
    · exact aux A B hA hB hcov hdis h
    · exact (aux B A hB hA (by simpa only [union_comm] using hcov) hdis.symm h).symm
  intro A B hA hB hcov hdis hsub
  have hcover' : (univ : Set X) ⊆ (M ∩ B) ∪ (N ∪ A) := by
    intro x _
    have hx : x ∈ M ∪ N := hcover ▸ mem_univ x
    rcases hx with hx | hx
    · rcases hcov hx with ha | hb
      · exact Or.inr (Or.inr ha)
      · exact Or.inl ⟨hx, hb⟩
    · exact Or.inr (Or.inl hx)
  have hdis' : Disjoint (M ∩ B) (N ∪ A) := by
    rw [Set.disjoint_left]
    rintro x ⟨hxM, hxB⟩ (hxN | hxA)
    · exact hdis.notMem_of_mem_left (hsub ⟨hxM, hxN⟩) hxB
    · exact hdis.notMem_of_mem_left hxA hxB
  rcases (isPreconnected_iff_subset_of_fully_disjoint_closed isClosed_univ).mp
      isPreconnected_univ _ _ (hM.inter hB) (hN.union hA) hcover' hdis' with h | h
  · exact Or.inr fun x _ ↦ (h (mem_univ x)).2
  · left
    intro x hx
    rcases h (mem_univ x) with hxN | hxA
    · exact hsub ⟨hx, hxN⟩
    · exact hxA

namespace IndecomposableSpace

variable [CompactSpace X] [PreconnectedSpace X]

/-- The complement of a closed connected subset of an indecomposable continuum is connected. -/
theorem isPreconnected_compl (h : IndecomposableSpace X) {C : Set X}
    (hCc : IsClosed C) (hC : IsPreconnected C) : IsPreconnected Cᶜ := by
  apply isPreconnected_iff_subset_of_disjoint.mpr
  intro U V hU hV hcover hdis
  let M := C ∪ Uᶜ
  let N := C ∪ Vᶜ
  have hMc : IsClosed M := hCc.union hU.isClosed_compl
  have hNc : IsClosed N := hCc.union hV.isClosed_compl
  have hcov : M ∪ N = univ := by
    apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ C
    · exact Or.inl (Or.inl hx)
    by_cases hxU : x ∈ U
    · refine Or.inr (Or.inr ?_)
      intro hxV
      have hbad : x ∈ Cᶜ ∩ (U ∩ V) := ⟨hx, hxU, hxV⟩
      simp only [hdis, mem_empty_iff_false] at hbad
    · exact Or.inl (Or.inr hxU)
  have hinter : M ∩ N = C := by
    ext x
    constructor
    · intro hx
      by_contra hxC
      exact (hcover hxC).elim (hx.1.resolve_left hxC) (hx.2.resolve_left hxC)
    · intro hx
      exact ⟨Or.inl hx, Or.inl hx⟩
  have hMN : IsPreconnected (M ∩ N) := hinter ▸ hC
  have hM := isPreconnected_left_of_closed_cover hMc hNc hcov hMN
  have hN := isPreconnected_left_of_closed_cover hNc hMc
    (by simpa only [union_comm] using hcov) (by simpa only [inter_comm] using hMN)
  rcases h M N hMc.isCompact hM hNc.isCompact hN hcov with hfull | hfull
  · right
    intro x hx
    have hxM : x ∈ M := hfull ▸ mem_univ x
    exact (hcover hx).resolve_left (hxM.resolve_left hx)
  · left
    intro x hx
    have hxN : x ∈ N := hfull ▸ mem_univ x
    exact (hcover hx).resolve_right (hxN.resolve_left hx)

variable [T2Space X]

/-- Every proper subcontinuum of an indecomposable continuum has empty interior. -/
theorem interior_eq_empty (h : IndecomposableSpace X) {C : Set X} (hCc : IsCompact C)
    (hC : IsPreconnected C) (hproper : C ≠ univ) : interior C = ∅ := by
  have hcompl := (h.isPreconnected_compl hCc.isClosed hC).closure
  have hcover : C ∪ closure Cᶜ = univ := by
    apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ C
    · exact Or.inl hx
    · exact Or.inr (subset_closure hx)
  have hcfull := (h C (closure Cᶜ) hCc hC isClosed_closure.isCompact hcompl hcover).resolve_left
    hproper
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  have hc : x ∈ closure Cᶜ := hcfull ▸ mem_univ x
  rw [closure_compl] at hc
  exact hc hx

/-- Proper subcontinua of an indecomposable continuum are nowhere dense. -/
theorem isNowhereDense (h : IndecomposableSpace X) {C : Set X} (hCc : IsCompact C)
    (hC : IsPreconnected C) (hproper : C ≠ univ) : IsNowhereDense C := by
  rw [IsNowhereDense, hCc.isClosed.closure_eq]
  exact h.interior_eq_empty hCc hC hproper

/-- A nondegenerate indecomposable continuum is not locally connected. -/
theorem not_locallyConnectedSpace [Nontrivial X] (h : IndecomposableSpace X) :
    ¬LocallyConnectedSpace X := by
  intro hloc
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨U, hUx, hUc, hUy⟩ := exists_mem_nhds_isClosed_subset
    (isClosed_singleton.isOpen_compl.mem_nhds (show x ∈ ({y} : Set X)ᶜ from hxy))
  obtain ⟨V, hVU, hVo, hxV, hVc⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp hloc x U hUx
  have hyC : y ∉ closure V := fun hy ↦ hUy (closure_minimal hVU hUc hy) rfl
  have hi := h.interior_eq_empty isClosed_closure.isCompact hVc.isPreconnected.closure
    (show closure V ≠ univ from fun he ↦ hyC (he ▸ mem_univ y))
  have hx := hVo.subset_interior_closure hxV
  simp only [hi, mem_empty_iff_false] at hx

/-- A compact locally connected domain cannot map onto a nondegenerate indecomposable continuum. -/
theorem not_surjective_of_locallyConnected [Nontrivial X] (h : IndecomposableSpace X)
    {D : Type*} [TopologicalSpace D] [CompactSpace D] [LocallyConnectedSpace D]
    {f : D → X} (hf : Continuous f) : ¬Function.Surjective f := by
  intro hs
  let : LocallyConnectedSpace X := locallyConnectedSpace_of_compact_surjective hf hs
  exact h.not_locallyConnectedSpace inferInstance

end IndecomposableSpace
end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.IndiscreteFactorArcs
section _Consolidated_003

/-!
# Arcs in products with an indiscrete factor

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [IndiscreteTopology Y]

private noncomputable def changeLabel (i j : Y) : Path i j where
  toFun := fun t ↦ if t = 0 then i else j
  continuous_toFun := continuous_of_indiscreteTopology
  source' := by simp
  target' := by simp

/-- The product of a nontrivial arc-connected space with an indiscrete space is arc connected. -/
theorem injectivelyPathConnectedSpace_prod_indiscrete [InjectivelyPathConnectedSpace X]
    [Nontrivial X] :
    InjectivelyPathConnectedSpace (X × Y) := by
  refine ⟨fun ⟨x, i⟩ ⟨y, j⟩ hxy ↦ ?_⟩
  by_cases he : x = y
  · subst y
    obtain ⟨w, hw⟩ := exists_ne x
    obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x w hw.symm
    let a := p.prod (Path.refl i)
    let b := p.symm.prod (changeLabel i j)
    have ha : Function.Injective a := fun _ _ hh ↦ hp (congrArg Prod.fst hh)
    have hb : Function.Injective b := fun _ _ hh ↦
      (hp.comp unitInterval.symm_bijective.injective) (congrArg Prod.fst hh)
    refine ⟨a.trans b, injective_path_trans a b ha hb ?_⟩
    intro s t h
    by_cases ht : t = 0
    · subst t
      exact ⟨ha (h.trans (b.source.trans a.target.symm)), rfl⟩
    · have hl := congrArg Prod.snd h
      change i = (if t = 0 then i else j) at hl
      exact (hxy (Prod.ext rfl (by simpa [ht] using hl))).elim
  · obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y he
    exact ⟨p.prod (changeLabel i j), fun _ _ hh ↦ hp (congrArg Prod.fst hh)⟩

/-- If every nonempty open set in a locally arc-connected space has at least two points,
its product with any indiscrete space is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_prod_indiscrete
    [LocallyInjectivelyPathConnectedSpace X]
    (hn : ∀ U : Set X, IsOpen U → U.Nonempty → U.Nontrivial) :
    LocallyInjectivelyPathConnectedSpace (X × Y) := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  obtain ⟨A, B, hAo, hBo, hxA, hxB, hAB⟩ := isOpen_prod_iff.mp hU x.1 x.2 hx
  obtain ⟨C, hCo, hxC, hCA, hC⟩ := LocallyInjectivelyPathConnectedSpace.exists_open x.1 A hAo hxA
  have := hC
  have := (hn C hCo ⟨x.1, hxC⟩).coe_sort
  refine ⟨C ×ˢ B, hCo.prod hBo, ⟨hxC, hxB⟩, (prod_mono hCA subset_rfl).trans hAB, ?_⟩
  exact (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.prod C B)).mpr
    injectivelyPathConnectedSpace_prod_indiscrete

/-- Every nonempty open subset of a nontrivial arc-connected space has two distinct points. -/
theorem nontrivial_open_of_injectivelyPathConnectedSpace [InjectivelyPathConnectedSpace X]
    [Nontrivial X]
    {U : Set X} (hU : IsOpen U) (hne : U.Nonempty) : U.Nontrivial := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨y, hy⟩ := exists_ne x
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hy.symm
  by_contra h
  have hs : U.Subsingleton := by
    intro a ha b hb
    by_contra hab
    exact h ⟨a, ha, b, hb, hab⟩
  have he : p ⁻¹' U = {0} := by
    ext t
    constructor
    · intro ht
      exact hp ((hs ht hx).trans p.source.symm)
    · rintro rfl
      simpa only [mem_preimage, p.source] using hx
  have ho : IsOpen ({0} : Set unitInterval) := he ▸ hU.preimage p.continuous
  have hall : ({0} : Set unitInterval) = univ :=
    IsClopen.eq_univ ⟨isClosed_singleton, ho⟩ (singleton_nonempty 0)
  have : (1 : unitInterval) ∈ ({0} : Set unitInterval) := hall ▸ mem_univ 1
  exact one_ne_zero this

/-- A nontrivial arc-connected locally arc-connected space remains locally arc connected
when multiplied by an indiscrete space. -/
theorem locallyInjectivelyPathConnectedSpace_injectivelyPathConnected_prod_indiscrete
    [InjectivelyPathConnectedSpace X] [LocallyInjectivelyPathConnectedSpace X] [Nontrivial X] :
    LocallyInjectivelyPathConnectedSpace (X × Y) :=
  locallyInjectivelyPathConnectedSpace_prod_indiscrete fun _ hU hne ↦
    nontrivial_open_of_injectivelyPathConnectedSpace hU hne

/-- The real line times an indiscrete space is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_real_prod_indiscrete :
    LocallyInjectivelyPathConnectedSpace (ℝ × Y) := by
  let : LocallyInjectivelyPathConnectedSpace ℝ
      := locallyInjectivelyPathConnectedSpace_of_normedSpace
  apply locallyInjectivelyPathConnectedSpace_prod_indiscrete
  intro U hU hne
  obtain ⟨a, b, hab, hsub⟩ := hU.exists_Ioo_subset hne
  exact (Ioo_infinite hab).nontrivial.mono hsub

/-- The real line times an indiscrete space is arc connected. -/
theorem injectivelyPathConnectedSpace_real_prod_indiscrete : InjectivelyPathConnectedSpace (ℝ × Y)
    := by
  let : InjectivelyPathConnectedSpace ℝ := injectivelyPathConnectedSpace_of_real_vector_space
  exact injectivelyPathConnectedSpace_prod_indiscrete

/-- An indiscrete space times a nontrivial arc-connected space is arc connected. -/
theorem injectivelyPathConnectedSpace_indiscrete_prod [InjectivelyPathConnectedSpace X]
    [Nontrivial X] :
    InjectivelyPathConnectedSpace (Y × X) :=
  (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.prodComm Y X)).mpr
    injectivelyPathConnectedSpace_prod_indiscrete

/-- An indiscrete space times a nontrivial arc-connected locally arc-connected space
is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_indiscrete_prod_injectivelyPathConnected
    [InjectivelyPathConnectedSpace X] [LocallyInjectivelyPathConnectedSpace X] [Nontrivial X] :
    LocallyInjectivelyPathConnectedSpace (Y × X) :=
  (Homeomorph.locallyInjectivelyPathConnectedSpace_iff (Homeomorph.prodComm Y X)).mpr
    locallyInjectivelyPathConnectedSpace_injectivelyPathConnected_prod_indiscrete

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.KCSquareLocal
section _Consolidated_004

/-!
# Weak local compactness and the KC square property

The diagonal image of a compact neighbourhood of one point is closed in the square.
Its complement gives disjoint neighbourhoods of this point and any other point.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample

/-- A weakly locally compact space with KC square is Hausdorff. -/
theorem t2Space_of_weaklyLocallyCompactSpace_of_kcSquare {X : Type*} [TopologicalSpace X]
    [WeaklyLocallyCompactSpace X] [h : KCSquare X] : T2Space X := by
  apply t2Space_iff_nhds.mpr
  intro x y hxy
  obtain ⟨K, hK, hx⟩ := exists_compact_mem_nhds x
  have hd : IsClosed (Function.diag '' K) :=
    KCSpace.isClosed_of_isCompact (self := h.kc) _ (hK.image (continuous_id.prodMk continuous_id))
  have hmem : (x, y) ∈ (Function.diag '' K)ᶜ := by
    rintro ⟨z, _, he⟩
    exact hxy ((congrArg Prod.fst he).symm.trans (congrArg Prod.snd he))
  obtain ⟨U, hU, V, hV, hUV⟩ := mem_nhds_prod_iff.mp (hd.isOpen_compl.mem_nhds hmem)
  refine ⟨U ∩ K, Filter.inter_mem hU hx, V, hV, Set.disjoint_left.mpr ?_⟩
  exact fun z hz hzV ↦ hUV (a := (z, z)) ⟨hz.1, hzV⟩ ⟨z, hz.2, rfl⟩

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.LocalArcBasics
section _Consolidated_005

/-!
# Local arcs in open subspaces and disjoint sums

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Local arc connectedness pulls back along an open embedding. -/
theorem locallyInjectivelyPathConnectedSpace_of_isOpenEmbedding
    [LocallyInjectivelyPathConnectedSpace Y]
    {f : X → Y} (hf : IsOpenEmbedding f) : LocallyInjectivelyPathConnectedSpace X := by
  constructor
  intro x U hU hx
  obtain ⟨V, hVo, hxV, hVU, hArc⟩ := LocallyInjectivelyPathConnectedSpace.exists_open (f x) (f '' U)
    (hf.isOpenMap U hU) (mem_image_of_mem f hx)
  have hr : V ⊆ range f := hVU.trans (image_subset_range _ _)
  have he : f '' (f ⁻¹' V) = V := image_preimage_eq_of_subset hr
  let e := (hf.isEmbedding.homeomorphImage (f ⁻¹' V)).trans (Homeomorph.setCongr he)
  refine ⟨f ⁻¹' V, hVo.preimage hf.continuous, hxV, ?_,
    (Homeomorph.injectivelyPathConnectedSpace_iff e).mpr hArc⟩
  intro y hy
  obtain ⟨z, hz, hzy⟩ := hVU hy
  exact hf.injective hzy ▸ hz

/-- An open embedding carries local arc-connected neighborhoods into the ambient space. -/
theorem exists_open_arc_of_isOpenEmbedding [LocallyInjectivelyPathConnectedSpace X] {f : X → Y}
    (hf : IsOpenEmbedding f) (x : X) {U : Set Y} (hU : IsOpen U) (hx : f x ∈ U) :
    ∃ V : Set Y, IsOpen V ∧ f x ∈ V ∧ V ⊆ U ∧ InjectivelyPathConnectedSpace V := by
  obtain ⟨W, ho, hw, hs, hArc⟩ := LocallyInjectivelyPathConnectedSpace.exists_open x (f ⁻¹' U)
    (hU.preimage hf.continuous) hx
  exact ⟨f '' W, hf.isOpenMap W ho, mem_image_of_mem f hw, image_subset_iff.mpr hs,
    (Homeomorph.injectivelyPathConnectedSpace_iff (hf.isEmbedding.homeomorphImage W)).mp hArc⟩

/-- A disjoint sum of locally arc-connected spaces is locally arc connected. -/
instance (priority := 100) locallyInjectivelyPathConnectedSpace_sum
    [LocallyInjectivelyPathConnectedSpace X] [LocallyInjectivelyPathConnectedSpace Y] :
    LocallyInjectivelyPathConnectedSpace (X ⊕ Y) := by
  constructor
  intro x U hU hx
  cases x with
  | inl x => exact exists_open_arc_of_isOpenEmbedding IsOpenEmbedding.inl x hU hx
  | inr y => exact exists_open_arc_of_isOpenEmbedding IsOpenEmbedding.inr y hU hx

/-- A disjoint sum is locally arc connected exactly when both summands are. -/
theorem locallyInjectivelyPathConnectedSpace_sum_iff :
    LocallyInjectivelyPathConnectedSpace (X ⊕ Y) ↔ LocallyInjectivelyPathConnectedSpace X ∧
        LocallyInjectivelyPathConnectedSpace Y :=
  ⟨fun _ ↦ ⟨locallyInjectivelyPathConnectedSpace_of_isOpenEmbedding (IsOpenEmbedding.inl (X := X) (Y
      := Y)),
    locallyInjectivelyPathConnectedSpace_of_isOpenEmbedding (IsOpenEmbedding.inr (X := X) (Y
        := Y))⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-- An indiscrete locally arc-connected space is arc connected. -/
theorem injectivelyPathConnectedSpace_of_indiscrete_of_locallyInjectivelyPathConnectedSpace
    [IndiscreteTopology X]
        [LocallyInjectivelyPathConnectedSpace X] : InjectivelyPathConnectedSpace X := by
  constructor
  intro x y hxy
  obtain ⟨V, hVo, hxV, _, hArc⟩ :=
    LocallyInjectivelyPathConnectedSpace.exists_open x univ isOpen_univ (mem_univ x)
  have he : V = univ := ((IndiscreteTopology.isOpen_iff V).mp hVo).resolve_left
    (Set.ne_empty_iff_nonempty.mpr ⟨x, hxV⟩)
  subst V
  let := (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.univ X)).mp hArc
  exact InjectivelyPathConnectedSpace.exists_injective_path x y hxy

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.LocallyCompactRemainderMetacompact
section _Consolidated_006

/-!
# Countable metacompactness with a locally compact open part

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- A Hausdorff space with a closed discrete remainder and a locally compact,
second-countable open part is countably metacompact. -/
theorem countablyMetacompactSpace_of_closed_discrete_locallyCompact_compl
    {X : Type*} [TopologicalSpace X] [T2Space X] {D : Set X}
    (hDc : IsClosed D) (hDd : IsDiscrete D)
    [LocallyCompactSpace (Dᶜ : Set X)] [SecondCountableTopology (Dᶜ : Set X)] :
    CountablyMetacompactSpace X := by
  apply countablyMetacompactSpace_of_closed_gdelta
  intro A hA
  let U : Set (Dᶜ : Set X) := Subtype.val ⁻¹' Aᶜ
  have hU : IsOpen U := hA.isOpen_compl.preimage continuous_subtypeVal
  let : LocallyCompactSpace U := hU.locallyCompactSpace
  have hs : IsSigmaCompact U := isSigmaCompact_iff_sigmaCompactSpace.mpr inferInstance
  have hi : Subtype.val '' U = Aᶜ ∩ Dᶜ := by
    ext x
    simp only [mem_image, Subtype.exists, mem_inter_iff]
    constructor
    · rintro ⟨_, hxD, hxU, rfl⟩
      exact ⟨hxU, hxD⟩
    · rintro ⟨hxA, hxD⟩
      exact ⟨x, hxD, hxA, rfl⟩
  have hs' : IsSigmaCompact (Aᶜ ∩ Dᶜ) := by
    rw [← hi]
    exact hs.image continuous_subtypeVal
  obtain ⟨K, hK, hKU⟩ := hs'
  have he : IsClosed (Aᶜ ∩ D) :=
    isClosed_of_subset_discrete_closed inter_subset_right hDd hDc
  have hG : IsGδ ((Aᶜ ∩ D)ᶜ ∩ ⋂ n, (K n)ᶜ) :=
    he.isOpen_compl.isGδ.inter (IsGδ.iInter_of_isOpen fun n ↦ (hK n).isClosed.isOpen_compl)
  convert hG using 1
  rw [← compl_iUnion, hKU]
  ext x
  simp only [mem_inter_iff, mem_compl_iff]
  tauto

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.LongOrderArcs
section _Consolidated_007

/-!
# Arc connectedness in long ordered spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [LinearOrder X] [TopologicalSpace X]

/-- If each nondegenerate closed interval is homeomorphic to the unit interval, every
order-convex set is arc connected in the subspace topology. -/
theorem injectivelyPathConnectedSpace_ordConnected_of_intervals
    (h : ∀ a b : X, a < b → Nonempty (Icc a b ≃ₜ unitInterval))
    {s : Set X} (hs : OrdConnected s) : InjectivelyPathConnectedSpace s := by
  refine ⟨fun x y hxy ↦ ?_⟩
  wlog hlt : x < y generalizing x y
  · obtain ⟨p, hp⟩ := this y x hxy.symm (lt_of_le_of_ne (not_lt.mp hlt) hxy.symm)
    exact ⟨p.symm, hp.comp unitInterval.symm_bijective.injective⟩
  obtain ⟨e⟩ := h x y hlt
  have hI := (Homeomorph.injectivelyPathConnectedSpace_iff e).mpr
      injectivelyPathConnectedSpace_unitInterval
  let x' : Icc x.val y.val := ⟨x, le_rfl, hlt.le⟩
  let y' : Icc x.val y.val := ⟨y, hlt.le, le_rfl⟩
  let f := Set.inclusion (hs.out x.property y.property)
  obtain ⟨p, hp⟩ := hI.exists_injective_path x' y' (fun he ↦ hxy (congrArg f he))
  have hf : Continuous f := continuous_inclusion _
  have hi : Function.Injective f := Set.inclusion_injective _
  exact ⟨p.map hf, hi.comp hp⟩

/-- If every nondegenerate closed order interval is a real interval, the order topology is
locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_of_intervals [OrderTopology X]
    (h : ∀ a b : X, a < b → Nonempty (Icc a b ≃ₜ unitInterval)) :
    LocallyInjectivelyPathConnectedSpace X := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  obtain ⟨V, hV, hVc, hxV, hVU⟩ := exists_isOpen_ordConnected_mem_subset hU hx
  exact ⟨V, hV, hxV, hVU, injectivelyPathConnectedSpace_ordConnected_of_intervals h hVc⟩

/-- The long line is locally arc connected. -/
theorem LongLine.locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    LongLine :=
  locallyInjectivelyPathConnectedSpace_of_intervals (fun _ _ h ↦ nonempty_homeomorph_Icc h)

/-- The long ray is locally arc connected. -/
theorem LongRay.locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace LongRay
    :=
  locallyInjectivelyPathConnectedSpace_of_intervals (fun _ _ h ↦ nonempty_homeomorph_Icc h)

/-- The open long ray is locally arc connected. -/
theorem OpenLongRay.locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    OpenLongRay := by
  let := LongRay.locallyInjectivelyPathConnectedSpace
  exact locallyInjectivelyPathConnectedSpace_open isOpen_Ioi

/-- The long circle is arc connected, through the continuous bijection from the long ray. -/
theorem LongCircle.injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace
    (OnePoint OpenLongRay) := by
  let := (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.univ LongRay)).mp
    (injectivelyPathConnectedSpace_ordConnected_of_intervals
      (fun _ _ h ↦ LongRay.nonempty_homeomorph_Icc h) (s := univ) inferInstance)
  apply injectivelyPathConnectedSpace_of_continuous_bijective continuous_ofLongRay _
      surjective_ofLongRay
  intro x y h
  generalize he : ofLongRay y = z
  rw [he] at h
  induction z using OnePoint.rec with
  | infty => exact (ofLongRay_eq_infty_iff _).mp h |>.trans ((ofLongRay_eq_infty_iff _).mp he).symm
  | coe p => exact (ofLongRay_eq_coe_iff _ _).mp h |>.trans ((ofLongRay_eq_coe_iff _ _).mp he).symm

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.OpenExtensionArcObstruction
section _Consolidated_008

/-!
# Arc-connectedness obstruction for the open extension

If `X` is totally path disconnected, then its open extension `OpenExtension X` is not arc
connected. Indeed, if `γ : I → OpenExtension X` is an injective path, then `γ ⁻¹' (range some)` is
an open subset of `I` whose complement contains at most one point, so it contains a nondegenerate
closed subinterval on which `γ` factors continuously into `X`, forcing `γ` to be constant there.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample

namespace OpenExtension

/-- The open extension of a totally path-disconnected space is not arc connected. -/
theorem not_injectivelyPathConnectedSpace_of_totallyPathDisconnectedSpace {X : Type*}
    [TopologicalSpace X]
    [Nonempty X] [TotallyPathDisconnectedSpace X] :
    ¬InjectivelyPathConnectedSpace (OpenExtension X) := by
  intro hac
  obtain ⟨x₀⟩ := ‹Nonempty X›
  have hne : (OpenExtension.point : OpenExtension X) ≠ OpenExtension.some x₀ := by
    intro h
    cases h
  obtain ⟨γ, hγ_inj⟩ := hac.exists_injective_path _ _ hne
  have hγ_cont : Continuous γ := γ.continuous
  have hval_ne : (γ 0 : OpenExtension X) = OpenExtension.point := γ.source
  have hmem_range : ∀ t : I, t ≠ 0 → γ t ∈ range (OpenExtension.some : X → OpenExtension X) := by
    intro t ht0
    cases h : γ t with
    | point => exact False.elim (ht0 (hγ_inj (h.trans hval_ne.symm)))
    | coe x => exact ⟨x, rfl⟩
  have hsub_range : ∀ t : I, (1 : ℝ) / 2 ≤ t.val →
      γ t ∈ range (OpenExtension.some : X → OpenExtension X) := by
    intro t ht
    apply hmem_range t
    intro ht0
    have : (t : ℝ) = 0 := congrArg Subtype.val ht0
    linarith
  let seg : I → I := fun s ↦ ⟨((1 : ℝ) + s.val) / 2, by
    constructor <;> linarith [s.property.1, s.property.2]⟩
  have hseg_cont : Continuous seg :=
    Continuous.subtype_mk ((continuous_const.add continuous_subtypeVal).div_const 2) _
  have hseg_ge : ∀ s : I, (1 : ℝ) / 2 ≤ (seg s).val := fun s ↦ by
    change (1 : ℝ) / 2 ≤ (1 + s.val) / 2
    linarith [s.property.1]
  let g : I → X := fun s ↦ (hsub_range (seg s) (hseg_ge s)).choose
  have hsome_g : ∀ s : I, OpenExtension.some (g s) = γ (seg s) :=
    fun s ↦ (hsub_range (seg s) (hseg_ge s)).choose_spec
  have hg_cont : Continuous g := by
    rw [OpenExtension.isOpenEmbedding_some.isInducing.continuous_iff]
    have heq : (OpenExtension.some ∘ g) = (γ ∘ seg) := funext hsome_g
    rw [heq]
    exact hγ_cont.comp hseg_cont
  have hg_const : g 0 = g 1 := by
    have hp : Joined (g 0) (g 1) := ⟨⟨⟨g, hg_cont⟩, rfl, rfl⟩⟩
    exact TotallyPathDisconnectedSpace.eq_of_joined _ _ hp
  have hγ_eq : γ (seg 0) = γ (seg 1) := by
    rw [← hsome_g 0, ← hsome_g 1, hg_const]
  have hseg_eq : seg 0 = seg 1 := hγ_inj hγ_eq
  have hval_eq : ((seg 0 : I) : ℝ) = ((seg 1 : I) : ℝ) := congrArg Subtype.val hseg_eq
  change ((1 : ℝ) + 0) / 2 = ((1 : ℝ) + 1) / 2 at hval_eq
  norm_num at hval_eq

end OpenExtension

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.OpenExtensionArcs
section _Consolidated_009

/-!
# Arcs and local arc connectedness of open extensions

The added point has the whole space as its only open neighbourhood. Replacing
one endpoint of an injective path by this point preserves continuity and injectivity.
Local arc connectedness of the extension is equivalent to local arc connectedness
of the original space together with global arc connectedness of the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenExtension

variable {X : Type*} [TopologicalSpace X]

private noncomputable def replaceSource {x y : X} (p : Path x y) : Path point (some y) where
  toFun := fun t ↦ if t = 0 then point else some (p t)
  continuous_toFun := by
    classical
    apply continuous_def.mpr
    intro U hU
    by_cases hp : point ∈ U
    · rw [eq_univ_of_isOpen_of_point_mem hU hp]
      simp
    · have he : (fun t ↦ if t = 0 then point else some (p t)) ⁻¹' U =
          ({0} : Set unitInterval)ᶜ ∩ (fun t ↦ some (p t)) ⁻¹' U := by
        ext t
        by_cases ht : t = 0 <;> simp [ht, hp]
      rw [he]
      exact isClosed_singleton.isOpen_compl.inter
        (hU.preimage (continuous_some.comp p.continuous))
  source' := by simp
  target' := by simp

private theorem replaceSource_injective {x y : X} (p : Path x y)
    (hp : Function.Injective p) : Function.Injective (replaceSource p) := by
  classical
  intro s t h
  change (if s = 0 then point else some (p s)) =
    (if t = 0 then point else some (p t)) at h
  by_cases hs : s = 0
  · subst s
    by_cases ht : t = 0
    · exact ht.symm
    · simp [ht] at h
  by_cases ht : t = 0
  · subst t
    simp [hs] at h
  exact hp (some_injective (by simpa [hs, ht] using h))

private theorem exists_injective_path_from_point [InjectivelyPathConnectedSpace X] [Nontrivial X]
    (x : X) : ∃ p : Path point (some x), Function.Injective p := by
  obtain ⟨y, hy⟩ := exists_ne x
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path y x hy
  exact ⟨replaceSource p, replaceSource_injective p hp⟩

/-- The open extension of a nontrivial arc-connected space is arc connected. -/
theorem injectivelyPathConnectedSpace [InjectivelyPathConnectedSpace X] [Nontrivial X] :
    InjectivelyPathConnectedSpace (OpenExtension X) := by
  refine ⟨fun a b hab ↦ ?_⟩
  induction a using OpenExtension.rec with
  | point =>
    induction b using OpenExtension.rec with
    | point => exact (hab rfl).elim
    | coe y => exact exists_injective_path_from_point y
  | coe x =>
    induction b using OpenExtension.rec with
    | point =>
      obtain ⟨p, hp⟩ := exists_injective_path_from_point x
      exact ⟨p.symm, hp.comp unitInterval.symm_bijective.injective⟩
    | coe y =>
      obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y
        (fun he ↦ hab (congrArg some he))
      exact ⟨p.map continuous_some, some_injective.comp hp⟩

/-- An arc-connected space that is not totally path disconnected has an arc-connected
open extension. -/
theorem injectivelyPathConnectedSpace_of_not_totallyPathDisconnected
    [InjectivelyPathConnectedSpace X]
    (hX : ¬TotallyPathDisconnectedSpace X) : InjectivelyPathConnectedSpace (OpenExtension X) := by
  rcases subsingleton_or_nontrivial X with h | h
  · let := h
    exact (hX inferInstance).elim
  · let := h
    exact injectivelyPathConnectedSpace

/-- The open extension is locally arc connected exactly when the original space is locally
arc connected and the whole extension is arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_iff :
    LocallyInjectivelyPathConnectedSpace (OpenExtension X) ↔
      LocallyInjectivelyPathConnectedSpace X ∧ InjectivelyPathConnectedSpace (OpenExtension X) := by
  constructor
  · intro h
    refine ⟨locallyInjectivelyPathConnectedSpace_of_isOpenEmbedding isOpenEmbedding_some, ?_⟩
    obtain ⟨V, hV, hpV, -, hA⟩ := h.exists_open point univ isOpen_univ (mem_univ _)
    have he : V = univ := eq_univ_of_isOpen_of_point_mem hV hpV
    subst V
    exact (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.univ _)).mp hA
  · rintro ⟨hX, hA⟩
    refine ⟨fun z U hU hz ↦ ?_⟩
    induction z using OpenExtension.rec with
    | point =>
      have he : U = univ := eq_univ_of_isOpen_of_point_mem hU hz
      subst U
      exact ⟨univ, isOpen_univ, mem_univ _, subset_rfl,
        (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.univ _)).mpr hA⟩
    | coe x =>
      exact LocallyInjectivelyPathConnectedSpace.exists_open_image isOpenEmbedding_some x hU hz

end TopologyByExample.OpenExtension

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.OrderedPaths
section _Consolidated_010

/-!
# Paths in orders with no separable interval

An open set contained in the closure of a countable ambient set is separable
in its own topology. A nonconstant connected separable image in a linear
order contains a nonempty separable interval. Thus a line whose nonempty
open intervals are nonseparable has only constant paths.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Ambient separability of an open set gives separability in its subspace topology. -/
theorem separableSpace_of_isOpen_isSeparable {X : Type*} [TopologicalSpace X]
    {S : Set X} (ho : IsOpen S) (hs : IsSeparable S) : SeparableSpace S := by
  obtain ⟨C, hCc, hSC⟩ := hs
  refine ⟨Subtype.val ⁻¹' C, hCc.preimage Subtype.val_injective, ?_⟩
  apply Subtype.dense_iff.mpr
  intro x hx
  apply mem_closure_iff.mpr
  intro U hU hxU
  obtain ⟨y, hyUS, hyC⟩ := mem_closure_iff.mp (hSC hx) (U ∩ S)
    (hU.inter ho) ⟨hxU, hx⟩
  exact ⟨y, hyUS.1, ⟨⟨y, hyUS.2⟩, hyC, rfl⟩⟩

/-- A connected separable domain has only constant continuous maps into such an order. -/
theorem continuous_apply_eq_of_no_separable_interval {X Y : Type*}
    [LinearOrder X] [TopologicalSpace X] [OrderTopology X]
    [TopologicalSpace Y] [PreconnectedSpace Y] [SeparableSpace Y]
    (hns : ∀ a b : X, a < b → ¬SeparableSpace (Ioo a b))
    {f : Y → X} (hf : Continuous f) (u v : Y) : f u = f v := by
  have hnot (s t : Y) : ¬f s < f t := by
    intro hst
    have hi : Ioo (f s) (f t) ⊆ range f :=
      Ioo_subset_Icc_self.trans ((isPreconnected_range hf).Icc_subset
        (mem_range_self s) (mem_range_self t))
    exact hns _ _ hst (separableSpace_of_isOpen_isSeparable isOpen_Ioo
      ((isSeparable_range hf).mono hi))
  exact le_antisymm (le_of_not_gt (hnot v u)) (le_of_not_gt (hnot u v))

/-- A line with no nonempty separable interval is totally path disconnected. -/
theorem totallyPathDisconnectedSpace_of_no_separable_interval {X : Type*}
    [LinearOrder X] [TopologicalSpace X] [OrderTopology X]
    (hns : ∀ a b : X, a < b → ¬SeparableSpace (Ioo a b)) :
    TotallyPathDisconnectedSpace X where
  eq_of_joined x y h := by
    obtain ⟨p⟩ := h
    simpa using continuous_apply_eq_of_no_separable_interval hns p.continuous 0 1

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.OrdinalRayArcs
section _Consolidated_011

/-!
# Countable path images in ray topologies on the first uncountable ordinal

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- If every continuous map from the unit interval has countable range, a nondiscrete
space is neither arc connected nor locally arc connected. -/
theorem not_injectivelyPathConnected_and_not_locally_of_countable_ranges
    {X : Type*} [TopologicalSpace X]
    (h : ∀ f : unitInterval → X, Continuous f → (range f).Countable)
    (hd : ¬ DiscreteTopology X) : ¬ InjectivelyPathConnectedSpace X ∧
        ¬ LocallyInjectivelyPathConnectedSpace X := by
  have noArc {x y : X} (p : Path x y) : ¬ Function.Injective p := by
    intro hi
    let := (h p p.continuous).to_subtype
    have hc := (Set.rangeFactorization_injective.mpr hi).countable
    have hle := Cardinal.mk_le_aleph0 (α := unitInterval)
    rw [Cardinal.mk_unitInterval] at hle
    exact Cardinal.aleph0_lt_continuum.not_ge hle
  constructor
  · intro hA
    obtain hsub | hnt := subsingleton_or_nontrivial X
    · exact hd inferInstance
    obtain ⟨x, y, hxy⟩ := exists_pair_ne X
    obtain ⟨p, hp⟩ := hA.exists_injective_path x y hxy
    exact noArc p hp
  · intro hL
    apply hd
    apply discreteTopology_iff_isOpen_singleton.mpr
    intro x
    obtain ⟨U, hU, hx, -, hA⟩ := hL.exists_open x univ isOpen_univ trivial
    have hs : U ⊆ {x} := by
      intro y hy
      by_contra hne
      obtain ⟨p, hp⟩ := hA.exists_injective_path (⟨y, hy⟩ : U) ⟨x, hx⟩
        (fun e ↦ hne (congrArg Subtype.val e))
      exact noArc (p.map continuous_subtypeVal) (Subtype.val_injective.comp hp)
    rwa [← hs.antisymm (singleton_subset_iff.mpr hx)]

namespace OrdinalRayArcs

/-- A separable domain has countable image in either upper ray topology on the countable
ordinals: the image of a countable dense set has a countable ordinal upper bound. -/
theorem countable_range_upper {D : Type*} [TopologicalSpace D] [SeparableSpace D]
    {X : Type*} [LinearOrder X] [TopologicalSpace X] (e : X ≃o OmegaOne)
    (hopen : ∀ a : X, IsOpen (Ioi a)) (f : D → X) (hf : Continuous f) : (range f).Countable := by
  obtain ⟨C, hC, hd⟩ := exists_countable_dense D
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable ((hC.image f).image e)
  have hs : range f ⊆ e ⁻¹' Iic b := by
    rintro _ ⟨x, rfl⟩
    by_contra hnot
    have hx : f x ∈ Ioi (e.symm b) := by
      change e.symm b < f x
      simpa using e.symm.strictMono (show b < e (f x) from lt_of_not_ge hnot)
    obtain ⟨y, hy, hyC⟩ := hd.inter_open_nonempty _ ((hopen _).preimage hf) ⟨x, hx⟩
    have hy' : b < e (f y) := by simpa using e.strictMono (show e.symm b < f y from hy)
    exact hy'.not_ge (hb ⟨f y, ⟨y, hyC, rfl⟩, rfl⟩)
  exact ((OmegaOne.countable_Iic _).preimage e.injective).mono hs

/-- Compact images in the left ray topology are bounded in the ordinal order, hence countable. -/
theorem countable_range_left {D : Type*} [TopologicalSpace D] [CompactSpace D]
    (f : D → LeftRay) (hf : Continuous f) : (range f).Countable := by
  let : ClosedIciTopology LeftRay := ⟨fun a ↦ by
    rw [← isOpen_compl_iff, compl_Ici]
    exact LeftRay.isOpen_iff.mpr (Or.inr ⟨a, rfl⟩)⟩
  obtain ⟨b, hb⟩ := (isCompact_range hf).bddAbove
  exact (OmegaOne.countable_Iic b).mono hb

private theorem not_discrete_of_upper {X : Type*} [LinearOrder X] [TopologicalSpace X]
    {a b : X} (hab : a < b) (h : ∀ {U : Set X}, IsOpen U → IsUpperSet U) :
    ¬ DiscreteTopology X := by
  intro _
  exact hab.ne' (h (isOpen_discrete ({a} : Set X)) hab.le (mem_singleton _))

/-- Neither form of arc connectedness holds for the right open-ray topology on the
first uncountable ordinal. -/
theorem right : ¬ InjectivelyPathConnectedSpace (WithUpper OmegaOne) ∧
    ¬ LocallyInjectivelyPathConnectedSpace (WithUpper OmegaOne) :=
  not_injectivelyPathConnected_and_not_locally_of_countable_ranges
    (countable_range_upper (OrderIso.refl OmegaOne) (fun _ ↦ isOpen_Ioi))
    (not_discrete_of_upper
      (show (⊥ : OmegaOne) < Order.succ (⊥ : OmegaOne) from Order.lt_succ _)
      Topology.IsUpper.isUpperSet_of_isOpen)

/-- Neither form of arc connectedness holds for the upper set topology on the first
uncountable ordinal. -/
theorem closedRay : ¬ InjectivelyPathConnectedSpace (WithUpperSet OmegaOne) ∧
    ¬ LocallyInjectivelyPathConnectedSpace (WithUpperSet OmegaOne) :=
  not_injectivelyPathConnected_and_not_locally_of_countable_ranges
    (countable_range_upper (OrderIso.refl OmegaOne)
      (fun a ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ioi a)))
    (not_discrete_of_upper
      (show (⊥ : OmegaOne) < Order.succ (⊥ : OmegaOne) from Order.lt_succ _)
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mp)

/-- Neither form of arc connectedness holds for the left ray topology on the first
uncountable ordinal. -/
theorem left : ¬ InjectivelyPathConnectedSpace LeftRay ∧
    ¬ LocallyInjectivelyPathConnectedSpace LeftRay :=
  not_injectivelyPathConnected_and_not_locally_of_countable_ranges
    countable_range_left (fun _ ↦ LeftRay.not_t1Space inferInstance)

end OrdinalRayArcs

end TopologyByExample

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.PathlessCone
section _Consolidated_012

/-!
# A uniform cone with pathless height

The height interval is the lexicographically ordered Hilbert cube. The positive
cylinder has its product topology; apex neighbourhoods contain a uniform initial strip.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample

/-- The strictly positive part of the lexicographic Hilbert cube. -/
abbrev PathlessConeHeight := ↥(Ioi (⊥ : LexicographicHilbertCube))

/-- A product of positive-height spines with one extra apex. -/
def PathlessCone (X : Type*) : Type _ := Option (X × PathlessConeHeight)

namespace PathlessCone

variable {X : Type*}

/-- The common endpoint of the cone's spines. -/
def apex : PathlessCone X := none

/-- An ordinary point of positive height. -/
def of (p : X × PathlessConeHeight) : PathlessCone X := some p

/-- The height is bottom at the apex. -/
def height : PathlessCone X → LexicographicHilbertCube
  | none => ⊥
  | some p => p.2.val

@[simp] theorem height_apex : height (apex : PathlessCone X) = ⊥ := rfl

@[simp] theorem height_of (p : X × PathlessConeHeight) : height (of p) = p.2.val := rfl

/-- The positive-part parametrization is injective. -/
theorem of_injective : Function.Injective (of : X × PathlessConeHeight → PathlessCone X) :=
  Option.some_injective _

/-- An ordinary point differs from the apex. -/
theorem of_ne_apex (p : X × PathlessConeHeight) : of p ≠ apex := Option.some_ne_none p

variable [TopologicalSpace X]

instance : TopologicalSpace (PathlessCone X) where
  IsOpen s := IsOpen ((of : X × PathlessConeHeight → PathlessCone X) ⁻¹' s) ∧
    (apex ∈ s → ∃ ε : LexicographicHilbertCube, ⊥ < ε ∧
      ∀ p : X × PathlessConeHeight, p.2.val < ε → of p ∈ s)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨⊤, bot_lt_top, fun _ _ ↦ trivial⟩⟩
  isOpen_inter := by
    rintro s t ⟨hs, hsa⟩ ⟨ht, hta⟩
    refine ⟨hs.inter ht, ?_⟩
    intro ha
    obtain ⟨ε, hε, hsε⟩ := hsa ha.1
    obtain ⟨δ, hδ, htδ⟩ := hta ha.2
    exact ⟨min ε δ, lt_min hε hδ, fun p hp ↦
      ⟨hsε p (hp.trans_le (min_le_left _ _)), htδ p (hp.trans_le (min_le_right _ _))⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion (fun s hs ↦ (hS s hs).1)
    · rintro ⟨s, hs, ha⟩
      obtain ⟨ε, hε, hstrip⟩ := (hS s hs).2 ha
      exact ⟨ε, hε, fun p hp ↦ mem_sUnion_of_mem (hstrip p hp) hs⟩

/-- Open sets have an open trace and contain a uniform strip whenever they contain the apex. -/
theorem isOpen_iff (s : Set (PathlessCone X)) :
    IsOpen s ↔ IsOpen ((of : X × PathlessConeHeight → PathlessCone X) ⁻¹' s) ∧
      (apex ∈ s → ∃ ε : LexicographicHilbertCube, ⊥ < ε ∧
        ∀ p : X × PathlessConeHeight, p.2.val < ε → of p ∈ s) := Iff.rfl

/-- The inclusion of the positive part is continuous. -/
theorem continuous_of : Continuous (of : X × PathlessConeHeight → PathlessCone X) :=
  continuous_def.mpr fun s hs ↦ (isOpen_iff s).mp hs |>.1

/-- An open set of the positive part is open in the cone. -/
theorem isOpen_image_of {U : Set (X × PathlessConeHeight)} (hU : IsOpen U) : IsOpen (of '' U) := by
  apply (isOpen_iff _).mpr
  refine ⟨?_, ?_⟩
  · simpa only [of_injective.preimage_image] using hU
  · rintro ⟨p, _, hp⟩
    exact False.elim (of_ne_apex p hp)

/-- The positive part is an open subspace with its original product topology. -/
theorem isOpenEmbedding_of : IsOpenEmbedding (of : X × PathlessConeHeight → PathlessCone X) :=
  .of_continuous_injective_isOpenMap continuous_of of_injective (fun _ ↦ isOpen_image_of)

/-- The cone's height function is continuous, including at the apex. -/
theorem continuous_height : Continuous (height : PathlessCone X → LexicographicHilbertCube) := by
  rw [continuous_def]
  intro U hU
  apply (isOpen_iff _).mpr
  refine ⟨?_, ?_⟩
  · exact hU.preimage (continuous_subtypeVal.comp continuous_snd)
  · intro hzero
    change (⊥ : LexicographicHilbertCube) ∈ U at hzero
    obtain ⟨ε, hε, hεU⟩ := (nhds_bot_basis (α := LexicographicHilbertCube)).mem_iff.mp
      (hU.mem_nhds hzero)
    exact ⟨ε, hε, fun p hp ↦ hεU hp⟩

/-- Uniform strips are open neighbourhoods of the apex. -/
theorem strip_mem_nhds {ε : LexicographicHilbertCube} (hε : ⊥ < ε) :
    {z : PathlessCone X | height z < ε} ∈ 𝓝 apex :=
  (isOpen_lt continuous_height continuous_const).mem_nhds hε

/-- Every apex neighbourhood contains a uniform strip. -/
theorem exists_strip_subset {U : Set (PathlessCone X)} (hU : U ∈ 𝓝 apex) :
    ∃ ε : LexicographicHilbertCube, ⊥ < ε ∧ {z : PathlessCone X | height z < ε} ⊆ U := by
  obtain ⟨V, hVU, hVo, ha⟩ := mem_nhds_iff.mp hU
  obtain ⟨ε, hε, hstrip⟩ := ((isOpen_iff V).mp hVo).2 ha
  refine ⟨ε, hε, fun z hz ↦ hVU ?_⟩
  cases z with
  | none => exact ha
  | some p => exact hstrip p hz

/-- The base space is placed at top height. -/
def base (x : X) : PathlessCone X :=
  of (x, ⟨⊤, show (⊥ : LexicographicHilbertCube) < ⊤ from bot_lt_top⟩)

/-- The top-height copy is continuous. -/
theorem continuous_base : Continuous (base : X → PathlessCone X) :=
  continuous_of.comp (continuous_id.prodMk continuous_const)

/-- The top-height copy preserves the base topology. -/
theorem isEmbedding_base : IsEmbedding (base : X → PathlessCone X) :=
  isOpenEmbedding_of.isEmbedding.comp (isEmbedding_prodMkLeft _)

omit [TopologicalSpace X] in
/-- The top-height copy is exactly the top height fibre. -/
theorem range_base : range (base : X → PathlessCone X) = height ⁻¹' {⊤} := by
  ext z
  constructor
  · rintro ⟨x, rfl⟩
    rfl
  · intro hz
    cases z with
    | none =>
      exact (bot_ne_top (show (⊥ : LexicographicHilbertCube) = ⊤ from hz)).elim
    | some p =>
      refine ⟨p.1, ?_⟩
      have he : p.2.val = ⊤ := hz
      have hp : p.2 = (⟨⊤, show (⊥ : LexicographicHilbertCube) < ⊤ from bot_lt_top⟩ :
          PathlessConeHeight) := Subtype.ext he
      cases p with
      | mk x t =>
        dsimp only at hp
        subst t
        rfl

/-- The base is a closed subspace of the cone. -/
theorem isClosedEmbedding_base : IsClosedEmbedding (base : X → PathlessCone X) :=
  ⟨isEmbedding_base, by rw [range_base]; exact isClosed_singleton.preimage continuous_height⟩

/-- Different positive and bottom heights have disjoint open neighbourhoods. -/
theorem separate_apex (p : X × PathlessConeHeight) :
    ∃ U V : Set (PathlessCone X), IsOpen U ∧ IsOpen V ∧ apex ∈ U ∧ of p ∈ V ∧
      Disjoint U V := by
  obtain ⟨a, ha, hap⟩ := exists_between (show ⊥ < p.2.val from p.2.property)
  refine ⟨{z | height z < a}, {z | a < height z},
    isOpen_lt continuous_height continuous_const,
    isOpen_lt continuous_const continuous_height, ha, hap, ?_⟩
  exact disjoint_left.mpr fun z hx hy ↦
    lt_asymm (show height z < a from hx) (show a < height z from hy)

instance [T2Space X] : T2Space (PathlessCone X) where
  t2 x y hxy := by
    cases x with
    | none =>
      cases y with
      | none => exact False.elim (hxy rfl)
      | some q => exact separate_apex q
    | some p =>
      cases y with
      | none =>
        obtain ⟨U, V, hU, hV, ha, hp, hd⟩ := separate_apex p
        exact ⟨V, U, hV, hU, hp, ha, hd.symm⟩
      | some q =>
        obtain ⟨U, V, hU, hV, hp, hq, hd⟩ :=
          t2_separation (show p ≠ q from fun he ↦ hxy (congrArg of he))
        refine ⟨of '' U, of '' V, isOpen_image_of hU, isOpen_image_of hV,
          mem_image_of_mem of hp, mem_image_of_mem of hq, ?_⟩
        exact hd.image of_injective.injOn (subset_univ _) (subset_univ _)

/-- Closed cylinder subsets bounded away from bottom stay closed in the cone. -/
theorem isClosed_image_of {K : Set (X × PathlessConeHeight)} (hK : IsClosed K)
    {δ : LexicographicHilbertCube} (hδ : ⊥ < δ)
    (hbound : ∀ p ∈ K, δ ≤ p.2.val) : IsClosed (of '' K) := by
  rw [← isOpen_compl_iff, isOpen_iff]
  refine ⟨?_, fun _ ↦ ⟨δ, hδ, ?_⟩⟩
  · simpa only [preimage_compl, of_injective.preimage_image] using hK.isOpen_compl
  · intro p hp
    rintro ⟨q, hq, hqp⟩
    exact hp.not_ge (of_injective hqp ▸ hbound q hq)

end PathlessCone
end TopologyByExample

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.PathlessConeConnected
section _Consolidated_013

/-!
# Connectedness and paths in the pathless cone

Each fibre together with the apex is a continuous image of the connected
lexicographic cube. Height is constant along every path; when the base is also
totally path disconnected, all paths in the cone are constant.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.PathlessCone

variable {X : Type*}

/-- Parametrize a fibre by the entire height cube, sending bottom to the apex. -/
def radial (x : X) (t : LexicographicHilbertCube) : PathlessCone X :=
  if h : ⊥ < t then of (x, ⟨t, h⟩) else apex

@[simp] theorem radial_bot (x : X) : radial x ⊥ = apex := by simp [radial]

/-- Height recovers the radial parameter. -/
@[simp] theorem height_radial (x : X) (t : LexicographicHilbertCube) :
    height (radial x t) = t := by
  dsimp only [radial]
  split_ifs with h
  · rfl
  · exact (le_antisymm (not_lt.mp h) bot_le).symm

variable [TopologicalSpace X]

/-- Each radial parametrization is continuous, including at its endpoint. -/
theorem continuous_radial (x : X) : Continuous (radial x) := by
  have hpositive : ContinuousOn (radial x) (Ioi ⊥) := by
    rw [continuousOn_iff_continuous_domRestrict]
    convert continuous_of.comp (continuous_const.prodMk
      (continuous_id : Continuous (id : PathlessConeHeight → PathlessConeHeight))) using 1
    · funext t
      exact dite_eq_left t.property
  rw [continuous_iff_continuousAt]
  intro t
  by_cases ht : ⊥ < t
  · exact (hpositive t ht).continuousAt (isOpen_Ioi.mem_nhds ht)
  · have ht0 : t = ⊥ := le_antisymm (not_lt.mp ht) bot_le
    subst t
    rw [continuousAt_def, radial_bot]
    intro U hU
    obtain ⟨ε, hε, hstrip⟩ := exists_strip_subset hU
    apply mem_of_superset ((isOpen_Iio (a := ε)).mem_nhds hε)
    intro s hs
    apply hstrip
    change height (radial x s) < ε
    rw [height_radial]
    exact hs

instance : ConnectedSpace (PathlessCone X) where
  toNonempty := ⟨apex⟩
  isPreconnected_univ := by
    apply isPreconnected_of_forall apex
    intro z _
    cases z with
    | none =>
      exact ⟨{apex}, subset_univ _, mem_singleton _, mem_singleton _,
        isPreconnected_singleton⟩
    | some p =>
      refine ⟨range (radial p.1), subset_univ _, ⟨⊥, radial_bot _⟩, ?_,
        isPreconnected_range (continuous_radial _)⟩
      exact ⟨p.2.val, dite_eq_left p.2.property⟩

/-- Local connectedness of the cone forces local connectedness of the base. -/
theorem locallyConnectedSpace_of [LocallyConnectedSpace (PathlessCone X)] :
    LocallyConnectedSpace X := by
  let : LocallyConnectedSpace (X × PathlessConeHeight) :=
    isOpenEmbedding_of.locallyConnectedSpace
  let : Nonempty PathlessConeHeight :=
    ⟨⟨⊤, show (⊥ : LexicographicHilbertCube) < ⊤ from bot_lt_top⟩⟩
  exact ((isOpenMap_fst (X := X) (Y := PathlessConeHeight)).isQuotientMap
    continuous_fst Prod.fst_surjective).isCoinducing.locallyConnectedSpace

/-- Height is constant along each path. -/
theorem height_eq_of_joined {z w : PathlessCone X} (h : Joined z w) : height z = height w :=
  TotallyPathDisconnectedSpace.eq_of_joined _ _ (h.map continuous_height)

/-- A positive-height path remains entirely in the cylinder. -/
theorem joinedIn_cylinder {p q : X × PathlessConeHeight} (h : Joined (of p) (of q)) :
    JoinedIn (range (of : X × PathlessConeHeight → PathlessCone X)) (of p) (of q) := by
  obtain ⟨γ⟩ := h
  let : PathConnectedSpace unitInterval := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected (nonempty_Icc.mpr zero_le_one))
  refine ⟨γ, fun t ↦ ?_⟩
  have hh : height (of p) = height (γ t) := by
    have hj := (PathConnectedSpace.joined (0 : unitInterval) t).map γ.continuous
    rw [γ.source] at hj
    exact height_eq_of_joined hj
  cases he : γ t with
  | none =>
    rw [he] at hh
    exact ((show ⊥ < p.2.val from p.2.property).ne' hh).elim
  | some r => exact ⟨r, rfl⟩

instance [TotallyPathDisconnectedSpace X] : TotallyPathDisconnectedSpace (PathlessCone X) := by
  constructor
  intro z w h
  have hh := height_eq_of_joined h
  cases z with
  | none =>
    cases w with
    | none => rfl
    | some q => exact ((show ⊥ < q.2.val from q.2.property).ne hh).elim
  | some p =>
    cases w with
    | none => exact ((show ⊥ < p.2.val from p.2.property).ne' hh).elim
    | some q =>
      have hj : JoinedIn (of '' univ) (of p) (of q) := by
        simpa only [image_univ] using joinedIn_cylinder h
      have hpq := (isOpenEmbedding_of.isEmbedding.isInducing.joinedIn_image
        (mem_univ p) (mem_univ q)).mp hj
      have hx := TotallyPathDisconnectedSpace.eq_of_joined _ _
        (hpq.joined.map continuous_fst)
      exact congrArg of (Prod.ext hx (Subtype.ext hh))

instance [Nonempty X] : Nontrivial (PathlessCone X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact ⟨⟨base x, apex, of_ne_apex _⟩⟩

/-- A fibre prevents the cone from being biconnected. -/
theorem not_biconnectedSpace [Nonempty X] [T2Space X] :
    ¬BiconnectedSpace (PathlessCone X) := by
  intro h
  let := h
  obtain ⟨x⟩ := ‹Nonempty X›
  have he := BiconnectedSpace.eq_of_continuous (continuous_radial x) ⊥ ⊤
  have hh := congrArg height he
  rw [height_radial, height_radial] at hh
  exact bot_ne_top hh

end TopologyByExample.PathlessCone

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.PathlessConeDowker
section _Consolidated_014

/-!
# Closed slabs and Dowker obstructions in the pathless cone

Each positive closed slab is a product with a compact interval. Such an
interval contains a nontrivial convergent sequence, so normality of the cone
would force countable paracompactness of the base.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.PathlessCone

variable {X : Type*} [TopologicalSpace X]

/-- The product parametrization of a positive closed slab. -/
def slabMap (δ : LexicographicHilbertCube) (hδ : ⊥ < δ)
    (p : X × Icc δ ⊤) : PathlessCone X :=
  of (p.1, ⟨p.2.val, hδ.trans_le p.2.property.1⟩)

/-- A positive slab carries the product topology. -/
theorem isEmbedding_slabMap (δ : LexicographicHilbertCube) (hδ : ⊥ < δ) :
    IsEmbedding (slabMap (X := X) δ hδ) := by
  have hsub : Icc δ ⊤ ⊆ Ioi (⊥ : LexicographicHilbertCube) :=
    fun _ ht ↦ hδ.trans_le ht.1
  exact isOpenEmbedding_of.isEmbedding.comp
    ((IsEmbedding.id).prodMap (IsEmbedding.inclusion hsub))

omit [TopologicalSpace X] in
/-- A slab is exactly a height superlevel set. -/
theorem range_slabMap (δ : LexicographicHilbertCube) (hδ : ⊥ < δ) :
    range (slabMap (X := X) δ hδ) = {z | δ ≤ height z} := by
  ext z
  constructor
  · rintro ⟨p, rfl⟩
    exact p.2.property.1
  · intro hz
    cases z with
    | none => exact False.elim (hδ.not_ge hz)
    | some p => exact ⟨(p.1, ⟨p.2.val, hz, le_top⟩), rfl⟩

/-- Positive slabs are closed subspaces of the cone. -/
theorem isClosedEmbedding_slabMap (δ : LexicographicHilbertCube) (hδ : ⊥ < δ) :
    IsClosedEmbedding (slabMap (X := X) δ hδ) := by
  refine ⟨isEmbedding_slabMap δ hδ, ?_⟩
  rw [range_slabMap]
  exact isClosed_le continuous_const continuous_height

/-- A non-countably-paracompact base gives a nonnormal pathless cone. -/
theorem not_normalSpace (hX : ¬CountablyParacompactSpace X) :
    ¬NormalSpace (PathlessCone X) := by
  intro h
  let := h
  obtain ⟨δ, hδ, hδtop⟩ := exists_between (bot_lt_top :
    (⊥ : LexicographicHilbertCube) < ⊤)
  let : NormalSpace (X × Icc δ ⊤) := (isClosedEmbedding_slabMap δ hδ).normalSpace
  obtain ⟨u, _, hu, ht⟩ := exists_seq_strictAnti_tendsto' hδtop
  let v : ℕ → Icc δ ⊤ := fun n ↦ ⟨u n, (hu n).1.le, (hu n).2.le⟩
  let z : Icc δ ⊤ := ⟨δ, le_rfl, le_top⟩
  apply hX
  apply countablyParacompactSpace_of_normalSpace_prod_of_tendsto (y := v) (z := z)
  · intro n hn
    exact (hu n).1.ne' (congrArg Subtype.val hn)
  · exact tendsto_subtype_rng.mpr ht

/-- Failure of countable metacompactness passes from the closed base to the cone. -/
theorem not_countablyMetacompactSpace (hX : ¬CountablyMetacompactSpace X) :
    ¬CountablyMetacompactSpace (PathlessCone X) := by
  intro h
  let := h
  exact hX isClosedEmbedding_base.countablyMetacompactSpace

/-- Normality of the cone forces countable paracompactness of its original space. -/
theorem countablyParacompactSpace_of_normalSpace [NormalSpace (PathlessCone X)] :
    CountablyParacompactSpace X := by
  by_contra h
  exact not_normalSpace h inferInstance

/-- Countable metacompactness passes to the closed top-height copy. -/
theorem countablyMetacompactSpace_of [CountablyMetacompactSpace (PathlessCone X)] :
    CountablyMetacompactSpace X := isClosedEmbedding_base.countablyMetacompactSpace

end TopologyByExample.PathlessCone

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.PathlessConeLocal
section _Consolidated_015

/-!
# Slices, local properties, chains and cardinality of the pathless cone

Each positive height slice of the cone is a closed copy of the original space.
A compact apex neighbourhood contains such a slice, so weak local compactness
of the cone forces compactness of the space. The height map is continuous and,
for a nonempty space, surjective onto the lexicographic Hilbert cube, which fails
the countable chain condition. A continuous real function on the
space, multiplied by a height cut-off that vanishes near the apex, extends to
the cone. An isolated point gives an open copy of the positive heights, a
nonempty Baire space. Finally the cone over a space of at least continuum
cardinality has the cardinality of the space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped Cardinal

universe u

namespace TopologyByExample.PathlessCone

section Slices

variable {X : Type*}

/-- The top of the positive heights. -/
def topHeight : PathlessConeHeight := ⟨⊤, (bot_lt_top : (⊥ : LexicographicHilbertCube) < ⊤)⟩

/-- The copy of the space at a fixed positive height. -/
def slice (t : PathlessConeHeight) (x : X) : PathlessCone X := of (x, t)

/-- Each height slice is injective. -/
theorem slice_injective (t : PathlessConeHeight) : Function.Injective (slice (X := X) t) :=
  fun _ _ h ↦ congrArg Prod.fst (of_injective h)

variable [TopologicalSpace X]

/-- A height slice carries the original topology. -/
theorem isEmbedding_slice (t : PathlessConeHeight) : IsEmbedding (slice (X := X) t) :=
  isOpenEmbedding_of.isEmbedding.comp (isEmbedding_prodMkLeft _)

omit [TopologicalSpace X] in
/-- A height slice is exactly a height fibre. -/
theorem range_slice (t : PathlessConeHeight) :
    range (slice (X := X) t) = height ⁻¹' {t.val} := by
  ext z
  constructor
  · rintro ⟨x, rfl⟩
    rfl
  · intro hz
    cases z with
    | none => exact absurd (show (⊥ : LexicographicHilbertCube) = t.val from hz) t.property.ne
    | some p =>
      obtain ⟨x, s⟩ := p
      have hs : s = t := Subtype.ext hz
      subst hs
      exact ⟨x, rfl⟩

/-- Height slices are closed copies of the original space. -/
theorem isClosedEmbedding_slice (t : PathlessConeHeight) :
    IsClosedEmbedding (slice (X := X) t) :=
  ⟨isEmbedding_slice t, by rw [range_slice]; exact isClosed_singleton.preimage continuous_height⟩

/-- First countability passes from the cone to the top-height copy of the space. -/
theorem firstCountableTopology_of [FirstCountableTopology (PathlessCone X)] :
    FirstCountableTopology X :=
  isEmbedding_base.firstCountableTopology

/-- A compact apex neighbourhood contains a closed height slice, so the space is compact. -/
theorem compactSpace_of_weaklyLocallyCompactSpace [WeaklyLocallyCompactSpace (PathlessCone X)] :
    CompactSpace X := by
  obtain ⟨N, hN, hNa⟩ := exists_compact_mem_nhds (apex : PathlessCone X)
  obtain ⟨ε, hε, hεN⟩ := exists_strip_subset hNa
  obtain ⟨t, ht, htε⟩ := exists_between hε
  let t' : PathlessConeHeight := ⟨t, ht⟩
  have hsub : range (slice (X := X) t') ⊆ N := by
    rintro _ ⟨x, rfl⟩
    exact hεN (show height (slice (X := X) t' x) < ε from htε)
  have hc : IsCompact (range (slice (X := X) t')) :=
    hN.of_isClosed_subset (isClosedEmbedding_slice t').isClosed_range hsub
  rw [← isCompact_univ_iff, (isEmbedding_slice t').isInducing.isCompact_iff, image_univ]
  exact hc

omit [TopologicalSpace X] in
/-- Over a nonempty space every height is attained. -/
theorem height_surjective [Nonempty X] :
    Function.Surjective (height : PathlessCone X → LexicographicHilbertCube) := by
  intro t
  rcases eq_or_ne t ⊥ with rfl | ht
  · exact ⟨apex, rfl⟩
  · exact ⟨of (Classical.arbitrary X, ⟨t, bot_lt_iff_ne_bot.2 ht⟩), rfl⟩

/-- The cone over a nonempty space fails the countable chain condition, since the height map
is a continuous surjection onto the lexicographic Hilbert cube, which fails it. -/
theorem not_countableChainCondition [Nonempty X] :
    ¬∀ S : Set (Set (PathlessCone X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  not_countableChainCondition_of_surjective continuous_height height_surjective
    LexicographicHilbertCube.not_countableChainCondition

/-- Pseudocompactness passes from the cone to the space: a continuous real function on the
space, times a height cut-off vanishing near the apex, is continuous on the cone and agrees
with the function on the top-height copy. -/
theorem pseudocompactSpace_of [h : PseudocompactSpace (PathlessCone X)] :
    PseudocompactSpace X := by
  obtain ⟨a, ha, hatop⟩ := exists_between (bot_lt_top : (⊥ : LexicographicHilbertCube) < ⊤)
  obtain ⟨φ, hφa, hφtop, -⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_Iic : IsClosed (Iic a))
    (isClosed_singleton : IsClosed {(⊤ : LexicographicHilbertCube)})
    (disjoint_singleton_right.2 (not_le.2 hatop))
  refine ⟨fun f ↦ ?_⟩
  let F : PathlessCone X → ℝ := fun z ↦ match z with
    | none => 0
    | some p => f p.1 * φ p.2.val
  have hF : Continuous F := by
    refine continuous_iff_continuousAt.2 fun z ↦ ?_
    cases z with
    | none =>
      change ContinuousAt F apex
      have h0 : (fun _ ↦ (0 : ℝ)) =ᶠ[𝓝 (apex : PathlessCone X)] F := by
        filter_upwards [strip_mem_nhds (X := X) ha] with z hz
        cases z with
        | none => rfl
        | some p =>
          change (0 : ℝ) = f p.1 * φ p.2.val
          rw [hφa (show p.2.val ∈ Iic a from le_of_lt hz), Pi.zero_apply, mul_zero]
      exact continuousAt_const.congr h0
    | some p =>
      have hc : Continuous (F ∘ of) := (f.continuous.comp continuous_fst).mul
        (φ.continuous.comp (continuous_subtypeVal.comp continuous_snd))
      exact isOpenEmbedding_of.continuousAt_iff.1 hc.continuousAt
  have hsub : range f ⊆ range (⟨F, hF⟩ : C(PathlessCone X, ℝ)) := by
    rintro _ ⟨x, rfl⟩
    refine ⟨base x, ?_⟩
    change f x * φ ⊤ = f x
    rw [hφtop (mem_singleton _), Pi.one_apply, mul_one]
  obtain ⟨h1, h2⟩ := h.bddAbove_and_bddBelow_range ⟨F, hF⟩
  exact ⟨h1.mono hsub, h2.mono hsub⟩

end Slices

section Category

variable {X : Type*} [TopologicalSpace X]

/-- Over an isolated point, the positive-height part of the radial segment (apex excluded) is
an open copy of the positive heights. -/
theorem isOpenEmbedding_positiveRadial {p : X} (hp : IsOpen ({p} : Set X)) :
    IsOpenEmbedding (fun t : PathlessConeHeight ↦ slice t p) := by
  have hm : IsOpenEmbedding (Prod.mk p : PathlessConeHeight → X × PathlessConeHeight) :=
    .of_continuous_injective_isOpenMap (continuous_const.prodMk continuous_id)
      (fun _ _ h ↦ congrArg Prod.snd h)
      (fun U hU ↦ by rw [← singleton_prod]; exact hp.prod hU)
  exact isOpenEmbedding_of.comp hm

/-- A cone over a space with an isolated point is of second category: the positive-height
radial segment over the isolated point is open, and it is a nonempty locally compact Hausdorff
space, hence a Baire space. -/
theorem not_isMeagre_univ_of_hasIsolatedPoint [HasIsolatedPoint X] :
    ¬IsMeagre (univ : Set (PathlessCone X)) := by
  obtain ⟨p, hp⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  have hj := isOpenEmbedding_positiveRadial hp
  have : LocallyCompactSpace PathlessConeHeight := isOpen_Ioi.locallyCompactSpace
  have : Nonempty PathlessConeHeight := ⟨topHeight⟩
  exact fun hM ↦ not_isMeagre_univ_of_baireSpace (X := PathlessConeHeight)
    (hM.preimage_of_isOpenMap hj.continuous hj.isOpenMap)

end Category

section Cardinality

/-- A cone over a space of at least continuum cardinality has the cardinality of the space. -/
theorem cardinal_eq_of_continuum_le {X : Type u} (h : Cardinal.continuum.{u} ≤ #X) :
    #(PathlessCone X) = #X := by
  have hX : ℵ₀ ≤ #X := Cardinal.aleph0_le_continuum.trans h
  have hH : Cardinal.lift.{u} #PathlessConeHeight ≤ #X := by
    rw [← Cardinal.lift_continuum.{u, 0}] at h
    exact (Cardinal.lift_le.2 ((Cardinal.mk_subtype_le _).trans
      LexicographicHilbertCube.cardinality_continuum.le)).trans h
  refine le_antisymm ?_ (Cardinal.mk_le_of_injective (slice_injective topHeight))
  calc #(PathlessCone X)
      = #(X × PathlessConeHeight) + 1 := Cardinal.mk_option
    _ = #X * Cardinal.lift.{u} #PathlessConeHeight + 1 := by
      rw [Cardinal.mk_prod, Cardinal.lift_uzero]
    _ ≤ #X * #X + #X := by
      gcongr
      exact Cardinal.one_le_aleph0.trans hX
    _ = #X := by rw [Cardinal.mul_eq_self hX, Cardinal.add_eq_self hX]

end Cardinality

end TopologyByExample.PathlessCone

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.PathlessConeRegular
section _Consolidated_016

/-!
# Complete regularity of the pathless cone

A cylinder separator is combined with a height cutoff which is constantly one
near bottom. The resulting function extends continuously over the apex.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.PathlessCone

variable {X : Type*} [TopologicalSpace X]

/-- Extend an interval-valued cylinder function by the value one at the apex. -/
def extendOne (f : X × PathlessConeHeight → unitInterval) : PathlessCone X → unitInterval
  | none => 1
  | some p => f p

/-- A cylinder function constantly one on an initial strip extends continuously. -/
theorem continuous_extendOne {f : X × PathlessConeHeight → unitInterval} (hf : Continuous f)
    {ε : LexicographicHilbertCube} (hε : ⊥ < ε)
    (he : ∀ p, p.2.val < ε → f p = 1) : Continuous (extendOne f) := by
  rw [continuous_def]
  intro U hU
  apply (isOpen_iff _).mpr
  refine ⟨hU.preimage hf, fun ha ↦ ⟨ε, hε, fun p hp ↦ ?_⟩⟩
  change f p ∈ U
  rw [he p hp]
  exact ha

instance [CompletelyRegularSpace X] : CompletelyRegularSpace (PathlessCone X) := by
  rw [completelyRegularSpace_iff_isOpen]
  intro z U hU hz
  cases z with
  | none =>
    obtain ⟨ε, hε, hεU⟩ := exists_strip_subset (hU.mem_nhds hz)
    obtain ⟨g, hg, hg0, hg1⟩ := CompletelyRegularSpace.completely_regular
      (⊥ : LexicographicHilbertCube) (Ici ε) isClosed_Ici (not_le.mpr hε)
    refine ⟨g ∘ height, hg.comp continuous_height, hg0, ?_⟩
    intro z hzu
    apply hg1
    change ε ≤ height z
    exact le_of_not_gt fun h ↦ hzu (hεU h)
  | some p =>
    obtain ⟨f, hf, hf0, hf1⟩ := CompletelyRegularSpace.completely_regular_isOpen
      p (of ⁻¹' U) ((isOpen_iff U).mp hU).1 hz
    obtain ⟨a, ha, hap⟩ := exists_between (show ⊥ < p.2.val from p.2.property)
    obtain ⟨g, hg, hg0, hg1⟩ := CompletelyRegularSpace.completely_regular
      p.2.val (Iic a) isClosed_Iic (not_le.mpr hap)
    let F : X × PathlessConeHeight → unitInterval := fun q ↦ max (f q) (g q.2.val)
    have hF : Continuous F := hf.max (hg.comp (continuous_subtypeVal.comp continuous_snd))
    have hF1 (q : X × PathlessConeHeight) (hq : q.2.val < a) : F q = 1 := by
      change max (f q) (g q.2.val) = 1
      rw [hg1 hq.le]
      exact max_eq_right (unitInterval.le_one _)
    refine ⟨extendOne F, continuous_extendOne hF ha hF1, ?_, ?_⟩
    · change max (f p) (g p.2.val) = 0
      rw [hf0, hg0, max_self]
    · intro z hzU
      cases z with
      | none => rfl
      | some q =>
        change max (f q) (g q.2.val) = 1
        rw [hf1 hzU]
        exact max_eq_left (unitInterval.le_one _)

end TopologyByExample.PathlessCone

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.PathlessConeTransfers
section _Consolidated_017

/-!
# Additional transfer theorems for the pathless cone

This file collects closed-base reflections, separation transfers, local connectedness,
and countable metacompactness for `TopologyByExample.PathlessCone`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.PathlessCone

variable {X : Type*} [TopologicalSpace X]

/-! ### Closed-base reflection transfers -/

/-- T₀ passes from the pathless cone to its base. -/
theorem t0Space_of [T0Space (PathlessCone X)] : T0Space X :=
  isEmbedding_base.t0Space

/-- T₁ passes from the pathless cone to its base. -/
theorem t1Space_of [T1Space (PathlessCone X)] : T1Space X :=
  isEmbedding_base.t1Space

/-- Hausdorffness passes from the pathless cone to its base. -/
theorem t2Space_of [T2Space (PathlessCone X)] : T2Space X :=
  isEmbedding_base.t2Space

/-- The Urysohn property passes from the pathless cone to its base. -/
theorem t25Space_of [T25Space (PathlessCone X)] : T25Space X :=
  isEmbedding_base.t25Space

/-- Functional Hausdorffness passes from the pathless cone to its base. -/
theorem functionallyHausdorffSpace_of [FunctionallyHausdorffSpace (PathlessCone X)] :
    FunctionallyHausdorffSpace X :=
  FunctionallyHausdorffSpace.of_injective_continuous isEmbedding_base.injective continuous_base

/-- Regularity passes from the pathless cone to its base. -/
theorem regularSpace_of [RegularSpace (PathlessCone X)] : RegularSpace X :=
  isEmbedding_base.isInducing.regularSpace

/-- Complete regularity passes from the pathless cone to its base. -/
theorem completelyRegularSpace_of [CompletelyRegularSpace (PathlessCone X)] :
    CompletelyRegularSpace X :=
  isEmbedding_base.isInducing.completelyRegularSpace

/-- Complete normality passes from the pathless cone to its base. -/
theorem completelyNormalSpace_of [CompletelyNormalSpace (PathlessCone X)] :
    CompletelyNormalSpace X :=
  isEmbedding_base.isInducing.completelyNormalSpace

/-- Perfect normality passes from the pathless cone to its base. -/
theorem perfectlyNormalSpace_of [PerfectlyNormalSpace (PathlessCone X)] :
    PerfectlyNormalSpace X :=
  isEmbedding_base.isInducing.perfectlyNormalSpace

/-! ### Forward separation transfers -/

/-- The apex is closed in the pathless cone regardless of the base's separation axioms. -/
theorem isClosed_singleton_apex : IsClosed ({apex} : Set (PathlessCone X)) := by
  have he : ({apex} : Set (PathlessCone X)) = height ⁻¹' {⊥} := by
    ext z
    cases z with
    | none =>
      change (none : PathlessCone X) = apex ↔ (⊥ : LexicographicHilbertCube) = ⊥
      simp [apex]
    | some p =>
      change (some p : PathlessCone X) = apex ↔ p.2.val = ⊥
      have hne : p.2.val ≠ ⊥ :=
        ne_of_gt (show (⊥ : LexicographicHilbertCube) < p.2.val from p.2.property)
      simp [apex, hne]
  rw [he]
  exact isClosed_singleton.preimage continuous_height

/-- The pathless cone preserves T₀. -/
theorem t0Space [T0Space X] : T0Space (PathlessCone X) := by
  refine ⟨fun z w hzw ↦ ?_⟩
  have hh : height z = height w := (hzw.map continuous_height).eq
  cases z with
  | none =>
    cases w with
    | none => rfl
    | some q =>
      have hq : (⊥ : LexicographicHilbertCube) < q.2.val := q.2.property
      exact False.elim (ne_of_lt hq hh)
  | some p =>
    cases w with
    | none =>
      have hp : (⊥ : LexicographicHilbertCube) < p.2.val := p.2.property
      exact False.elim (ne_of_gt hp hh)
    | some q =>
      have hinsep : Inseparable p q := by
        rw [inseparable_iff_forall_isOpen]
        intro U hU
        have h := hzw.mem_open_iff (isOpen_image_of hU)
        change of p ∈ of '' U ↔ of q ∈ of '' U at h
        simpa only [of_injective.mem_set_image] using h
      exact congrArg of hinsep.eq

/-- The pathless cone preserves T₁. -/
theorem t1Space [T1Space X] : T1Space (PathlessCone X) := by
  refine ⟨fun z ↦ ?_⟩
  cases z with
  | none => exact isClosed_singleton_apex
  | some p =>
    have hcl : IsClosed ({p} : Set (X × PathlessConeHeight)) := isClosed_singleton
    have hbd : ∀ q ∈ ({p} : Set (X × PathlessConeHeight)), p.2.val ≤ q.2.val := by
      rintro q rfl; exact le_rfl
    change IsClosed ({of p} : Set (PathlessCone X))
    simpa only [image_singleton] using
      isClosed_image_of hcl (show (⊥ : LexicographicHilbertCube) < p.2.val from p.2.property) hbd

/-- The pathless cone preserves regularity. -/
theorem regularSpace [RegularSpace X] : RegularSpace (PathlessCone X) := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro z U hU
  cases z with
  | none =>
    obtain ⟨ε, hε, hεU⟩ := exists_strip_subset hU
    obtain ⟨δ, hδ0, hδε⟩ := exists_between hε
    refine ⟨{u | height u ≤ δ}, ?_, isClosed_le continuous_height continuous_const, ?_⟩
    · exact mem_of_superset (strip_mem_nhds (X := X) hδ0) fun u (hu : height u < δ) ↦ le_of_lt hu
    · exact fun u hu ↦ hεU (lt_of_le_of_lt hu hδε)
  | some p =>
    have hpre : of ⁻¹' U ∈ 𝓝 p := (continuous_of.tendsto p).eventually hU
    obtain ⟨K, hKn, hKc, hKU⟩ := exists_mem_nhds_isClosed_subset hpre
    have hp_pos : (⊥ : LexicographicHilbertCube) < p.2.val := p.2.property
    obtain ⟨δ, hδ0, hδp⟩ := exists_between hp_pos
    have hc : Continuous (fun q : X × PathlessConeHeight ↦ q.2.val) :=
      continuous_subtypeVal.comp continuous_snd
    let H := K ∩ {q : X × PathlessConeHeight | δ ≤ q.2.val}
    have hHn : H ∈ 𝓝 p := inter_mem hKn
      (mem_of_superset ((isOpen_lt continuous_const hc).mem_nhds hδp)
        fun _ (hx : δ < _) ↦ le_of_lt hx)
    have hHc : IsClosed H := hKc.inter (isClosed_le continuous_const hc)
    refine ⟨of '' H, ?_, isClosed_image_of hHc hδ0 (fun _ h ↦ h.2), ?_⟩
    · change of '' H ∈ 𝓝 (of p)
      rw [← isOpenEmbedding_of.map_nhds_eq p]
      exact Filter.image_mem_map hHn
    · rintro _ ⟨q, hq, rfl⟩
      exact hKU hq.1

/-- The pathless cone preserves the Urysohn property. -/
theorem t25Space [T25Space X] : T25Space (PathlessCone X) := by
  refine t25Space_of_exists_nhds_disjoint_closure fun z w hzw ↦ ?_
  have sep_apex : ∀ p : X × PathlessConeHeight,
      ∃ U ∈ 𝓝 (apex : PathlessCone X), ∃ V ∈ 𝓝 (of p),
        Disjoint (closure U) (closure V) := by
    intro p
    have hp_pos : (⊥ : LexicographicHilbertCube) < p.2.val := p.2.property
    obtain ⟨a, ha0, hap⟩ := exists_between hp_pos
    obtain ⟨b, hab, hbp⟩ := exists_between hap
    refine ⟨{u | height u < a},
      (isOpen_lt continuous_height continuous_const).mem_nhds ha0,
      {u | b < height u},
      (isOpen_lt continuous_const continuous_height).mem_nhds hbp, ?_⟩
    have hclU : closure {u : PathlessCone X | height u < a} ⊆ {u | height u ≤ a} :=
      closure_minimal (fun u (hu : height u < a) ↦ le_of_lt hu)
        (isClosed_le continuous_height continuous_const)
    have hclV : closure {u : PathlessCone X | b < height u} ⊆ {u | b ≤ height u} :=
      closure_minimal (fun u (hu : b < height u) ↦ le_of_lt hu)
        (isClosed_le continuous_const continuous_height)
    exact disjoint_left.mpr fun u hu hv ↦ by
      have h1 : height u ≤ a := hclU hu
      have h2 : b ≤ height u := hclV hv
      exact not_lt.mpr (h2.trans h1) hab
  cases z with
  | none =>
    cases w with
    | none => exact False.elim (hzw rfl)
    | some q => exact sep_apex q
  | some p =>
    cases w with
    | none =>
      obtain ⟨U, hU, V, hV, hd⟩ := sep_apex p
      exact ⟨V, hV, U, hU, hd.symm⟩
    | some q =>
      have hpq : p ≠ q := fun h ↦ hzw (congrArg of h)
      obtain ⟨U, hU, V, hV, hd⟩ := exists_nhds_disjoint_closure hpq
      have hmin : (⊥ : LexicographicHilbertCube) < min p.2.val q.2.val :=
        lt_min (show (⊥ : LexicographicHilbertCube) < p.2.val from p.2.property)
          (show (⊥ : LexicographicHilbertCube) < q.2.val from q.2.property)
      obtain ⟨δ, hδ0, hδmin⟩ := exists_between hmin
      have hc : Continuous (fun r : X × PathlessConeHeight ↦ r.2.val) :=
        continuous_subtypeVal.comp continuous_snd
      let U' := U ∩ {r : X × PathlessConeHeight | δ < r.2.val}
      let V' := V ∩ {r : X × PathlessConeHeight | δ < r.2.val}
      have hU' : U' ∈ 𝓝 p := inter_mem hU
        ((isOpen_lt continuous_const hc).mem_nhds (lt_of_lt_of_le hδmin (min_le_left _ _)))
      have hV' : V' ∈ 𝓝 q := inter_mem hV
        ((isOpen_lt continuous_const hc).mem_nhds (lt_of_lt_of_le hδmin (min_le_right _ _)))
      let KU := closure U ∩ {r : X × PathlessConeHeight | δ ≤ r.2.val}
      let KV := closure V ∩ {r : X × PathlessConeHeight | δ ≤ r.2.val}
      have hKU_cl : IsClosed (of '' KU) :=
        isClosed_image_of (isClosed_closure.inter (isClosed_le continuous_const hc)) hδ0
          (fun _ h ↦ h.2)
      have hKV_cl : IsClosed (of '' KV) :=
        isClosed_image_of (isClosed_closure.inter (isClosed_le continuous_const hc)) hδ0
          (fun _ h ↦ h.2)
      have hU'_sub : of '' U' ⊆ of '' KU :=
        image_mono fun r hr ↦ ⟨subset_closure hr.1, le_of_lt (show δ < r.2.val from hr.2)⟩
      have hV'_sub : of '' V' ⊆ of '' KV :=
        image_mono fun r hr ↦ ⟨subset_closure hr.1, le_of_lt (show δ < r.2.val from hr.2)⟩
      refine ⟨of '' U', isOpenEmbedding_of.isOpenMap.image_mem_nhds hU',
        of '' V', isOpenEmbedding_of.isOpenMap.image_mem_nhds hV', ?_⟩
      refine Disjoint.mono (closure_minimal hU'_sub hKU_cl) (closure_minimal hV'_sub hKV_cl) ?_
      rw [disjoint_left]
      rintro _ ⟨r, hr, rfl⟩ ⟨s, hs, hsr⟩
      have hrs : r = s := of_injective hsr.symm
      subst hrs
      exact disjoint_left.mp hd hr.1 hs.1

/-- The pathless cone preserves functional Hausdorffness. -/
theorem functionallyHausdorffSpace [FunctionallyHausdorffSpace X] :
    FunctionallyHausdorffSpace (PathlessCone X) := by
  rw [functionallyHausdorffSpace_iff_real]
  intro z w hzw
  by_cases hh : height z = height w
  · cases z with
    | none =>
      cases w with
      | none => exact False.elim (hzw rfl)
      | some q =>
        have hlt : (⊥ : LexicographicHilbertCube) < q.2.val := q.2.property
        exact False.elim (ne_of_lt hlt hh)
    | some p =>
      cases w with
      | none =>
        have hlt : (⊥ : LexicographicHilbertCube) < p.2.val := p.2.property
        exact False.elim (ne_of_gt hlt hh)
      | some q =>
        have hpx : p.1 ≠ q.1 := fun h ↦ hzw (congrArg of (Prod.ext h (Subtype.ext hh)))
        obtain ⟨φ, hφp, hφq⟩ := FunctionallyHausdorffSpace.exists_continuousMap p.1 q.1 hpx
        obtain ⟨a, ha, hap⟩ := exists_between
          (show (⊥ : LexicographicHilbertCube) < p.2.val from p.2.property)
        obtain ⟨g, hg, hg0, hg1⟩ := CompletelyRegularSpace.completely_regular
          p.2.val (Iic a) isClosed_Iic (not_le.mpr hap)
        let F : X × PathlessConeHeight → unitInterval := fun r ↦ max (φ r.1) (g r.2.val)
        have hF : Continuous F := (φ.continuous.comp continuous_fst).max
          (hg.comp (continuous_subtypeVal.comp continuous_snd))
        have hF1 : ∀ r : X × PathlessConeHeight, r.2.val < a → F r = 1 := by
          intro r hr
          change max (φ r.1) (g r.2.val) = 1
          rw [hg1 hr.le]
          exact max_eq_right (unitInterval.le_one _)
        refine ⟨⟨fun u ↦ (extendOne F u : ℝ),
          continuous_subtypeVal.comp (continuous_extendOne hF ha hF1)⟩, ?_⟩
        change (max (φ p.1) (g p.2.val) : unitInterval).val ≠
          (max (φ q.1) (g q.2.val) : unitInterval).val
        have hqp_h : q.2.val = p.2.val := hh.symm
        rw [hqp_h, hg0, hφp, hφq, max_self, max_eq_left zero_le_one]
        norm_num
  · obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.mp
      (inferInstance : FunctionallyHausdorffSpace LexicographicHilbertCube) _ _ hh
    exact ⟨⟨f ∘ height, f.continuous.comp continuous_height⟩, hf⟩

/-! ### Local connectedness and countable metacompactness -/

/-- Every open strip `{z | height z < ε}` in the pathless cone is preconnected. -/
theorem isPreconnected_strip {ε : LexicographicHilbertCube} (hε : ⊥ < ε) :
    IsPreconnected {z : PathlessCone X | height z < ε} := by
  apply isPreconnected_of_forall apex
  intro z hz
  cases z with
  | none =>
    exact ⟨{apex}, singleton_subset_iff.mpr hε, mem_singleton _, mem_singleton _,
      isPreconnected_singleton⟩
  | some p =>
    refine ⟨radial p.1 '' Icc (⊥ : LexicographicHilbertCube) p.2.val, ?_, ?_, ?_, ?_⟩
    · rintro _ ⟨s, hs, rfl⟩
      change height (radial p.1 s) < ε
      rw [height_radial]
      exact lt_of_le_of_lt hs.2 hz
    · exact ⟨⊥, ⟨le_rfl, bot_le⟩, radial_bot _⟩
    · exact ⟨p.2.val, ⟨bot_le, le_rfl⟩, dite_eq_left p.2.property⟩
    · exact isPreconnected_Icc.image _ (continuous_radial _).continuousOn

/-- Local connectedness passes to the pathless cone. -/
theorem locallyConnectedSpace [LocallyConnectedSpace X] :
    LocallyConnectedSpace (PathlessCone X) := by
  have : LocallyConnectedSpace PathlessConeHeight :=
    (isOpen_Ioi (a := (⊥ : LexicographicHilbertCube))).locallyConnectedSpace
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro z U hU
  cases z with
  | none =>
    obtain ⟨ε, hε, hs⟩ := exists_strip_subset hU
    exact ⟨{u | height u < ε}, strip_mem_nhds hε, isPreconnected_strip hε, hs⟩
  | some p =>
    have hp : of ⁻¹' U ∈ 𝓝 p := (continuous_of.tendsto p).eventually hU
    obtain ⟨V, hV, hc, hs⟩ :=
      locallyConnectedSpace_iff_connected_subsets.mp
        (inferInstance : LocallyConnectedSpace (X × PathlessConeHeight)) p _ hp
    refine ⟨of '' V, ?_, hc.image _ continuous_of.continuousOn, image_subset_iff.mpr hs⟩
    change of '' V ∈ 𝓝 (of p)
    rw [← isOpenEmbedding_of.map_nhds_eq p]
    exact Filter.image_mem_map hV

/-- Coinitial countable sequence in `LexicographicHilbertCube` converging to `⊥`. -/
private def coinitialSeq (n : ℕ) : LexicographicHilbertCube :=
  toLex fun k : ℕ ↦ if k = n then (1 : unitInterval) else 0

private theorem ofLex_bot_apply (k : ℕ) :
    (ofLex (⊥ : LexicographicHilbertCube)) k = 0 := rfl

private theorem bot_lt_coinitialSeq (n : ℕ) :
    (⊥ : LexicographicHilbertCube) < coinitialSeq n := by
  refine ⟨n, fun j hj ↦ ?_, ?_⟩
  · change (ofLex (⊥ : LexicographicHilbertCube)) j = (ofLex (coinitialSeq n)) j
    simp [ofLex_bot_apply, coinitialSeq, ne_of_lt hj]
  · change (ofLex (⊥ : LexicographicHilbertCube)) n < (ofLex (coinitialSeq n)) n
    simp only [ofLex_bot_apply, coinitialSeq, ofLex_toLex, ↓reduceIte]
    exact zero_lt_one

private theorem exists_coinitialSeq_lt {t : LexicographicHilbertCube} (ht : ⊥ < t) :
    ∃ n : ℕ, coinitialSeq n < t := by
  obtain ⟨k, hlt, hk⟩ := ht
  refine ⟨k + 1, k, fun j hj ↦ ?_, ?_⟩
  · change (ofLex (coinitialSeq (k + 1))) j = (ofLex t) j
    have h1 : (ofLex (⊥ : LexicographicHilbertCube)) j = (ofLex t) j := hlt j hj
    have h2 : j ≠ k + 1 := by omega
    simpa [coinitialSeq, ofLex_bot_apply, h2] using h1
  · change (ofLex (coinitialSeq (k + 1))) k < (ofLex t) k
    have hk1 : k ≠ k + 1 := by omega
    have hval : (ofLex (coinitialSeq (k + 1))) k = (ofLex (⊥ : LexicographicHilbertCube)) k := by
      simp [coinitialSeq, ofLex_bot_apply]
    rw [hval]
    exact hk

/-- Closed positive-height slab `X × [δ, ⊤]` embedded in the pathless cone. -/
private def slabMap_m017 (δ : LexicographicHilbertCube) (hδ : ⊥ < δ)
    (p : X × Ici δ) : PathlessCone X :=
  of (p.1, ⟨p.2.val, lt_of_lt_of_le hδ p.2.property⟩)

private theorem isEmbedding_slabMap_m017 (δ : LexicographicHilbertCube) (hδ : ⊥ < δ) :
    IsEmbedding (slabMap_m017 (X := X) δ hδ) := by
  have hsub : Ici δ ⊆ Ioi (⊥ : LexicographicHilbertCube) := fun _ ht ↦ lt_of_lt_of_le hδ ht
  exact isOpenEmbedding_of.isEmbedding.comp
    (IsEmbedding.id.prodMap (IsEmbedding.inclusion hsub))

omit [TopologicalSpace X] in
private theorem range_slabMap_m017 (δ : LexicographicHilbertCube) (hδ : ⊥ < δ) :
    range (slabMap_m017 (X := X) δ hδ) = {z | δ ≤ height z} := by
  ext z
  constructor
  · rintro ⟨p, rfl⟩; exact p.2.property
  · intro hz
    cases z with
    | none => exact False.elim (hδ.not_ge hz)
    | some p => exact ⟨(p.1, ⟨p.2.val, hz⟩), rfl⟩

/-- Countable metacompactness passes to the pathless cone. -/
theorem countablyMetacompactSpace [CountablyMetacompactSpace X] :
    CountablyMetacompactSpace (PathlessCone X) := by
  let C : ℕ → Set (PathlessCone X)
    | 0 => {apex}
    | n + 1 => range (slabMap_m017 (X := X) (coinitialSeq n) (bot_lt_coinitialSeq n))
  apply countablyMetacompactSpace_of_countable_closed_cover C
  · intro n
    cases n with
    | zero => exact isClosed_singleton_apex
    | succ n =>
      dsimp only [C]
      rw [range_slabMap_m017]
      exact isClosed_le continuous_const continuous_height
  · apply eq_univ_of_forall
    intro z
    cases z with
    | none => exact mem_iUnion.mpr ⟨0, rfl⟩
    | some p =>
      obtain ⟨n, hn⟩ := exists_coinitialSeq_lt
        (show (⊥ : LexicographicHilbertCube) < p.2.val from p.2.property)
      refine mem_iUnion.mpr ⟨n + 1, ?_⟩
      change of p ∈ range (slabMap_m017 (X := X) (coinitialSeq n) (bot_lt_coinitialSeq n))
      rw [range_slabMap_m017]
      exact le_of_lt hn
  · intro n
    cases n with
    | zero =>
      change CountablyMetacompactSpace ({apex} : Set (PathlessCone X))
      infer_instance
    | succ n =>
      have : CompactSpace (Ici (coinitialSeq n)) :=
        isCompact_iff_compactSpace.mp isClosed_Ici.isCompact
      have : CountablyMetacompactSpace (X × Ici (coinitialSeq n)) :=
        countablyMetacompactSpace_prod_compact
      exact (TopologyByExample.Homeomorph.countablyMetacompactSpace_iff
        (isEmbedding_slabMap_m017 (X := X) (coinitialSeq n)
          (bot_lt_coinitialSeq n)).toHomeomorph).mp this

end TopologyByExample.PathlessCone

end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.PointedClopenCorrespondence
section _Consolidated_018

/-!
# Countable clopen correspondences with distinguished points

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every pair in the clopen correspondence agrees at the distinguished points. -/
def PreservesPoint (R : Set (Clopens X × Clopens Y)) (p : X) (q : Y) : Prop :=
  ∀ C ∈ R, p ∈ C.1 ↔ q ∈ C.2

/-- A pointed correspondence gives equal signatures of its distinguished points. -/
theorem PreservesPoint.signature {R : Set (Clopens X × Clopens Y)} {p : X} {q : Y}
    (h : PreservesPoint R p q) :
    signature (fun i : R ↦ i.val.1) p = signature (fun i : R ↦ i.val.2) q := by
  classical
  funext i
  change decide (p ∈ i.val.1) = decide (q ∈ i.val.2)
  exact decide_eq_decide.mpr (h i.val i.property)

/-- Adding a clopen to a countable correspondence can preserve the distinguished P-point. -/
theorem Corresponds.extend_left_pointed [CompactSpace Y] [ZeroDimensionalSpace Y]
    [T1Space Y] [PerfectSpace Y] (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {R : Set (Clopens X × Clopens Y)} (hR : Corresponds R) (hc : R.Countable)
    {p : X} {q : Y} (hpq : PreservesPoint R p q) (hq : SpecialPoints.IsPPoint q)
    (U : Clopens X) :
    ∃ V : Clopens Y, Corresponds (insert (U, V) R) ∧ PreservesPoint (insert (U, V) R) p q := by
  let := hc.to_subtype
  obtain ⟨V, hV, hpV⟩ := exists_matching_clopen_pointed hS hG hR.samePatterns hpq.signature hq U
  refine ⟨V, hR.insert_of_matching hV, ?_⟩
  intro C hC
  rcases mem_insert_iff.mp hC with rfl | hC
  · exact hpV
  · exact hpq C hC

/-- Swapping the two spaces also swaps the distinguished-point condition. -/
theorem PreservesPoint.swap {R : Set (Clopens X × Clopens Y)} {p : X} {q : Y}
    (h : PreservesPoint R p q) : PreservesPoint (Prod.swap '' R) q p := by
  rintro _ ⟨C, hC, rfl⟩
  exact (h C hC).symm

/-- The right extension step preserves the distinguished source P-point. -/
theorem Corresponds.extend_right_pointed [CompactSpace X] [ZeroDimensionalSpace X]
    [T1Space X] [PerfectSpace X] (hS : CountableSeparation X) (hG : InfiniteGdeltaInterior X)
    {R : Set (Clopens X × Clopens Y)} (hR : Corresponds R) (hc : R.Countable)
    {p : X} {q : Y} (hpq : PreservesPoint R p q) (hp : SpecialPoints.IsPPoint p)
    (V : Clopens Y) :
    ∃ U : Clopens X, Corresponds (insert (U, V) R) ∧ PreservesPoint (insert (U, V) R) p q := by
  obtain ⟨U, hU, hpU⟩ := hR.swap.extend_left_pointed hS hG (hc.image _) hpq.swap hp V
  have he : Prod.swap '' insert (V, U) (Prod.swap '' R) = insert (U, V) R := by
    rw [image_insert_eq, image_image]
    simp only [Prod.swap_prod_mk, Prod.swap_swap, image_id']
  exact ⟨U, he ▸ hU.swap, he ▸ hpU.swap⟩

/-- A countable clopen correspondence together with its distinguished-point invariant. -/
structure PointedState (p : X) (q : Y) extends State X Y where
  /-- Membership in every paired clopen agrees at the two points. -/
  preservesPoint : PreservesPoint pairs p q

namespace PointedState

variable (p : X) (q : Y)

/-- The empty pointed correspondence. -/
def empty : PointedState p q := by
  letI : Nonempty X := ⟨p⟩
  letI : Nonempty Y := ⟨q⟩
  exact ⟨State.empty, fun _ h ↦ h.elim⟩

variable {p q}

/-- Two pointed extension steps satisfy one prescribed clopen requirement on each side. -/
theorem exists_extend [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T1Space X] [T1Space Y]
    [PerfectSpace X] [PerfectSpace Y]
    (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q)
    (S : PointedState p q) (U : Clopens X) (V : Clopens Y) :
    ∃ T : PointedState p q, S.pairs ⊆ T.pairs ∧
      (∃ W, (U, W) ∈ T.pairs) ∧ (∃ W, (W, V) ∈ T.pairs) := by
  obtain ⟨V', hV', hpV'⟩ :=
    S.corresponds.extend_left_pointed hSY hGY S.countable S.preservesPoint hq U
  obtain ⟨U', hU', hpU'⟩ :=
    hV'.extend_right_pointed hSX hGX (S.countable.insert _) hpV' hp V
  refine ⟨⟨⟨insert (U', V) (insert (U, V') S.pairs),
    (S.countable.insert _).insert _, hU'⟩, hpU'⟩, ?_, ?_, ?_⟩
  · exact (subset_insert _ _).trans (subset_insert _ _)
  · exact ⟨V', mem_insert_of_mem _ (mem_insert _ _)⟩
  · exact ⟨U', mem_insert _ _⟩

end PointedState
end TopologyByExample.ClopenPatterns

end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.PointedClopenBackAndForth
section _Consolidated_019

/-!
# The pointed back-and-forth construction

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns
namespace PointedBackAndForth

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [Nonempty X] [Nonempty Y] {p : X} {q : Y}

/-- Coherence of the underlying unpointed history. -/
def Good {a : OmegaOne} (old : Iio a → PointedState p q) : Prop :=
  BackAndForth.Good (fun b ↦ (old b).toState)

/-- The union of the past retains the distinguished-point invariant. -/
def past {a : OmegaOne} (old : Iio a → PointedState p q) (hg : Good old) :
    PointedState p q := by
  refine ⟨BackAndForth.past (fun b ↦ (old b).toState) hg, ?_⟩
  intro C hC
  change C ∈ ⋃ i, BackAndForth.pastSets (fun b ↦ (old b).toState) i at hC
  obtain ⟨i, hi⟩ := mem_iUnion.mp hC
  cases i with
  | none => exact hi.elim
  | some b => exact (old b).preservesPoint C hi

/-- A successor contains every earlier pair and satisfies both new clopen requirements. -/
def StepSpec {a : OmegaOne} (old : Iio a → PointedState p q)
    (U : Clopens X) (V : Clopens Y) (T : PointedState p q) : Prop :=
  BackAndForth.StepSpec (fun b ↦ (old b).toState) U V T.toState

variable [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T1Space X] [T1Space Y]
    [PerfectSpace X] [PerfectSpace Y]

/-- The two extension steps preserve the distinguished P-points. -/
theorem exists_step (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q)
    {a : OmegaOne} (old : Iio a → PointedState p q) (hg : Good old)
    (U : Clopens X) (V : Clopens Y) : ∃ T, StepSpec old U V T := by
  obtain ⟨T, hT, hU, hV⟩ := (past old hg).exists_extend hSX hGX hSY hGY hp hq U V
  refine ⟨T, fun b ↦ ?_, hU, hV⟩
  exact (subset_iUnion (BackAndForth.pastSets (fun c ↦ (old c).toState)) (some b)).trans hT

/-- Select the next pointed state for every coherent history. -/
def next (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q)
    (a : OmegaOne) (old : Iio a → PointedState p q) (U : Clopens X) (V : Clopens Y) :
    PointedState p q := by
  classical
  exact if hg : Good old then (exists_step hSX hGX hSY hGY hp hq old hg U V).choose
    else PointedState.empty p q

/-- The selected state has its full specification when the history is coherent. -/
theorem next_spec (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q)
    (a : OmegaOne) (old : Iio a → PointedState p q) (hg : Good old)
    (U : Clopens X) (V : Clopens Y) :
    StepSpec old U V (next hSX hGX hSY hGY hp hq a old U V) := by
  simp only [next, dite_eq_left hg]
  exact (exists_step hSX hGX hSY hGY hp hq old hg U V).choose_spec

/-- The actual omega-one recursion of pointed correspondences. -/
def stages (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y) : OmegaOne → PointedState p q :=
  wellFounded_lt.fix fun a old ↦ next hSX hGX hSY hGY hp hq a
    (fun b ↦ old b.val b.property) (A a) (B a)

/-- Induction verifies coherence and both requirements at every stage. -/
theorem stages_spec (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y) (a : OmegaOne) :
    StepSpec (fun b : Iio a ↦ stages hSX hGX hSY hGY hp hq A B b.val)
      (A a) (B a) (stages hSX hGX hSY hGY hp hq A B a) := by
  induction a using (wellFounded_lt : WellFounded ((· < ·) : OmegaOne → OmegaOne → Prop)).induction
    with
  | h a ih =>
    have hg : Good (fun b : Iio a ↦ stages hSX hGX hSY hGY hp hq A B b.val) := by
      intro b c hbc
      exact (ih c.val c.property).1 ⟨b.val, hbc⟩
    conv_rhs => rw [stages, WellFounded.fix_eq]
    exact next_spec hSX hGX hSY hGY hp hq a _ hg (A a) (B a)

/-- The union of the constructed correspondences preserves all finite patterns. -/
theorem corresponds_union (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y) :
    Corresponds (⋃ a, (stages hSX hGX hSY hGY hp hq A B a).pairs) := by
  apply Corresponds.iUnion (fun a ↦ (stages hSX hGX hSY hGY hp hq A B a).corresponds)
  intro a b
  rcases le_total a b with hab | hba
  · refine ⟨b, ?_, subset_rfl⟩
    rcases hab.eq_or_lt with rfl | hab
    · exact subset_rfl
    · exact (stages_spec hSX hGX hSY hGY hp hq A B b).1 ⟨a, hab⟩
  · refine ⟨a, subset_rfl, ?_⟩
    rcases hba.eq_or_lt with rfl | hba
    · exact subset_rfl
    · exact (stages_spec hSX hGX hSY hGY hp hq A B a).1 ⟨b, hba⟩

/-- The union still agrees at the two distinguished points. -/
theorem preservesPoint_union (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y) :
    PreservesPoint (⋃ a, (stages hSX hGX hSY hGY hp hq A B a).pairs) p q := by
  intro C hC
  obtain ⟨a, ha⟩ := mem_iUnion.mp hC
  exact (stages hSX hGX hSY hGY hp hq A B a).preservesPoint C ha

end PointedBackAndForth
end TopologyByExample.ClopenPatterns

end

end _Consolidated_019

-- Source: TopologyByExample.Theorems.PowerContinuum
section _Consolidated_020

/-!
# Exact and strict bounds at the cardinality of the power set of the reals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Cardinal

namespace TopologyByExample

universe u v

/-- Equality to the cardinality of the power set of the reals is invariant. -/
theorem Homeomorph.powerContinuum_iff {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    #X = 2 ^ 𝔠 ↔ #Y = 2 ^ 𝔠 := by
  rw [← lift_inj.{u, v}, ← lift_inj.{v, u}, e.toEquiv.lift_cardinal_eq]
  simp only [lift_power, lift_ofNat, lift_continuum]

/-- The corresponding strict upper bound is invariant. -/
theorem Homeomorph.ltPowerContinuum_iff {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    #X < 2 ^ 𝔠 ↔ #Y < 2 ^ 𝔠 := by
  rw [lt_iff_le_and_ne, lt_iff_le_and_ne]
  exact and_congr (cardinalityAtMostTwoToContinuum_iff e)
    (not_congr (Homeomorph.powerContinuum_iff e))

variable {X Y : Type u}

/-- Taking a product with a nonempty factor of no greater cardinality preserves this size. -/
theorem powerContinuum_prod [Nonempty X] (hx : #X ≤ 2 ^ 𝔠) (hy : #Y = 2 ^ 𝔠) :
    #(X × Y) = 2 ^ 𝔠 := by
  refine le_antisymm (cardinalityAtMostTwoToContinuum_prod hx hy.le) ?_
  rw [← hy]
  exact mk_le_of_injective (f := fun y ↦ (Classical.arbitrary X, y)) fun _ _ h ↦ congrArg Prod.snd h

/-- Cantor's theorem gives the strict upper bound for sets of size at most continuum. -/
theorem ltPowerContinuum_of_le_continuum (h : #X ≤ 𝔠) : #X < 2 ^ 𝔠 :=
  h.trans_lt (cantor _)

end TopologyByExample

end

end _Consolidated_020

-- Source: TopologyByExample.Theorems.RealRayArcs
section _Consolidated_021

/-!
# Injective paths for right order topologies on real intervals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.RealRayArcs

variable {X : Type*} [ConditionallyCompleteLinearOrder X] [DenselyOrdered X]
  [TopologicalSpace X] [OrderTopology X] [SeparableSpace X]

/-- In the right order topology on a separable, densely ordered, conditionally complete
linear order, each open set is arc connected. Separability is for the ordinary order topology. -/
theorem injectivelyPathConnectedSpace_open {U : Set (WithUpper X)}
    (hU : IsOpen U) : InjectivelyPathConnectedSpace U := by
  let s : Set X := WithUpper.toUpper ⁻¹' U
  have hs : OrdConnected s := ⟨fun _ hx _ _ _ hz ↦
    Topology.IsUpper.isUpperSet_of_isOpen hU (WithUpper.toUpper_le_toUpper.mpr hz.1) hx⟩
  obtain ⟨D, hD, hd⟩ := exists_countable_dense X
  have hint (x y : X) (hxy : x < y) : Nonempty (Icc x y ≃ₜ unitInterval) :=
    nonempty_homeomorph_Icc_of_countable_dense hxy hD fun a b _ hab _ ↦ by
      obtain ⟨d, hdi, hdD⟩ := hd.inter_open_nonempty (Ioo a b) isOpen_Ioo (nonempty_Ioo.mpr hab)
      exact ⟨d, hdD, hdi⟩
  let := injectivelyPathConnectedSpace_ordConnected_of_intervals hint hs
  let f : s → U := fun x ↦ ⟨WithUpper.toUpper x.val, x.property⟩
  apply injectivelyPathConnectedSpace_of_continuous_bijective (f := f)
    ((WithUpper.continuous_toUpper.comp continuous_subtypeVal).subtype_mk _)
  · exact fun x y h ↦ Subtype.ext (WithUpper.toUpper.injective (congrArg Subtype.val h))
  · exact fun y ↦ ⟨⟨WithUpper.ofUpper y.val, y.property⟩, rfl⟩

/-- The right order topology is arc connected when the original order topology is separable
and the order is densely ordered and conditionally complete. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace (WithUpper X) :=
  (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.univ (WithUpper X))).mp
    (injectivelyPathConnectedSpace_open isOpen_univ)

/-- The right order topology on the same orders is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace (WithUpper X) :=
  ⟨fun _ U hU hx ↦ ⟨U, hU, hx, subset_rfl, injectivelyPathConnectedSpace_open hU⟩⟩

end TopologyByExample.RealRayArcs

end

end _Consolidated_021

-- Source: TopologyByExample.Theorems.ResidualContinuumCardinalities
section _Consolidated_022

/-!
# Residual continuum computations

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Cardinal Set
open scoped TopologyByExample
namespace TopologyByExample.ResidualContinuumCardinalities

/-- The Franklin–Rajagopalan space has cardinality equal to the tower number. -/
theorem franklinRajagopalan_cardinal : #FranklinRajagopalan = 𝔱 := by
  change #(ℕ ⊕ towerLength.ToType) = 𝔱
  rw [mk_sum, lift_id, lift_id, mk_nat, mk_toType_towerLength, add_comm]
  exact add_eq_left aleph0_lt_towerNumber.le aleph0_lt_towerNumber.le

/-- The countable power of the Franklin–Rajagopalan space has continuum size. -/
theorem franklinRajagopalanPower : CardinalityContinuum (ℕ → FranklinRajagopalan) := by
  let : Infinite FranklinRajagopalan := by
    apply infinite_iff.2
    rw [franklinRajagopalan_cardinal]
    exact aleph0_lt_towerNumber.le
  exact PowerCardinalities.power_of_infinite
    (franklinRajagopalan_cardinal.le.trans towerNumber_le_continuum)

/-- The nested rectangles contain a real line and lie in the real plane. -/
theorem nestedRectangles : CardinalityContinuum NestedRectangles := by
  unfold CardinalityContinuum
  apply le_antisymm
  · exact (mk_subtype_le _).trans_eq (by simp [mk_prod, mk_real, continuum_mul_self])
  · let f : ℝ → NestedRectangles := fun y => ⟨(1,y), Or.inl (by simp)⟩
    simpa only [mk_real] using mk_le_of_injective (f := f)
      (fun a b h => congrArg (fun x : NestedRectangles => x.val.2) h)

/-- Collapsing the integers in the real line preserves continuum cardinality. -/
theorem countableBouquet : CardinalityContinuum CountableBouquet := by
  unfold CardinalityContinuum
  apply le_antisymm
  · simpa only [mk_real] using mk_le_of_surjective
      (Collapse.surjective_mk (A := integerPoints))
  · let f : Ioo (0 : ℝ) 1 → CountableBouquet := fun x =>
      Collapse.mk integerPoints x
    have hf : Function.Injective f := by
      intro x y h
      apply Subtype.ext
      apply Collapse.eq_of_mk_eq_mk_of_notMem h
      rintro ⟨n, hn⟩
      have h0 : (0 : ℤ) < n := by exact_mod_cast (hn ▸ x.property.1)
      have h1 : n < (1 : ℤ) := by exact_mod_cast (hn ▸ x.property.2)
      omega
    simpa only [mk_Ioo_real zero_lt_one] using mk_le_of_injective hf

end TopologyByExample.ResidualContinuumCardinalities

end

end _Consolidated_022

-- Source: TopologyByExample.Theorems.RightRayArcs
section _Consolidated_023

/-!
# Arcs in the right-ray topology on the real line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.RightRayArcs

/-- Every open subset of the right-ray real line is arc connected. -/
theorem open_arc {U : Set (WithUpper ℝ)} (hU : IsOpen U) : InjectivelyPathConnectedSpace U := by
  let V : Set ℝ := WithUpper.toUpper ⁻¹' U
  have hv : IsUpperSet V := fun x y hxy hx ↦
    Topology.IsUpper.isUpperSet_of_isOpen hU hxy hx
  have ha : InjectivelyPathConnectedSpace V
      := injectivelyPathConnectedSpace_of_convex hv.ordConnected.convex
  have he : WithUpper.toUpper '' V = U :=
    image_preimage_eq _ WithUpper.toUpper.surjective
  rw [← he]
  exact injectivelyPathConnectedSpace_image_of_continuousOn
      WithUpper.continuous_toUpper.continuousOn
    WithUpper.toUpper.injective.injOn ha

/-- The right-ray real line is arc connected. -/
theorem arc : InjectivelyPathConnectedSpace (WithUpper ℝ) :=
  (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.univ _)).mp (open_arc isOpen_univ)

/-- The right-ray real line is locally arc connected. -/
theorem local_arc : LocallyInjectivelyPathConnectedSpace (WithUpper ℝ) :=
  ⟨fun _ U hU hx ↦ ⟨U, hU, hx, Subset.rfl, open_arc hU⟩⟩

end TopologyByExample.RightRayArcs

end

end _Consolidated_023

-- Source: TopologyByExample.Theorems.SeparablePSpaceLocallyConnected
section _Consolidated_024

/-!
# Separable P-spaces are locally connected

Let `X` be a separable P-space, `D` a countable dense subset, `x ∈ X` and `U` an open
neighbourhood of `x`. Intersecting `U` with the complements of the closures of those points
`d ∈ D` with `x ∉ closure {d}` gives a countable intersection of open sets, hence an open set
`V ∋ x`. Every point `d ∈ D ∩ V` satisfies `x ∈ closure {d}`, so `{x, d}` is preconnected; the
union of these pairs is preconnected and dense in `V`, hence `V` is connected. Thus `X` is locally
connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SeparablePSpaceLocallyConnected

variable {X : Type*} [TopologicalSpace X]

/-- A two-point set `{x, d}` with `x ∈ closure {d}` is preconnected. -/
theorem isPreconnected_pair {x d : X} (h : x ∈ closure ({d} : Set X)) :
    IsPreconnected ({x, d} : Set X) :=
  isPreconnected_singleton.subset_closure (singleton_subset_iff.2 (mem_insert_of_mem _ rfl)) (by
    rintro y (rfl | rfl)
    · exact h
    · exact subset_closure rfl)

/-- A separable P-space is locally connected. -/
theorem locallyConnectedSpace_of_pSpace_of_separable [PSpace X] [SeparableSpace X] :
    LocallyConnectedSpace X := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro x U hU
  obtain ⟨W, hWU, hWo, hxW⟩ := mem_nhds_iff.1 hU
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  set E : Set X := {d | d ∈ D ∧ x ∉ closure ({d} : Set X)} with hE
  have hEc : E.Countable := hDc.mono fun d hd ↦ hd.1
  set V : Set X := W ∩ ⋂ d ∈ E, (closure ({d} : Set X))ᶜ with hV
  have hVg : IsGδ V :=
    hWo.isGδ.inter (IsGδ.biInter hEc fun d _ ↦ isClosed_closure.isOpen_compl.isGδ)
  have hVo : IsOpen V := isOpen_of_isGδ hVg
  have hxV : x ∈ V := ⟨hxW, mem_iInter₂.2 fun d hd ↦ hd.2⟩
  have hclos : ∀ d ∈ D ∩ V, x ∈ closure ({d} : Set X) := by
    rintro d ⟨hdD, -, hdI⟩
    by_contra hx
    exact (mem_iInter₂.1 hdI d ⟨hdD, hx⟩) (subset_closure rfl)
  set S : Set X := ⋃ d ∈ D ∩ V, ({x, d} : Set X) with hS
  have hSV : insert x S ⊆ V := by
    refine insert_subset hxV (iUnion₂_subset fun d hd ↦ ?_)
    rintro y (rfl | rfl)
    · exact hxV
    · exact hd.2
  have hSconn : IsPreconnected (insert x S) := by
    have : insert x S = ⋃ d ∈ insert x (D ∩ V), ({x, d} : Set X) := by
      ext y
      simp only [hS, mem_insert_iff, mem_iUnion, mem_inter_iff, exists_prop]
      constructor
      · rintro (h | ⟨d, hd, hy⟩)
        · exact ⟨x, Or.inl rfl, Or.inl h⟩
        · exact ⟨d, Or.inr hd, hy⟩
      · rintro ⟨d, h | hd, hy⟩
        · left; rcases hy with hy | hy <;> simp_all
        · exact Or.inr ⟨d, hd, hy⟩
    rw [this]
    refine IsPreconnected.biUnion_of_reflTransGen (fun d hd ↦ ?_) (fun i hi j _ ↦ ?_)
    · rcases hd with rfl | hd
      · rw [pair_eq_singleton]; exact isPreconnected_singleton
      · exact isPreconnected_pair (hclos d hd)
    · exact Relation.ReflTransGen.single ⟨⟨x, by simp, by simp⟩, hi⟩
  have hVcl : V ⊆ closure (insert x S) := by
    refine (hDd.open_subset_closure_inter hVo).trans (closure_mono ?_)
    rintro d ⟨hdV, hdD⟩
    exact subset_insert _ _ (mem_iUnion₂.2 ⟨d, ⟨hdD, hdV⟩, by simp⟩)
  exact ⟨V, fun y hy ↦ hWU hy.1, hVo, hxV, ⟨x, hxV⟩, hSconn.subset_closure hSV hVcl⟩

end TopologyByExample.SeparablePSpaceLocallyConnected

end

end _Consolidated_024

-- Source: TopologyByExample.Theorems.SeparablePSpaceLocallyPathConnected
section _Consolidated_025

/-!
# Separable P-spaces are locally path connected

Let `D` be a countable dense subset of a P-space and let `U` be an open neighbourhood of `x`.
For each point of `D` that some neighbourhood of `x` omits, choose an open such neighbourhood;
intersecting these with `U` gives an open neighbourhood `V ⊆ U` of `x` such that every point of
`D ∩ V` lies in every neighbourhood of `x`. Given `y ∈ V`, the same construction at `y` inside
`V` gives a nonempty open set, which meets `D` in a point `d` lying in every neighbourhood of
both `x` and `y`. Each of `x` and `y` is then joined to `d` by a path inside `V`. No separation
axiom is used.

Main result: `TopologyByExample.locallyPathConnectedSpace_of_pSpace_separable`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a P-space, every open neighbourhood `U` of `x` contains an open neighbourhood `V` of `x`
such that every point of a given countable set lying in `V` specializes to `x`. -/
theorem PSpace.exists_isOpen_specializes [PSpace X] {D : Set X} (hD : D.Countable) {x : X}
    {U : Set X} (hU : IsOpen U) (hx : x ∈ U) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ ∀ d ∈ D, d ∈ V → d ⤳ x := by
  have hW : ∀ d : D, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ (¬ (d : X) ⤳ x → (d : X) ∉ W) := by
    intro d
    by_cases hd : (d : X) ⤳ x
    · exact ⟨univ, isOpen_univ, mem_univ _, fun h ↦ (h hd).elim⟩
    · rw [specializes_iff_forall_open] at hd
      push Not at hd
      obtain ⟨W, hWo, hxW, hdW⟩ := hd
      exact ⟨W, hWo, hxW, fun _ ↦ hdW⟩
  choose W hWo hxW hWd using hW
  have := hD.to_subtype
  refine ⟨U ∩ ⋂ d, W d, hU.inter (PSpace.isOpen_iInter W hWo), ⟨hx, mem_iInter.2 hxW⟩,
    inter_subset_left, fun d hd hdV ↦ ?_⟩
  by_contra h
  exact hWd ⟨d, hd⟩ h (mem_iInter.1 hdV.2 ⟨d, hd⟩)

/-- A separable P-space is locally path connected. -/
theorem locallyPathConnectedSpace_of_pSpace_separable [PSpace X]
    [TopologicalSpace.SeparableSpace X] :
    LocallyPathConnectedSpace X := by
  obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense X
  rw [locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds]
  intro x U hU hx
  obtain ⟨V, hVo, hxV, hVU, hV⟩ := PSpace.exists_isOpen_specializes hDc hU hx
  refine mem_of_superset (hVo.mem_nhds hxV) fun y hy ↦ ?_
  obtain ⟨V', hV'o, hyV', hV'V, hV'⟩ := PSpace.exists_isOpen_specializes hDc hVo hy
  obtain ⟨d, hdV', hdD⟩ := hDd.inter_open_nonempty V' hV'o ⟨y, hyV'⟩
  have hdx : d ⤳ x := hV d hdD (hV'V hdV')
  have hdy : d ⤳ y := hV' d hdD hdV'
  have hdU : d ∈ U := hVU (hV'V hdV')
  exact (hdx.joinedIn hdU hx).symm.trans (hdy.joinedIn hdU (hVU hy))

end TopologyByExample

end

end _Consolidated_025

-- Source: TopologyByExample.Theorems.SierpinskiProductDispersion
section _Consolidated_026

/-!
# Anticompactness and dispersion sets of products with the Sierpiński space

Give `Prop` the Sierpiński topology. If `R` is anticompact, so is `R × Prop`: a compact subset
projects onto a finite subset of `R`. If `R` is uncountable, `R × Prop` has no countable dispersion
set: each two-point fibre `{r} × Prop` is connected, and a countable set misses some fibre.

The declarations are in the namespace `TopologyByExample.SierpinskiProduct`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.SierpinskiProduct

variable {R : Type*} [TopologicalSpace R]

/-- The product with the Sierpiński space of an anticompact space is anticompact. -/
theorem anticompactSpace_prod_prop [AnticompactSpace R] : AnticompactSpace (R × Prop) := by
  refine ⟨fun K hK ↦ ?_⟩
  have h1 : (Prod.fst '' K).Finite :=
    AnticompactSpace.finite_of_isCompact _ (hK.image continuous_fst)
  exact (h1.prod (Set.toFinite (univ : Set Prop))).subset fun x hx ↦
    ⟨mem_image_of_mem _ hx, mem_univ _⟩

/-- The product with the Sierpiński space of an uncountable space has no countable dispersion
set. -/
theorem not_hasCountableDispersionSet_prod_prop [Uncountable R] :
    ¬ HasCountableDispersionSet (R × Prop) := by
  rintro ⟨D, hDc, hD⟩
  obtain ⟨r, hr⟩ : ∃ r, r ∉ Prod.fst '' D := by
    by_contra hall
    push Not at hall
    exact not_countable_univ (eq_univ_of_forall hall ▸ hDc.image Prod.fst)
  have hsub : ({(r, True), (r, False)} : Set (R × Prop)) ⊆ Dᶜ := by
    rintro x (rfl | rfl) hx <;> exact hr (mem_image_of_mem _ hx)
  have hpre : IsPreconnected ({(r, True), (r, False)} : Set (R × Prop)) := by
    refine isPreconnected_singleton.subset_closure (s := {(r, True)})
      (singleton_subset_iff.mpr (mem_insert _ _)) ?_
    rintro x (rfl | rfl)
    · exact subset_closure rfl
    · exact specializes_iff_mem_closure.1
        (specializes_prod.2 ⟨specializes_rfl, true_specializes False⟩)
  have := hD _ hsub hpre (mem_insert _ _) (mem_insert_of_mem _ rfl)
  simp at this

end TopologyByExample.SierpinskiProduct

end

end _Consolidated_026

-- Source: TopologyByExample.Theorems.SpecializingArcEndpoints
section _Consolidated_027

/-!
# Changing the endpoints of arcs by specialization

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

private theorem continuous_update_of_specializes {A B : Type*} [TopologicalSpace A] [T1Space A]
    [DecidableEq A] [TopologicalSpace B] {f : A → B} (hf : Continuous f) {a : A} {b : B}
    (hab : f a ⤳ b) : Continuous (Function.update f a b) := by
  apply continuous_iff_continuousAt.mpr
  intro t
  by_cases he : t = a
  · subst t
    exact continuousAt_update_same.mpr ((hf.tendsto a).mono_left nhdsWithin_le_nhds
      |>.mono_right hab)
  · exact (continuousAt_update_of_ne he).mpr hf.continuousAt

/-- An injective interval map remains an arc when each endpoint is changed to a
specialization outside the image and the two new endpoints are distinct. -/
theorem arcJoined_of_specializing_endpoints {X : Type*} [TopologicalSpace X]
    {x y : X} {f : unitInterval → X} (hf : Continuous f) (hi : Function.Injective f)
    (hx : f 0 ⤳ x) (hy : f 1 ⤳ y) (hfx : ∀ t, f t ≠ x) (hfy : ∀ t, f t ≠ y) : ArcJoined x y := by
  intro hxy
  let g := Function.update f 0 x
  have hg := continuous_update_of_specializes hf hx
  have hgy : g 1 ⤳ y := by simpa [g] using hy
  let p : Path x y :=
    { toFun := Function.update g 1 y
      continuous_toFun := continuous_update_of_specializes hg hgy
      source' := by simp [g]
      target' := by simp }
  have hform (t : unitInterval) : p t = if t = 1 then y else if t = 0 then x else f t := by
    simp only [p, g, Path.coe_mk_mk, Function.update_apply]
  refine ⟨p, fun a b hab ↦ ?_⟩
  rw [hform, hform] at hab
  split_ifs at hab <;> grind

namespace InterlockingInterval

/-- Every open subspace of the interlocking interval is arc connected. -/
theorem injectivelyPathConnectedSpace_open {U : Set InterlockingInterval} (hU : IsOpen U) :
    InjectivelyPathConnectedSpace U := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨m, hm, hx⟩ := exists_Ioo_subset (U := nhdsKer {x.val}) isOpen_nhdsKer
    (subset_nhdsKer (mem_singleton _))
  obtain ⟨n, hn, hy⟩ := exists_Ioo_subset (U := nhdsKer {y.val}) isOpen_nhdsKer
    (subset_nhdsKer (mem_singleton _))
  let d := min (min (1 : ℝ) (min (toReal x) (toReal y))) (min (m : ℝ)⁻¹ (n : ℝ)⁻¹)
  have hd : 0 < d := lt_min (lt_min one_pos (lt_min (toReal_pos _) (toReal_pos _)))
    (lt_min (inv_pos.mpr (by exact_mod_cast hm)) (inv_pos.mpr (by exact_mod_cast hn)))
  let r (t : unitInterval) := d * (1 + t.val) / 4
  have hr (t) : 0 < r t ∧ r t < d := by
    have ht := t.property
    dsimp [r]
    constructor <;> nlinarith [mul_nonneg hd.le ht.1, mul_le_mul_of_nonneg_left ht.2 hd.le]
  have hd1 : d ≤ 1 := (min_le_left _ _).trans (min_le_left _ _)
  let f (t : unitInterval) := mk (r t) 0 (by simpa using (hr t).1)
    (by simpa using (hr t).2.trans_le hd1)
  have hfx (t) : f t ⤳ x.val := mem_nhdsKer_singleton.mp
    (hx _ ((hr t).2.trans_le ((min_le_right _ _).trans (min_le_left _ _))))
  have hfy (t) : f t ⤳ y.val := mem_nhdsKer_singleton.mp
    (hy _ ((hr t).2.trans_le ((min_le_right _ _).trans (min_le_right _ _))))
  let g (t : unitInterval) : U := ⟨f t, (hfx t).mem_open hU x.property⟩
  have hc : Continuous f := by
    apply continuous_generateFrom_iff.mpr
    rintro _ ⟨k, hk, rfl⟩
    have he : f ⁻¹' S k = {t | r t < (k : ℝ)⁻¹} := by
      ext t
      change (r t < (k : ℝ)⁻¹ ∨ (k : ℝ) < r t ∧ r t < (k : ℝ) + 1) ↔ _
      have hk1 : (1 : ℝ) ≤ k := by exact_mod_cast hk
      have hrt := (hr t).2.trans_le hd1
      simp only [not_lt_of_ge (hrt.le.trans hk1), false_and, or_false, mem_ofPred_eq]
    rw [he]
    apply isOpen_lt _ continuous_const
    dsimp [r]
    fun_prop
  have hi : Function.Injective g := by
    intro s t h
    have he : r s = r t := congrArg (fun a : U ↦ toReal a.val) h
    apply Subtype.ext
    dsimp [r] at he
    nlinarith [mul_left_cancel₀ hd.ne' (show d * (1 + s.val) = d * (1 + t.val) by linarith)]
  apply arcJoined_of_specializing_endpoints (f := g) (hc.subtype_mk _) hi
    (IsInducing.subtypeVal.specializes_iff.mp (hfx 0))
    (IsInducing.subtypeVal.specializes_iff.mp (hfy 1))
  · intro t he
    have he' : r t = toReal x := congrArg (fun a : U ↦ toReal a.val) he
    have hdx : d ≤ toReal x := (min_le_left _ _).trans ((min_le_right _ _).trans (min_le_left _ _))
    exact ((hr t).2.trans_le hdx).ne he'
  · intro t he
    have he' : r t = toReal y := congrArg (fun a : U ↦ toReal a.val) he
    have hdy : d ≤ toReal y := (min_le_left _ _).trans ((min_le_right _ _).trans (min_le_right _ _))
    exact ((hr t).2.trans_le hdy).ne he'

/-- The interlocking interval is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    InterlockingInterval :=
  ⟨fun _ U hU hx ↦ ⟨U, hU, hx, Subset.rfl, injectivelyPathConnectedSpace_open hU⟩⟩

/-- The interlocking interval is arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace InterlockingInterval :=
  (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.univ _)).mp
      (injectivelyPathConnectedSpace_open isOpen_univ)

end InterlockingInterval

namespace NestedIntervalContinuum

/-- Every open subspace of the continuum-sized nested interval topology is arc connected. -/
theorem injectivelyPathConnectedSpace_open {U : Set Space}
    (hU : IsOpen U) : InjectivelyPathConnectedSpace U := by
  refine ⟨fun x y ↦ ?_⟩
  let e := WithTopology.equiv ℝ ⊤
  let c := max (e x.val.2) (e y.val.2) + 1
  let f (t : unitInterval) : Space := (WithUpper.toUpper (OrderDual.toDual 0), e.symm (c + t.val))
  have hs (t : unitInterval) (z : Space) : f t ⤳ z := by
    have hz : z.1 ≤ WithUpper.toUpper (OrderDual.toDual 0) := Nat.zero_le _
    apply Specializes.prod (Topology.IsUpper.specializes_iff.mpr hz)
    apply specializes_iff_forall_open.mpr
    intro A hA hz
    rcases (IndiscreteTopology.isOpen_iff A).mp hA with rfl | rfl
    · exact hz.elim
    · trivial
  let g (t : unitInterval) : U := ⟨f t, (hs t x).mem_open hU x.property⟩
  have hf : Continuous f := continuous_const.prodMk continuous_of_indiscreteTopology
  have hcoord (t : unitInterval) : e (g t).val.2 = c + t.val := e.apply_symm_apply _
  have hi : Function.Injective g := by
    intro s t h
    exact Subtype.ext (add_left_cancel ((hcoord s).symm.trans
      ((congrArg (fun a : U ↦ e a.val.2) h).trans (hcoord t))))
  apply arcJoined_of_specializing_endpoints (f := g) (hf.subtype_mk _) hi
    (IsInducing.subtypeVal.specializes_iff.mp (hs 0 x))
    (IsInducing.subtypeVal.specializes_iff.mp (hs 1 y))
  · intro t he
    have h := congrArg (fun a : U ↦ e a.val.2) he
    change e (g t).val.2 = e x.val.2 at h
    rw [hcoord] at h
    dsimp [c] at h
    linarith [le_max_left (e x.val.2) (e y.val.2), t.property.1]
  · intro t he
    have h := congrArg (fun a : U ↦ e a.val.2) he
    change e (g t).val.2 = e y.val.2 at h
    rw [hcoord] at h
    dsimp [c] at h
    linarith [le_max_right (e x.val.2) (e y.val.2), t.property.1]

/-- The continuum-sized nested interval topology is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace Space :=
  ⟨fun _ U hU hx ↦ ⟨U, hU, hx, Subset.rfl, injectivelyPathConnectedSpace_open hU⟩⟩

/-- The continuum-sized nested interval topology is arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace Space :=
  (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.univ _)).mp
      (injectivelyPathConnectedSpace_open isOpen_univ)

end NestedIntervalContinuum

end TopologyByExample

end

end _Consolidated_027

-- Source: TopologyByExample.Theorems.SquareConeArcs
section _Consolidated_028

/-!
# Arcs in the Alexandroff square and the cone over the lexicographic square

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology OnePoint

namespace TopologyByExample

private theorem arcJoined_unit (s t : unitInterval) : ArcJoined s t :=
  injectivelyPathConnectedSpace_unitInterval.exists_injective_path s t

/-- Vertical arcs and the diagonal join the points of the Alexandroff square. -/
theorem AlexandroffSquare.injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace
    AlexandroffSquare := by
  have hv (p : AlexandroffSquare) : ArcJoined p (mk (fst p) (fst p)) :=
    (arcJoined_unit (snd p) (fst p)).map (continuous_vertical _)
      (isClosedEmbedding_vertical _).injective
  refine ⟨fun p q ↦ ((hv p).trans ?_).trans (hv q).symm⟩
  exact (arcJoined_unit (fst p) (fst q)).map continuous_diagonal
    isClosedEmbedding_diagonal.injective

namespace ConeLexicographicSquare

/-- Each ordinary point is joined to the apex by an arc parameterised by height. -/
private theorem arcJoined_infty (p : ConeLexicographicSquare) :
    ArcJoined p (∞ : ConeLexicographicSquare) := by
  induction p using OnePoint.rec with
  | infty => exact fun h ↦ (h rfl).elim
  | coe p =>
    let f (s : unitInterval) := ray p.1 (homeomorphUnitInterval.symm s)
    have hf : Continuous f := (continuous_ray _).comp homeomorphUnitInterval.symm.continuous
    have hi : Function.Injective f := fun s t he ↦ by
      simpa [f] using congrArg height he
    have h := (arcJoined_unit p.2.val 1).map hf hi
    simp only [f, homeomorphUnitInterval_symm_coe, homeomorphUnitInterval_symm_one] at h
    exact h

/-- Joining the rays at their common apex makes the cone arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace ConeLexicographicSquare :=
  ⟨fun p q ↦ (arcJoined_infty p).trans (arcJoined_infty q).symm⟩

end ConeLexicographicSquare

end TopologyByExample

end

end _Consolidated_028

-- Source: TopologyByExample.Theorems.SumLocalArcs
section _Consolidated_029

/-!
# Local arc connectedness of sums

The sum theorem is provided by `LocalArcBasics`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

end _Consolidated_029

-- Source: TopologyByExample.Theorems.TotallySeparatedInversion
section _Consolidated_030

/-!
# Compact-open inversion on totally separated spaces

The compact-open topology only tests a homeomorphism on compact sets. In a totally
separated space, a clopen neighbourhood can avoid any compact set missing its centre.
This permits small changes on a prescribed compact set even without a clopen basis.

Suppose an orbit escapes every compact set in every neighbourhood of each of its points.
A first swap moves x out of the compact test set K, while respecting the tests at x.
A second swap sends a distant point to x and fixes the image of K under the first swap.
Their composite passes the forward tests but its inverse moves x far away.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups

open TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap

variable {X : Type*} [TopologicalSpace X] [TotallySeparatedSpace X]

private theorem avoid_compact {x : X} {K : Set X} (hK : IsCompact K) (hx : x ∉ K) :
    ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ ∀ z ∈ K, z ∉ U := by
  choose V hV hzV hxV using fun z : K ↦
    exists_isClopen_of_totally_separated (show z.val ≠ x by
      intro h
      exact hx (h ▸ z.property))
  obtain ⟨F, hF⟩ := hK.elim_finite_subcover V (fun z ↦ (hV z).isOpen)
    (fun z hz ↦ mem_iUnion.mpr ⟨⟨z, hz⟩, hzV _⟩)
  refine ⟨(⋃ z ∈ F, V z)ᶜ, (isClopen_biUnion_finset fun z _ ↦ hV z).compl, ?_,
    fun z hz hn ↦ hn (hF hz)⟩
  intro hm
  obtain ⟨z, _, hz⟩ := mem_iUnion₂.mp hm
  exact hxV z hz

/-- A swap from a to b outside K can be controlled on K, even if the whole
support cannot be made small. The image of K misses a. -/
private theorem controlled_swap {K V : Set X} (hK : IsCompact K) (hV : IsOpen V)
    {a b : X} (ha : a ∈ V) (hb : b ∈ V) (hab : a ≠ b) (hbK : b ∉ K)
    (e : X ≃ₜ X) (he : e a = b) :
    ∃ f : X ≃ₜ X, f a = b ∧ a ∉ f '' K ∧ ∀ z ∈ K, f z = z ∨ z ∈ V ∧ f z ∈ V := by
  obtain ⟨P, hP, haP, hbP⟩ := exists_isClopen_of_totally_separated hab
  obtain ⟨Q, hQ, haQ, avoid⟩ := avoid_compact
    ((hK.inter_right (hV.inter (hV.preimage e.continuous)).isClosed_compl).union
      (hK.image e.symm.continuous)) (x := a) (by
        rintro (⟨_, hn⟩ | ⟨z, hz, hez⟩)
        · exact hn ⟨ha, show e a ∈ V by rwa [he]⟩
        · exact hbK ((e.symm_apply_eq.mp hez).trans he ▸ hz))
  let A := (P ∩ e ⁻¹' Pᶜ) ∩ Q
  have hA : IsClopen A := (hP.inter (hP.compl.preimage e.continuous)).inter hQ
  have haA : a ∈ A := ⟨⟨haP, show e a ∈ Pᶜ by rwa [he]⟩, haQ⟩
  have dis : ∀ z ∈ A, e z ∉ A := fun _ hz ht ↦ hz.1.2 ht.1.1
  let f := clopenSwap e A hA dis
  have fix (z : X) (hz : z ∈ K) (hn : z ∉ A) : f z = z :=
    clopenSwap_apply_of_not_mem _ _ _ _ hn
      (fun h ↦ avoid _ (Or.inr ⟨z, hz, rfl⟩) h.2)
  refine ⟨f, (clopenSwap_apply_of_mem _ _ _ _ haA).trans he, ?_, ?_⟩
  · rintro ⟨z, hz, h⟩
    by_cases hA' : z ∈ A
    · have heq : e z = a := (clopenSwap_apply_of_mem e A hA dis hA').symm.trans h
      exact dis z hA' (heq.symm ▸ haA)
    · exact hA' ((h.symm.trans (fix z hz hA')) ▸ haA)
  · intro z hz
    by_cases hA' : z ∈ A
    · right
      rw [show f z = e z from clopenSwap_apply_of_mem _ _ _ _ hA']
      by_contra hn
      exact avoid _ (Or.inl ⟨hz, hn⟩) hA'.2
    · exact Or.inl (fix z hz hA')

/-- An orbit that escapes all local compact tests prevents compact-open inversion
from being continuous on a totally separated space. -/
theorem not_compactOpenHomeoGroup_of_totallySeparated_escaping_orbit (x : X)
    (esc : ∀ z : X, (∃ e : X ≃ₜ X, e x = z) → ∀ K V : Set X, IsCompact K → IsOpen V →
      z ∈ V → ∃ y ∈ V, y ∉ K ∧ ∃ e : X ≃ₜ X, e x = y) :
    ¬ CompactOpenHomeoGroup X := by
  intro h
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hx' : ∃ e : X ≃ₜ X, e x = x := ⟨Homeomorph.refl X, rfl⟩
  obtain ⟨z, _, hz, hz'⟩ := esc x hx' {x} univ isCompact_singleton isOpen_univ (mem_univ x)
  obtain ⟨U, W, hU, hW, hx, hzw, hd⟩ := t2_separation (Ne.symm (show z ≠ x from hz))
  let B := Homeomorph.toContinuousMap ⁻¹' {f : C(X, X) | MapsTo f {x} U}
  have ho : IsOpen B :=
    (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton hU).preimage continuous_induced_dom
  obtain ⟨S, hs, he⟩ := isOpen_induced_iff.mp (ho.preimage h.continuous_symm)
  have hi : Homeomorph.refl X ∈ Homeomorph.symm ⁻¹' B := by simp [B, MapsTo, hx]
  rw [← he] at hi
  obtain ⟨K, V, hK, hV, hxV, test⟩ := compactOpenControl x hs hi
  obtain ⟨y, hy, hyK, τ, hτ⟩ := esc x hx' (insert x K) V (hK.insert x) hV hxV
  obtain ⟨f, _, hxK, hf⟩ := controlled_swap hK hV hxV hy
    (fun hxy ↦ hyK (Or.inl hxy.symm)) (fun h' ↦ hyK (Or.inr h')) τ hτ
  have hc := hK.image f.continuous
  obtain ⟨w, hw, hwK, σ, hσ⟩ := esc z hz' (insert (f.symm x) K) W
    (hK.insert _) hW hzw
  have hw' : f w ∉ f '' K := by
    rintro ⟨w', hw', heq⟩
    exact hwK (Or.inr (f.injective heq ▸ hw'))
  have hfx : f w ≠ x := fun h' ↦ hwK (Or.inl (f.symm_apply_eq.mpr h'.symm).symm)
  obtain ⟨g, hgx, _, hg⟩ := controlled_swap hc hc.isClosed.isOpen_compl hw' hxK hfx
    hxK (σ.trans f).symm ((σ.trans f).symm_apply_eq.mpr (by simp [hσ]))
  have hp : f.trans g ∈ Homeomorph.symm ⁻¹' B := by
    rw [← he]
    apply test
    intro a ha
    have hfa : f a ∈ f '' K := ⟨a, ha, rfl⟩
    have hfix := (hg _ hfa).resolve_right (fun hn ↦ hn.1 hfa)
    rw [Homeomorph.trans_apply, hfix]
    exact hf a ha
  have hm : f.symm (g.symm x) ∈ U := (show MapsTo (f.trans g).symm {x} U from hp)
    (mem_singleton x)
  rw [g.symm_apply_eq.mpr hgx.symm, f.symm_apply_apply] at hm
  exact disjoint_left.mp hd hm hw

/-- On a homogeneous totally separated space, the compact-open group property
implies local compactness. -/
theorem locallyCompact_of_totallySeparated_homogeneous_compactOpenHomeoGroup
    [HomogeneousSpace X] [CompactOpenHomeoGroup X] : LocallyCompactSpace X := by
  by_cases hne : Nonempty X
  · by_contra hn
    have := PolishSpaces.homogeneous_t2_not_locallyCompact_nowhereLocallyCompact hn
    refine not_compactOpenHomeoGroup_of_totallySeparated_escaping_orbit hne.some ?_ inferInstance
    intro z _ K V hK hV hz
    have hns : ¬ V ⊆ K := by
      intro hs
      have hm := interior_maximal hs hV hz
      rw [NowhereLocallyCompactSpace.out K hK] at hm
      exact hm
    obtain ⟨y, hy, hyK⟩ := not_subset.mp hns
    exact ⟨y, hy, hyK, HomogeneousSpace.out _ _⟩
  · have : IsEmpty X := not_nonempty_iff.mp hne
    infer_instance

end TopologyByExample.HomeoGroups

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

/-- A disconnected strongly 2-homogeneous space whose homeomorphism group is a topological
group in the compact-open topology is strongly locally homogeneous. -/
theorem slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected
    [StronglyTwoHomogeneousSpace X] [CompactOpenHomeoGroup X] (hd : ¬ PreconnectedSpace X) :
    StronglyLocallyHomogeneousSpace X := by
  have : TotallySeparatedSpace X := stronglyTwoHomogeneous_not_connected_totallySeparated hd
  have : BihomogeneousSpace X := stronglyTwoHomogeneous_bihomogeneous
  have : HomogeneousSpace X := PolishSpaces.bihomogeneous_homogeneous
  have : LocallyCompactSpace X :=
    locallyCompact_of_totallySeparated_homogeneous_compactOpenHomeoGroup
  exact stronglyTwoHomogeneous_weaklyLocallyCompact_not_connected_slh hd

end TopologyByExample.HomeoGroups

end

end _Consolidated_030
