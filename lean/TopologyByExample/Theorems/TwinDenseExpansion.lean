/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Connectedness
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Declaring two disjoint dense sets open

Let `D₀` and `D₁` be disjoint dense sets in a space `X` whose union has dense complement.
Refine the topology of `X` by declaring `D₀` and `D₁` open. Every point outside `D₀ ∪ D₁` keeps
its old neighbourhoods. The refinement has the same continuous maps to regular spaces, and it is
semiregular when `X` is, but it is never regular unless `X` is empty. If `X` is metrizable then
the refinement is metacompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

private theorem mem_of_mem_closure_of_tendsto {A B : Type*} [TopologicalSpace A]
    [TopologicalSpace B] {g : A → B} {S : Set A} {M : Set B} {a : A} {b : B}
    (ha : a ∈ closure S) (hg : Tendsto g (𝓝 a) (𝓝 b)) (hM : IsClosed M)
    (hS : ∀ z ∈ S, g z ∈ M) : b ∈ M := by
  have := mem_closure_iff_nhdsWithin_neBot.1 ha
  exact hM.mem_of_tendsto (hg.mono_left nhdsWithin_le_nhds) (eventually_mem_nhdsWithin.mono hS)

/-- Two disjoint dense sets whose union has dense complement. -/
structure TwinDense (X : Type*) [TopologicalSpace X] where
  /-- The two dense sets. -/
  part : Bool → Set X
  disjoint : Disjoint (part false) (part true)
  dense_part : ∀ i, Dense (part i)
  dense_rest : Dense (⋃ i, part i)ᶜ

namespace TwinDense

variable {X : Type*} [TopologicalSpace X] (D : TwinDense X)

/-- The refinement of `X` in which both dense sets are open. -/
def Space (_ : TwinDense X) := X

/-- The identity map onto the original space. -/
def forget : D.Space ≃ X := Equiv.refl _

instance : TopologicalSpace D.Space :=
  induced D.forget (‹TopologicalSpace X› ⊓ generateFrom (range D.part))

/-- The largest set whose trace is a neighbourhood of `x` in the refinement. -/
def star (x : X) : Set X := ⋂ i, {y | x ∈ D.part i → y ∈ D.part i}

theorem nhds_eq (x : D.Space) :
    𝓝 x = comap D.forget (𝓝 (D.forget x) ⊓ 𝓟 (D.star (D.forget x))) := by
  refine (@nhds_induced _ _ (‹TopologicalSpace X› ⊓ generateFrom (range D.part))
    D.forget x).trans (congrArg _ ?_)
  refine (@nhds_inf X ‹TopologicalSpace X› (generateFrom (range D.part)) _).trans
    (congrArg _ ?_)
  rw [nhds_generateFrom]
  refine le_antisymm (le_principal_iff.2 ?_) (le_iInf₂ fun s hs ↦ ?_)
  · refine iInter_mem.2 fun i ↦ ?_
    by_cases hi : x ∈ D.part i
    · exact mem_of_superset (mem_iInf_of_mem (D.part i) <|
        mem_iInf_of_mem ⟨hi, i, rfl⟩ (mem_principal_self _)) fun y hy _ ↦ hy
    · exact univ_mem' fun y h ↦ (hi h).elim
  · obtain ⟨hx, i, rfl⟩ := hs
    exact principal_mono.2 fun y hy ↦ mem_iInter.1 hy i hx

theorem mem_nhds_iff {x : D.Space} {s : Set D.Space} :
    s ∈ 𝓝 x ↔ ∃ U : Set X, IsOpen U ∧ D.forget x ∈ U ∧
      ∀ y, D.forget y ∈ U → D.forget y ∈ D.star (D.forget x) → y ∈ s := by
  rw [nhds_eq, mem_comap]
  constructor
  · rintro ⟨t, ht, hts⟩
    obtain ⟨U, hU, hUt⟩ := mem_inf_principal.1 ht |> _root_.mem_nhds_iff.1
      |> fun ⟨U, hUt, hU, hx⟩ ↦ (⟨U, ⟨hU, hx⟩, hUt⟩ : ∃ U, (IsOpen U ∧ D.forget x ∈ U) ∧ U ⊆ _)
    exact ⟨U, hU.1, hU.2, fun y hy hs ↦ hts (hUt hy hs)⟩
  · rintro ⟨U, hU, hx, hs⟩
    exact ⟨U ∩ D.star (D.forget x), inter_mem_inf (hU.mem_nhds hx) (mem_principal_self _),
      fun y hy ↦ hs y hy.1 hy.2⟩

