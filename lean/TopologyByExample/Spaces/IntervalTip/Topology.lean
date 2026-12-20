/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IntervalTip.Base
public import TopologyByExample.Theorems.Connectedness
public import Mathlib.Topology.Sober
public import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Local topology of the ray with an open interval

The original long ray and the extra interval are open Hausdorff pieces.
They suffice for the Baire property and the absence of isolated points.
A connected neighbourhood on the closed ray lifts to a connected neighbourhood
at each point of its image under the section.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace Filter
open scoped OnePoint

namespace TopologyByExample.IntervalTip

open Space

instance : T0Space Space := by
  refine (t0Space_iff_inseparable _).mpr ?_
  rintro (x | t) (y | u) h
  · exact congrArg base ((closed_base.isInducing.inseparable_iff.mp h).eq)
  · obtain ⟨_, he⟩ := h.specializes.mem_open open_tip.isOpen_range (mem_range_self u)
    contradiction
  · obtain ⟨_, he⟩ := h.specializes'.mem_open open_tip.isOpen_range (mem_range_self t)
    contradiction
  · exact congrArg tip ((open_tip.isInducing.inseparable_iff.mp h).eq)

instance : QuasiSober Space := by
  constructor
  intro S h hc
  by_cases hu : (S ∩ range tip).Nonempty
  · obtain ⟨_, ht, t, rfl⟩ := hu
    refine ⟨tip t, (isGenericPoint_iff_forall_closed hc ht).mpr ?_⟩
    intro Z hz htz
    refine (subset_closure_inter_of_isPreirreducible_of_isOpen h.2
      open_tip.isOpen_range ⟨tip t, ht, mem_range_self t⟩).trans (closure_minimal ?_ hz)
    rintro _ ⟨hs, u, rfl⟩
    have he : u = t := (h.2.preimage open_tip).subsingleton hs ht
    exact he.symm ▸ htz
  · have hb (x : Space) (hx : x ∈ S) : base (proj x) = x := by
      cases x with
      | base => rfl
      | tip t => exact (hu ⟨_, hx, mem_range_self t⟩).elim
    obtain ⟨x, hx⟩ := h.1
    refine ⟨x, (isGenericPoint_iff_forall_closed hc hx).mpr ?_⟩
    intro Z _ hxz y hy
    have he : proj y = proj x := (h.2.image proj continuous_proj.continuousOn).subsingleton
      (mem_image_of_mem _ hy) (mem_image_of_mem _ hx)
    rwa [← hb y hy, he, hb x hx]

