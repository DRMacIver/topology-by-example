/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.SameOpens
public import TopologyByExample.Theorems.SparseTwin005
import all TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Zero sets, compactness, uniformities and games on the Kolmogorov quotient

The quotient map and a section of it pull open sets, closed sets and real functions back and
forth. This shows that several separation conditions defined by zero sets and clopen sets,
local compactness conditions, complete uniformisability and two games are unchanged by passing
to the Kolmogorov quotient.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Function Filter

universe u

namespace TopologyByExample.KolmogorovQuotient

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} {g : Y → X}

private theorem closure_eq_preimage (h : SameOpens f g) {U : Set Y} (hU : IsOpen U) :
    closure U = g ⁻¹' closure (f ⁻¹' U) := by
  apply subset_antisymm
  · exact closure_minimal (fun y hy ↦ subset_closure ((h.preimage_right U hU).symm ▸ hy :
      y ∈ g ⁻¹' (f ⁻¹' U))) (isClosed_closure.preimage h.right)
  · exact (preimage_mono (h.left.closure_preimage_subset U)).trans
      (h.preimage_closed isClosed_closure).subset

/-- A set between the image of a compact set and the points indistinguishable from that image is
compact. -/
private theorem isCompact_between (h : SameOpens f g) {K : Set X} (hK : IsCompact K) {T : Set Y}
    (hT : MapsTo f K T) (hT' : ∀ y ∈ T, ∃ a ∈ K, Inseparable (f a) y) : IsCompact T := by
  refine isCompact_of_finite_subcover fun U hU hc ↦ ?_
  obtain ⟨t, ht⟩ := (hK.image h.left).elim_finite_subcover U hU (hT.image_subset.trans hc)
  refine ⟨t, fun y hy ↦ ?_⟩
  obtain ⟨a, ha, hi⟩ := hT' y hy
  obtain ⟨i, hit, hai⟩ := mem_iUnion₂.mp (ht (mem_image_of_mem f ha))
  exact mem_iUnion₂.mpr ⟨i, hit, (hi.mem_open_iff (hU i)).mp hai⟩

/-- Convergence of the images under `g` gives convergence in `Y`. -/
private theorem le_nhds_of_map (h : SameOpens f g) {F : Filter Y} {x : X}
    (hF : F.map g ≤ 𝓝 x) : F ≤ 𝓝 (f x) := by
  refine (nhds_basis_opens (f x)).ge_iff.mpr fun V hV ↦ ?_
  have := hF ((hV.2.preimage h.left).mem_nhds hV.1)
  rwa [mem_map, h.preimage_right V hV.2] at this

private theorem basicallyDisconnected_of (h : SameOpens f g) (hX : BasicallyDisconnectedSpace X) :
    BasicallyDisconnectedSpace Y := by
  refine ⟨fun U hU ↦ ?_⟩
  rw [closure_eq_preimage h hU.isOpen]
  exact (hX.out _ (hU.preimage h.left)).preimage h.right

private theorem cozeroComplemented_of (h : SameOpens f g) (hX : CozeroComplementedSpace X) :
    CozeroComplementedSpace Y := by
  refine ⟨fun U hU ↦ ?_⟩
  obtain ⟨V, hV, hd, hdense⟩ := hX.out _ (hU.preimage h.left)
  have he := h.preimage_right U hU.isOpen
  refine ⟨g ⁻¹' V, hV.preimage h.right, he ▸ hd.preimage g, ?_⟩
  have ho : IsOpen (U ∪ g ⁻¹' V) := hU.isOpen.union (hV.isOpen.preimage h.right)
  have hu : f ⁻¹' (U ∪ g ⁻¹' V) = f ⁻¹' U ∪ V := by
    rw [preimage_union, h.preimage_left V hV.isOpen]
  rw [dense_iff_closure_eq, closure_eq_preimage h ho, hu, hdense.closure_eq, preimage_univ]

private theorem zeroSetFSpace_of (h : SameOpens f g) (hX : ZeroSetFSpace X) :
    ZeroSetFSpace Y := by
  refine ⟨fun U V hU hV hd ↦ ?_⟩
  obtain ⟨A, B, hA, hB, hUA, hVB, hAB⟩ :=
    hX.out _ _ (hU.preimage h.left) (hV.preimage h.left) (hd.preimage f)
  refine ⟨g ⁻¹' A, g ⁻¹' B, hA.preimage h.right, hB.preimage h.right, ?_, ?_, hAB.preimage g⟩
  · exact (h.preimage_right U hU.isOpen).symm.subset.trans (preimage_mono hUA)
  · exact (h.preimage_right V hV.isOpen).symm.subset.trans (preimage_mono hVB)

private theorem fSpace_of {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    {g : Y → X} (h : SameOpens f g) (hX : FSpace X) : FSpace Y := by
  refine ⟨fun φ ψ hd ↦ ?_⟩
  have hφ : IsOpen {y | φ y ≠ 0} := isOpen_ne_fun φ.continuous continuous_const
  have hψ : IsOpen {y | ψ y ≠ 0} := isOpen_ne_fun ψ.continuous continuous_const
  rw [closure_eq_preimage h hφ, closure_eq_preimage h hψ]
  exact (hX.out (φ.comp ⟨f, h.left⟩) (ψ.comp ⟨f, h.left⟩) (hd.preimage f)).preimage g

private theorem stronglyZeroDimensional_of (h : SameOpens f g)
    (hX : StronglyZeroDimensionalSpace X) : StronglyZeroDimensionalSpace Y := by
  refine ⟨fun A B hA hB hd ↦ ?_⟩
  obtain ⟨U, hU, hAU, hBU⟩ :=
    hX.out _ _ (hA.preimage h.left) (hB.preimage h.left) (hd.preimage f)
  refine ⟨g ⁻¹' U, hU.preimage h.right, ?_, ?_⟩
  · exact (h.preimage_closed hA.isClosed).symm.subset.trans (preimage_mono hAU)
  · exact (h.preimage_closed hB.isClosed).symm.subset.trans (preimage_mono hBU)

private theorem ultranormal_of (h : SameOpens f g) (hX : UltranormalSpace X) :
    UltranormalSpace Y := by
  refine ⟨fun A B hA hB hd ↦ ?_⟩
  obtain ⟨U, hU, hAU, hBU⟩ :=
    hX.out _ _ (hA.preimage h.left) (hB.preimage h.left) (hd.preimage f)
  refine ⟨g ⁻¹' U, hU.preimage h.right, ?_, ?_⟩
  · exact (h.preimage_closed hA).symm.subset.trans (preimage_mono hAU)
  · exact (h.preimage_closed hB).symm.subset.trans (preimage_mono hBU)

private theorem weaklyInfiniteDimensional_of {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} {g : Y → X} (h : SameOpens f g)
    (hX : WeaklyInfiniteDimensionalSpace X) : WeaklyInfiniteDimensionalSpace Y := by
  refine ⟨fun A B hAB ↦ ?_⟩
  obtain ⟨L, hL, he⟩ := hX.out (fun n ↦ f ⁻¹' A n) (fun n ↦ f ⁻¹' B n) fun n ↦
    ⟨(hAB n).1.preimage h.left, (hAB n).2.1.preimage h.left, (hAB n).2.2.preimage f⟩
  refine ⟨fun n ↦ g ⁻¹' L n, fun n ↦ ?_, by rw [← preimage_iInter, he, preimage_empty]⟩
  obtain ⟨hc, U, V, hU, hV, hd, hAU, hBV, hUV⟩ := hL n
  refine ⟨hc.preimage h.right, g ⁻¹' U, g ⁻¹' V, hU.preimage h.right, hV.preimage h.right,
    hd.preimage g, ?_, ?_, by rw [← preimage_union, hUV, preimage_compl]⟩
  · exact (h.preimage_closed (hAB n).1).symm.subset.trans (preimage_mono hAU)
  · exact (h.preimage_closed (hAB n).2.1).symm.subset.trans (preimage_mono hBV)

private theorem locallyPseudoMetrizable_of (h : SameOpens f g)
    (hX : LocallyPseudoMetrizableSpace X) : LocallyPseudoMetrizableSpace Y := by
  refine ⟨fun y ↦ ?_⟩
  obtain ⟨s, hs, hm⟩ := hX.out (g y)
  refine ⟨g ⁻¹' s, h.right.continuousAt.preimage_mem_nhds hs, ?_⟩
  have hi : IsInducing ((mapsTo_preimage g s).restrict g _ _) :=
    (h.symm.isInducing.comp IsInducing.subtypeVal).codRestrict _
  exact hi.pseudoMetrizableSpace

private theorem nowhereLocallyCompact_of {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} {g : Y → X} (h : SameOpens f g)
    (hX : NowhereLocallyCompactSpace X) : NowhereLocallyCompactSpace Y := by
  refine ⟨fun K hK ↦ eq_empty_of_forall_notMem fun y hy ↦ ?_⟩
  let S : Set X := {x | ∃ k ∈ K, Inseparable (g k) x}
  have hS : IsCompact S :=
    isCompact_between h.symm hK (fun k hk ↦ ⟨k, hk, Inseparable.rfl⟩) fun _ hx ↦ hx
  have hsub : f ⁻¹' interior K ⊆ S := fun x hx ↦
    ⟨f x, interior_subset hx, h.symm.inseparable x⟩
  have hgy : g y ∈ f ⁻¹' interior K :=
    ((h.inseparable y).mem_open_iff isOpen_interior).mpr hy
  have := interior_maximal hsub (isOpen_interior.preimage h.left) hgy
  rwa [hX.out S hS] at this

private theorem prespectral_of (h : SameOpens f g) (hX : PrespectralSpace X) :
    PrespectralSpace Y := by
  refine ⟨TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ hu ↦ hu.1)
    fun y V hy hV ↦ ?_⟩
  have hgy : g y ∈ f ⁻¹' V := ((h.inseparable y).mem_open_iff hV).mpr hy
  obtain ⟨W, ⟨hWo, hWc⟩, hyW, hWV⟩ :=
    hX.isTopologicalBasis.exists_subset_of_mem_open hgy (hV.preimage h.left)
  refine ⟨g ⁻¹' W, ⟨hWo.preimage h.right, ?_⟩, hyW,
    (preimage_mono hWV).trans (h.preimage_right V hV).subset⟩
  exact isCompact_between h hWc (fun a ha ↦ (Set.ext_iff.mp (h.preimage_left W hWo) a).mpr ha)
    fun z hz ↦ ⟨g z, hz, h.inseparable z⟩

private theorem containsBetaNat_of {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} {g : Y → X} (h : SameOpens f g) (hX : ContainsBetaNat X) : ContainsBetaNat Y := by
  obtain ⟨e, he⟩ := hX.out
  exact ⟨f ∘ e, (h.isInducing.comp he.isInducing).isEmbedding⟩

private theorem dieudonneComplete_of (h : SameOpens f g) (hX : DieudonneCompleteSpace X) :
    DieudonneCompleteSpace Y := by
  obtain ⟨u, rfl, hc⟩ := hX.out
  refine ⟨UniformSpace.comap g u, h.symm.isInducing.eq_induced.symm, ?_⟩
  let v : UniformSpace Y := UniformSpace.comap g u
  refine @CompleteSpace.mk Y v fun {F} hF ↦ ?_
  have hg : @UniformContinuous Y X v u g := uniformContinuous_comap
  have := hF.1
  obtain ⟨x, hx⟩ := hc.complete (hF.map hg)
  refine ⟨f x, ?_⟩
  have hv : v.toTopologicalSpace = ‹TopologicalSpace Y› := h.symm.isInducing.eq_induced.symm
  rw [hv]
  exact le_nhds_of_map h hx

private theorem proximal_of (h : SameOpens f g) (hX : ProximalSpace X) : ProximalSpace Y := by
  obtain ⟨u, rfl, D, hD, hw⟩ := hX.out
  refine ⟨UniformSpace.comap g u, h.symm.isInducing.eq_induced.symm,
    fun n t ↦ Prod.map g g ⁻¹' D n (g ∘ t), fun n t ↦ ?_, fun s hs z hz ↦ ?_⟩
  · rw [uniformity_comap]
    exact preimage_mem_comap (hD n _)
  · obtain ⟨x, hx⟩ := hw (g ∘ s) hs (g z) hz
    exact ⟨f x, le_nhds_of_map h hx⟩

private theorem stronglyChoquet_of (h : SameOpens f g) (hX : StronglyChoquetSpace X) :
    StronglyChoquetSpace Y := by
  obtain ⟨V, hv, hw⟩ := hX.out
  let e (p : Y × Set Y) : X × Set X := (g p.1, f ⁻¹' interior p.2)
  have hm (p : Y × Set Y) (hp : p.2 ∈ 𝓝 p.1) : (e p).2 ∈ 𝓝 (e p).1 :=
    (isOpen_interior.preimage h.left).mem_nhds
      (((h.inseparable p.1).mem_open_iff isOpen_interior).mpr (mem_interior_iff_mem_nhds.mpr hp))
  refine ⟨fun n t p ↦ g ⁻¹' interior (V n (e ∘ t) (e p)), fun n t p hp ↦ ⟨?_, ?_⟩,
    fun p hp hr ↦ ?_⟩
  · exact h.right.continuousAt.preimage_mem_nhds (interior_mem_nhds.mpr (hv _ _ _ (hm p hp)).1)
  · refine (preimage_mono (interior_subset.trans (hv _ _ _ (hm p hp)).2)).trans ?_
    exact (h.preimage_right _ isOpen_interior).subset.trans interior_subset
  · have hr' (n : ℕ) : (e (p (n + 1))).2 ⊆ V n (past (e ∘ p) n) (e (p n)) := by
      refine (preimage_mono (interior_subset.trans (hr n))).trans ?_
      exact (h.preimage_left _ isOpen_interior).subset.trans interior_subset
    obtain ⟨x, hx⟩ := hw (e ∘ p) (fun n ↦ hm _ (hp n)) hr'
    exact ⟨f x, fun n ↦ interior_subset (hx n)⟩

variable (X : Type u) [TopologicalSpace X]

/-- The Kolmogorov quotient preserves and reflects basic disconnectedness. -/
theorem basicallyDisconnected_iff :
    BasicallyDisconnectedSpace (SeparationQuotient X) ↔ BasicallyDisconnectedSpace X :=
  SameOpens.iff_quotient (P := fun Z _ ↦ BasicallyDisconnectedSpace Z) basicallyDisconnected_of X

/-- The Kolmogorov quotient preserves and reflects cozero complementation. -/
theorem cozeroComplemented_iff :
    CozeroComplementedSpace (SeparationQuotient X) ↔ CozeroComplementedSpace X :=
  SameOpens.iff_quotient (P := fun Z _ ↦ CozeroComplementedSpace Z) cozeroComplemented_of X

/-- The Kolmogorov quotient preserves and reflects the zero-set form of the F-space property. -/
theorem zeroSetFSpace_iff : ZeroSetFSpace (SeparationQuotient X) ↔ ZeroSetFSpace X :=
  SameOpens.iff_quotient (P := fun Z _ ↦ ZeroSetFSpace Z) zeroSetFSpace_of X

/-- The Kolmogorov quotient preserves and reflects the F-space property. -/
theorem fSpace_iff : FSpace (SeparationQuotient X) ↔ FSpace X :=
  SameOpens.iff_quotient (P := fun Z _ ↦ FSpace Z) fSpace_of X

/-- The Kolmogorov quotient preserves and reflects strong zero-dimensionality. -/
theorem stronglyZeroDimensional_iff :
    StronglyZeroDimensionalSpace (SeparationQuotient X) ↔ StronglyZeroDimensionalSpace X :=
  SameOpens.iff_quotient (P := fun Z _ ↦ StronglyZeroDimensionalSpace Z)
    stronglyZeroDimensional_of X

/-- The Kolmogorov quotient preserves and reflects ultranormality. -/
theorem ultranormal_iff : UltranormalSpace (SeparationQuotient X) ↔ UltranormalSpace X :=
  SameOpens.iff_quotient (P := fun Z _ ↦ UltranormalSpace Z) ultranormal_of X

/-- The Kolmogorov quotient preserves and reflects weak infinite-dimensionality. -/
theorem weaklyInfiniteDimensional_iff :
    WeaklyInfiniteDimensionalSpace (SeparationQuotient X) ↔ WeaklyInfiniteDimensionalSpace X :=
  SameOpens.iff_quotient (P := fun Z _ ↦ WeaklyInfiniteDimensionalSpace Z)
    weaklyInfiniteDimensional_of X

/-- The Kolmogorov quotient preserves and reflects local pseudometrizability. -/
theorem locallyPseudoMetrizable_iff :
    LocallyPseudoMetrizableSpace (SeparationQuotient X) ↔ LocallyPseudoMetrizableSpace X :=
  SameOpens.iff_quotient (P := fun Z _ ↦ LocallyPseudoMetrizableSpace Z)
    locallyPseudoMetrizable_of X

/-- The Kolmogorov quotient preserves and reflects being nowhere locally compact. -/
theorem nowhereLocallyCompact_iff :
    NowhereLocallyCompactSpace (SeparationQuotient X) ↔ NowhereLocallyCompactSpace X :=
  SameOpens.iff_quotient (P := fun Z _ ↦ NowhereLocallyCompactSpace Z) nowhereLocallyCompact_of X

/-- The Kolmogorov quotient preserves and reflects having a base of compact open sets. -/
theorem prespectral_iff : PrespectralSpace (SeparationQuotient X) ↔ PrespectralSpace X :=
  SameOpens.iff_quotient (P := fun Z _ ↦ PrespectralSpace Z) prespectral_of X

/-- The Kolmogorov quotient preserves and reflects containing a copy of `β ℕ`. -/
theorem containsBetaNat_iff : ContainsBetaNat (SeparationQuotient X) ↔ ContainsBetaNat X :=
  SameOpens.iff_quotient (P := fun Z _ ↦ ContainsBetaNat Z) containsBetaNat_of X

/-- The Kolmogorov quotient preserves and reflects Dieudonné completeness. -/
theorem dieudonneComplete_iff :
    DieudonneCompleteSpace (SeparationQuotient X) ↔ DieudonneCompleteSpace X :=
  SameOpens.iff_quotient (P := fun Z _ ↦ DieudonneCompleteSpace Z) dieudonneComplete_of X

/-- The Kolmogorov quotient preserves and reflects proximality. -/
theorem proximal_iff : ProximalSpace (SeparationQuotient X) ↔ ProximalSpace X :=
  SameOpens.iff_quotient (P := fun Z _ ↦ ProximalSpace Z) proximal_of X

/-- The Kolmogorov quotient preserves and reflects the strong Choquet property. -/
theorem stronglyChoquet_iff :
    StronglyChoquetSpace (SeparationQuotient X) ↔ StronglyChoquetSpace X :=
  SameOpens.iff_quotient (P := fun Z _ ↦ StronglyChoquetSpace Z) stronglyChoquet_of X

end TopologyByExample.KolmogorovQuotient
