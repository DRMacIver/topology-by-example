/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CodedLeftRay
public import TopologyByExample.Spaces.RadialIntervalBases
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.DowkerTransfers
public import TopologyByExample.Theorems.LocalCountabilityMaps
public import TopologyByExample.Theorems.Pracompactness
public import TopologyByExample.Theorems.QuasiRegular
public import TopologyByExample.Theorems.SeparationMore
public import Mathlib.Topology.Compactification.OnePoint.Basic
import TopologyByExample.Cardinals.StandardCompact
import TopologyByExample.Theorems.LocalLindelofCovers
import TopologyByExample.Theorems.Refinements
import Mathlib.Topology.Metrizable.Urysohn

/-!
# Compact levels with a refined limit

In a product of a compact connected metrizable space with a convergent sequence,
change the limit level to a sum including the radial interval and a left-ray
refinement. Keep all original neighbourhood traces on the finite levels.
The resulting submetrizable space is countably pracompact. Its limit level
is a disconnected quasicomponent, and closed subspaces obstruct the D-space
property, the fourth α-property and weight at most the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace OnePoint

namespace TopologyByExample.RefinedLimitLevel

/-- Each finite level is this compact connected space. -/
abbrev K := OnePoint ℂ × OnePoint ℝ

/-- The underlying point set, before specifying its topology. -/
structure Space where
  /-- Position in the original product. -/
  val : K × OnePoint ℕ

open Space

/-- The radial copy of the plane at the limit. -/
def plane (z : RadialInterval) : Space := mk ((↑(RadialInterval.toRI.symm z), ∞), ∞)

/-- The left-ray copy of the countable ordinals at the limit. -/
def rays (z : CodedLeftRay.Space) : Space := mk ((∞, ↑(CodedLeftRay.code z)), ∞)

/-- The finite levels. -/
def levels : Set Space := {x | x.val.2 ≠ ∞}

instance : TopologicalSpace Space where
  IsOpen W := IsOpen (plane ⁻¹' W) ∧ IsOpen (rays ⁻¹' W) ∧
    ∀ x ∈ W, ∃ U : Set (K × OnePoint ℕ), IsOpen U ∧ x.val ∈ U ∧ val ⁻¹' U ∩ levels ⊆ W
  isOpen_univ := ⟨isOpen_univ, isOpen_univ, fun _ _ ↦ ⟨univ, isOpen_univ, trivial, subset_univ _⟩⟩
  isOpen_inter _ _ hw hv := by
    refine ⟨hw.1.inter hv.1, hw.2.1.inter hv.2.1, fun x hx ↦ ?_⟩
    obtain ⟨U, hu, hm, hs⟩ := hw.2.2 x hx.1
    obtain ⟨V, hv, hn, ht⟩ := hv.2.2 x hx.2
    exact ⟨U ∩ V, hu.inter hv, ⟨hm, hn⟩, fun _ hy ↦
      ⟨hs ⟨hy.1.1, hy.2⟩, ht ⟨hy.1.2, hy.2⟩⟩⟩
  isOpen_sUnion S h := by
    refine ⟨?_, ?_, fun x hx ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun W hw ↦ (h W hw).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun W hw ↦ (h W hw).2.1
    obtain ⟨W, hw, hm⟩ := mem_sUnion.mp hx
    obtain ⟨U, hu, hn, hs⟩ := (h W hw).2.2 x hm
    exact ⟨U, hu, hn, hs.trans (subset_sUnion_of_mem hw)⟩

instance : Nontrivial Space :=
  ⟨mk ((∞, ∞), ∞), mk ((∞, ∞), ↑(0 : ℕ)), fun h ↦ infty_ne_coe 0 (congrArg (fun x ↦ x.val.2) h)⟩

/-- The coordinate projection to the compact product is continuous. -/
theorem continuous_val : Continuous val := by
  have hr : Continuous RadialInterval.toRI.symm := by
    refine RadialInterval.continuous_of_lineMap fun u _ ↦ ?_
    exact (Complex.continuous_ofReal.mul (continuous_const (y := u)))
  have hp : Continuous (val ∘ plane) :=
    ((continuous_coe.comp hr).prodMk continuous_const).prodMk continuous_const
  have hc : Continuous (val ∘ rays) :=
    (continuous_const.prodMk (continuous_coe.comp CodedLeftRay.continuous_code)).prodMk
      continuous_const
  exact continuous_def.mpr fun U hu ↦ ⟨hu.preimage hp, hu.preimage hc,
    fun _ hx ↦ ⟨U, hu, hx, inter_subset_left⟩⟩

