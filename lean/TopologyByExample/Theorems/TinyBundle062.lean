/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Convex.GaugeRescale
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Order.CountableDenseLinearOrder
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Inseparable
public import Mathlib.Topology.Instances.Irrational
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.TietzeExtension
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.MillerStripGraphs
public import TopologyByExample.Theorems.PolishSpacesOrderDim
public import TopologyByExample.Theorems.PolishSpacesZeroDimChar
public import TopologyByExample.Theorems.TinyBundle055
public import TopologyByExample.Theorems.TinyBundle057

/-!
# `TopologyByExample.Theorems.TinyBundle062`

Antichain bundle of 5 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CompactOpenHomeoProducts
section _Consolidated_001

/-!
# Compact-open homeomorphism groups of products

A homeomorphism of one factor extends to a product by fixing the other factor.
Restricting to a slice and projecting recovers its continuous map. When both factors are
R₁ and the other factor is nonempty, this transfers continuity of the group operations
from the product to the first factor. Splitting off a countable set of coordinates then
gives obstructions for arbitrary infinite powers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [R1Space X] [R1Space Y]

/-- The compact-open group property passes to the first factor if the second is nonempty. -/
theorem prod_compactOpenHomeoGroup_left [Nonempty Y] [CompactOpenHomeoGroup (X × Y)] :
    CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let : TopologicalSpace ((X × Y) ≃ₜ (X × Y)) := compactOpenHomeoTopology (X × Y)
  let emb : (X ≃ₜ X) → ((X × Y) ≃ₜ (X × Y)) := fun f ↦ f.prodCongr (Homeomorph.refl Y)
  let fst : C(X × Y, X) := ⟨Prod.fst, continuous_fst⟩
  let snd : C(X × Y, Y) := ⟨Prod.snd, continuous_snd⟩
  have he : Continuous emb := by
    rw [continuous_induced_rng]
    have h : Continuous (fun f : X ≃ₜ X ↦ f.toContinuousMap.comp fst) :=
      (ContinuousMap.continuous_precomp fst).comp continuous_induced_dom
    exact ContinuousMap.continuous_prodMk.comp (h.prodMk (continuous_const (y := snd)))
  let slice : C(X, X × Y) :=
    ⟨fun x ↦ (x, Classical.arbitrary Y), continuous_id.prodMk continuous_const⟩
  have hs : Continuous (fun g : (X × Y) ≃ₜ (X × Y) ↦ fst.comp (g.toContinuousMap.comp slice)) :=
    (ContinuousMap.continuous_postcomp fst).comp
      ((ContinuousMap.continuous_precomp slice).comp continuous_induced_dom)
  constructor
  · rw [continuous_induced_rng]
    exact hs.comp (CompactOpenHomeoGroup.continuous_comp.comp (he.prodMap he))
  · rw [continuous_induced_rng]
    exact hs.comp (CompactOpenHomeoGroup.continuous_symm.comp he)

/-- The compact-open group property passes to the second factor if the first is nonempty. -/
theorem prod_compactOpenHomeoGroup_right [Nonempty X] [CompactOpenHomeoGroup (X × Y)] :
    CompactOpenHomeoGroup Y := by
  have : CompactOpenHomeoGroup (Y × X) :=
    (Homeomorph.compactOpenHomeoGroup_iff (Homeomorph.prodComm X Y)).mp inferInstance
  exact prod_compactOpenHomeoGroup_left (Y := X)