theorem mem_star_part {i : Bool} {x y : X} (hx : x ∈ D.part i) :
    y ∈ D.star x ↔ y ∈ D.part i := by
  refine ⟨fun h ↦ mem_iInter.1 h i hx, fun h ↦ mem_iInter.2 fun j hj ↦ ?_⟩
  have : i = j := by
    by_contra hij
    cases i <;> cases j
    · exact hij rfl
    · exact disjoint_left.1 D.disjoint hx hj
    · exact disjoint_left.1 D.disjoint hj hx
    · exact hij rfl
  exact this ▸ h

theorem mem_star_rest {x : X} (hx : x ∉ ⋃ i, D.part i) (y : X) : y ∈ D.star x :=
  mem_iInter.2 fun i hi ↦ (hx (mem_iUnion.2 ⟨i, hi⟩)).elim

theorem continuous_forget : Continuous D.forget :=
  continuous_iff_le_induced.2 (induced_mono inf_le_left)

theorem isOpen_part (i : Bool) : IsOpen (D.forget ⁻¹' D.part i) :=
  isOpen_iff_mem_nhds.2 fun _ hx ↦ D.mem_nhds_iff.2 ⟨univ, isOpen_univ, mem_univ _,
    fun _ _ hy ↦ mem_iInter.1 hy i hx⟩

theorem isClosed_rest : IsClosed (D.forget ⁻¹' (⋃ i, D.part i)ᶜ) := by
  rw [preimage_compl, isClosed_compl_iff, preimage_iUnion]
  exact isOpen_iUnion D.isOpen_part

/-- Each dense part meets every nonempty open set of the original space near a point of the
refinement which is in that part or outside both. -/
theorem mem_closure_part {i : Bool} {U : Set X} {y : D.Space} (hU : IsOpen U)
    (hyU : D.forget y ∈ U) (hy : ∀ j ≠ i, D.forget y ∉ D.part j) :
    y ∈ closure (D.forget ⁻¹' (U ∩ D.part i)) := by
  refine mem_closure_iff_nhds.2 fun s hs ↦ ?_
  obtain ⟨V, hV, hyV, hVs⟩ := D.mem_nhds_iff.1 hs
  obtain ⟨z, hz, hzi⟩ := (D.dense_part i).inter_open_nonempty (V ∩ U) (hV.inter hU) ⟨_, hyV, hyU⟩
  refine ⟨D.forget.symm z, hVs _ hz.1 (mem_iInter.2 fun j hj ↦ ?_), hz.2, hzi⟩
  by_cases hij : j = i
  · exact hij ▸ hzi
  · exact (hy j hij hj).elim

/-- On open sets of the original space, continuity into a regular space is unchanged. -/
theorem continuousOn_iff {Y : Type*} [TopologicalSpace Y] [RegularSpace Y] {f : X → Y}
    {U : Set X} (hU : IsOpen U) :
    ContinuousOn (f ∘ D.forget) (D.forget ⁻¹' U) ↔ ContinuousOn f U := by
  refine ⟨fun hf x hxU ↦ ?_, fun hf ↦ hf.comp D.continuous_forget.continuousOn fun _ h ↦ h⟩
  have hUo : IsOpen (D.forget ⁻¹' U) := hU.preimage D.continuous_forget
  have hfx : ∀ y ∈ U, Tendsto (f ∘ D.forget) (𝓝 (D.forget.symm y)) (𝓝 (f y)) :=
    fun y hy ↦ (hf.continuousAt (hUo.mem_nhds hy)).tendsto
  refine ContinuousAt.continuousWithinAt ?_
  refine ((closed_nhds_basis (f x)).tendsto_right_iff).2 fun N hN ↦ ?_
  obtain ⟨M, ⟨hMn, hMc⟩, hMN⟩ := (closed_nhds_basis (f x)).mem_iff.1
    (interior_mem_nhds.2 hN.1)
  -- `f` maps the trace of a neighbourhood of `x` on some part into `M`.
  obtain ⟨V, hV, hxV, hVM⟩ := D.mem_nhds_iff.1 (hfx x hxU hMn)
  obtain ⟨i, hi⟩ : ∃ i, ∀ y ∈ V ∩ U, y ∈ D.part i → f y ∈ M := by
    by_cases hx : x ∈ ⋃ i, D.part i
    · obtain ⟨i, hi⟩ := mem_iUnion.1 hx
      exact ⟨i, fun y hy hyi ↦ hVM (D.forget.symm y) hy.1 ((D.mem_star_part hi).2 hyi)⟩
    · exact ⟨true, fun y hy _ ↦ hVM (D.forget.symm y) hy.1 (D.mem_star_rest hx _)⟩
  have hO : IsOpen (V ∩ U) := hV.inter hU
  -- By density the same holds at every point outside the other part.
  have key : ∀ y ∈ V ∩ U, (∀ j ≠ i, y ∉ D.part j) → f y ∈ M := fun y hy hyj ↦ by
    have hc := D.mem_closure_part (y := D.forget.symm y) hO hy hyj
    exact mem_of_mem_closure_of_tendsto hc (hfx y hy.2) hMc fun z hz ↦ hi _ hz.1 hz.2
  refine mem_of_superset (hO.mem_nhds ⟨hxV, hxU⟩) fun y hy ↦ hN.2.closure_subset ?_
  refine mem_closure_iff_nhds.2 fun T hT ↦ ?_
  -- Near `y` there are points outside both parts, whose images lie in `M`.
  obtain ⟨T', ⟨hT', hT'c⟩, hTT⟩ := (closed_nhds_basis (f y)).mem_iff.1 hT
  obtain ⟨W, hW, hyW, hWT⟩ := D.mem_nhds_iff.1 (hfx y hy.2 hT')
  obtain ⟨z, hz, hzr⟩ := D.dense_rest.inter_open_nonempty (W ∩ (V ∩ U)) (hW.inter hO) ⟨y, hyW, hy⟩
  obtain ⟨j, hj⟩ : ∃ j, ∀ w ∈ W ∩ (V ∩ U), w ∈ D.part j → f w ∈ T' := by
    by_cases hx : y ∈ ⋃ i, D.part i
    · obtain ⟨j, hj⟩ := mem_iUnion.1 hx
      exact ⟨j, fun w hw hwj ↦ hWT (D.forget.symm w) hw.1 ((D.mem_star_part hj).2 hwj)⟩
    · exact ⟨true, fun w hw _ ↦ hWT (D.forget.symm w) hw.1 (D.mem_star_rest hx _)⟩
  have hzj : ∀ k, z ∉ D.part k := fun k hk ↦ hzr (mem_iUnion.2 ⟨k, hk⟩)
  have hzT : f z ∈ T' := by
    have hc := D.mem_closure_part (y := D.forget.symm z) (i := j) (hW.inter hO) hz fun k _ ↦ hzj k
    exact mem_of_mem_closure_of_tendsto hc (hfx z hz.2.2) hT'c fun w hw ↦ hj _ hw.1 hw.2
  exact ⟨f z, hTT hzT, interior_subset (hMN (key z hz.2 fun k _ ↦ hzj k))⟩

theorem continuous_iff {Y : Type*} [TopologicalSpace Y] [RegularSpace Y] {f : X → Y} :
    Continuous (f ∘ D.forget) ↔ Continuous f := by
  simpa using D.continuousOn_iff (f := f) isOpen_univ

/-- An open set of `X` is preconnected in the refinement if it is preconnected in `X`. -/
theorem isPreconnected_preimage {U : Set X} (hU : IsOpen U) (h : IsPreconnected U) :
    IsPreconnected (D.forget ⁻¹' U) := by
  refine isPreconnected_of_forall_constant fun f hf x hx y hy ↦ ?_
  exact h.constant ((D.continuousOn_iff (f := f ∘ D.forget.symm) hU).1 hf) hx hy

instance [PreconnectedSpace X] : PreconnectedSpace D.Space :=
  ⟨by simpa using D.isPreconnected_preimage isOpen_univ isPreconnected_univ⟩

instance [T2Space X] : T2Space D.Space :=
  .of_injective_continuous D.forget.injective D.continuous_forget

instance [T25Space X] : T25Space D.Space :=
  .of_injective_continuous D.forget.injective D.continuous_forget

instance [TotallySeparatedSpace X] : TotallySeparatedSpace D.Space :=
  totallySeparatedSpace_of_injective D.continuous_forget D.forget.injective

instance [FunctionallyHausdorffSpace X] : FunctionallyHausdorffSpace D.Space where
  exists_continuousMap x y hxy :=
    let ⟨f, hf⟩ := FunctionallyHausdorffSpace.exists_continuousMap (D.forget x) (D.forget y)
      (D.forget.injective.ne hxy)
    ⟨f.comp ⟨_, D.continuous_forget⟩, hf⟩

/-- Real functions on the refinement are real functions on the original space. -/
theorem pseudocompactSpace_iff : PseudocompactSpace D.Space ↔ PseudocompactSpace X := by
  refine ⟨fun h ↦ ⟨fun f ↦ ?_⟩, fun h ↦ ⟨fun f ↦ ?_⟩⟩
  · simpa [range_comp] using h.bddAbove_and_bddBelow_range (f.comp ⟨_, D.continuous_forget⟩)
  · simpa [range_comp] using
      h.bddAbove_and_bddBelow_range ⟨f ∘ D.forget.symm, D.continuous_iff.1 f.continuous⟩

theorem stronglyConnectedSpace_iff :
    StronglyConnectedSpace D.Space ↔ StronglyConnectedSpace X := by
  refine ⟨fun h ↦ ⟨fun f x y ↦ ?_⟩, fun h ↦ ⟨fun f x y ↦ ?_⟩⟩
  · exact h.apply_eq_apply (f.comp ⟨_, D.continuous_forget⟩) (D.forget.symm x)
      (D.forget.symm y)
  · exact h.apply_eq_apply ⟨f ∘ D.forget.symm, D.continuous_iff.1 f.continuous⟩ (D.forget x)
      (D.forget y)

/-- The interior of the closure of the trace of a set on one part lies in that part. -/
theorem interior_closure_part_subset (i : Bool) (U : Set X) :
    interior (closure (D.forget ⁻¹' (U ∩ D.part i))) ⊆ D.forget ⁻¹' D.part i := by
  intro y hy
  obtain ⟨V, hV, hyV, hVs⟩ := D.mem_nhds_iff.1 (mem_interior_iff_mem_nhds.1 hy)
  by_contra hyi
  have hdis : Disjoint (D.forget ⁻¹' D.part !i) (D.forget ⁻¹' (U ∩ D.part i)) := by
    refine Disjoint.preimage _ (Disjoint.mono_right inter_subset_right ?_)
    cases i
    · exact D.disjoint.symm
    · exact D.disjoint
  obtain ⟨z, hzV, hz⟩ := (D.dense_part !i).inter_open_nonempty V hV ⟨_, hyV⟩
  suffices hzc : D.forget.symm z ∈ closure (D.forget ⁻¹' (U ∩ D.part i)) by
    exact (hdis.closure_right (D.isOpen_part _)).le_bot ⟨hz, hzc⟩
  refine hVs (D.forget.symm z) hzV (mem_iInter.2 fun j hj ↦ ?_)
  by_cases hij : j = i
  · exact (hyi (hij ▸ hj)).elim
  · exact (Bool.eq_not.2 hij) ▸ hz

instance semiregularSpace [SemiregularSpace X] : SemiregularSpace D.Space := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs ▸ isOpen_interior)
    fun x s hx hs ↦ ?_⟩
  obtain ⟨V, hV, hxV, hVs⟩ := D.mem_nhds_iff.1 (hs.mem_nhds hx)
  obtain ⟨U, hU, hxU, hUV⟩ :=
    (SemiregularSpace.isTopologicalBasis (X := X)).exists_subset_of_mem_open hxV hV
  have hU : interior (closure U) = U := hU
  have hUo : IsOpen U := hU ▸ isOpen_interior
  -- A point of the interior of the closure of a trace dense in `U` lies in `U`.
  have key : ∀ T : Set D.Space, T ⊆ D.forget ⁻¹' U → IsOpen T →
      interior (closure T) ⊆ D.forget ⁻¹' U := fun T hT _ y hy ↦ by
    obtain ⟨W, hW, hyW, hWT⟩ := D.mem_nhds_iff.1 (mem_interior_iff_mem_nhds.1 hy)
    change D.forget y ∈ U
    rw [← hU]
    refine mem_interior.2 ⟨W, fun z hz ↦ ?_, hW, hyW⟩
    have hcl : ∀ w ∈ W, w ∈ D.star (D.forget y) → w ∈ closure U := fun w hw hws ↦
      closure_minimal (hT.trans (preimage_mono subset_closure))
        (isClosed_closure.preimage D.continuous_forget)
        (show D.forget.symm w ∈ closure T from hWT _ hw hws)
    obtain ⟨i, hi⟩ : ∃ i, D.part i ⊆ D.star (D.forget y) := by
      by_cases h : D.forget y ∈ ⋃ i, D.part i
      · obtain ⟨i, hi⟩ := mem_iUnion.1 h
        exact ⟨i, fun w hw ↦ (D.mem_star_part hi).2 hw⟩
      · exact ⟨true, fun w _ ↦ D.mem_star_rest h w⟩
    refine isClosed_closure.closure_subset (mem_closure_iff.2 fun O hO hzO ↦ ?_)
    obtain ⟨w, hw, hwi⟩ := (D.dense_part i).inter_open_nonempty (O ∩ W) (hO.inter hW) ⟨z, hzO, hz⟩
    exact ⟨w, hw.1, hcl w hw.2 (hi hwi)⟩
  by_cases hxD : D.forget x ∈ ⋃ i, D.part i
  · obtain ⟨i, hi⟩ := mem_iUnion.1 hxD
    have hTo : IsOpen (D.forget ⁻¹' (U ∩ D.part i)) :=
      (hUo.preimage D.continuous_forget).inter (D.isOpen_part i)
    refine ⟨D.forget ⁻¹' (U ∩ D.part i), ?_, ⟨hxU, hi⟩, fun y hy ↦
      hVs y (hUV hy.1) ((D.mem_star_part hi).2 hy.2)⟩
    exact (subset_inter (key _ (fun y hy ↦ And.left hy) hTo)
      (D.interior_closure_part_subset i U)).antisymm (interior_maximal subset_closure hTo)
  · have hTo : IsOpen (D.forget ⁻¹' U) := hUo.preimage D.continuous_forget
    exact ⟨D.forget ⁻¹' U, (key _ subset_rfl hTo).antisymm (interior_maximal subset_closure hTo),
      hxU, fun y hy ↦ hVs y (hUV hy) (D.mem_star_rest hxD _)⟩

theorem not_regularSpace [Nonempty X] : ¬RegularSpace D.Space := by
  intro _
  obtain ⟨x, hx⟩ := (D.dense_part true).nonempty
  obtain ⟨F, ⟨hF, hFc⟩, hFD⟩ := (closed_nhds_basis (D.forget.symm x)).mem_iff.1
    ((D.isOpen_part true).mem_nhds hx)
  obtain ⟨V, hV, hxV, hVF⟩ := D.mem_nhds_iff.1 hF
  obtain ⟨z, hzV, hz⟩ := D.dense_rest.inter_open_nonempty V hV ⟨_, hxV⟩
  have hzc := D.mem_closure_part (y := D.forget.symm z) (i := true) hV hzV
    fun j _ hj ↦ hz (mem_iUnion.2 ⟨j, hj⟩)
  refine hz (mem_iUnion.2 ⟨true, hFD (hFc.closure_subset (closure_mono (fun y hy ↦ ?_) hzc))⟩)
  exact hVF y hy.1 ((D.mem_star_part hx).2 hy.2)

instance [SecondCountableTopology X] : SecondCountableTopology D.Space :=
  @secondCountableTopology_induced _ _ (‹TopologicalSpace X› ⊓ generateFrom (range D.part))
    (by
      obtain ⟨b, hb, -, hb'⟩ := exists_countable_basis X
      exact @SecondCountableTopology.mk _ (_) ⟨b ∪ range D.part, hb.union (countable_range _),
        by rw [generateFrom_union, ← hb'.eq_generateFrom]⟩) D.forget

include D in
/-- A T₁ space with two disjoint dense sets has no isolated points. -/
theorem neBot_nhdsNE (x : X) : (𝓝[≠] x).NeBot := by
  refine neBot_iff.2 fun h ↦ ?_
  have hx : ∀ i, x ∈ D.part i := fun i ↦ by
    obtain ⟨y, rfl, hy⟩ := (D.dense_part i).inter_open_nonempty {x}
      ((isOpen_singleton_iff_punctured_nhds x).2 h) (singleton_nonempty x)
    exact hy
  exact disjoint_left.1 D.disjoint (hx false) (hx true)

/-- If the two dense sets are countable and `X` is a T₁ space, then the refinement is meagre in
itself. -/
theorem isMeagre_univ [T1Space X] (hc : ∀ i, (D.part i).Countable) :
    IsMeagre (univ : Set D.Space) := by
  have : T1Space D.Space :=
    t1Space_of_injective_of_continuous D.forget.injective D.continuous_forget
  have hr : IsNowhereDense (D.forget ⁻¹' (⋃ i, D.part i)ᶜ) := by
    refine D.isClosed_rest.isNowhereDense_iff.2 (eq_empty_of_forall_notMem fun y hy ↦ ?_)
    obtain ⟨V, hV, hyV, hVs⟩ := D.mem_nhds_iff.1 (mem_interior_iff_mem_nhds.1 hy)
    obtain ⟨z, hzV, hz⟩ := (D.dense_part true).inter_open_nonempty V hV ⟨_, hyV⟩
    exact hVs (D.forget.symm z) hzV (D.mem_star_rest (interior_subset hy) _)
      (mem_iUnion.2 ⟨true, hz⟩)
  have hs : ∀ y : D.Space, IsNowhereDense {y} := fun y ↦ by
    refine isClosed_singleton.isNowhereDense_iff.2 (eq_empty_of_forall_notMem fun z hz ↦ ?_)
    obtain rfl : z = y := interior_subset hz
    obtain ⟨V, hV, hyV, hVs⟩ := D.mem_nhds_iff.1 (mem_interior_iff_mem_nhds.1 hz)
    obtain ⟨i, hi⟩ : ∃ i, D.part i ⊆ D.star (D.forget z) := by
      by_cases h : D.forget z ∈ ⋃ i, D.part i
      · obtain ⟨i, hi⟩ := mem_iUnion.1 h
        exact ⟨i, fun w hw ↦ (D.mem_star_part hi).2 hw⟩
      · exact ⟨true, fun w _ ↦ D.mem_star_rest h w⟩
    have := D.neBot_nhdsNE (D.forget z)
    have hne : (V ∩ {D.forget z}ᶜ).Nonempty := by
      obtain ⟨w, hw, hw'⟩ := Filter.nonempty_of_mem
        (inter_mem_nhdsWithin {D.forget z}ᶜ (hV.mem_nhds hyV))
      exact ⟨w, hw', hw⟩
    obtain ⟨w, hw, hwi⟩ := (D.dense_part i).inter_open_nonempty _
      (hV.inter isOpen_compl_singleton) hne
    exact hw.2 (congrArg D.forget (hVs (D.forget.symm w) hw.1 (hi hwi) : D.forget.symm w = z))
  have hcount : (D.forget ⁻¹' ⋃ i, D.part i).Countable :=
    (countable_iUnion hc).preimage D.forget.injective
  have hU : (univ : Set D.Space) ⊆ (D.forget ⁻¹' (⋃ i, D.part i)ᶜ) ∪
      ⋃ y ∈ D.forget ⁻¹' ⋃ i, D.part i, {y} := fun y _ ↦ by
    by_cases h : D.forget y ∈ ⋃ i, D.part i
    · exact .inr (mem_biUnion h rfl)
    · exact .inl h
  exact (hr.isMeagre.union (isMeagre_biUnion hcount fun y _ ↦ (hs y).isMeagre)).mono hU

/-- If the two dense sets are countable and `X` is a nonempty Hausdorff Baire space, then the
refinement is not σ-compact. -/
theorem not_sigmaCompactSpace [Nonempty X] [T2Space X] [BaireSpace X]
    (hc : ∀ i, (D.part i).Countable) : ¬SigmaCompactSpace D.Space := by
  intro _
  let K : ℕ → Set X := fun n ↦
    D.forget '' (compactCovering D.Space n ∩ D.forget ⁻¹' (⋃ i, D.part i)ᶜ)
  have hK : ∀ n, IsClosed (K n) := fun n ↦
    (((isCompact_compactCovering _ n).inter_right D.isClosed_rest).image
      D.continuous_forget).isClosed
  have hcount : (⋃ i, D.part i).Countable := countable_iUnion hc
  have := hcount.to_subtype
  obtain ⟨j, hj⟩ := nonempty_interior_of_iUnion_of_closed
    (f := Sum.elim K fun x : ↥(⋃ i, D.part i) ↦ {(x : X)})
    (by rintro (n | x); exacts [hK n, isClosed_singleton]) (eq_univ_of_forall fun x ↦ by
      by_cases hx : x ∈ ⋃ i, D.part i
      · exact mem_iUnion.2 ⟨.inr ⟨x, hx⟩, rfl⟩
      · obtain ⟨n, hn⟩ := mem_iUnion.1
          (iUnion_compactCovering D.Space ▸ mem_univ (D.forget.symm x))
        exact mem_iUnion.2 ⟨.inl n, _, ⟨hn, hx⟩, rfl⟩)
  obtain ⟨n | x, y, hy⟩ := (⟨j, hj⟩ : ∃ j, (interior _).Nonempty)
  · obtain ⟨z, hz, hzi⟩ := (D.dense_part true).inter_open_nonempty _ isOpen_interior ⟨y, hy⟩
    obtain ⟨w, hw, rfl⟩ := interior_subset hz
    exact hw.2 (mem_iUnion.2 ⟨true, hzi⟩)
  · have := D.neBot_nhdsNE (x : X)
    simp only [Sum.elim_inr, interior_singleton, mem_empty_iff_false] at hy

/-- A point-finite refinement over a metrizable subspace whose relatively open sets are open in
the refinement. -/
private theorem exists_pointFinite [MetrizableSpace X] (S : Set X)
    (hS : ∀ O : Set X, IsOpen O → IsOpen (D.forget ⁻¹' (O ∩ S))) (U : Set (Set D.Space))
    (hU : ∀ x ∈ S, ∃ O : Set X, IsOpen O ∧ x ∈ O ∧ ∃ u ∈ U, D.forget ⁻¹' (O ∩ S) ⊆ u) :
    ∃ V : Set (Set D.Space), (∀ v ∈ V, IsOpen v) ∧ D.forget ⁻¹' S ⊆ ⋃₀ V ∧
      (∀ x, {v ∈ V | x ∈ v}.Finite) ∧ ∀ v ∈ V, ∃ u ∈ U, v ⊆ u := by
  let φ : Set S → Set D.Space := fun o ↦ D.forget ⁻¹' (Subtype.val '' o)
  let _ := metrizableSpaceMetric X
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := MetacompactSpace.pointFinite_refinement (X := S)
    {o | IsOpen o ∧ ∃ u ∈ U, φ o ⊆ u} (fun o ho ↦ ho.1) (eq_univ_of_forall fun x ↦ by
      obtain ⟨O, hO, hxO, u, hu, hOu⟩ := hU x x.property
      refine ⟨Subtype.val ⁻¹' O, ⟨hO.preimage continuous_subtypeVal, u, hu, ?_⟩, hxO⟩
      simpa only [φ, Subtype.image_preimage_coe, inter_comm S] using hOu)
  refine ⟨φ '' V, ?_, fun x hx ↦ ?_, fun x ↦ ?_, ?_⟩
  · rintro _ ⟨v, hv, rfl⟩
    obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 (hVo v hv)
    simpa only [φ, Subtype.image_preimage_coe, inter_comm S] using hS O hO
  · obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hV ▸ mem_univ (⟨D.forget x, hx⟩ : S))
    exact ⟨φ v, ⟨v, hv, rfl⟩, ⟨_, hxv, rfl⟩⟩
  · by_cases hx : D.forget x ∈ S
    · refine (((hVf ⟨D.forget x, hx⟩).image Subtype.val).image φ).subset ?_
      rintro _ ⟨⟨v, hv, rfl⟩, y, hy, hyx⟩
      obtain rfl : y = ⟨D.forget x, hx⟩ := Subtype.ext hyx
      exact ⟨v, ⟨⟨v, hv⟩, hy, rfl⟩, rfl⟩
    · refine finite_empty.subset ?_
      rintro _ ⟨⟨v, hv, rfl⟩, y, hy, hyx⟩
      exact hx (hyx ▸ y.property)
  · rintro _ ⟨v, hv, rfl⟩
    obtain ⟨o, ⟨-, u, hu, hou⟩, hvo⟩ := hVU v hv
    exact ⟨u, hu, (preimage_mono (image_mono hvo)).trans hou⟩

instance metacompactSpace [MetrizableSpace X] : MetacompactSpace D.Space := by
  refine ⟨fun U hUo hU ↦ ?_⟩
  let W : Set X := ⋃₀ {O | IsOpen O ∧ ∃ u ∈ U, D.forget ⁻¹' O ⊆ u}
  have hW : IsOpen W := isOpen_sUnion fun O hO ↦ hO.1
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := D.exists_pointFinite W
    (fun O hO ↦ (hO.inter hW).preimage D.continuous_forget) U fun x hx ↦ by
      obtain ⟨O, ⟨hO, u, hu, hOu⟩, hxO⟩ := hx
      exact ⟨O, hO, hxO, u, hu, (preimage_mono inter_subset_left).trans hOu⟩
  have hD (i : Bool) := D.exists_pointFinite (D.part i)
    (fun O hO ↦ (hO.preimage D.continuous_forget).inter (D.isOpen_part i)) U fun x hx ↦ by
      obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 (hU ▸ mem_univ (D.forget.symm x))
      obtain ⟨O, hO, hxO, hOu⟩ := D.mem_nhds_iff.1 ((hUo u hu).mem_nhds hxu)
      exact ⟨O, hO, hxO, u, hu, fun y hy ↦ hOu y hy.1 ((D.mem_star_part hx).2 hy.2)⟩
  choose T hTo hT hTf hTU using hD
  refine ⟨V ∪ ⋃ i, T i, ?_, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_, ?_⟩
  · rintro v (hv | hv)
    · exact hVo v hv
    · obtain ⟨i, hi⟩ := mem_iUnion.1 hv
      exact hTo i v hi
  · by_cases hx : D.forget x ∈ ⋃ i, D.part i
    · obtain ⟨i, hi⟩ := mem_iUnion.1 hx
      obtain ⟨v, hv, hxv⟩ := hT i hi
      exact ⟨v, .inr (mem_iUnion.2 ⟨i, hv⟩), hxv⟩
    · obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 (hU ▸ mem_univ x)
      obtain ⟨O, hO, hxO, hOu⟩ := D.mem_nhds_iff.1 ((hUo u hu).mem_nhds hxu)
      have hxW : D.forget x ∈ W := ⟨O, ⟨hO, u, hu, fun y hy ↦ hOu y hy (D.mem_star_rest hx _)⟩, hxO⟩
      obtain ⟨v, hv, hxv⟩ := hV hxW
      exact ⟨v, .inl hv, hxv⟩
  · refine Finite.of_finite_image (f := Subtype.val) ?_ Subtype.val_injective.injOn
    refine ((hVf x).union (finite_iUnion fun i ↦ hTf i x)).subset ?_
    rintro _ ⟨⟨v, hv | hv⟩, hxv, rfl⟩
    · exact .inl ⟨hv, hxv⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.1 hv
      exact .inr (mem_iUnion.2 ⟨i, hi, hxv⟩)
  · rintro v (hv | hv)
    · exact hVU v hv
    · obtain ⟨i, hi⟩ := mem_iUnion.1 hv
      exact hTU i v hi

end TwinDense

end TopologyByExample
