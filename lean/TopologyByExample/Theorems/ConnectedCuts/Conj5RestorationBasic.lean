/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Conj5IntersectionDispersion
public import TopologyByExample.Theorems.ConnectedCuts.Conj5CounterexampleObstruction
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Finite dispersion and Polish restoration components

A subset is called small here when a finite deletion makes it totally
disconnected. In a biconnected ambient space such a deletion can always be
chosen to contain at most one point. A nonsmall Polish subspace contains
a nondegenerate connected Polish subspace without a dispersion point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5Restoration

variable {X : Type*} [TopologicalSpace X]

/-- A subset with a finite dispersion set. -/
@[expose] def Small (Y : Set X) : Prop := ∃ F : Set X, F.Finite ∧ IsTotallyDisconnected (Y \ F)

/-- Total disconnectedness is inherited by subsets. -/
theorem totallyDisconnected_mono {Y Z : Set X} (hY : IsTotallyDisconnected Y) (hZY : Z ⊆ Y) :
    IsTotallyDisconnected Z := fun C hC hc ↦ hY C (hC.trans hZY) hc

/-- Total disconnectedness supplies the empty finite dispersion set. -/
theorem small_of_totallyDisconnected {Y : Set X} (hY : IsTotallyDisconnected Y) : Small Y :=
  ⟨∅, finite_empty, by simpa using hY⟩

/-- Smallness is inherited by subsets. -/
theorem Small.mono {Y Z : Set X} (hY : Small Y) (hZY : Z ⊆ Y) : Small Z := by
  obtain ⟨F, hF, htd⟩ := hY
  exact ⟨F, hF, totallyDisconnected_mono htd (sdiff_subset_sdiff_left hZY)⟩

/-- Removing finitely many points does not change smallness. -/
theorem small_diff_finite_iff {Y F : Set X} (hF : F.Finite) : Small (Y \ F) ↔ Small Y := by
  constructor
  · rintro ⟨G, hG, htd⟩
    refine ⟨F ∪ G, hF.union hG, ?_⟩
    simpa only [sdiff_sdiff] using htd
  · exact fun h ↦ h.mono sdiff_subset

/-- A subspace dispersion point written as a point of the ambient space. -/
theorem hasDispersionPoint_iff_exists {C : Set X} (hC : IsPreconnected C) :
    HasDispersionPoint C ↔ ∃ p ∈ C, IsTotallyDisconnected (C \ {p}) := by
  constructor
  · intro h
    obtain ⟨p, hp⟩ := h.exists_point
    refine ⟨p.val, p.property, ?_⟩
    have he : Subtype.val '' ({p}ᶜ : Set C) = C \ {p.val} := by
      ext x
      simp only [mem_image, mem_compl_iff, mem_singleton_iff, mem_sdiff]
      constructor
      · rintro ⟨y, hy, rfl⟩
        exact ⟨y.property, fun h ↦ hy (Subtype.ext h)⟩
      · rintro ⟨hx, hxp⟩
        exact ⟨⟨x, hx⟩, fun h ↦ hxp (congrArg Subtype.val h), rfl⟩
    rw [← he]
    exact IsEmbedding.subtypeVal.isTotallyDisconnected_image.mpr hp
  · rintro ⟨p, hpC, hp⟩
    let : PreconnectedSpace C := isPreconnected_iff_preconnectedSpace.mp hC
    refine { exists_point := ⟨⟨p, hpC⟩, ?_⟩ }
    apply IsEmbedding.subtypeVal.isTotallyDisconnected_image.mp
    apply totallyDisconnected_mono hp
    rintro x ⟨y, hy, rfl⟩
    exact ⟨y.property, fun h ↦ hy (Subtype.ext h)⟩

/-- A nontrivial dispersion-free connected subset cannot be small. -/
theorem not_small_of_not_hasDispersionPoint [T1Space X] [BiconnectedSpace X]
    {C : Set X} (hCc : IsPreconnected C) (hCn : C.Nontrivial)
    (hnd : ¬HasDispersionPoint C) : ¬Small C := by
  rintro ⟨F, hF, htd⟩
  let : BiconnectedSpace C := biconnectedSpace_of_isPreconnected hCc
  let : Nontrivial C := hCn.coe_sort
  apply not_isTotallyDisconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion hnd
    (hF.preimage Subtype.val_injective.injOn)
  apply IsEmbedding.subtypeVal.isTotallyDisconnected_image.mp
  apply totallyDisconnected_mono htd
  rintro x ⟨y, hy, rfl⟩
  exact ⟨y.property, hy⟩