/-- A nonempty family of identical factors reflects the compact-open group property. -/
theorem power_compactOpenHomeoGroup {ι : Type*} [Nonempty ι] [CompactOpenHomeoGroup (ι → X)] :
    CompactOpenHomeoGroup X := by
  classical
  rcases isEmpty_or_nonempty X with h | h
  · exact subsingleton_compactOpenHomeoGroup
  let i := Classical.arbitrary ι
  have : CompactOpenHomeoGroup (X × ({j // j ≠ i} → X)) :=
    (Homeomorph.compactOpenHomeoGroup_iff (Homeomorph.funSplitAt X i)).mp inferInstance
  exact prod_compactOpenHomeoGroup_left (Y := {j // j ≠ i} → X)

/-- An infinite power has the countable power as a factor. -/
theorem infinitePower_compactOpenHomeoGroup {ι : Type*} [Infinite ι]
    [CompactOpenHomeoGroup (ι → X)] : CompactOpenHomeoGroup (ℕ → X) := by
  classical
  rcases isEmpty_or_nonempty X with h | h
  · exact subsingleton_compactOpenHomeoGroup
  let e := Infinite.natEmbedding ι
  let A := Set.range e
  let E := Homeomorph.piEquivPiSubtypeProd (· ∈ A) (fun _ ↦ X)
  have : CompactOpenHomeoGroup ((A → X) × (↥(Aᶜ) → X)) :=
    (Homeomorph.compactOpenHomeoGroup_iff E).mp inferInstance
  let F : (ℕ → X) ≃ₜ (A → X) :=
    Homeomorph.piCongrLeft (Y := fun _ : A ↦ X) (Equiv.ofInjective e e.injective)
  exact (Homeomorph.compactOpenHomeoGroup_iff F).mpr
    (prod_compactOpenHomeoGroup_left (Y := ↥(Aᶜ) → X))

/-- No infinite power of the real line has a compact-open topological homeomorphism group. -/
theorem infinitePower_real_not_compactOpenHomeoGroup {ι : Type*} [Infinite ι] :
    ¬CompactOpenHomeoGroup (ι → ℝ) :=
  fun _ ↦ realPower_not_compactOpenHomeoGroup (infinitePower_compactOpenHomeoGroup (ι := ι))

/-- No infinite power of the discrete naturals has the compact-open group property. -/
theorem infinitePower_nat_not_compactOpenHomeoGroup {ι : Type*} [Infinite ι] :
    ¬CompactOpenHomeoGroup (ι → ℕ) :=
  fun _ ↦ baire_not_compactOpenHomeoGroup (infinitePower_compactOpenHomeoGroup (ι := ι))

/-- A product of the rationals with any nonempty R₁ space fails the group property. -/
theorem rat_prod_not_compactOpenHomeoGroup [Nonempty Y] :
    ¬CompactOpenHomeoGroup (ℚ × Y) :=
  fun _ ↦ rat_not_compactOpenHomeoGroup (prod_compactOpenHomeoGroup_left (Y := Y))

/-- No nonempty power of the rationals has the compact-open group property. -/
theorem power_rat_not_compactOpenHomeoGroup {ι : Type*} [Nonempty ι] :
    ¬CompactOpenHomeoGroup (ι → ℚ) :=
  fun _ ↦ rat_not_compactOpenHomeoGroup (power_compactOpenHomeoGroup (ι := ι))

private theorem infinite_interval : Infinite unitInterval :=
  Set.infinite_coe_iff.mpr (Set.Icc_infinite zero_lt_one)

/-- The continuum power of the reals fails the compact-open group property. -/
theorem realsContinuumPower_not_compactOpenHomeoGroup :
    ¬CompactOpenHomeoGroup (unitInterval → ℝ) := by
  have := infinite_interval
  exact infinitePower_real_not_compactOpenHomeoGroup

/-- The continuum power of the naturals fails the compact-open group property. -/
theorem naturalsContinuumPower_not_compactOpenHomeoGroup :
    ¬CompactOpenHomeoGroup (unitInterval → ℕ) := by
  have := infinite_interval
  exact infinitePower_nat_not_compactOpenHomeoGroup

/-- The power of the naturals indexed by all subsets of the unit interval fails the
compact-open group property. -/
theorem naturalsSupercontinuumPower_not_compactOpenHomeoGroup :
    ¬CompactOpenHomeoGroup (Set unitInterval → ℕ) := by
  have := infinite_interval
  have : Infinite (Set unitInterval) := Infinite.of_injective _ Set.singleton_injective
  exact infinitePower_nat_not_compactOpenHomeoGroup

end TopologyByExample.HomeoGroups
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.ClopenHomeoGroup
section _Consolidated_002

/-!
# Compact-open homeomorphism groups of clopen subspaces

A clopen subspace and its complement decompose the ambient space as a topological sum.
In the fourteen-set example an interval between irrational cuts gives a clopen copy of
the rationals, while in its complement two rational cuts give a clopen copy of Baire
space. Hence both homeomorphism groups fail to be topological groups in the compact-open
topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

/-- The compact-open group property passes to every clopen subspace. -/
theorem compactOpenHomeoGroup_of_isClopen {X : Type*} [TopologicalSpace X]
    [CompactOpenHomeoGroup X] {s : Set X} (hs : IsClopen s) : CompactOpenHomeoGroup s := by
  classical
  let e : s ⊕ ↥(sᶜ) ≃ₜ X := (Equiv.Set.sumCompl s).toHomeomorphOfContinuousOpen
    (continuous_sum_dom.mpr ⟨continuous_subtypeVal, continuous_subtypeVal⟩)
    (isOpenMap_sum.mpr ⟨hs.isOpen.isOpenMap_subtypeVal, hs.compl.isOpen.isOpenMap_subtypeVal⟩)
  have : CompactOpenHomeoGroup (s ⊕ ↥(sᶜ)) :=
    (Homeomorph.compactOpenHomeoGroup_iff e).mpr inferInstance
  exact sum_compactOpenHomeoGroup_reflects_left (Y := ↥(sᶜ))

open Set Topology ClosureComplementSubsets

/-- Cutting a real subspace at two omitted points gives a clopen subspace. -/
theorem compactOpenHomeoGroup_between {s : Set ℝ} [CompactOpenHomeoGroup s]
    {a b : ℝ} (ha : a ∉ s) (hb : b ∉ s) : CompactOpenHomeoGroup ↥(Ioo a b ∩ s) := by
  have hc : IsClopen (Subtype.val ⁻¹' Ioo a b : Set s) := by
    refine ⟨?_, isOpen_Ioo.preimage continuous_subtypeVal⟩
    have he : (Subtype.val ⁻¹' Ioo a b : Set s) = Subtype.val ⁻¹' Icc a b := by
      ext x
      exact ⟨fun h ↦ ⟨h.1.le, h.2.le⟩, fun h ↦
        ⟨lt_of_le_of_ne h.1 (fun e ↦ ha (e.symm ▸ x.property)),
          lt_of_le_of_ne h.2 (fun e ↦ hb (e ▸ x.property))⟩⟩
    rw [he]
    exact isClosed_Icc.preimage continuous_subtypeVal
  have e := IsEmbedding.subtypeVal.homeomorphImage (Subtype.val ⁻¹' Ioo a b : Set s)
  rw [image_preimage_eq_inter_range, Subtype.range_coe] at e
  exact (Homeomorph.compactOpenHomeoGroup_iff e).mp (compactOpenHomeoGroup_of_isClopen hc)

private theorem original_iff_rat {x : ℝ} (h : x ∈ Ioo (7 : ℝ) 8) :
    x ∈ original ↔ x ∈ range ((↑) : ℚ → ℝ) := by
  refine ⟨fun hx ↦ ?_, fun hr ↦ Or.inl (Or.inr ⟨hr, h.1.le, h.2⟩)⟩
  have hm : (⟨x, hx⟩ : OriginalSpace) ∈ range rationalOpenInclusion := by
    rw [range_rationalOpenInclusion]
    exact h
  obtain ⟨q, hq⟩ := hm
  exact ⟨q.val, congrArg Subtype.val hq⟩

private theorem rational_interval_homeomorph {a b : ℝ} (hab : a < b) :
    Nonempty (↥(Ioo a b ∩ range ((↑) : ℚ → ℝ)) ≃ₜ ℚ) := by
  let S := Ioo a b ∩ range ((↑) : ℚ → ℝ)
  have btwn : ∀ x y : ℝ, a ≤ x → x < y → y ≤ b → ∃ z : S, x < z.val ∧ z.val < y := by
    intro x y hx hxy hy
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn hxy
    exact ⟨⟨q, ⟨hx.trans_lt hq, hq'.trans_le hy⟩, q, rfl⟩, hq, hq'⟩
  have : Countable S := ((countable_range ((↑) : ℚ → ℝ)).mono inter_subset_right).to_subtype
  have : Nonempty S := (btwn a b le_rfl hab le_rfl).nonempty
  have : DenselyOrdered S := ⟨fun x y h ↦ btwn x y x.property.1.1.le h y.property.1.2.le⟩
  have : NoMinOrder S := ⟨fun x ↦
    let ⟨z, _, hz⟩ := btwn a x le_rfl x.property.1.1 x.property.1.2.le
    ⟨z, hz⟩⟩
  have : NoMaxOrder S := ⟨fun x ↦
    let ⟨z, hz, _⟩ := btwn x b x.property.1.1.le x.property.1.2 le_rfl
    ⟨z, hz⟩⟩
  have : OrderTopology S := by
    apply induced_orderTopology' (Subtype.val : S → ℝ) Iff.rfl
    · intro x y hy
      obtain ⟨z, hz, hzx⟩ := btwn (max a y) x (le_max_left _ _)
        (max_lt x.property.1.1 hy) x.property.1.2.le
      exact ⟨z, hzx, (le_max_right _ _).trans hz.le⟩
    · intro x y hy
      obtain ⟨z, hxz, hz⟩ := btwn x (min b y) x.property.1.1.le
        (lt_min x.property.1.2 hy) (min_le_left _ _)
      exact ⟨z, hxz, hz.le.trans (min_le_right _ _)⟩
  obtain ⟨e⟩ := Order.iso_of_countable_dense S ℚ
  exact ⟨e.toHomeomorph⟩

/-- The clopen rational interval obstructs the compact-open group property of the original set. -/
theorem original_not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup OriginalSpace := by
  intro h
  obtain ⟨a, ha, ha7, ha8⟩ := exists_irrational_btwn (show (7 : ℝ) < 8 by norm_num)
  obtain ⟨b, hb, hab, hb8⟩ := exists_irrational_btwn ha8
  have hna : a ∉ original := fun h ↦ ha ((original_iff_rat ⟨ha7, ha8⟩).mp h)
  have hnb : b ∉ original := fun h ↦ hb ((original_iff_rat ⟨ha7.trans hab, hb8⟩).mp h)
  have hc := compactOpenHomeoGroup_between hna hnb
  have he : Ioo a b ∩ original = Ioo a b ∩ range ((↑) : ℚ → ℝ) := by
    ext x
    exact and_congr_right fun hx ↦ original_iff_rat ⟨ha7.trans hx.1, hx.2.trans hb8⟩
  rw [he] at hc
  obtain ⟨e⟩ := rational_interval_homeomorph hab
  exact rat_not_compactOpenHomeoGroup ((Homeomorph.compactOpenHomeoGroup_iff e).mp hc)

private theorem irrational_interval_homeomorph {a b : ℝ} (hab : a < b) :
    Nonempty (↥(Ioo a b ∩ {x | Irrational x}) ≃ₜ (ℕ → ℕ)) := by
  let S := Ioo a b ∩ {x | Irrational x}
  have : Nonempty S := (dense_irrational.inter_open_nonempty (Ioo a b) isOpen_Ioo
    (nonempty_Ioo.mpr hab)).to_subtype
  have : PolishSpace S :=
    (isOpen_Ioo.isGδ.inter IsGδ.setOfPred_irrational).polishSpace
  have : NowhereLocallyCompactSpace S := by
    refine ⟨fun K hK ↦ Set.eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
    obtain ⟨U, hU, he⟩ := isOpen_induced_iff.mp (isOpen_interior (s := K))
    let V := U ∩ Ioo a b
    have hV : IsOpen V := hU.inter isOpen_Ioo
    have hxV : x.val ∈ V := ⟨show x ∈ Subtype.val ⁻¹' U by rw [he]; exact hx, x.property.1⟩
    have hd : Dense (range ((↑) : ℚ → ℝ)) := Rat.denseRange_cast
    obtain ⟨y, hy, hyq⟩ := hd.inter_open_nonempty V hV ⟨_, hxV⟩
    have hsub : V ∩ {z | Irrational z} ⊆ (Subtype.val '' K : Set ℝ) := by
      rintro z ⟨⟨hzU, hzI⟩, hzi⟩
      refine ⟨⟨z, hzI, hzi⟩, interior_subset ?_, rfl⟩
      rw [← he]
      exact hzU
    have hyK := closure_minimal hsub (hK.image continuous_subtypeVal).isClosed
      (dense_irrational.open_subset_closure_inter hV hy)
    obtain ⟨z, _, rfl⟩ := hyK
    exact z.property.2 hyq
  have : EmbeddableInRealLine S := ⟨Subtype.val, IsEmbedding.subtypeVal⟩
  have : ZeroDimensionalSpace S :=
    PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional
  exact PolishSpaces.nonempty_homeomorph_baireSpace_of_nowhereLocallyCompact_zeroDimensional_polish

/-- The complement contains a clopen copy of Baire space, obstructing the group property. -/
theorem complement_not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup ComplementSpace := by
  intro h
  have h7 : (7 : ℝ) ∉ originalᶜ :=
    fun hn ↦ hn (Or.inl (Or.inr ⟨⟨7, by norm_num⟩, by norm_num, by norm_num⟩))
  have hmid : (15 / 2 : ℝ) ∉ originalᶜ :=
    fun hn ↦ hn (Or.inl (Or.inr ⟨⟨15 / 2, by norm_num⟩, by norm_num, by norm_num⟩))
  have hc := compactOpenHomeoGroup_between h7 hmid
  have he : Ioo 7 (15 / 2) ∩ originalᶜ = Ioo (7 : ℝ) (15 / 2) ∩ {x | Irrational x} := by
    ext x
    exact and_congr_right fun hx ↦ not_congr
      (original_iff_rat ⟨hx.1, hx.2.trans (by norm_num)⟩)
  rw [he] at hc
  obtain ⟨e⟩ := irrational_interval_homeomorph (show (7 : ℝ) < 15 / 2 by norm_num)
  exact baire_not_compactOpenHomeoGroup ((Homeomorph.compactOpenHomeoGroup_iff e).mp hc)

end TopologyByExample.HomeoGroups
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.MillerGraphCircles
section _Consolidated_003

/-!
# The constructed graph boundaries are actual simple closed curves

The convex gauge homeomorphism carries a nondegenerate rectangle boundary
to the complex unit circle. Composing its inverse with the explicit vertical
homeomorphism identifies each graph boundary with the circle itself. The
image equality is retained, so the constructed separator is exactly the
simple closed curve, not merely a set containing some unrelated circle.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Metric

namespace TopologyByExample.MillerGraphs

/-- Every nondegenerate rectangle frame is homeomorphic to the complex unit circle. -/
theorem nonempty_circle_homeomorph_rectangleFrame {a b : ℝ} (hab : a < b) :
    Nonempty (Circle ≃ₜ rectangleFrame a b) := by
  let e : ℂ ≃ₜ (ℝ × ℝ) := Complex.equivRealProdCLM.toHomeomorph
  let R : Set (ℝ × ℝ) := Icc a b ×ˢ Icc (0 : ℝ) 1
  let S : Set ℂ := e ⁻¹' R
  have hRc : IsCompact R := isCompact_Icc.prod isCompact_Icc
  have hRi : interior R = Ioo a b ×ˢ Ioo (0 : ℝ) 1 := by
    simp only [R, interior_prod_eq, interior_Icc]
  have hSc : IsCompact S := e.isCompact_preimage.mpr hRc
  have hSi : (interior S).Nonempty := by
    rw [show interior S = e ⁻¹' interior R from (e.preimage_interior R).symm, hRi]
    refine ⟨e.symm ((a + b) / 2, 1 / 2), ?_⟩
    simp only [mem_preimage, e.apply_symm_apply, mem_prod, mem_Ioo]
    constructor <;> constructor <;> linarith
  have hSconv : Convex ℝ S :=
    ((convex_Icc a b).prod (convex_Icc (0 : ℝ) 1)).linear_preimage
      Complex.equivRealProdCLM.toLinearMap
  obtain ⟨h, _, _, hfront⟩ := exists_homeomorph_image_interior_closure_frontier_eq_unitBall
    hSconv hSi hSc.isBounded
  have hRf : frontier R = rectangleFrame a b := by
    rw [frontier, hRc.isClosed.closure_eq, hRi]
    rfl
  have hSf : e '' frontier S = rectangleFrame a b := by
    rw [show frontier S = e ⁻¹' frontier R from (e.preimage_frontier R).symm,
      e.surjective.image_preimage, hRf]
  let e₁ : frontier S ≃ₜ rectangleFrame a b := (e.image (frontier S)).trans
    (Homeomorph.setCongr hSf)
  let e₂ : frontier S ≃ₜ Circle := (h.image (frontier S)).trans
    (Homeomorph.setCongr hfront)
  exact ⟨e₂.symm.trans e₁⟩

/-- Each actual graph boundary is homeomorphic to the whole circle. -/
theorem nonempty_circle_homeomorph_graphCurve (f g : C(ℝ, ℝ)) (hfg : ∀ x, f x < g x)
    {a b : ℝ} (hab : a < b) : Nonempty (Circle ≃ₜ graphCurve f g hfg a b) := by
  obtain ⟨e⟩ := nonempty_circle_homeomorph_rectangleFrame hab
  exact ⟨e.trans ((verticalHomeomorph f g hfg).image (rectangleFrame a b))⟩

/-- The exact graph boundary is the image of a closed embedding of the circle. -/
theorem exists_circle_embedding_graphCurve (f g : C(ℝ, ℝ)) (hfg : ∀ x, f x < g x)
    {a b : ℝ} (hab : a < b) :
    ∃ e : C(Circle, ℝ × ℝ), IsClosedEmbedding e ∧ range e = graphCurve f g hfg a b := by
  obtain ⟨h⟩ := nonempty_circle_homeomorph_graphCurve f g hfg hab
  let e : C(Circle, ℝ × ℝ) :=
    ⟨fun z ↦ (h z).val, continuous_subtypeVal.comp h.continuous⟩
  have hinj : Function.Injective e := Subtype.val_injective.comp h.injective
  refine ⟨e, e.continuous.isClosedEmbedding hinj, ?_⟩
  apply Subset.antisymm
  · rintro p ⟨z, rfl⟩
    exact (h z).property
  · intro p hp
    obtain ⟨z, hz⟩ := h.surjective ⟨p, hp⟩
    exact ⟨z, congrArg Subtype.val hz⟩

end TopologyByExample.MillerGraphs
end
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.MillerAvoidingCurves
section _Consolidated_004

/-!
# `TopologyByExample.Theorems.MillerAvoidingCurves`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.MillerAvoidingExtensions
section _Consolidated_001

/-!
# Extending graphs across gaps while avoiding countably many points

Tietze extension first preserves the height band. A small multiple of the
bounded distance to the closed horizontal set then changes values only in
the gaps. Each forbidden gap point excludes just one scalar parameter, so
an actual choice outside the countable set of bad parameters avoids all
of them while retaining the original graph exactly.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.MillerGraphs

/-- A real open interval contains a point outside every countable set. -/
theorem exists_interval_notMem_countable {S : Set ℝ} (hS : S.Countable)
    {a b : ℝ} (hab : a < b) : ∃ x ∈ Ioo a b, x ∉ S := by
  by_contra h
  push Not at h
  exact (not_le_of_gt hab) (Cardinal.Real.Ioo_countable_iff.mp (hS.mono h))

/-- Bounded distance vanishes on the horizontal closed set and is positive in every gap. -/
def gapWeight (C : Set ℝ) (x : ℝ) : ℝ := Metric.infDist x C / (1 + Metric.infDist x C)

/-- Bounded distance depends continuously on the horizontal coordinate. -/
theorem continuous_gapWeight (C : Set ℝ) : Continuous (gapWeight C) := by
  apply (Metric.continuous_infDist_pt C).div (continuous_const.add (Metric.continuous_infDist_pt C))
  intro x
  change 1 + Metric.infDist x C ≠ 0
  exact ne_of_gt (by have := Metric.infDist_nonneg (x := x) (s := C); linarith)

/-- The gap weight is between zero and one. -/
theorem gapWeight_mem_Icc (C : Set ℝ) (x : ℝ) : gapWeight C x ∈ Icc (0 : ℝ) 1 := by
  have hd := Metric.infDist_nonneg (x := x) (s := C)
  have hden : 0 < 1 + Metric.infDist x C := by linarith
  exact ⟨div_nonneg hd hden.le, (div_le_iff₀ hden).mpr (by linarith)⟩

/-- The gap weight is zero at each retained horizontal coordinate. -/
theorem gapWeight_eq_zero {C : Set ℝ} {x : ℝ} (hx : x ∈ C) : gapWeight C x = 0 := by
  simp [gapWeight, Metric.infDist_zero_of_mem hx]

/-- Outside a nonempty closed set the gap weight is strictly positive. -/
theorem gapWeight_pos {C : Set ℝ} (hC : IsClosed C) (hCne : C.Nonempty)
    {x : ℝ} (hx : x ∉ C) : 0 < gapWeight C x := by
  have hd := (hC.notMem_iff_infDist_pos hCne).mp hx
  exact div_pos hd (by linarith)

/-- Extend a graph exactly, with a slightly enlarged height band and countable avoidance. -/
theorem exists_avoiding_extension {C : Set ℝ} (hC : IsClosed C) (hCne : C.Nonempty)
    (f : C(C, ℝ)) {a b : ℝ} (hab : a < b) (hf : ∀ x, f x ∈ Ioo a b)
    (H : Set (ℝ × ℝ)) (hH : H.Countable)
    (havoid : ∀ p ∈ H, ∀ hp : p.1 ∈ C, f ⟨p.1, hp⟩ ≠ p.2)
    {δ : ℝ} (hδ : 0 < δ) :
    ∃ g : C(ℝ, ℝ), (∀ x : C, g x = f x) ∧
      (∀ x, g x ∈ Ioo (a - δ) (b + δ)) ∧ ∀ p ∈ H, g p.1 ≠ p.2 := by
  obtain ⟨F, hF, hFf⟩ := f.exists_restrict_eq_forall_mem_of_closed hf (nonempty_Ioo.mpr hab) hC
  let bad : ℝ × ℝ → ℝ := fun p ↦ (p.2 - F p.1) / gapWeight C p.1
  obtain ⟨θ, hθ, hθbad⟩ := exists_interval_notMem_countable (hH.image bad)
    (show -δ < δ by linarith)
  let g : C(ℝ, ℝ) :=
    ⟨fun x ↦ F x + θ * gapWeight C x,
      F.continuous.add (continuous_const.mul (continuous_gapWeight C))⟩
  have hext (x : C) : g x = f x := by
    change F x + θ * gapWeight C x = f x
    rw [gapWeight_eq_zero x.property, mul_zero, add_zero]
    exact congrArg (fun h : C(C, ℝ) ↦ h x) hFf
  refine ⟨g, hext, ?_, ?_⟩
  · intro x
    have hw := gapWeight_mem_Icc C x
    have hθabs : |θ| < δ := abs_lt.mpr hθ
    have hp : |θ * gapWeight C x| < δ := by
      rw [abs_mul, abs_of_nonneg hw.1]
      exact (mul_le_mul_of_nonneg_left hw.2 (abs_nonneg θ)).trans_lt (by simpa using hθabs)
    have hb := abs_lt.mp hp
    have hFx := hF x
    change a - δ < F x + θ * gapWeight C x ∧ F x + θ * gapWeight C x < b + δ
    constructor <;> linarith [hb.1, hb.2, hFx.1, hFx.2]
  · intro p hp he
    by_cases hx : p.1 ∈ C
    · apply havoid p hp hx
      exact (hext ⟨p.1, hx⟩).symm.trans he
    · have hw : gapWeight C p.1 ≠ 0 := ne_of_gt (gapWeight_pos hC hCne hx)
      apply hθbad
      refine ⟨p, hp, ?_⟩
      change (p.2 - F p.1) / gapWeight C p.1 = θ
      apply (div_eq_iff hw).mpr
      change F p.1 + θ * gapWeight C p.1 = p.2 at he
      linarith

end TopologyByExample.MillerGraphs

end
end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.MillerAvoidingCurves
section _Consolidated_002

/-!
# Countably avoiding closed graph curves over a compact Cantor window

Two uniformly fused graphs occupy separated height bands. Countably
avoiding extensions retain their exact prescribed traces, and vertical
caps at unused horizontal coordinates close the actual separating curve.
Every selected Cantor fibre meets it in exactly the two graph values.
The explicit circle identification is supplied separately.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.MillerGraphs

/-- The plane inclusion of a compact horizontal window times the real line is injective. -/
theorem injective_stripInclusion (C : Set ℝ) :
    Function.Injective (fun p : C × ℝ ↦ ((p.1 : ℝ), p.2)) := by
  intro p q he
  apply Prod.ext
  · exact Subtype.ext (congrArg Prod.fst he)
  · simpa only using congrArg Prod.snd he

/-- Separated global graphs retain dense prescribed traces and avoid a countable set. -/
theorem exists_two_avoiding_graphs {C : Set ℝ} (hC : IsClosed C) (hCne : C.Nonempty)
    [CompactSpace C] [ZeroDimensionalSpace C]
    (T : Set (C × ℝ)) (hTc : T.Countable) (H : Set (ℝ × ℝ)) (hH : H.Countable)
    (hdis : ∀ p ∈ T, ((p.1 : ℝ), p.2) ∉ H) {c d : ℝ} (hcd : c < d)
    (hT : {p : C × ℝ | p.2 ∈ Ioo c d} ⊆ closure T) :
    ∃ F G : C(ℝ, ℝ), (∀ x, c < F x ∧ F x < G x ∧ G x < d) ∧
      (∀ p ∈ H, F p.1 ≠ p.2 ∧ G p.1 ≠ p.2) ∧
      Dense {x : C | (x, F x) ∈ T} ∧ Dense {x : C | (x, G x) ∈ T} := by
  let : Nonempty C := hCne.to_subtype
  let K : Set (C × ℝ) := (fun p : C × ℝ ↦ ((p.1 : ℝ), p.2)) ⁻¹' H
  have hK : K.Countable := hH.preimage (injective_stripInclusion C)
  have hKT : Disjoint K T := disjoint_left.mpr fun p hpK hpT ↦ hdis p hpT hpK
  let e : ℝ := (d - c) / 10
  have he : 0 < e := by dsimp [e]; linarith
  have hed : d = c + 10 * e := by dsimp [e]; ring
  have hlow : {p : C × ℝ | p.2 ∈ Ioo (c + 2 * e) (c + 3 * e)} ⊆ closure T := by
    intro p hp
    apply hT
    change c < p.2 ∧ p.2 < d
    constructor <;> linarith [hp.1, hp.2]
  have hhigh : {p : C × ℝ | p.2 ∈ Ioo (c + 7 * e) (c + 8 * e)} ⊆ closure T := by
    intro p hp
    apply hT
    change c < p.2 ∧ p.2 < d
    constructor <;> linarith [hp.1, hp.2]
  obtain ⟨f, hf, hfa, hfT⟩ := exists_graph_in_strip T K hTc hK hKT
    (show c + 2 * e < c + 3 * e by linarith) hlow
  obtain ⟨g, hg, hga, hgT⟩ := exists_graph_in_strip T K hTc hK hKT
    (show c + 7 * e < c + 8 * e by linarith) hhigh
  obtain ⟨F, hFf, hF, hFa⟩ := exists_avoiding_extension hC hCne f
    (show c + 2 * e < c + 3 * e by linarith) hf H hH
    (fun p hp hpx ↦ hfa (⟨p.1, hpx⟩, p.2) hp) he
  obtain ⟨G, hGg, hG, hGa⟩ := exists_avoiding_extension hC hCne g
    (show c + 7 * e < c + 8 * e by linarith) hg H hH
    (fun p hp hpx ↦ hga (⟨p.1, hpx⟩, p.2) hp) he
  refine ⟨F, G, ?_, (fun p hp ↦ ⟨hFa p hp, hGa p hp⟩), ?_, ?_⟩
  · intro x
    have hFx := hF x
    have hGx := hG x
    exact ⟨by linarith [hFx.1], by linarith [hFx.2, hGx.1], by linarith [hGx.2]⟩
  · simpa only [hFf] using hfT
  · simpa only [hGg] using hgT

/-- Close the avoiding graphs with two caps, giving a separator with two-point fibres. -/
theorem exists_avoiding_graph_curve {C : Set ℝ} (hC : IsClosed C) (hCne : C.Nonempty)
    [CompactSpace C] [ZeroDimensionalSpace C]
    (T : Set (C × ℝ)) (hTc : T.Countable) (H : Set (ℝ × ℝ)) (hH : H.Countable)
    (hdis : ∀ p ∈ T, ((p.1 : ℝ), p.2) ∉ H) {a b c d : ℝ}
    (hab : a < b) (hcd : c < d) (hCab : C ⊆ Ioo a b)
    (haH : a ∉ Prod.fst '' H) (hbH : b ∉ Prod.fst '' H)
    (hT : {p : C × ℝ | p.2 ∈ Ioo c d} ⊆ closure T) :
    ∃ F G : C(ℝ, ℝ), ∃ hfg : ∀ x, F x < G x,
      let J := graphCurve F G hfg a b
      IsCompact J ∧ MillerTheory.SeparatingSet J ∧ Disjoint J H ∧
        J ⊆ Icc a b ×ˢ Ioo c d ∧
        (∀ x ∈ C, ∀ y, (x, y) ∈ J ↔ y = F x ∨ y = G x) ∧
        Dense {x : C | (x, F x) ∈ T} ∧ Dense {x : C | (x, G x) ∈ T} := by
  obtain ⟨F, G, hFG, havoid, hfT, hgT⟩ := exists_two_avoiding_graphs hC hCne
    T hTc H hH hdis hcd hT
  let hfg : ∀ x, F x < G x := fun x ↦ (hFG x).2.1
  refine ⟨F, G, hfg, isCompact_graphCurve F G hfg a b,
    separatingSet_graphCurve F G hfg hab, ?_, ?_, ?_, hfT, hgT⟩
  · apply disjoint_left.mpr
    intro p hpJ hpH
    have hpa : p.1 ≠ a := fun he ↦ haH ⟨p, hpH, he⟩
    have hpb : p.1 ≠ b := fun he ↦ hbH ⟨p, hpH, he⟩
    rcases ((mem_graphCurve_iff_of_ne_caps F G hfg hpa hpb).mp hpJ).2 with h | h
    · exact (havoid p hpH).1 h.symm
    · exact (havoid p hpH).2 h.symm
  · intro p hp
    obtain ⟨hx, hy⟩ := graphCurve_bounds F G hfg hp
    exact ⟨hx, lt_of_lt_of_le (hFG p.1).1 hy.1, lt_of_le_of_lt hy.2 (hFG p.1).2.2⟩
  · intro x hx y
    have hxab := hCab hx
    rw [mem_graphCurve_iff_of_ne_caps F G hfg (ne_of_gt hxab.1) (ne_of_lt hxab.2)]
    exact and_iff_right ⟨hxab.1.le, hxab.2.le⟩

end TopologyByExample.MillerGraphs

end
end
end _Consolidated_002

end _Consolidated_004

-- Source: TopologyByExample.Theorems.SparseTwin069
section _Consolidated_005

/-!
# `TopologyByExample.Theorems.SparseTwin069`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.KOmegaSeparation
section _Consolidated_001

/-!
# `k_ω`-spaces: hemicompactness without `T₁`, and normality

A regular space whose topology is determined by an increasing sequence of compact sets is
hemicompact (pass to the Kolmogorov quotient, which is `T₁`). A space whose topology is determined
by an increasing sequence of compact Hausdorff subspaces is normal, hence Hausdorff: disjoint
closed sets are separated by a continuous real function, built stage by stage with the Tietze
extension theorem.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace Function TopologyByExample.CompactTests

namespace TopologyByExample.SatA

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Preimages of compact sets under the quotient to the Kolmogorov quotient are compact. -/
theorem isCompact_preimage_separationQuotient_mk {L : Set (SeparationQuotient X)}
    (hL : IsCompact L) : IsCompact (SeparationQuotient.mk ⁻¹' L : Set X) := by
  refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
  have hopen := (SeparationQuotient.isOpenQuotientMap_mk (X := X)).isOpenMap
  obtain ⟨t, ht⟩ := hL.elim_finite_subcover (fun i ↦ SeparationQuotient.mk '' U i)
    (fun i ↦ hopen _ (hU i)) fun z hz ↦ by
      obtain ⟨a, rfl⟩ := SeparationQuotient.surjective_mk z
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hz)
      exact mem_iUnion.mpr ⟨i, mem_image_of_mem _ hi⟩
  refine ⟨t, fun a ha ↦ ?_⟩
  obtain ⟨i, hi, hai⟩ := mem_iUnion₂.mp (ht (show SeparationQuotient.mk a ∈ L from ha))
  exact mem_iUnion₂.mpr ⟨i, hi, by
    rw [← SeparationQuotient.preimage_image_mk_open (hU i)]; exact hai⟩

/-- Regular `k_{ω,1}`-spaces are hemicompact. -/
theorem regular_omega_hemicompact [RegularSpace X] (h : KOmega false X) : Hemicompact X := by
  have h' : KOmega false (SeparationQuotient X) :=
    omega_quotient SeparationQuotient.isQuotientMap_mk h
  obtain ⟨hQ⟩ := omega_hemi h'
  obtain ⟨L, hL, hc⟩ := hQ
  refine ⟨fun m ↦ SeparationQuotient.mk ⁻¹' L m, fun m ↦
    isCompact_preimage_separationQuotient_mk (hL m), fun A hA ↦ ?_⟩
  obtain ⟨m, hm⟩ := hc _ (hA.image SeparationQuotient.continuous_mk)
  exact ⟨m, fun a ha ↦ hm (mem_image_of_mem _ ha)⟩


/-- Every stage of a Hausdorff compact testing sequence is closed. -/
theorem isClosed_stage {K : ℕ → Set X} (hm : Monotone K) (hk : ∀ n, IsCompact (K n))
    (ht : ∀ n, T2Space (K n))
    (ha : ∀ A : Set X, (∀ n, IsClosed ((Subtype.val : K n → X) ⁻¹' A)) → IsClosed A) (n : ℕ) :
    IsClosed (K n) := by
  apply ha
  intro m
  rcases le_total n m with hnm | hmn
  · have := ht m
    apply IsCompact.isClosed
    rw [IsEmbedding.subtypeVal.isCompact_iff]
    rw [image_preimage_eq_of_subset (by simpa using hm hnm)]
    exact hk n
  · rw [show ((Subtype.val : K m → X) ⁻¹' K n) = univ from
      eq_univ_of_forall fun z ↦ hm hmn z.property]
    exact isClosed_univ

/-- Extend a function continuous on a closed subset `B` of a compact Hausdorff closed set `S`,
equal to `0` on `F` and `1` on `G`, to a function on `S` with the same properties. -/
theorem exists_extension_stage {S B F G : Set X} (hSk : IsCompact S) (hS2 : T2Space S)
    (hSc : IsClosed S) (hBS : B ⊆ S) (hB : IsClosed B) (hF : IsClosed F) (hG : IsClosed G)
    (hFG : Disjoint F G) {g : X → ℝ} (hg : ContinuousOn g B)
    (hgF : EqOn g (fun _ ↦ 0) (F ∩ B)) (hgG : EqOn g (fun _ ↦ 1) (G ∩ B)) :
    ∃ g' : X → ℝ, ContinuousOn g' S ∧ EqOn g' g B ∧ EqOn g' (fun _ ↦ 0) (F ∩ S) ∧
      EqOn g' (fun _ ↦ 1) (G ∩ S) := by
  classical
  have : CompactSpace S := isCompact_iff_compactSpace.mp hSk
  let h : X → ℝ := fun z ↦ if z ∈ B then g z else if z ∈ F then 0 else 1
  let D : Set X := B ∪ (F ∩ S) ∪ (G ∩ S)
  have hDS : D ⊆ S := union_subset (union_subset hBS inter_subset_right) inter_subset_right
  have hDc : IsClosed D := (hB.union (hF.inter hSc)).union (hG.inter hSc)
  have hhB : EqOn h g B := fun z hz ↦ by simp [h, hz]
  have hhF : EqOn h (fun _ ↦ 0) (F ∩ S) := fun z hz ↦ by
    by_cases hzB : z ∈ B
    · simpa [h, hzB] using hgF ⟨hz.1, hzB⟩
    · simp [h, hzB, hz.1]
  have hhG : EqOn h (fun _ ↦ 1) (G ∩ S) := fun z hz ↦ by
    by_cases hzB : z ∈ B
    · simpa [h, hzB] using hgG ⟨hz.1, hzB⟩
    · have : z ∉ F := fun hzF ↦ hFG.le_bot ⟨hzF, hz.1⟩
      simp [h, hzB, this]
  have hcont : ContinuousOn h D := by
    refine ContinuousOn.union_of_isClosed
      (ContinuousOn.union_of_isClosed ?_ ?_ hB (hF.inter hSc)) ?_ (hB.union (hF.inter hSc))
      (hG.inter hSc)
    · exact hg.congr hhB
    · exact continuousOn_const.congr hhF
    · exact continuousOn_const.congr hhG
  let s' : Set S := Subtype.val ⁻¹' D
  have hs' : IsClosed s' := hDc.preimage continuous_subtypeVal
  have hf : Continuous fun z : s' ↦ h z.val.val := by
    have := (continuousOn_iff_continuous_domRestrict.mp hcont)
    exact this.comp (Continuous.subtype_mk (continuous_subtypeVal.comp continuous_subtypeVal)
      (fun z : s' ↦ z.property))
  obtain ⟨g0, hg0⟩ := ContinuousMap.exists_restrict_eq hs' (⟨_, hf⟩ : C(s', ℝ))
  have hg0' (z : S) (hz : z.val ∈ D) : g0 z = h z.val :=
    congrArg (fun c : C(s', ℝ) ↦ c ⟨z, hz⟩) hg0
  let g' : X → ℝ := fun z ↦ if hz : z ∈ S then g0 ⟨z, hz⟩ else 0
  have hg' (z : X) (hz : z ∈ D) : g' z = h z := by
    simp only [g', hDS hz, dite_true]; exact hg0' ⟨z, hDS hz⟩ hz
  refine ⟨g', ?_, fun z hz ↦ ?_, fun z hz ↦ ?_, fun z hz ↦ ?_⟩
  · rw [continuousOn_iff_continuous_domRestrict]
    convert g0.continuous using 1
    ext z
    simp [g', z.property]
  · rw [hg' z (Or.inl (Or.inl hz)), hhB hz]
  · rw [hg' z (Or.inl (Or.inr hz)), hhF hz]
  · rw [hg' z (Or.inr hz), hhG hz]

/-- In a space with a Hausdorff compact testing sequence, disjoint closed sets are separated by a
continuous real function. -/
theorem exists_continuous_separating_of_omega (h : KOmega true X) {F G : Set X} (hF : IsClosed F)
    (hG : IsClosed G) (hFG : Disjoint F G) :
    ∃ f : X → ℝ, Continuous f ∧ EqOn f (fun _ ↦ 0) F ∧ EqOn f (fun _ ↦ 1) G := by
  classical
  obtain ⟨K, hm, hk, ht, hu, ha⟩ := h.out
  have hKc := isClosed_stage hm hk (fun n ↦ ht rfl n) ha
  let P : ℕ → (X → ℝ) → Prop := fun n g ↦
    ContinuousOn g (K n) ∧ EqOn g (fun _ ↦ 0) (F ∩ K n) ∧ EqOn g (fun _ ↦ 1) (G ∩ K n)
  have step (n : ℕ) (g : {g : X → ℝ // P n g}) :
      ∃ g' : {g : X → ℝ // P (n + 1) g}, EqOn g'.val g.val (K n) := by
    obtain ⟨g', h1, h2, h3, h4⟩ := exists_extension_stage (hk (n + 1)) (ht rfl (n + 1))
      (hKc (n + 1)) (hm (Nat.le_succ n)) (hKc n) hF hG hFG g.property.1 g.property.2.1
      g.property.2.2
    exact ⟨⟨g', h1, h3, h4⟩, h2⟩
  choose s hs using step
  have base : ∃ g : X → ℝ, P 0 g := by
    obtain ⟨g', h1, -, h3, h4⟩ := exists_extension_stage (B := ∅) (g := fun _ ↦ 0) (hk 0)
      (ht rfl 0) (hKc 0) (empty_subset _) isClosed_empty hF hG hFG continuousOn_const
      (fun z hz ↦ absurd hz.2 id) (fun z hz ↦ absurd hz.2 id)
    exact ⟨g', h1, h3, h4⟩
  obtain ⟨g0, hg0⟩ := base
  let f : ∀ n, {g : X → ℝ // P n g} := fun n ↦ Nat.rec ⟨g0, hg0⟩ (fun k v ↦ s k v) n
  have hf (n : ℕ) : f (n + 1) = s n (f n) := rfl
  have hcompat (m n : ℕ) (hmn : m ≤ n) : EqOn (f n).val (f m).val (K m) := by
    induction hmn with
    | refl => exact fun _ _ ↦ rfl
    | step hle ih =>
      rename_i k
      intro z hz
      rw [hf]
      exact (hs k (f k) (hm hle hz)).trans (ih hz)
  have hex (z : X) : ∃ n, z ∈ K n := mem_iUnion.mp (hu ▸ mem_univ z)
  let F' : X → ℝ := fun z ↦ (f (Nat.find (hex z))).val z
  have hF' (n : ℕ) (z : X) (hz : z ∈ K n) : F' z = (f n).val z :=
    (hcompat _ n (Nat.find_min' (hex z) hz) (Nat.find_spec (hex z))).symm
  refine ⟨F', continuous_iff_isClosed.mpr fun A hA ↦ ha _ fun n ↦ ?_, fun z hz ↦ ?_,
    fun z hz ↦ ?_⟩
  · have hc : Continuous fun z : K n ↦ F' z.val := by
      have := continuousOn_iff_continuous_domRestrict.mp (f n).property.1
      convert this using 1
      ext z
      exact hF' n z z.property
    exact hA.preimage hc
  · exact (f _).property.2.1 ⟨hz, Nat.find_spec (hex z)⟩
  · exact (f _).property.2.2 ⟨hz, Nat.find_spec (hex z)⟩

/-- Every space with a Hausdorff compact testing sequence is normal. -/
theorem omega_normal (h : KOmega true X) : NormalSpace X := by
  constructor
  intro F G hF hG hFG
  obtain ⟨f, hf, hF0, hG1⟩ := exists_continuous_separating_of_omega h hF hG hFG
  refine ⟨f ⁻¹' Iio (1 / 2), f ⁻¹' Ioi (1 / 2), isOpen_Iio.preimage hf, isOpen_Ioi.preimage hf,
    fun z hz ↦ ?_, fun z hz ↦ ?_, ?_⟩
  · simp [hF0 hz]
  · simp only [mem_preimage, mem_Ioi, hG1 hz]; norm_num
  · exact disjoint_left.mpr fun z h1 h2 ↦ lt_asymm h1 h2

/-- Every space with a Hausdorff compact testing sequence is Hausdorff. -/
theorem omega_t2 (h : KOmega true X) : T2Space X := by
  have := omega_t1 h
  have := omega_normal h
  infer_instance

end TopologyByExample.SatA

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.OnePointCompactificationKC
section _Consolidated_002

/-!
# The one-point compactification of a Hausdorff space is `k₂`-Hausdorff

If `X` is Hausdorff and `f g : K → X*` are continuous maps from a compact Hausdorff space, then the
coincidence set `{f = g}` is closed. Local compactness of `X` is not needed.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter
open scoped OnePoint

namespace TopologyByExample.SatL

universe u

variable {X : Type u} [TopologicalSpace X]

/-- If `f z = ∞`, `g z` is an original point, and `z` lies in the closure of the coincidence set,
we get a contradiction. -/
private theorem false_of_infty [T2Space X] {K : Type u} [TopologicalSpace K] [CompactSpace K]
    [T2Space K] {f g : K → OnePoint X} (hf : Continuous f) (hg : Continuous g) {z : K} {b : X}
    (hz : z ∈ closure {x | f x = g x}) (hfz : f z = ∞) (hgz : g z = (b : OnePoint X)) : False := by
  have hU : g ⁻¹' range ((↑) : X → OnePoint X) ∈ 𝓝 z :=
    (OnePoint.isOpen_range_coe.preimage hg).mem_nhds ⟨b, hgz.symm⟩
  obtain ⟨N, ⟨hN, hNc⟩, hNU⟩ := (closed_nhds_basis z).mem_iff.mp hU
  have hNcomp : IsCompact (N ∩ closure {x | f x = g x}) :=
    hNc.isCompact.inter_right isClosed_closure
  set C : Set (OnePoint X) := g '' (N ∩ closure {x | f x = g x}) with hC
  have hCc : IsCompact C := hNcomp.image hg
  have hCsub : C ⊆ range ((↑) : X → OnePoint X) := by
    rintro _ ⟨w, hw, rfl⟩
    exact hNU hw.1
  set C' : Set X := ((↑) : X → OnePoint X) ⁻¹' C with hC'
  have hCeq : ((↑) : X → OnePoint X) '' C' = C := image_preimage_eq_of_subset hCsub
  have hC'c : IsCompact C' := OnePoint.isOpenEmbedding_coe.isInducing.isCompact_iff.mpr
    (hCeq ▸ hCc)
  have hopen : IsOpen (((↑) '' C' : Set (OnePoint X))ᶜ) :=
    OnePoint.isOpen_compl_image_coe.mpr ⟨hC'c.isClosed, hC'c⟩
  have hW : f ⁻¹' (((↑) '' C' : Set (OnePoint X))ᶜ) ∩ N ∈ 𝓝 z :=
    inter_mem ((hopen.preimage hf).mem_nhds (by
      rw [mem_preimage, hfz]; rintro ⟨x, _, hx⟩; exact OnePoint.coe_ne_infty x hx)) hN
  obtain ⟨w, ⟨hw1, hwN⟩, hwZ⟩ := mem_closure_iff_nhds.mp hz _ hW
  apply hw1
  rw [hCeq, hC]
  exact ⟨w, ⟨hwN, subset_closure hwZ⟩, hwZ.symm⟩

/-- The one-point compactification of a Hausdorff space is `k₂`-Hausdorff. -/
theorem kTwoHausdorff_onePoint [T2Space X] : CompactTests.KTwoHausdorff (OnePoint X) where
  out K _ _ _ f g hf hg := by
    refine closure_subset_iff_isClosed.mp fun z hz ↦ ?_
    by_contra hne
    induction hfz : f z using OnePoint.rec with
    | infty =>
      induction hgz : g z using OnePoint.rec with
      | infty => exact hne (hfz.trans hgz.symm)
      | coe b => exact false_of_infty hf hg hz hfz hgz
    | coe a =>
      induction hgz : g z using OnePoint.rec with
      | infty =>
        refine false_of_infty hg hf (f := g) (g := f) ?_ hgz hfz
        simpa only [eq_comm] using hz
      | coe b =>
        have hab : a ≠ b := fun h ↦ hne (by simp [hfz, hgz, h])
        obtain ⟨U, V, hU, hV, ha, hb, hUV⟩ := t2_separation hab
        have hW : f ⁻¹' ((↑) '' U) ∩ g ⁻¹' ((↑) '' V) ∈ 𝓝 z :=
          inter_mem ((OnePoint.isOpenMap_coe U hU |>.preimage hf).mem_nhds ⟨a, ha, hfz.symm⟩)
            ((OnePoint.isOpenMap_coe V hV |>.preimage hg).mem_nhds ⟨b, hb, hgz.symm⟩)
        obtain ⟨w, ⟨⟨x, hx, hxw⟩, ⟨y, hy, hyw⟩⟩, hwZ⟩ := mem_closure_iff_nhds.mp hz _ hW
        have : x = y := OnePoint.coe_injective (by rw [hxw, hyw]; exact hwZ)
        exact (disjoint_left.mp hUV hx) (this ▸ hy)

end TopologyByExample.SatL

end
end _Consolidated_002

end _Consolidated_005
