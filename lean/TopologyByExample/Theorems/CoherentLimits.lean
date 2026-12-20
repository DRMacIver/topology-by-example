/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryCore
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace

/-!
# Common upper bounds of simultaneous limits

The weak Hausdorff condition of Keimel and Lawson is expressed using closed
relations on the square. In conjunction with compactness of intersections of
principal upper sets this detects directedness of all ultrafilter limit sets.
For compactly generated squares we test those relations on locally compact
sources, adapting the sequential argument of Zhengmao He, arXiv:2609.27775,
Theorem 4.1.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Pairs of points with a common upper bound in `C` in the specialization preorder. -/
@[expose] def upperPairs (C : Set X) : Set (X × X) :=
  {p | ∃ z ∈ C, SpecLE p.1 z ∧ SpecLE p.2 z}

/-- The weak Hausdorff condition of Keimel and Lawson, in closed-relation form. -/
@[expose] def KeimelLawsonSpace (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ C : Set X, IsClosed C → IsClosed (upperPairs C)

/-- Any two limits of the same ultrafilter have a common upper bound among its limits. -/
@[expose] def DirectedUltrafilterLimits (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ (f : Ultrafilter X) (x y : X), f.toFilter ≤ 𝓝 x → f.toFilter ≤ 𝓝 y →
    ∃ z : X, f.toFilter ≤ 𝓝 z ∧ SpecLE x z ∧ SpecLE y z

/-- A compact set containing no cluster point misses some closed filter member. -/
theorem exists_closed_mem_disjoint_of_no_clusterPt {K : Set X} (hk : IsCompact K)
    (f : Filter X) (h : ∀ z ∈ K, ¬ClusterPt z f) : ∃ C ∈ f, IsClosed C ∧ Disjoint C K := by
  have hd := hk.disjoint_nhdsSet_left.mpr fun z hz ↦
    not_not.mp (clusterPt_iff_not_disjoint.not.mp (h z hz))
  obtain ⟨U, ⟨ho, hs⟩, hm⟩ := (hasBasis_nhdsSet _).disjoint_iff_left.mp hd
  exact ⟨Uᶜ, hm, ho.isClosed_compl, disjoint_left.mpr fun _ hu hz ↦ hu (hs hz)⟩

/-- Directed ultrafilter limit sets imply coherence, without separation hypotheses. -/
theorem DirectedUltrafilterLimits.coherentSpace (h : DirectedUltrafilterLimits X) :
    CoherentSpace X where
  isCompact_inter K L hk sk hl sl := by
    refine isCompact_iff_ultrafilter_le_nhds'.mpr fun f hf ↦ ?_
    obtain ⟨x, hx, hfx⟩ := hk.ultrafilter_le_nhds' f (mem_of_superset hf inter_subset_left)
    obtain ⟨y, hy, hfy⟩ := hl.ultrafilter_le_nhds' f (mem_of_superset hf inter_subset_right)
    obtain ⟨z, hz, hxz, hyz⟩ := h f x y hfx hfy
    exact ⟨z, ⟨isSaturated_iff_forall_specLE.mp sk x hx z hxz,
      isSaturated_iff_forall_specLE.mp sl y hy z hyz⟩, hz⟩

/-- Closing the relation on the square by pushing ultrafilters to upper bounds. -/
theorem DirectedUltrafilterLimits.keimelLawsonSpace (h : DirectedUltrafilterLimits X) :
    KeimelLawsonSpace X := by
  intro C hc
  refine isClosed_iff_ultrafilter.mpr fun p f hp hf ↦ ?_
  have : Nonempty X := ⟨p.1⟩
  choose! z hz using (show ∀ q ∈ upperPairs C, ∃ z ∈ C, SpecLE q.1 z ∧ SpecLE q.2 z from
    fun _ hq ↦ hq)
  have limit (g : X × X → X) (hg : Continuous g)
      (hgz : ∀ q ∈ upperPairs C, SpecLE (g q) (z q)) :
      (f.map z).toFilter ≤ 𝓝 (g p) := by
    intro U hu
    obtain ⟨V, hv, ho, hvp⟩ := mem_nhds_iff.mp hu
    apply Ultrafilter.mem_map.mpr
    refine mem_of_superset (inter_mem hf (hp ((ho.preimage hg).mem_nhds hvp))) ?_
    exact fun q hq ↦ hv (specLE_iff_forall_isOpen.mp (hgz q hq.1) V ho hq.2)
  obtain ⟨w, hw, hl, hr⟩ := h (f.map z) p.1 p.2
    (limit Prod.fst continuous_fst fun q hq ↦ (hz q hq).2.1)
    (limit Prod.snd continuous_snd fun q hq ↦ (hz q hq).2.2)
  exact ⟨w, isClosed_iff_ultrafilter.mp hc w (f.map z) hw
    (Ultrafilter.mem_map.mpr (mem_of_superset hf fun q hq ↦ (hz q hq).1)), hl, hr⟩

/-- In the presence of closed upper-bound relations it suffices to test coherence
on principal upper sets. -/
theorem KeimelLawsonSpace.directedUltrafilterLimits (h : KeimelLawsonSpace X)
    (hk : ∀ x y : X, IsCompact (saturation {x} ∩ saturation {y})) :
    DirectedUltrafilterLimits X := by
  intro f x y hx hy
  by_contra! hbad
  obtain ⟨C, hc, hcl, hd⟩ := exists_closed_mem_disjoint_of_no_clusterPt (hk x y) f (by
    intro z hz hlim
    rw [saturation_singleton_eq, saturation_singleton_eq] at hz
    exact hbad z (Ultrafilter.clusterPt_iff.mp hlim) hz.1 hz.2)
  have hm : (x, y) ∈ upperPairs C := by
    let d := fun z : X ↦ (z, z)
    refine isClosed_iff_ultrafilter.mp (h C hcl) _ (f.map d)
      (Tendsto.prodMk_nhds (tendsto_id'.mpr hx) (tendsto_id'.mpr hy)) ?_
    exact Ultrafilter.mem_map.mpr (mem_of_superset hc fun z hz ↦
      ⟨z, hz, specLE_refl _, specLE_refl _⟩)
  obtain ⟨z, hz, hzx, hzy⟩ := hm
  apply disjoint_left.mp hd hz
  rw [saturation_singleton_eq, saturation_singleton_eq]
  exact ⟨hzx, hzy⟩

/-- Directedness of ultrafilter limits splits into a compactness condition and
a separation condition. -/
theorem directedUltrafilterLimits_iff :
    DirectedUltrafilterLimits X ↔ CoherentSpace X ∧ KeimelLawsonSpace X :=
  ⟨fun h ↦ ⟨h.coherentSpace, h.keimelLawsonSpace⟩, fun ⟨_, h⟩ ↦
    h.directedUltrafilterLimits fun x y ↦ CoherentSpace.isCompact_inter _ _
      (isCompact_saturation_singleton x) (isSaturated_saturation _)
      (isCompact_saturation_singleton y) (isSaturated_saturation _)⟩

/-- In a d-space, directedness gives a greatest limit whenever there is a limit. -/
theorem DirectedUltrafilterLimits.greatestLimit [DSpace X] (h : DirectedUltrafilterLimits X)
    (f : Ultrafilter X) {x : X} (hx : f.toFilter ≤ 𝓝 x) :
    ∃ z : X, f.toFilter ≤ 𝓝 z ∧ ∀ y : X, f.toFilter ≤ 𝓝 y → SpecLE y z := by
  let D := {y | f.toFilter ≤ 𝓝 y}
  have hc : IsClosed D := by
    simpa only [Ultrafilter.clusterPt_iff, D] using
      (isClosed_setOfPred_clusterPt (f := f.toFilter))
  obtain ⟨z, hz, hm⟩ := DSpace.exists_lub_and_mem_closure D ⟨x, hx⟩
    (fun a ha b hb ↦ h f a b ha hb)
  exact ⟨z, hc.closure_subset hm, hz.1⟩

/-- Directedness passes to arbitrary products by choosing a common upper limit
in each factor. -/
theorem DirectedUltrafilterLimits.pi {ι : Type*} {A : ι → Type*}
    [∀ i, TopologicalSpace (A i)] (h : ∀ i, DirectedUltrafilterLimits (A i)) :
    DirectedUltrafilterLimits (∀ i, A i) := by
  intro f x y hx hy
  choose z hz lx ly using fun i ↦ h i (f.map (fun a : ∀ j, A j ↦ a i)) (x i) (y i)
    (((continuous_apply i).tendsto x).mono_left hx)
    (((continuous_apply i).tendsto y).mono_left hy)
  refine ⟨z, tendsto_id'.mp (tendsto_pi_nhds.mpr hz), ?_, ?_⟩
  · exact specLE_iff_specializes.mpr (specializes_pi.mpr fun i ↦
      specLE_iff_specializes.mp (lx i))
  · exact specLE_iff_specializes.mpr (specializes_pi.mpr fun i ↦
      specLE_iff_specializes.mp (ly i))

/-- A continuous idempotent binary operation returning a common upper bound
gives directed limit sets. -/
theorem directedUltrafilterLimits_of_continuous_upperBound {m : X × X → X}
    (hm : Continuous m) (hd : ∀ x, m (x, x) = x)
    (hu : ∀ x y, SpecLE x (m (x, y)) ∧ SpecLE y (m (x, y))) :
    DirectedUltrafilterLimits X := by
  intro f x y hx hy
  refine ⟨m (x, y), tendsto_id'.mp ?_, hu x y⟩
  have ht := (hm.tendsto (x, y)).comp
    (Tendsto.prodMk_nhds (tendsto_id'.mpr hx) (tendsto_id'.mpr hy))
  simpa only [Function.comp_def, hd] using ht

/-- The open-neighborhood formulation of the Keimel–Lawson condition. -/
theorem keimelLawsonSpace_iff :
    KeimelLawsonSpace X ↔ ∀ (x y : X) (O : Set X), IsOpen O →
      saturation {x} ∩ saturation {y} ⊆ O →
      ∃ U V, IsOpen U ∧ x ∈ U ∧ IsOpen V ∧ y ∈ V ∧ U ∩ V ⊆ O := by
  constructor
  · intro h x y O ho hs
    rw [saturation_singleton_eq, saturation_singleton_eq] at hs
    have hn : (x, y) ∉ upperPairs Oᶜ := by
      rintro ⟨z, hz, hx, hy⟩
      exact hz (hs ⟨hx, hy⟩)
    obtain ⟨U, V, hu, hx, hv, hy, hi⟩ := mem_nhds_prod_iff'.mp
      ((h Oᶜ ho.isClosed_compl).isOpen_compl.mem_nhds hn)
    refine ⟨U, V, hu, hx, hv, hy, fun z hz ↦ ?_⟩
    by_contra hh
    exact hi (a := (z, z)) hz ⟨z, hh, specLE_refl _, specLE_refl _⟩
  · intro h C hc
    refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_)
    rintro ⟨x, y⟩ hh
    obtain ⟨U, V, hu, hx, hv, hy, hi⟩ := h x y Cᶜ hc.isOpen_compl (by
      rw [saturation_singleton_eq, saturation_singleton_eq]
      exact fun z hz hm ↦ hh ⟨z, hm, hz.1, hz.2⟩)
    refine mem_nhds_prod_iff'.mpr ⟨U, V, hu, hx, hv, hy, ?_⟩
    rintro p hp ⟨z, hz, hzx, hzy⟩
    exact hi ⟨specLE_iff_forall_isOpen.mp hzx U hu hp.1,
      specLE_iff_forall_isOpen.mp hzy V hv hp.2⟩ hz

/-- Every closed preirreducible set is directed under the Keimel–Lawson condition. -/
theorem KeimelLawsonSpace.directedOn (h : KeimelLawsonSpace X) {C : Set X}
    (hc : IsClosed C) (hi : IsPreirreducible C) : DirectedOn SpecLE C := by
  intro x hx y hy
  by_contra hh
  have hn : (x, y) ∉ upperPairs C := hh
  obtain ⟨U, V, hu, hxu, hv, hyv, hs⟩ := mem_nhds_prod_iff'.mp
    ((h C hc).isOpen_compl.mem_nhds hn)
  obtain ⟨z, hz, hzu, hzv⟩ := hi U V hu hv ⟨x, hx, hxu⟩ ⟨y, hy, hyv⟩
  exact hs (a := (z, z)) ⟨hzu, hzv⟩ ⟨z, hz, specLE_refl _, specLE_refl _⟩

/-- Closed upper-bound relations suffice for sobriety of a d-space. -/
theorem KeimelLawsonSpace.soberSpace [DSpace X] (h : KeimelLawsonSpace X) : SoberSpace X where
  toT0Space := DSpace.t0
  sober {C} hi hc := by
    obtain ⟨z, hz, hm⟩ := DSpace.exists_lub_and_mem_closure C hi.nonempty
      (h.directedOn hc hi.isPreirreducible)
    exact ⟨z, subset_antisymm
      (closure_minimal (singleton_subset_iff.mpr (hc.closure_subset hm)) hc)
      (fun x hx ↦ hz.1 x hx)⟩

/-- Every locally compact source detects the upper-bound relation of a closed
set in a coherent well-filtered target as closed. -/
theorem isClosed_preimage_upperPairs [CoherentSpace X] [WellFilteredSpace X]
    [LocallyCompactSpace Y] {f : Y → X × X} (hf : Continuous f) {C : Set X} (hc : IsClosed C) :
    IsClosed (f ⁻¹' upperPairs C) := by
  refine isClosed_of_closure_subset fun p hp ↦ ?_
  let F := fun y ↦ (f y).1
  let G := fun y ↦ (f y).2
  let N := {B : Set Y | B ∈ 𝓝 p ∧ IsCompact B}
  let K := fun B ↦ saturation (F '' B) ∩ saturation (G '' B)
  have hn : (K '' N).Nonempty := by
    obtain ⟨B, hb, _, hk⟩ := local_compact_nhds (univ_mem (f := 𝓝 p))
    exact ⟨K B, B, ⟨hb, hk⟩, rfl⟩
  have hm : Monotone K := by
    intro A B hab z hz
    exact ⟨fun U hu ↦ hz.1 U ⟨hu.1, (image_mono hab).trans hu.2⟩,
      fun U hu ↦ hz.2 U ⟨hu.1, (image_mono hab).trans hu.2⟩⟩
  have hd : DirectedOn (· ⊇ ·) (K '' N) := by
    rintro _ ⟨A, ha, rfl⟩ _ ⟨B, hb, rfl⟩
    obtain ⟨D, hd, hs, hk⟩ := local_compact_nhds (inter_mem ha.1 hb.1)
    exact ⟨K D, ⟨D, ⟨hd, hk⟩, rfl⟩,
      hm (hs.trans inter_subset_left), hm (hs.trans inter_subset_right)⟩
  have hk : ∀ L ∈ K '' N, IsCompact L ∧ IsSaturated L := by
    rintro _ ⟨B, hb, rfl⟩
    exact ⟨CoherentSpace.isCompact_inter _ _
      (IsCompact.saturation (hb.2.image hf.fst)) (isSaturated_saturation _)
      (IsCompact.saturation (hb.2.image hf.snd)) (isSaturated_saturation _),
      (isSaturated_saturation _).inter (isSaturated_saturation _)⟩
  have hnsub : ¬ (⋂₀ (K '' N) ⊆ Cᶜ) := by
    intro hs
    obtain ⟨_, ⟨B, hb, rfl⟩, h⟩ := WellFilteredSpace.exists_subset_of_sInter_subset
      _ hn hd hk Cᶜ hc.isOpen_compl hs
    obtain ⟨b, hbb, z, hz, hl, hr⟩ := mem_closure_iff_nhds.mp hp B hb.1
    exact h ⟨mem_saturation_iff.mpr ⟨_, mem_image_of_mem F hbb, hl⟩,
      mem_saturation_iff.mpr ⟨_, mem_image_of_mem G hbb, hr⟩⟩ hz
  obtain ⟨z, hzk, hz⟩ := not_subset.mp hnsub
  have le (g : Y → X) (hg : Continuous g)
      (hl : ∀ B ∈ N, z ∈ saturation (g '' B)) : SpecLE (g p) z := by
    by_contra hbad
    obtain ⟨B, hb, hs, hbc⟩ := local_compact_nhds
      ((isClosed_closure (s := {z})).isOpen_compl.preimage hg |>.mem_nhds hbad)
    obtain ⟨_, ⟨b, hbb, rfl⟩, hle⟩ := mem_saturation_iff.mp (hl B ⟨hb, hbc⟩)
    exact hs hbb hle
  exact ⟨z, not_not.mp hz, le F hf.fst fun B hb ↦ (hzk _ ⟨B, hb, rfl⟩).1,
    le G hf.snd fun B hb ↦ (hzk _ ⟨B, hb, rfl⟩).2⟩

/-- Compact generation of the square suffices for closed upper-bound relations in
a coherent well-filtered space. -/
theorem keimelLawsonSpace_of_compactlyGenerated_sq [CoherentSpace X] [WellFilteredSpace X]
    [CompactlyGeneratedSpace (X × X)] : KeimelLawsonSpace X :=
  fun _ hc ↦ CompactlyGeneratedSpace.isClosed' fun _ _ _ _ _ hf ↦
    isClosed_preimage_upperPairs hf hc

/-- A coherent well-filtered T₀ space with compactly generated square is sober. -/
theorem soberSpace_of_compactlyGenerated_sq [T0Space X] [CoherentSpace X] [WellFilteredSpace X]
    [CompactlyGeneratedSpace (X × X)] : SoberSpace X := by
  let : DSpace X := dSpace_of_wellFilteredSpace
  exact keimelLawsonSpace_of_compactlyGenerated_sq.soberSpace

end TopologyByExample