private theorem connected_preimage {S : Set (OnePoint LongRay)} (h : IsConnected S) :
    IsConnected (proj ⁻¹' S) := by
  obtain ⟨x, hx⟩ := h.1
  refine ⟨⟨base x, hx⟩, isPreconnected_closed_iff.mpr ?_⟩
  rintro A B ha hb hab ⟨a, has, ha'⟩ ⟨b, hbs, hb'⟩
  obtain ⟨y, hy, hya, hyb⟩ := isPreconnected_closed_iff.mp h.2 _ _
    (ha.preimage continuous_base) (hb.preimage continuous_base)
    (fun z hz ↦ hab (a := base z) hz)
    ⟨proj a, has, (specializes_proj a).mem_closed ha ha'⟩
    ⟨proj b, hbs, (specializes_proj b).mem_closed hb hb'⟩
  exact ⟨base y, hy, hya, hyb⟩

instance : ConnectedSpace Space where
  isPreconnected_univ := (connected_preimage isConnected_univ).2
  toNonempty := ⟨tip 0⟩

/-- A lift of a subset of the ray contained in the trace of an open set remains inside it. -/
theorem proj_preimage_subset {S : Set (OnePoint LongRay)} {U : Set Space}
    (hu : IsOpen U) (hs : S ⊆ base ⁻¹' U) : proj ⁻¹' S ⊆ U :=
  fun x hx ↦ (specializes_proj x).mem_open hu (hs hx)

instance : LocallyConnectedSpace Space := by
  have : LocallyConnectedSpace (OnePoint LongRay) :=
    locallyConnectedSpace_of_exists_linearOrder ClosedLongRay.linearlyOrderable
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr ?_
  rintro (x | t) U hu
  · obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨V, hv, hov, hxv, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
      this x _ ((ho.preimage continuous_base).mem_nhds hx)
    exact ⟨_, (proj_preimage_subset ho hv).trans hw, hov.preimage continuous_proj,
      hxv, connected_preimage hc⟩
  · have hi : LocallyConnectedSpace unitInterval :=
      locallyConnectedSpace_of_exists_linearOrder ⟨inferInstance, inferInstance⟩
    obtain ⟨V, hv, hov, hxv, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
      hi t _
      (continuous_tip.continuousAt.preimage_mem_nhds hu)
    exact ⟨_, image_subset_iff.mpr hv, open_tip.isOpenMap _ hov,
      mem_image_of_mem _ hxv, hc.image tip continuous_tip.continuousOn⟩

/-- The long ray without its endpoint is an open chart. -/
theorem open_ray : IsOpenEmbedding (fun x : LongRay ↦ base (x : OnePoint LongRay)) := by
  refine ⟨closed_base.isEmbedding.comp OnePoint.isOpenEmbedding_coe.isEmbedding, ?_⟩
  have he : range (fun x : LongRay ↦ base (x : OnePoint LongRay)) =
      proj ⁻¹' range ((↑) : LongRay → OnePoint LongRay) := by
    ext x
    constructor
    · rintro ⟨y, rfl⟩
      exact mem_range_self y
    · cases x with
      | base x =>
        rintro ⟨y, rfl⟩
        exact mem_range_self y
      | tip =>
        rintro ⟨y, hy⟩
        exact (OnePoint.coe_ne_infty y hy).elim
  rw [he]
  exact OnePoint.isOpen_range_coe.preimage continuous_proj

private theorem chart {Y : Type} [TopologicalSpace Y] [BaireSpace Y]
    {e : Y → Space} (he : IsOpenEmbedding e) (f : ℕ → Set Space)
    (ho : ∀ n, IsOpen (f n)) (hd : ∀ n, Dense (f n))
    {U : Set Space} (hu : IsOpen U) (hne : (e ⁻¹' U).Nonempty) :
    (U ∩ ⋂ n, f n).Nonempty := by
  have h : Dense (⋂ n, e ⁻¹' f n) := dense_iInter_of_isOpen_nat
    (fun n ↦ (ho n).preimage he.continuous) (fun n ↦ (hd n).preimage he.isOpenMap)
  obtain ⟨y, hy, h'⟩ := h.inter_open_nonempty _ (hu.preimage he.continuous) hne
  exact ⟨e y, hy, mem_iInter.mpr fun n ↦ mem_iInter.mp h' n⟩

instance : BaireSpace Space := by
  refine ⟨fun f ho hd ↦ dense_iff_inter_open.mpr ?_⟩
  rintro U hu ⟨_ | t, hx⟩
  · obtain ⟨_, hy, y, rfl⟩ := (OnePoint.denseRange_coe (X := LongRay)).inter_open_nonempty
      _ (hu.preimage continuous_base) ⟨_, hx⟩
    exact chart open_ray f ho hd hu ⟨y, hy⟩
  · exact chart open_tip f ho hd hu ⟨t, hx⟩

private theorem no_singleton {Y : Type} [TopologicalSpace Y] [ConnectedSpace Y]
    [Nontrivial Y] [T1Space Y] {f : Y → Space} (hf : IsEmbedding f) (x : Y) :
    ¬IsOpen ({f x} : Set Space) := by
  intro ho
  have he : f ⁻¹' {f x} = {x} := by
    ext y
    exact hf.injective.eq_iff
  have h : IsClopen ({x} : Set Y) :=
    ⟨isClosed_singleton, he ▸ ho.preimage hf.continuous⟩
  exact (isClopen_iff.mp h).elim (singleton_nonempty x).ne_empty (singleton_ne_univ x)

/-- Neither piece can have an isolated point. -/
theorem no_isolated : ¬HasIsolatedPoint Space := by
  rintro ⟨⟨x | t, ho⟩⟩
  · exact no_singleton closed_base.isEmbedding x ho
  · exact no_singleton open_tip.isEmbedding t ho

end TopologyByExample.IntervalTip