private theorem secondCountable_onePoint {Y : Type} [TopologicalSpace Y] [T2Space Y]
    [LocallyCompactSpace Y] [SecondCountableTopology Y] :
    SecondCountableTopology (OnePoint Y) := by
  rw [← Cardinals.weight_eq_aleph0_iff, Cardinals.Standard.weight_onePoint,
    Cardinals.weight_eq_aleph0_iff]
  infer_instance

private theorem secondCountable_product : SecondCountableTopology (K × OnePoint ℕ) := by
  have : SecondCountableTopology (OnePoint ℂ) := secondCountable_onePoint
  have : SecondCountableTopology (OnePoint ℝ) := secondCountable_onePoint
  have : SecondCountableTopology (OnePoint ℕ) := secondCountable_onePoint
  infer_instance

/-- The original product metric gives a coarser topology. -/
theorem submetrizable : SubmetrizableSpace Space := by
  have := secondCountable_product
  refine ⟨induced val inferInstance, continuous_iff_le_induced.mp continuous_val, ?_⟩
  let : TopologicalSpace Space := induced val inferInstance
  exact (show IsEmbedding val from
    ⟨⟨rfl⟩, fun ⟨_⟩ ⟨_⟩ h ↦ congrArg mk h⟩).metrizableSpace

private theorem meet_levels (x : Space) {W : Set Space} (hw : IsOpen W) (hx : x ∈ W) :
    ∃ n : ℕ, mk (x.val.1, ↑n) ∈ W := by
  obtain ⟨U, hu, hm, hs⟩ := hw.2.2 x hx
  obtain ⟨n, hn⟩ := (denseRange_coe (X := ℕ)).exists_mem_open
    (hu.preimage (continuous_const (y := x.val.1) |>.prodMk continuous_id)) ⟨x.val.2, hm⟩
  exact ⟨n, hs ⟨hn, coe_ne_infty _⟩⟩

/-- A sequence in the dense union of finite levels retains every product cluster point. -/
theorem countablyPracompact : CountablyPracompactSpace Space := by
  refine ⟨levels, fun x ↦ mem_closure_iff.mpr fun W hw hx ↦ ?_, fun u hu ↦ ?_⟩
  · obtain ⟨n, hn⟩ := meet_levels x hw hx
    exact ⟨mk (x.val.1, ↑n), hn, coe_ne_infty _⟩
  obtain ⟨x, hx⟩ := exists_clusterPt_of_compactSpace (map (val ∘ u) atTop)
  have hc : MapClusterPt x atTop (val ∘ u) := hx
  refine ⟨mk x, mapClusterPt_iff_frequently.mpr fun W hw ↦ ?_⟩
  obtain ⟨V, hv, ho, hm⟩ := mem_nhds_iff.mp hw
  obtain ⟨U, hU, hxU, hs⟩ := ho.2.2 _ hm
  exact (mapClusterPt_iff_frequently.mp hc _ (hU.mem_nhds hxU)).mono fun n hn ↦
    hv (hs ⟨hn, hu n⟩)

