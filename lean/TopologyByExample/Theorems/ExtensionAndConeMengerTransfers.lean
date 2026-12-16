/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ConsolidatedPart05
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.ClosedRetracts

/-!
# Cofinite-point extensions: `k₂`-Hausdorff and weak Hausdorff

If `X` is `T₁` and every compact subset of `X` is finite, then every point of `X` is `k`-isolated
in the cofinite-point extension `E(X)`: the preimage of `{a}` under a map from a compact Hausdorff
space is open. Hence `E(X)` is `k₂`-Hausdorff. Conversely a weak Hausdorff `E(X)` forces `X`
to be discrete: the image of the one-point compactification of the discrete set `A` is `A ∪ {p}`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SatX3

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A map from a compact Hausdorff space into `E(X)` has open preimages of original points when
`X` is `T₁` and anticompact. -/
theorem isOpen_preimage_base [T1Space X] [AnticompactSpace X] {K : Type*} [TopologicalSpace K]
    [CompactSpace K] [T2Space K] {f : K → CofinitePoint X} (hf : Continuous f) (a : X) :
    IsOpen (f ⁻¹' {CofinitePoint.base a}) := by
  have : T1Space (CofinitePoint X) := CofinitePoint.t1Space_iff.mpr ‹_›
  rw [isOpen_iff_mem_nhds]
  intro z hz
  have hZ : IsOpen (f ⁻¹' ({CofinitePoint.point} : Set (CofinitePoint X))ᶜ) :=
    isClosed_singleton.isOpen_compl.preimage hf
  have hzZ : z ∈ f ⁻¹' ({CofinitePoint.point} : Set (CofinitePoint X))ᶜ := by
    have : f z = CofinitePoint.base a := hz
    simp [this]
  obtain ⟨C, hC, hCsub, hCcomp⟩ := LocallyCompactSpace.local_compact_nhds z _ (hZ.mem_nhds hzZ)
  have hsub : f '' C ⊆ range (CofinitePoint.base : X → CofinitePoint X) := by
    rintro _ ⟨w, hw, rfl⟩
    have := hCsub hw
    simp only [mem_preimage, mem_compl_iff, mem_singleton_iff] at this
    cases h : f w with
    | point => exact absurd h this
    | base x => exact ⟨x, rfl⟩
  have hfin : (f '' C).Finite := by
    have hc : IsCompact (f '' C) := hCcomp.image hf
    have hc' : IsCompact (CofinitePoint.base ⁻¹' (f '' C)) := by
      rw [CofinitePoint.openEmbedding.isEmbedding.isCompact_iff,
        image_preimage_eq_of_subset hsub]
      exact hc
    have hf' := AnticompactSpace.finite_of_isCompact _ hc'
    have := hf'.image (CofinitePoint.base : X → CofinitePoint X)
    rwa [image_preimage_eq_of_subset hsub] at this
  have hD : IsClosed (C ∩ f ⁻¹' (f '' C \ {CofinitePoint.base a})) :=
    hCcomp.isClosed.inter ((hfin.sdiff).isClosed.preimage hf)
  have hzD : z ∉ C ∩ f ⁻¹' (f '' C \ {CofinitePoint.base a}) := by
    rintro ⟨-, h⟩
    exact h.2 hz
  refine Filter.mem_of_superset (Filter.inter_mem hC (hD.isOpen_compl.mem_nhds hzD)) ?_
  rintro w ⟨hw, hw'⟩
  by_contra hne
  exact hw' ⟨hw, ⟨mem_image_of_mem f hw, hne⟩⟩

private theorem eventually_ne [T1Space X] [AnticompactSpace X] {K : Type*} [TopologicalSpace K]
    [CompactSpace K] [T2Space K] {f g : K → CofinitePoint X} (hf : Continuous f)
    (hg : Continuous g) {z : K} {a : X} (hfz : f z = CofinitePoint.base a) (hne : f z ≠ g z) :
    {w | f w ≠ g w} ∈ 𝓝 z := by
  have : T1Space (CofinitePoint X) := CofinitePoint.t1Space_iff.mpr ‹_›
  have hA := (isOpen_preimage_base hf a).mem_nhds (show z ∈ _ from hfz)
  have hB : g ⁻¹' ({CofinitePoint.base a} : Set (CofinitePoint X))ᶜ ∈ 𝓝 z :=
    (isClosed_singleton.isOpen_compl.preimage hg).mem_nhds (by
      simp only [mem_preimage, mem_compl_iff, mem_singleton_iff]
      rw [hfz] at hne
      exact fun h ↦ hne h.symm)
  refine Filter.mem_of_superset (Filter.inter_mem hA hB) ?_
  rintro w ⟨hw, hw'⟩ h
  simp only [mem_preimage, mem_singleton_iff] at hw
  simp only [mem_preimage, mem_compl_iff, mem_singleton_iff] at hw'
  exact hw' (h ▸ hw)

/-- The cofinite-point extension of a `T₁` anticompact space is `k₂`-Hausdorff. -/
theorem kTwoHausdorff_cofinitePoint [T1Space X] [AnticompactSpace X] :
    CompactTests.KTwoHausdorff (CofinitePoint X) := by
  constructor
  intro K _ _ _ f g hf hg
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro z hz
  have hne : f z ≠ g z := hz
  cases hfz : f z with
  | base a => exact eventually_ne hf hg hfz hne
  | point =>
    cases hgz : g z with
    | point => exact absurd (hfz.trans hgz.symm) hne
    | base b =>
      have := eventually_ne hg hf hgz (fun h ↦ hne h.symm)
      exact Filter.mem_of_superset this fun w hw h ↦ hw h.symm

/-- If the cofinite-point extension of `X` is weak Hausdorff, then `X` is discrete. -/
theorem discrete_of_weakHausdorff [h : WeakHausdorffSpace (CofinitePoint X)] :
    DiscreteTopology X := by
  rw [discreteTopology_iff_forall_isClosed]
  intro A
  let : TopologicalSpace A := ⊥
  have : DiscreteTopology A := ⟨rfl⟩
  let g : OnePoint A → CofinitePoint X :=
    OnePoint.rec CofinitePoint.point (fun a ↦ CofinitePoint.base a.val)
  have hg : Continuous g := by
    rw [continuous_def]
    intro U hU
    rw [OnePoint.isOpen_def]
    refine ⟨fun hinf ↦ ?_, isOpen_discrete _⟩
    have hp : (CofinitePoint.point : CofinitePoint X) ∈ U := hinf
    have hfin := hU.2 hp
    refine Set.Finite.isCompact ?_
    refine (hfin.preimage (f := fun a : A ↦ (CofinitePoint.base a.val : CofinitePoint X))
      (fun a _ b _ hab ↦ Subtype.ext (CofinitePoint.base.inj hab))).subset ?_
    intro a ha
    exact ha
  have hc := h.out (OnePoint A) g hg
  have hrange : range g = insert CofinitePoint.point (CofinitePoint.base '' A) := by
    ext p
    constructor
    · rintro ⟨q, rfl⟩
      induction q using OnePoint.rec with
      | infty => exact Or.inl rfl
      | coe a => exact Or.inr ⟨a.val, a.property, rfl⟩
    · rintro (rfl | ⟨x, hx, rfl⟩)
      · exact ⟨OnePoint.infty, rfl⟩
      · exact ⟨((⟨x, hx⟩ : A) : OnePoint A), rfl⟩
  have ho := hc.isOpen_compl.1
  have : CofinitePoint.base ⁻¹' (range g)ᶜ = Aᶜ := by
    ext x
    simp [hrange, CofinitePoint.base.injEq]
  rw [this] at ho
  exact isOpen_compl_iff.mp ho

end TopologyByExample.SatX3