/-- A nontrivial connected small subset has a dispersion point. -/
theorem hasDispersionPoint_of_small [T1Space X] [BiconnectedSpace X]
    {C : Set X} (hCc : IsPreconnected C) (hCn : C.Nontrivial) (hC : Small C) :
    HasDispersionPoint C := by
  by_contra hnd
  exact not_small_of_not_hasDispersionPoint hCc hCn hnd hC

/-- A nonsmall connected subset has no dispersion point. -/
theorem not_hasDispersionPoint_of_not_small {C : Set X} (hCc : IsPreconnected C)
    (hC : ¬Small C) : ¬HasDispersionPoint C := by
  intro hd
  obtain ⟨p, _, hp⟩ := (hasDispersionPoint_iff_exists hCc).mp hd
  exact hC ⟨{p}, finite_singleton p, hp⟩

/-- A nonsmall subset has at least two points. -/
theorem nontrivial_of_not_small {C : Set X} (hC : ¬Small C) : C.Nontrivial := by
  by_contra hn
  exact hC (small_of_totallyDisconnected fun B hB _ ↦
    fun _ hx _ hy ↦ Set.not_nontrivial_iff.mp hn (hB hx) (hB hy))

/-- The unique nontrivial component contains every nontrivial connected subset. -/
theorem exists_maximal_component [BiconnectedSpace X] {Y : Set X}
    (hnt : ¬IsTotallyDisconnected Y) :
    ∃ C : Set X, C ⊆ Y ∧ IsPreconnected C ∧ C.Nontrivial ∧
      (∃ x ∈ Y, C = connectedComponentIn Y x) ∧
      ∀ B : Set X, B ⊆ Y → IsPreconnected B → B.Nontrivial → B ⊆ C := by
  rw [IsTotallyDisconnected] at hnt
  push Not at hnt
  obtain ⟨B, hBY, hBc, hBn⟩ := hnt
  obtain ⟨x, hx⟩ := hBn.nonempty
  let C := connectedComponentIn Y x
  have hBC : B ⊆ C := hBc.subset_connectedComponentIn hx hBY
  have hCn : C.Nontrivial := hBn.mono hBC
  refine ⟨C, connectedComponentIn_subset _ _, isPreconnected_connectedComponentIn,
    hCn, ⟨x, hBY hx, rfl⟩, ?_⟩
  intro E hEY hEc hEn
  have hEC : (E ∩ C).Nonempty := by
    by_contra h
    have hd : Disjoint E C := disjoint_iff_inter_eq_empty.mpr (not_nonempty_iff_eq_empty.mp h)
    exact (BiconnectedSpace.subsingleton_or_subsingleton hEc
      isPreconnected_connectedComponentIn hd).elim hEn.not_subsingleton hCn.not_subsingleton
  obtain ⟨z, hzE, hzC⟩ := hEC
  have heq : connectedComponentIn Y z = C := (connectedComponentIn_eq hzC).symm
  rw [← heq]
  exact hEc.subset_connectedComponentIn hzE hEY

/-- A dispersion point of the unique nontrivial component disperses the whole subset. -/
theorem totallyDisconnected_diff_of_maximal {Y C : Set X}
    (hmax : ∀ B : Set X, B ⊆ Y → IsPreconnected B → B.Nontrivial → B ⊆ C)
    {p : X} (hp : IsTotallyDisconnected (C \ {p})) : IsTotallyDisconnected (Y \ {p}) := by
  intro B hBY hBc
  by_cases hBn : B.Nontrivial
  · exact hp B (fun x hx ↦ ⟨hmax B (hBY.trans sdiff_subset) hBc hBn hx, (hBY hx).2⟩) hBc
  · exact Set.not_nontrivial_iff.mp hBn

/-- A finite dispersion set can be replaced by at most one point. -/
theorem small_iff_subsingleton_dispersion [T1Space X] [BiconnectedSpace X] {Y : Set X} :
    Small Y ↔ ∃ F : Set X, F.Subsingleton ∧ IsTotallyDisconnected (Y \ F) := by
  constructor
  · intro hs
    by_cases htd : IsTotallyDisconnected Y
    · exact ⟨∅, subsingleton_empty, by simpa using htd⟩
    obtain ⟨C, hCY, hCc, hCn, _, hmax⟩ := exists_maximal_component htd
    obtain ⟨p, _, hp⟩ := (hasDispersionPoint_iff_exists hCc).mp
      (hasDispersionPoint_of_small hCc hCn (hs.mono hCY))
    exact ⟨{p}, subsingleton_singleton,
      totallyDisconnected_diff_of_maximal hmax hp⟩
  · rintro ⟨F, hF, htd⟩
    exact ⟨F, hF.finite, htd⟩

/-- A connected G-delta subset with no finite dispersion set. -/
@[expose] def Good (C : Set X) : Prop := IsGδ C ∧ IsPreconnected C ∧ ¬Small C