private theorem open_of_levels {U : Set Space} (hp : IsOpen (plane ⁻¹' U))
    (hr : IsOpen (rays ⁻¹' U)) (h : levels ⊆ U) : IsOpen U :=
  ⟨hp, hr, fun _ _ ↦ ⟨univ, isOpen_univ, trivial, inter_subset_right.trans h⟩⟩

private theorem plane_ne_rays (x : RadialInterval) (y : CodedLeftRay.Space) :
    plane x ≠ rays y :=
  fun h ↦ coe_ne_infty _ (congrArg (fun z ↦ z.val.1.1) h)

/-- The plane has exactly its radial interval topology, as a closed subspace. -/
theorem closedEmbedding_plane : IsClosedEmbedding plane := by
  have hi : Injective plane := fun _ _ h ↦ RadialInterval.toRI.symm.injective
    (coe_eq_coe.mp (congrArg (fun z ↦ z.val.1.1) h))
  refine .of_continuous_injective_isClosedMap (continuous_def.mpr (fun U hu ↦ hu.1)) hi
    fun A ha ↦ isOpen_compl_iff.mp (open_of_levels ?_ ?_ ?_)
  · rw [preimage_compl, preimage_image_eq _ hi]
    exact ha.isOpen_compl
  · rw [eq_univ_of_forall (s := rays ⁻¹' (plane '' A)ᶜ) (fun y ↦ show rays y ∉ plane '' A from
      fun ⟨x, _, e⟩ ↦ plane_ne_rays x y e)]
    exact isOpen_univ
  · rintro _ h ⟨x, _, rfl⟩
    exact h rfl

/-- The points coded by the countable ordinals form a second closed subspace. -/
theorem closedEmbedding_rays : IsClosedEmbedding rays := by
  have hi : Injective rays := fun _ _ h ↦ CodedLeftRay.code.injective
    (coe_eq_coe.mp (congrArg (fun z ↦ z.val.1.2) h))
  refine .of_continuous_injective_isClosedMap (continuous_def.mpr (fun U hu ↦ hu.2.1)) hi
    fun A ha ↦ isOpen_compl_iff.mp (open_of_levels ?_ ?_ ?_)
  · rw [eq_univ_of_forall (s := plane ⁻¹' (rays '' A)ᶜ) (fun x ↦ show plane x ∉ rays '' A from
      fun ⟨y, _, e⟩ ↦ plane_ne_rays x y e.symm)]
    exact isOpen_univ
  · rw [preimage_compl, preimage_image_eq _ hi]
    exact ha.isOpen_compl
  · rintro _ h ⟨x, _, rfl⟩
    exact h rfl

/-- The fourth α-property fails on the radial copy of the plane. -/
theorem not_alphaFour : ¬ Alpha.Space .four Space :=
  fun _ ↦ Alpha.radial (Alpha.of_embedding closedEmbedding_plane.isEmbedding)

/-- A base of size at most the continuum would restrict to one on the radial plane. -/
theorem not_weightAtMostContinuum : ¬ WeightAtMostContinuum Space := by
  intro h
  exact RadialInterval.not_weightAtMostContinuum (Cardinals.weight_le_continuum_iff.mp
    ((Cardinals.Standard.weight_le_of_embedding closedEmbedding_plane.isEmbedding).trans
      (Cardinals.weight_le_continuum_iff.mpr h)))

/-- The left-ray copy rules out the D-space property. -/
theorem not_dSpace : ¬ VanDouwenDSpace Space := by
  intro h
  choose U hu hc using CodedLeftRay.locallyCountable.out
  obtain ⟨D, -, hd, he⟩ := h.of_closedEmbedding closedEmbedding_rays (fun x ↦ interior (U x))
    fun x ↦ ⟨mem_interior_iff_mem_nhds.mpr (hu x), isOpen_interior⟩
  have : DiscreteTopology D := isDiscrete_iff_discreteTopology.mp hd
  have hcD : D.Countable := countable_coe_iff.mp
    (separableSpace_iff_countable.mp (CodedLeftRay.hereditarilySeparable.out D))
  exact not_countable (countable_univ_iff.mp
    (he ▸ hcD.biUnion fun x _ ↦ (hc x).mono interior_subset))

private theorem continuous_level (n : ℕ) : Continuous (fun p : K ↦ mk (p, ↑n)) := by
  refine continuous_def.mpr fun W hw ↦ isOpen_iff_forall_mem_open.mpr fun p hp ↦ ?_
  obtain ⟨U, hu, hm, hs⟩ := hw.2.2 _ hp
  exact ⟨_, fun q hq ↦ hs ⟨hq, coe_ne_infty n⟩,
    hu.preimage (continuous_id.prodMk (continuous_const (y := (n : OnePoint ℕ)))), hm⟩

private theorem same_clopens (x y : Space) (hx : x.val.2 = ∞) (hy : y.val.2 = ∞)
    {W : Set Space} (hw : IsClopen W) (hxW : x ∈ W) : y ∈ W := by
  by_contra hyW
  obtain ⟨U, hu, hux, hs⟩ := hw.isOpen.2.2 _ hxW
  obtain ⟨V, hv, hvy, ht⟩ := hw.compl.isOpen.2.2 _ hyW
  have ho := (hu.preimage (continuous_const (y := x.val.1) |>.prodMk continuous_id)).inter
    (hv.preimage (continuous_const (y := y.val.1) |>.prodMk continuous_id))
  obtain ⟨n, hn⟩ := (denseRange_coe (X := ℕ)).exists_mem_open ho
    ⟨∞, by simpa [← hx] using hux, by simpa [← hy] using hvy⟩
  have hf := hw.preimage (continuous_level n)
  have he := hf.eq_univ ⟨x.val.1, hs ⟨hn.1, coe_ne_infty n⟩⟩
  exact ht (a := mk (y.val.1, ↑n)) ⟨hn.2, coe_ne_infty n⟩ (he.symm.subset (mem_univ y.val.1))

private theorem component_misses_levels (x : Space) (hx : x.val.2 = ∞) :
    Disjoint (connectedComponent x) levels := by
  refine disjoint_left.mpr fun y hy hn ↦ ?_
  obtain ⟨n, he⟩ := ne_infty_iff_exists.mp hn
  have ho : IsOpen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
    simpa only [image_singleton] using
      (isOpen_image_coe.mpr (isOpen_discrete ({n} : Set ℕ)))
  have hc : IsClopen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) := ⟨isClosed_singleton, ho⟩
  exact (hc.compl.preimage continuous_val.snd).connectedComponent_subset
    (x := x) (show x.val.2 ≠ (n : OnePoint ℕ) from hx ▸ infty_ne_coe n) hy he.symm

/-- No clopen set separates the two copies, but their components are disjoint. -/
theorem not_connectedQuasicomponents : ¬ ConnectedQuasicomponents Space := by
  intro h
  let z := RadialInterval.toRI 0
  let a := Classical.arbitrary CodedLeftRay.Space
  have hy : rays a ∉ range plane := fun ⟨x, e⟩ ↦ plane_ne_rays x a e
  have hn : rays a ∉ connectedComponent (plane z) := by
    intro ha
    have hu : IsOpen (range plane ∪ levels) := by
      apply open_of_levels _ _ subset_union_right
      · rw [eq_univ_of_forall (s := plane ⁻¹' (range plane ∪ levels))
          (fun x ↦ Or.inl (mem_range_self x))]
        exact isOpen_univ
      · rw [eq_empty_of_forall_notMem (s := rays ⁻¹' (range plane ∪ levels))
          (fun b ↦ not_or.mpr ⟨fun ⟨x, e⟩ ↦ plane_ne_rays x b e, fun h ↦ h rfl⟩)]
        exact isOpen_empty
    obtain ⟨w, hw, hw', hw''⟩ := isPreconnected_connectedComponent _ _ hu
      closedEmbedding_plane.isClosed_range.isOpen_compl
      (fun p _ ↦ (em (p ∈ range plane)).imp_left Or.inl)
      ⟨plane z, mem_connectedComponent, Or.inl (mem_range_self z)⟩ ⟨rays a, ha, hy⟩
    exact disjoint_left.mp (component_misses_levels (plane z) rfl) hw
      (hw'.resolve_left hw'')
  obtain ⟨W, hw, hx, hy⟩ := h.out hn
  exact hy (same_clopens _ _ rfl rfl hw hx)

/-- The radial copy is connected and paracompact, yet contains a closed discrete line. -/
theorem not_locallyLindelof : ¬ LocallyLindelofSpace Space := by
  intro h
  have : LocallyLindelofSpace RadialInterval :=
    LocallyLindelofSpace.of_closedEmbedding closedEmbedding_plane
  have : ParaLindelofSpace RadialInterval := para_of_paracompact
  have : LindelofSpace RadialInterval := LocallyLindelofSpace.lindelof_of_connected
  obtain ⟨s, hs, hd, hc⟩ := RadialInterval.exists_closed_discrete_continuum_le
  exact Cardinal.aleph0_lt_continuum.not_ge (hc.trans
    (Cardinal.le_aleph0_iff_set_countable.mpr (hs.isLindelof.countable_of_isDiscrete hd)))

private theorem ordinary_open {W : Set Space} (hw : IsOpen W) (hn : W.Nonempty) :
    ∃ U : Set (K × OnePoint ℕ), IsOpen U ∧ U.Nonempty ∧ val ⁻¹' U ⊆ W := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨n, hn⟩ := meet_levels x hw hx
  obtain ⟨V, hv, hm, hs⟩ := hw.2.2 _ hn
  exact ⟨V ∩ Prod.snd ⁻¹' {∞}ᶜ, hv.inter (isClosed_infty.isOpen_compl.preimage continuous_snd),
    ⟨_, hm, coe_ne_infty n⟩, hs⟩

/-- A countable π-base of the product is still a π-base. -/
theorem countablePiWeight : CountablePiWeight Space := by
  have := secondCountable_product
  obtain ⟨B, ⟨hb, hr⟩, hc⟩ :=
    (CountablePiWeight.of_second (X := K × OnePoint ℕ)).out
  refine ⟨_, ⟨?_, ?_⟩, hc.image (preimage val)⟩
  · rintro _ ⟨U, hu, rfl⟩
    obtain ⟨x, hx⟩ := (hb _ hu).2
    exact ⟨(hb _ hu).1.preimage continuous_val, mk x, hx⟩
  · intro W hw hn
    obtain ⟨U, hu, hm, hs⟩ := ordinary_open hw hn
    obtain ⟨V, hv, ht⟩ := hr U hu hm
    exact ⟨_, mem_image_of_mem _ hv, (preimage_mono ht).trans hs⟩

/-- Shrink a product open set inside the given open set. -/
theorem quasiRegular : QuasiRegularSpace Space := by
  intro W hw hn
  obtain ⟨U, hu, hm, hs⟩ := ordinary_open hw hn
  obtain ⟨V, hv, ⟨x, hx⟩, ht⟩ := QuasiRegularSpace.of_regular U hu hm
  exact ⟨_, hv.preimage continuous_val, ⟨mk x, hx⟩,
    (continuous_val.closure_preimage_subset V).trans ((preimage_mono ht).trans hs)⟩

end TopologyByExample.RefinedLimitLevel
