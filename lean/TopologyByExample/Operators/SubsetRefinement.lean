/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Metacompactness
public import Mathlib.Topology.Metrizable.Basic
import TopologyByExample.Theorems.MediumCluster4MainClosures

/-!
# Refining a topology along a closed subset

Let `j : Y → K` be a continuous injective map with closed range `E`, and suppose that the complement
of `E` is dense in `K`. We refine the topology of `K` so that `E` with the subspace topology becomes
a copy of `Y`. A neighbourhood of a point `j y` contains all points of some neighbourhood in `K`
that do not belong to `E`, and the image of some neighbourhood of `y`. If `K` is compact and `Y` is
not, then the new space is pseudocompact and is not semiregular.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {Y K : Type*}

/-- The set `K` with the topology that is refined along the map `j`. -/
def Refined (_j : Y → K) : Type _ := K

namespace Refined

variable {j : Y → K}

/-- The point of the refined space given by a point of `K`. -/
def mk (j : Y → K) : K → Refined j := id

/-- The point of `K` that underlies a point of the refined space. -/
def val : Refined j → K := id

variable [TopologicalSpace Y] [TopologicalSpace K]

/-- A set is open if every point has a neighbourhood in `K` whose points outside the range of `j`
belong to the set, and if the preimage in `Y` is open. -/
instance : TopologicalSpace (Refined j) where
  IsOpen U := (∀ x ∈ U, ∃ V : Set K, IsOpen V ∧ val x ∈ V ∧ ∀ z ∈ V, z ∉ range j → mk j z ∈ U) ∧
    IsOpen ((mk j ∘ j) ⁻¹' U)
  isOpen_univ := ⟨fun _ _ ↦ ⟨univ, isOpen_univ, mem_univ _, fun _ _ _ ↦ mem_univ _⟩, isOpen_univ⟩
  isOpen_inter := fun U U' h h' ↦ ⟨fun x hx ↦ by
    obtain ⟨V, hV, hxV, hVU⟩ := h.1 x hx.1
    obtain ⟨V', hV', hxV', hVU'⟩ := h'.1 x hx.2
    exact ⟨V ∩ V', hV.inter hV', ⟨hxV, hxV'⟩, fun z hz hj ↦ ⟨hVU z hz.1 hj, hVU' z hz.2 hj⟩⟩,
    h.2.inter h'.2⟩
  isOpen_sUnion := fun S h ↦ ⟨fun x ⟨U, hU, hx⟩ ↦ by
    obtain ⟨V, hV, hxV, hVU⟩ := (h U hU).1 x hx
    exact ⟨V, hV, hxV, fun z hz hj ↦ ⟨U, hU, hVU z hz hj⟩⟩, by
      rw [sUnion_eq_biUnion, preimage_iUnion₂]
      exact isOpen_biUnion fun U hU ↦ (h U hU).2⟩

/-- The description of the open sets. -/
theorem isOpen_iff {U : Set (Refined j)} : IsOpen U ↔
    (∀ x ∈ U, ∃ V : Set K, IsOpen V ∧ val x ∈ V ∧ ∀ z ∈ V, z ∉ range j → mk j z ∈ U) ∧
      IsOpen ((mk j ∘ j) ⁻¹' U) := Iff.rfl

/-- The assumptions on the map along which the topology is refined. -/
structure Good (j : Y → K) : Prop where
  /-- The map is continuous. -/
  continuous : Continuous j
  /-- The map is injective. -/
  injective : Function.Injective j
  /-- The range is closed. -/
  isClosed_range : IsClosed (range j)
  /-- The complement of the range is dense. -/
  dense_compl : Dense (range j)ᶜ

variable (h : Good j)
include h

/-- The refined topology is finer. -/
theorem continuous_val : Continuous (val : Refined j → K) :=
  ⟨fun V hV ↦ ⟨fun _ hx ↦ ⟨V, hV, hx, fun _ hz _ ↦ hz⟩, hV.preimage h.continuous⟩⟩

omit h in
/-- The map from `Y` to the refined space is continuous. -/
theorem continuous_comp : Continuous (mk j ∘ j) := ⟨fun _ hU ↦ hU.2⟩

/-- The neighbourhoods of the points in the range. -/
theorem mem_nhds_apply {y : Y} {N : Set (Refined j)} : N ∈ 𝓝 (mk j (j y)) ↔
    (∀ᶠ z in 𝓝 (j y), z ∉ range j → mk j z ∈ N) ∧ (mk j ∘ j) ⁻¹' N ∈ 𝓝 y := by
  constructor
  · intro hN
    refine ⟨?_, continuous_comp.continuousAt.preimage_mem_nhds hN⟩
    obtain ⟨U, hUN, hU, hy⟩ := mem_nhds_iff.1 hN
    obtain ⟨V, hV, hyV, hVU⟩ := hU.1 _ hy
    exact mem_of_superset (hV.mem_nhds hyV) fun z hz hj ↦ hUN (hVU z hz hj)
  · rintro ⟨h1, h2⟩
    obtain ⟨V, hVN, hV, hyV⟩ := mem_nhds_iff.1 h1
    obtain ⟨W, hWN, hW, hyW⟩ := mem_nhds_iff.1 h2
    refine mem_nhds_iff.2 ⟨{z | val z ∈ V ∧ (val z ∈ range j → val z ∈ j '' W)}, ?_, ⟨?_, ?_⟩, ?_⟩
    · rintro z ⟨hz, hz'⟩
      by_cases hj : val z ∈ range j
      · obtain ⟨w, hw, e⟩ := hz' hj
        have := hWN hw
        rwa [mem_preimage, Function.comp_apply, e] at this
      · exact hVN hz hj
    · exact fun z hz ↦ ⟨V, hV, hz.1, fun w hw hj ↦ ⟨hw, fun h' ↦ absurd h' hj⟩⟩
    · convert (hV.preimage h.continuous).inter hW using 1
      ext w
      exact ⟨fun hw ↦ ⟨hw.1, (h.injective.mem_set_image).1 (hw.2 ⟨w, rfl⟩)⟩,
        fun hw ↦ ⟨hw.1, fun _ ↦ ⟨w, hw.2, rfl⟩⟩⟩
    · exact ⟨hyV, fun _ ↦ ⟨y, hyW, rfl⟩⟩

/-- The neighbourhoods of the other points. -/
theorem mem_nhds_of_notMem {x : K} (hx : x ∉ range j) {N : Set (Refined j)} :
    N ∈ 𝓝 (mk j x) ↔ mk j ⁻¹' N ∈ 𝓝 x := by
  constructor
  · intro hN
    obtain ⟨U, hUN, hU, hy⟩ := mem_nhds_iff.1 hN
    obtain ⟨V, hV, hyV, hVU⟩ := hU.1 _ hy
    filter_upwards [hV.mem_nhds hyV, h.isClosed_range.isOpen_compl.mem_nhds hx] with z hz hj
      using hUN (hVU z hz hj)
  · intro hN
    obtain ⟨V, hVN, hV, hyV⟩ := mem_nhds_iff.1 hN
    refine mem_nhds_iff.2 ⟨{z | val z ∈ V ∧ val z ∉ range j}, fun z hz ↦ hVN hz.1, ⟨?_, ?_⟩,
      hyV, hx⟩
    · exact fun z hz ↦ ⟨V, hV, hz.1, fun w hw hj ↦ ⟨hw, hj⟩⟩
    · convert isOpen_empty using 1
      exact eq_empty_of_forall_notMem fun w hw ↦ hw.2 ⟨w, rfl⟩

/-- The neighbourhood filter of a point in the range. -/
theorem nhds_apply (y : Y) :
    𝓝 (mk j (j y)) = map (mk j) (𝓝[(range j)ᶜ] (j y)) ⊔ map (mk j ∘ j) (𝓝 y) := by
  ext N
  rw [mem_nhds_apply h, mem_sup, mem_map, mem_map, mem_nhdsWithin_iff_eventually]
  rfl

/-- The neighbourhood filter of another point. -/
theorem nhds_of_notMem {x : K} (hx : x ∉ range j) : 𝓝 (mk j x) = map (mk j) (𝓝 x) := by
  ext N
  rw [mem_nhds_of_notMem h hx, mem_map]

/-- Outside the range the topology is that of `K`. -/
theorem isOpen_of_subset {U : Set K} (hU : IsOpen U) (hj : U ⊆ (range j)ᶜ) :
    IsOpen (mk j '' U) := by
  refine isOpen_iff_mem_nhds.2 ?_
  rintro _ ⟨x, hx, rfl⟩
  exact (mem_nhds_of_notMem h (hj hx)).2
    (mem_of_superset (hU.mem_nhds hx) fun z hz ↦ ⟨z, hz, rfl⟩)

/-- The map from `Y` is a closed embedding. -/
theorem isClosedEmbedding : IsClosedEmbedding (mk j ∘ j) := by
  refine ⟨⟨⟨le_antisymm continuous_comp.le_induced ?_⟩, h.injective⟩, ?_⟩
  · intro W hW
    refine ⟨{z | val z ∈ range j → val z ∈ j '' W}, ⟨?_, ?_⟩, ?_⟩
    · exact fun z hz ↦ ⟨univ, isOpen_univ, mem_univ _, fun w _ hj h' ↦ absurd h' hj⟩
    · convert hW using 1
      ext w
      exact ⟨fun hw ↦ h.injective.mem_set_image.1 (hw ⟨w, rfl⟩), fun hw _ ↦ ⟨w, hw, rfl⟩⟩
    · ext w
      exact ⟨fun hw ↦ h.injective.mem_set_image.1 (hw ⟨w, rfl⟩), fun hw _ ↦ ⟨w, hw, rfl⟩⟩
  · exact h.isClosed_range.preimage (continuous_val h)

/-- A map into `K` that is continuous and avoids the range in a punctured neighbourhood of every
point that is mapped into the range is continuous as a map to the refined space. -/
theorem continuousAt_mk_comp {Z : Type*} [TopologicalSpace Z] {g : Z → K} {z : Z}
    (hg : ContinuousAt g z) (hz : g z ∈ range j → ∀ᶠ w in 𝓝[≠] z, g w ∉ range j) :
    ContinuousAt (mk j ∘ g) z := by
  intro N hN
  by_cases hj : g z ∈ range j
  · obtain ⟨y, hy⟩ := hj
    have hN' : N ∈ 𝓝 (mk j (j y)) := by rw [hy]; exact hN
    have h1 := hg.eventually (hy ▸ ((mem_nhds_apply h).1 hN').1)
    refine mem_map.2 ?_
    filter_upwards [h1, eventually_nhdsWithin_iff.1 (hz ⟨y, hy⟩)] with w hw hw'
    by_cases e : w = z
    · subst e
      exact mem_of_mem_nhds (x := mk j (g w)) hN
    · exact hw (hw' e)
  · exact hg ((mem_nhds_of_notMem h hj).1 hN)

/-- The complement of the range is dense. -/
theorem dense_compl : Dense (mk j '' (range j)ᶜ) := by
  intro x
  refine mem_closure_iff_nhds.2 fun N hN ↦ ?_
  have key : ∀ᶠ z in 𝓝 (val x), z ∉ range j → mk j z ∈ N := by
    by_cases hx : val x ∈ range j
    · obtain ⟨y, hy⟩ := hx
      rw [← hy]
      exact ((mem_nhds_apply h).1 (by rw [hy]; exact hN)).1
    · exact mem_of_superset ((mem_nhds_of_notMem h hx).1 hN) fun z hz _ ↦ hz
  obtain ⟨z, hz, hj⟩ := mem_closure_iff_nhds.1 (h.dense_compl (val x)) _ key
  exact ⟨mk j z, hz hj, z, hj, rfl⟩

/-- The closure of an open set of the refined space contains every open set of `K` whose points
outside the range belong to the given set. -/
theorem subset_closure {U : Set (Refined j)} {V : Set K} (hV : IsOpen V)
    (hVU : ∀ z ∈ V, z ∉ range j → mk j z ∈ U) : val ⁻¹' V ⊆ closure U := by
  intro x hx
  refine mem_closure_iff.2 fun O hO hxO ↦ ?_
  obtain ⟨_, ⟨hzO, hzV⟩, z, hj, rfl⟩ := (dense_compl h).inter_open_nonempty _
    (hO.inter (hV.preimage (continuous_val h))) ⟨x, hxO, hx⟩
  exact ⟨_, hzO, hVU z hzV hj⟩

/-- Refinements of functionally Hausdorff spaces are functionally Hausdorff. -/
theorem functionallyHausdorffSpace [FunctionallyHausdorffSpace K] :
    FunctionallyHausdorffSpace (Refined j) where
  exists_continuousMap x y hxy := by
    obtain ⟨f, hf⟩ := FunctionallyHausdorffSpace.exists_continuousMap (X := K) (val x) (val y) hxy
    exact ⟨⟨f ∘ val, f.continuous.comp (continuous_val h)⟩, hf⟩

/-- Every continuous real function is locally bounded in the topology of `K`. -/
theorem pseudocompactSpace [CompactSpace K] : PseudocompactSpace (Refined j) := by
  have key (f : C(Refined j, ℝ)) : ∃ C, ∀ x, |f x| ≤ C := by
    have hloc (x : K) : ∃ V, IsOpen V ∧ x ∈ V ∧ ∀ z ∈ V, |f (mk j z)| ≤ |f (mk j x)| + 1 := by
      have ho : IsOpen {z | |f z| < |f (mk j x)| + 1} :=
        isOpen_lt f.continuous.abs continuous_const
      obtain ⟨V, hV, hxV, hVU⟩ := ho.1 (mk j x)
        (show |f (mk j x)| < |f (mk j x)| + 1 from lt_add_one _)
      refine ⟨V, hV, hxV, fun z hz ↦ ?_⟩
      exact closure_minimal (t := {z | |f z| ≤ |f (mk j x)| + 1})
        (fun w hw ↦ show |f w| ≤ |f (mk j x)| + 1 from
          le_of_lt (show |f w| < |f (mk j x)| + 1 from hw))
        (isClosed_le f.continuous.abs continuous_const) (subset_closure h hV hVU hz)
    choose V hV hxV hb using hloc
    obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover V hV fun x _ ↦ mem_iUnion.2 ⟨x, hxV x⟩
    refine ⟨∑ x ∈ t, (|f (mk j x)| + 1), fun z ↦ ?_⟩
    obtain ⟨x, hx, hz⟩ := mem_iUnion₂.1 (ht (mem_univ (val z)))
    exact (hb x _ hz).trans (Finset.single_le_sum (f := fun x ↦ |f (mk j x)| + 1)
      (fun _ _ ↦ by positivity) hx)
  refine ⟨fun f ↦ ?_⟩
  obtain ⟨C, hC⟩ := key f
  exact ⟨⟨C, forall_mem_range.2 fun x ↦ (abs_le.1 (hC x)).2⟩,
    ⟨-C, forall_mem_range.2 fun x ↦ (abs_le.1 (hC x)).1⟩⟩

/-- If the refined space is semiregular, then the map is an embedding, and so `Y` is compact if `K`
is compact. -/
theorem not_semiregularSpace [CompactSpace K] (hY : ¬CompactSpace Y) :
    ¬SemiregularSpace (Refined j) := by
  intro hs
  refine hY ?_
  have he : IsClosedEmbedding j := by
    refine ⟨⟨⟨le_antisymm h.continuous.le_induced ?_⟩, h.injective⟩, h.isClosed_range⟩
    intro W hW
    refine (@isOpen_iff_mem_nhds Y (TopologicalSpace.induced j _) _).2 fun y hy ↦ ?_
    obtain ⟨O, hO, hOW⟩ := (isClosedEmbedding h).isInducing.isOpen_iff.1 hW
    have hG : IsOpen {z : Refined j | val z ∈ range j → z ∈ O} := by
      refine ⟨fun z _ ↦ ⟨univ, isOpen_univ, mem_univ _, fun w _ hj h' ↦ absurd h' hj⟩, ?_⟩
      convert hW using 1
      ext w
      exact ⟨fun hw ↦ hOW ▸ hw ⟨w, rfl⟩, fun hw _ ↦ by rw [← hOW] at hw; exact hw⟩
    obtain ⟨R, hR, hyR, hRG⟩ := hs.isTopologicalBasis.exists_subset_of_mem_open
      (a := mk j (j y)) (fun _ ↦ by rw [← hOW] at hy; exact hy) hG
    have hR' : interior (closure R) = R := hR
    have hRo : IsOpen R := hR' ▸ isOpen_interior
    obtain ⟨V, hV, hyV, hVR⟩ := hRo.1 _ hyR
    have hVR' : val ⁻¹' V ⊆ R := by
      rw [← hR']
      exact interior_maximal (subset_closure h hV hVR) (hV.preimage (continuous_val h))
    rw [nhds_induced]
    refine ⟨V, hV.mem_nhds hyV, fun w hw ↦ ?_⟩
    rw [← hOW]
    exact hRG (hVR' hw) ⟨w, rfl⟩
  exact he.compactSpace

/-- First countability passes from `Y` and `K` to the refined space. -/
theorem firstCountableTopology [FirstCountableTopology K] [FirstCountableTopology Y] :
    FirstCountableTopology (Refined j) where
  nhds_generated_countable x := by
    by_cases hx : val x ∈ range j
    · obtain ⟨y, hy⟩ := hx
      have : 𝓝 x = 𝓝 (mk j (j y)) := by rw [hy]; rfl
      rw [this, nhds_apply h]
      infer_instance
    · have : 𝓝 x = 𝓝 (mk j (val x)) := rfl
      rw [this, nhds_of_notMem h hx]
      infer_instance

/-- Second countability passes from `Y` and `K` to the refined space. -/
theorem secondCountableTopology [Nonempty Y] [SecondCountableTopology K]
    [SecondCountableTopology Y] :
    SecondCountableTopology (Refined j) := by
  let f (z : Set K × Set Y) : Set (Refined j) :=
    {x | val x ∈ z.1 ∧ (val x ∈ range j → val x ∈ j '' z.2)}
  have hf : TopologicalSpace.IsTopologicalBasis
      (f '' (TopologicalSpace.countableBasis K ×ˢ TopologicalSpace.countableBasis Y)) := by
    refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx hU ↦ ?_
    · rintro _ ⟨⟨V, W⟩, ⟨hV, hW⟩, rfl⟩
      have hV' := TopologicalSpace.isOpen_of_mem_countableBasis hV
      refine ⟨fun x hx ↦ ⟨V, hV', hx.1, fun z hz hj ↦ ⟨hz, fun h' ↦ absurd h' hj⟩⟩, ?_⟩
      convert (hV'.preimage h.continuous).inter
        (TopologicalSpace.isOpen_of_mem_countableBasis hW) using 1
      ext w
      exact ⟨fun hw ↦ ⟨hw.1, h.injective.mem_set_image.1 (hw.2 ⟨w, rfl⟩)⟩,
        fun hw ↦ ⟨hw.1, fun _ ↦ ⟨w, hw.2, rfl⟩⟩⟩
    · obtain ⟨V, hV, hxV, hVU⟩ := hU.1 x hx
      have hsub {V' : Set K} {W : Set Y} (hV' : V' ⊆ V) (hW : W ⊆ (mk j ∘ j) ⁻¹' U) :
          f (V', W) ⊆ U := by
        rintro z ⟨h1, h2⟩
        by_cases hz : val z ∈ range j
        · obtain ⟨w, hw, e⟩ := h2 hz
          have := hW hw
          rwa [mem_preimage, Function.comp_apply, e] at this
        · exact hVU _ (hV' h1) hz
      by_cases hj : val x ∈ range j
      · obtain ⟨y, hy⟩ := hj
        obtain ⟨V', hV', hxV', hs⟩ := (TopologicalSpace.isBasis_countableBasis K
          ).exists_subset_of_mem_open hxV hV
        obtain ⟨W, hW, hyW, hs'⟩ := (TopologicalSpace.isBasis_countableBasis Y
          ).exists_subset_of_mem_open (a := y) (by
            rw [mem_preimage, Function.comp_apply, hy]; exact hx) hU.2
        exact ⟨_, ⟨(V', W), ⟨hV', hW⟩, rfl⟩, ⟨hxV', fun _ ↦ ⟨y, hyW, hy⟩⟩, hsub hs hs'⟩
      · obtain ⟨V', hV', hxV', hs⟩ := (TopologicalSpace.isBasis_countableBasis K
          ).exists_subset_of_mem_open (a := val x) (u := V ∩ (range j)ᶜ) ⟨hxV, hj⟩
            (hV.inter h.isClosed_range.isOpen_compl)
        obtain ⟨W, hW, -⟩ := (TopologicalSpace.isBasis_countableBasis Y
          ).exists_subset_of_mem_open (mem_univ (Classical.arbitrary Y)) isOpen_univ
        refine ⟨_, ⟨(V', W), ⟨hV', hW⟩, rfl⟩, ⟨hxV', fun h' ↦ absurd h' hj⟩, fun z hz ↦ ?_⟩
        exact hVU _ (hs hz.1).1 (hs hz.1).2
  exact hf.secondCountableTopology ((TopologicalSpace.countable_countableBasis K).prod
    (TopologicalSpace.countable_countableBasis Y) |>.image f)

/-- A point in the closure of a set is in the closure of the part outside the range for the topology
of `K`, or in the closure of the part in `Y`. -/
theorem mem_closure_apply {A : Set (Refined j)} {y : Y} (hy : mk j (j y) ∈ closure A) :
    j y ∈ closure {z | z ∉ range j ∧ mk j z ∈ A} ∨ y ∈ closure ((mk j ∘ j) ⁻¹' A) := by
  rw [mem_closure_iff_frequently, nhds_apply h, frequently_sup] at hy
  refine hy.imp (fun h1 ↦ ?_) fun h1 ↦ mem_closure_iff_frequently.2 (frequently_map.1 h1)
  rw [frequently_map, frequently_nhdsWithin_iff] at h1
  exact mem_closure_iff_frequently.2 (h1.mono fun z hz ↦ ⟨hz.2, hz.1⟩)

omit h in
/-- Conversely, closure points outside the range for the topology of `K` are closure points. -/
theorem mem_closure_of_compl {A : Set K} (hA : A ⊆ (range j)ᶜ) {x : K} (hx : x ∈ closure A) :
    mk j x ∈ closure (mk j '' A) := by
  refine mem_closure_iff.2 fun O hO hxO ↦ ?_
  obtain ⟨V, hV, hxV, hVO⟩ := hO.1 _ hxO
  obtain ⟨z, hzV, hzA⟩ := mem_closure_iff.1 hx V hV hxV
  exact ⟨mk j z, hVO z hzV (hA hzA), z, hzA, rfl⟩

/-- Sequences outside the range that converge in `K` converge in the refined space. -/
theorem tendsto_of_compl {u : ℕ → K} (hu : ∀ n, u n ∉ range j) {x : K}
    (hx : Tendsto u atTop (𝓝 x)) : Tendsto (fun n ↦ mk j (u n)) atTop (𝓝 (mk j x)) := by
  intro N hN
  by_cases hj : x ∈ range j
  · obtain ⟨y, rfl⟩ := hj
    exact (hx.eventually ((mem_nhds_apply h).1 hN).1).mono fun n hn ↦ hn (hu n)
  · exact hx ((mem_nhds_of_notMem h hj).1 hN)

/-- The splitting of a closure point outside the range. -/
theorem mem_closure_of_notMem {A : Set (Refined j)} {x : K} (hx : x ∉ range j)
    (hA : mk j x ∈ closure A) : x ∈ closure {z | z ∉ range j ∧ mk j z ∈ A} := by
  rw [mem_closure_iff_frequently, nhds_of_notMem h hx, frequently_map] at hA
  exact mem_closure_iff_frequently.2
    ((hA.and_eventually (h.isClosed_range.isOpen_compl.mem_nhds hx)).mono fun z hz ↦ ⟨hz.2, hz.1⟩)

/-- The refined space is Fréchet–Urysohn if both spaces are. -/
theorem frechetUrysohnSpace [FrechetUrysohnSpace K] [FrechetUrysohnSpace Y] :
    FrechetUrysohnSpace (Refined j) where
  closure_subset_seqClosure A x hx := by
    have h1 (hc : val x ∈ closure {z | z ∉ range j ∧ mk j z ∈ A}) : x ∈ seqClosure A := by
      obtain ⟨u, hu, hux⟩ := mem_closure_iff_seq_limit.1 hc
      exact ⟨fun n ↦ mk j (u n), fun n ↦ (hu n).2, tendsto_of_compl h (fun n ↦ (hu n).1) hux⟩
    by_cases hj : val x ∈ range j
    · obtain ⟨y, hy⟩ := hj
      have e : x = mk j (j y) := by rw [hy]; rfl
      rcases mem_closure_apply h (e ▸ hx) with hc | hc
      · exact h1 (by rw [← hy]; exact hc)
      · obtain ⟨u, hu, hux⟩ := mem_closure_iff_seq_limit.1 hc
        rw [e]
        exact ⟨fun n ↦ mk j (j (u n)), hu, (continuous_comp.tendsto y).comp hux⟩
    · exact h1 (mem_closure_of_notMem h hj hx)

/-- The refined space is countably tight if both spaces are. -/
theorem countablyTightSpace [CountablyTightSpace K] [CountablyTightSpace Y] :
    CountablyTightSpace (Refined j) where
  out A x hx := by
    have h1 (hc : val x ∈ closure {z | z ∉ range j ∧ mk j z ∈ A}) :
        ∃ C ⊆ A, C.Countable ∧ x ∈ closure C := by
      obtain ⟨C, hC, hCc, hxC⟩ := CountablyTightSpace.out _ _ hc
      exact ⟨mk j '' C, image_subset_iff.2 fun z hz ↦ (hC hz).2, hCc.image _,
        mem_closure_of_compl (fun z hz ↦ (hC hz).1) hxC⟩
    by_cases hj : val x ∈ range j
    · obtain ⟨y, hy⟩ := hj
      have e : x = mk j (j y) := by rw [hy]; rfl
      rcases mem_closure_apply h (e ▸ hx) with hc | hc
      · exact h1 (by rw [← hy]; exact hc)
      · obtain ⟨C, hC, hCc, hxC⟩ := CountablyTightSpace.out _ _ hc
        rw [e]
        exact ⟨(mk j ∘ j) '' C, image_subset_iff.2 hC, hCc.image _,
          image_closure_subset_closure_image continuous_comp ⟨y, hxC, rfl⟩⟩
    · exact h1 (mem_closure_of_notMem h hj hx)

/-- The refined space is sequential if `K` is Fréchet–Urysohn and `Y` is sequential. -/
theorem sequentialSpace [FrechetUrysohnSpace K] [SequentialSpace Y] :
    SequentialSpace (Refined j) where
  isClosed_of_seq A hA := by
    refine isClosed_of_closure_subset fun x hx ↦ ?_
    have h1 (hc : val x ∈ closure {z | z ∉ range j ∧ mk j z ∈ A}) : x ∈ A := by
      obtain ⟨u, hu, hux⟩ := mem_closure_iff_seq_limit.1 hc
      exact hA (fun n ↦ (hu n).2) (tendsto_of_compl h (fun n ↦ (hu n).1) hux)
    by_cases hj : val x ∈ range j
    · obtain ⟨y, hy⟩ := hj
      have e : x = mk j (j y) := by rw [hy]; rfl
      rcases mem_closure_apply h (e ▸ hx) with hc | hc
      · exact h1 (by rw [← hy]; exact hc)
      · have hc' : IsClosed ((mk j ∘ j) ⁻¹' A) := SequentialSpace.isClosed_of_seq _
          fun u y' hu huy ↦ hA hu ((continuous_comp.tendsto y').comp huy)
        rw [hc'.closure_eq] at hc
        rw [e]
        exact hc
    · exact h1 (mem_closure_of_notMem h hj hx)

/-- The complement of the range is a union of countably many sets that are compact in the refined
space, if `K` is compact and metrizable. -/
theorem exists_exhaustion [CompactSpace K] [TopologicalSpace.MetrizableSpace K] :
    ∃ F : ℕ → Set K, (∀ n, IsClosed (F n)) ∧ Monotone F ∧ ⋃ n, F n = (range j)ᶜ ∧
      ∀ n, IsCompact (mk j '' F n) := by
  let := TopologicalSpace.metrizableSpaceMetric K
  obtain ⟨O, hO, hE⟩ := isGδ_iff_eq_iInter_nat.1 h.isClosed_range.isGδ
  have hsub (n : ℕ) : (⋂ m ≤ n, O m)ᶜ ⊆ (range j)ᶜ := by
    rw [hE]
    exact compl_subset_compl.2 fun x hx ↦ mem_iInter₂.2 fun m _ ↦ mem_iInter.1 hx m
  have hc (n : ℕ) : IsClosed (⋂ m ≤ n, O m)ᶜ :=
    ((Set.finite_Iic n).isOpen_biInter fun m _ ↦ hO m).isClosed_compl
  refine ⟨fun n ↦ (⋂ m ≤ n, O m)ᶜ, hc, fun n n' hn ↦ compl_subset_compl.2 fun x hx ↦
    mem_iInter₂.2 fun m hm ↦ mem_iInter₂.1 hx m (hm.trans hn), ?_, fun n ↦ ?_⟩
  · refine (iUnion_subset hsub).antisymm fun x hx ↦ ?_
    rw [hE, mem_compl_iff, mem_iInter, not_forall] at hx
    obtain ⟨n, hn⟩ := hx
    exact mem_iUnion.2 ⟨n, fun hx ↦ hn (mem_iInter₂.1 hx n le_rfl)⟩
  · refine (hc n).isCompact.image_of_continuousOn fun x hx ↦ ContinuousAt.continuousWithinAt ?_
    rw [ContinuousAt, nhds_of_notMem h (hsub n hx)]
    exact tendsto_map

omit [TopologicalSpace Y] [TopologicalSpace K] h in
/-- The points of the range and the other points cover the space. -/
theorem univ_eq {F : ℕ → Set K} (hF : ⋃ n, F n = (range j)ᶜ) :
    (univ : Set (Refined j)) = range (mk j ∘ j) ∪ ⋃ n, mk j '' F n := by
  refine (eq_univ_of_forall fun x ↦ ?_).symm
  by_cases hx : val x ∈ range j
  · exact .inl hx
  · rw [← mem_compl_iff, ← hF] at hx
    obtain ⟨n, hn⟩ := mem_iUnion.1 hx
    exact .inr (mem_iUnion.2 ⟨n, val x, hn, rfl⟩)

/-- The refined space is σ-compact if `Y` is. -/
theorem sigmaCompactSpace [CompactSpace K] [TopologicalSpace.MetrizableSpace K]
    [SigmaCompactSpace Y] : SigmaCompactSpace (Refined j) := by
  obtain ⟨F, -, -, hF, hc⟩ := exists_exhaustion h
  refine isSigmaCompact_univ_iff.1 ?_
  rw [univ_eq hF, union_eq_iUnion]
  refine isSigmaCompact_iUnion _ fun b ↦ ?_
  cases b
  · exact isSigmaCompact_iUnion_of_isCompact _ hc
  · exact isSigmaCompact_range continuous_comp

/-- The refined space is Lindelöf if `Y` is. -/
theorem lindelofSpace [CompactSpace K] [TopologicalSpace.MetrizableSpace K] [LindelofSpace Y] :
    LindelofSpace (Refined j) := by
  obtain ⟨F, -, -, hF, hc⟩ := exists_exhaustion h
  refine ⟨?_⟩
  rw [univ_eq hF]
  exact (isLindelof_range continuous_comp).union
    (isLindelof_iUnion fun n ↦ (hc n).isLindelof)

/-- The refined space is separable if `K` is separable and metrizable. -/
theorem separableSpace [SecondCountableTopology K] :
    TopologicalSpace.SeparableSpace (Refined j) := by
  obtain ⟨s, hsc, hs, hd⟩ :=
    TopologicalSpace.exists_countable_dense_subset ((range j)ᶜ)
  refine ⟨mk j '' s, hsc.image _, dense_iff_closure_eq.2 (eq_univ_of_forall fun x ↦ ?_)⟩
  exact mem_closure_of_compl hs (closure_minimal hd isClosed_closure (h.dense_compl (val x)))

/-- The refined space is of the second category if `K` is compact Hausdorff and not empty. -/
theorem not_isMeagre_univ [CompactSpace K] [T2Space K] [Nonempty K] :
    ¬IsMeagre (univ : Set (Refined j)) := by
  have ho : IsOpen (range j)ᶜ := h.isClosed_range.isOpen_compl
  have : LocallyCompactSpace ↥(range j)ᶜ := ho.locallyCompactSpace
  have : Nonempty ↥(range j)ᶜ := h.dense_compl.nonempty.to_subtype
  have he : IsOpenEmbedding fun x : ↥(range j)ᶜ ↦ mk j x := by
    refine .of_continuous_injective_isOpenMap (continuous_iff_continuousAt.2 fun x ↦ ?_)
      (fun x y hxy ↦ Subtype.ext hxy) fun U hU ↦ ?_
    · rw [ContinuousAt, nhds_of_notMem h x.property]
      exact tendsto_map.comp continuousAt_subtypeVal
    · have := isOpen_of_subset h (ho.isOpenMap_subtypeVal U hU)
        (image_subset_iff.2 fun x _ ↦ x.property)
      rwa [image_image] at this
  exact MediumCluster4MainClosures.not_isMeagre_univ_of_isOpenEmbedding he
    MediumCluster4MainClosures.not_isMeagre_univ_of_baireSpace

/-- Every open set of the refined space is a countable union of closed sets if this holds in `Y`. -/
theorem isGδ_of_isClosed [TopologicalSpace.MetrizableSpace K]
    (hY : ∀ A : Set Y, IsClosed A → IsGδ A) {A : Set (Refined j)} (hA : IsClosed A) : IsGδ A := by
  let := TopologicalSpace.metrizableSpaceMetric K
  have hU : IsOpen {z : K | z ∉ range j ∧ mk j z ∉ A} := by
    refine isOpen_iff_mem_nhds.2 fun z hz ↦ ?_
    have := (mem_nhds_of_notMem h hz.1).1 (hA.isOpen_compl.mem_nhds hz.2)
    filter_upwards [this, h.isClosed_range.isOpen_compl.mem_nhds hz.1] with w hw hj using ⟨hj, hw⟩
  obtain ⟨O, hO, hUO⟩ := isGδ_iff_eq_iInter_nat.1 hU.isClosed_compl.isGδ
  obtain ⟨W, hW, hAW⟩ := isGδ_iff_eq_iInter_nat.1 (hY _ (hA.preimage (continuous_comp (j := j))))
  have e : A = (⋂ n, val ⁻¹' O n) ∩ ⋂ n, ((mk j ∘ j) '' (W n)ᶜ)ᶜ := by
    ext x
    have h1 : x ∈ (⋂ n, val ⁻¹' O n) ↔ ¬(val x ∉ range j ∧ x ∉ A) := by
      rw [← preimage_iInter, ← hUO]
      rfl
    rw [mem_inter_iff, h1, mem_iInter]
    refine ⟨fun hx ↦ ⟨fun h' ↦ h'.2 hx, fun n ⟨w, hw, hwx⟩ ↦ hw ?_⟩, fun ⟨h2, h3⟩ ↦ ?_⟩
    · have : w ∈ (mk j ∘ j) ⁻¹' A := by rw [mem_preimage, hwx]; exact hx
      rw [hAW] at this
      exact mem_iInter.1 this n
    · by_contra hx
      have hj : val x ∈ range j := by
        by_contra hj
        exact h2 ⟨hj, hx⟩
      obtain ⟨w, hw⟩ := hj
      have hwA : w ∉ (mk j ∘ j) ⁻¹' A := fun h' ↦ hx (by
        have : mk j (j w) = x := hw
        exact this ▸ h')
      rw [hAW, mem_iInter, not_forall] at hwA
      obtain ⟨n, hn⟩ := hwA
      exact h3 n ⟨w, hn, hw⟩
  rw [e]
  exact (IsGδ.iInter_of_isOpen fun n ↦ (hO n).preimage (continuous_val h)).inter
    (IsGδ.iInter_of_isOpen fun n ↦
      ((isClosedEmbedding h).isClosedMap _ (hW n).isClosed_compl).isOpen_compl)

end Refined

end TopologyByExample