/-- A good subset is nontrivial. -/
theorem Good.nontrivial {C : Set X} (hC : Good C) : C.Nontrivial :=
  nontrivial_of_not_small hC.2.2

/-- A good subset has no dispersion point. -/
theorem Good.not_hasDispersionPoint {C : Set X} (hC : Good C) : ¬HasDispersionPoint C :=
  not_hasDispersionPoint_of_not_small hC.2.1 hC.2.2

/-- A nonsmall G-delta subspace contains a good connected component. -/
theorem exists_good_component [T1Space X] [BiconnectedSpace X] [PseudoMetrizableSpace X]
    {Y : Set X} (hYg : IsGδ Y) (hY : ¬Small Y) :
    ∃ C : Set X, C ⊆ Y ∧ Good C := by
  obtain ⟨C, hCY, hCc, hCn, ⟨x, hxY, hCeq⟩, hmax⟩ :=
    exists_maximal_component (fun h ↦ hY (small_of_totallyDisconnected h))
  have hCg : IsGδ C := by
    obtain ⟨F, hF, hFeq⟩ := IsInducing.subtypeVal.image_eq_isClosed_inter_range
      (s := connectedComponent (⟨x, hxY⟩ : Y)) isClosed_connectedComponent
    rw [hCeq, connectedComponentIn_eq_image hxY, hFeq, Subtype.range_coe]
    exact hF.isGδ.inter hYg
  refine ⟨C, hCY, hCg, hCc, ?_⟩
  intro hs
  obtain ⟨p, _, hp⟩ := (hasDispersionPoint_iff_exists hCc).mp
    (hasDispersionPoint_of_small hCc hCn hs)
  exact hY ⟨{p}, finite_singleton p, totallyDisconnected_diff_of_maximal hmax hp⟩

/-- The nontrivial component of a nonsmall G-delta subspace is itself good. -/
theorem exists_good_connectedComponentIn [T1Space X] [BiconnectedSpace X]
    [PseudoMetrizableSpace X] {Y : Set X} (hYg : IsGδ Y) (hY : ¬Small Y) :
    ∃ x ∈ Y, Good (connectedComponentIn Y x) := by
  obtain ⟨C, hCY, hC⟩ := exists_good_component hYg hY
  obtain ⟨x, hxC⟩ := hC.nontrivial.nonempty
  have hxY := hCY hxC
  have hsub := hC.2.1.subset_connectedComponentIn hxC hCY
  refine ⟨x, hxY, ?_, isPreconnected_connectedComponentIn, fun hs ↦ hC.2.2 (hs.mono hsub)⟩
  obtain ⟨F, hF, hFeq⟩ := IsInducing.subtypeVal.image_eq_isClosed_inter_range
    (s := connectedComponent (⟨x, hxY⟩ : Y)) isClosed_connectedComponent
  rw [connectedComponentIn_eq_image hxY, hFeq, Subtype.range_coe]
  exact hF.isGδ.inter hYg

/-- Good subspaces remain good after finite deletions. -/
theorem Good.diff_finite [T1Space X] [BiconnectedSpace X]
    {C F : Set X} (hC : Good C) (hF : F.Finite) : Good (C \ F) := by
  refine ⟨hC.1.inter hF.isClosed.isOpen_compl.isGδ, ?_,
    fun h ↦ hC.2.2 ((small_diff_finite_iff hF).mp h)⟩
  let : BiconnectedSpace C := biconnectedSpace_of_isPreconnected hC.2.1
  let : Nontrivial C := hC.nontrivial.coe_sort
  have hc := isPreconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion
    hC.not_hasDispersionPoint (hF.preimage Subtype.val_injective.injOn)
  have he : Subtype.val '' (Subtype.val ⁻¹' F : Set C)ᶜ = C \ F := by
    ext x
    simp only [mem_image, mem_compl_iff, mem_preimage, mem_sdiff]
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact ⟨y.property, hy⟩
    · rintro ⟨hx, hxF⟩
      exact ⟨⟨x, hx⟩, hxF, rfl⟩
  rw [← he]
  exact hc.image Subtype.val continuous_subtypeVal.continuousOn

/-- The first alternative: a good subspace has two disjoint countable dispersion sets. -/
@[expose] def TwoCores : Prop := ∃ C : Set X, Good C ∧
  ∃ D₀ D₁ : Set X, D₀.Countable ∧ D₁.Countable ∧ D₀ ⊆ C ∧ D₁ ⊆ C ∧
    Disjoint D₀ D₁ ∧ IsTotallyDisconnected (C \ D₀) ∧ IsTotallyDisconnected (C \ D₁)

end TopologyByExample.Conj5Restoration
