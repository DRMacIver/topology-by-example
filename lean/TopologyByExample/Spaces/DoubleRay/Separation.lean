/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleRay
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Compactness.CountablyCompact
import TopologyByExample.Theorems.SparseTwin013

/-!
# Separation in the space with two wings

Closed discrete sets lie in the base. To construct regular open neighbourhoods
we shrink the trace on the base or a wing so that its closure omits a point.
This keeps the poles out of the interior of the closure of the corresponding
band.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.DoubleRay

open Space

variable {X : Type} [TopologicalSpace X]

private theorem cap_regular [Nonempty X] (b : Bool) :
    interior (closure (cap (X := X) b)) ⊆ cap b := by
  have side {a : Bool} {x : X} (hx : wing a x ∈ interior (closure (cap b))) : a = b := by
    obtain ⟨_, ⟨y, rfl⟩, hy⟩ := mem_closure_iff.mp (interior_subset hx) _
      (wing_emb a).isOpen_range (mem_range_self x)
    exact wing_mem_cap.mp hy
  rintro (x | ⟨a, x⟩ | ⟨a, i⟩) hx
  · have hf := side ((wing_base false x).mem_open isOpen_interior hx)
    have ht := side ((wing_base true x).mem_open isOpen_interior hx)
    exact (Bool.false_ne_true (hf.trans ht.symm)).elim
  · exact wing_mem_cap.mpr (side hx)
  · apply pole_mem_cap.mpr
    exact side (x := Classical.arbitrary X)
      (cap_sub isOpen_interior hx (wing_mem_cap.mpr rfl))

private theorem band_bound {V : Set X} {y : X} (hy : y ∉ closure V) :
    interior (closure (band V)) ⊆ band (closure V) := by
  have trace {b : Bool} {x : X} (hx : wing b x ∈ interior (closure (band V))) :
      x ∈ closure V := by
    have h : x ∈ closure (wing b ⁻¹' band V) :=
      (wing_open b).preimage_closure_subset_closure_preimage
        (show wing b x ∈ closure (band V) from interior_subset hx)
    rwa [show wing b ⁻¹' band V = V by ext; simp] at h
  rintro (x | ⟨b, x⟩ | ⟨b, i⟩) hx
  · exact base_mem_band.mpr (trace ((wing_base false x).mem_open isOpen_interior hx))
  · exact wing_mem_band.mpr (trace hx)
  · exact (hy (trace (cap_sub isOpen_interior hx (wing_mem_cap.mpr rfl)))).elim

private theorem shrink [Nontrivial X] [RegularSpace X] [T1Space X]
    {U : Set X} (hu : IsOpen U) {x : X} (hx : x ∈ U) :
    ∃ V, IsOpen V ∧ x ∈ V ∧ closure V ⊆ U ∧ ∃ y, y ∉ closure V := by
  obtain ⟨y, hy⟩ := exists_ne x
  obtain ⟨V, ⟨hv, ho⟩, hs⟩ := (hasBasis_opens_closure x).mem_iff.mp
    ((hu.inter (isOpen_compl_singleton (x := y))).mem_nhds ⟨hx, hy.symm⟩)
  exact ⟨V, ho, hv, hs.trans inter_subset_left, y, fun h ↦ (hs h).2 rfl⟩

omit [TopologicalSpace X] in
private theorem cap_inter_band (b : Bool) (V : Set X) :
    cap b ∩ band V = wing b '' V := by
  ext z
  cases z <;> simp [eq_comm, and_comm]

variable (X)

/-- Small bands and their intersections with caps give regular open
neighbourhoods after taking the interior of the closure. -/
theorem semiregular [Nontrivial X] [RegularSpace X] [T1Space X] :
    SemiregularSpace (Space X) := by
  refine semiregularSpace_iff_isRegularOpen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ hr ↦ hr.isOpen) ?_)
  intro z U hz hu
  have small : ∃ W, IsOpen W ∧ z ∈ W ∧ interior (closure W) ⊆ U := by
    cases z with
    | base x =>
      obtain ⟨V, hv, hx, hs, y, hy⟩ := shrink hu.1 hz
      refine ⟨band V, band_open hv, base_mem_band.mpr hx, (band_bound hy).trans ?_⟩
      apply Subset.trans _ (band_sub hu)
      rintro (a | ⟨b, a⟩ | ⟨b, i⟩) h
      · exact base_mem_band.mpr (hs (base_mem_band.mp h))
      · exact wing_mem_band.mpr (hs (wing_mem_band.mp h))
      · exact (pole_notMem_band h).elim
    | wing b x =>
      obtain ⟨V, hv, hx, hs, y, hy⟩ := shrink (hu.2.1 b) hz
      refine ⟨cap b ∩ band V, (cap_open b).inter (band_open hv),
        ⟨wing_mem_cap.mpr rfl, wing_mem_band.mpr hx⟩, ?_⟩
      have h : cap b ∩ band (closure V) ⊆ U := by
        rw [cap_inter_band]
        exact image_subset_iff.mpr hs
      exact (subset_inter
        ((interior_mono (closure_mono inter_subset_left)).trans (cap_regular b))
        ((interior_mono (closure_mono inter_subset_right)).trans (band_bound hy))).trans h
    | pole b i =>
      exact ⟨cap b, cap_open b, pole_mem_cap.mpr rfl, (cap_regular b).trans (cap_sub hu hz)⟩
  obtain ⟨V, hv, hx, hs⟩ := small
  exact ⟨_, isRegularOpen_interior_closure V, interior_maximal subset_closure hv hx, hs⟩

/-- Specialization through the two wings forces real-valued maps to be constant. -/
theorem strong [Nonempty X] : StronglyConnectedSpace (Space X) := by
  constructor
  intro f
  have equal (x : X) : f (base x) = f (pole false false) :=
    ((wing_base false x).map f.continuous).eq.symm.trans
      ((spec_pole (wing_mem_cap.mpr rfl) false).map f.continuous).eq
  have same (z : Space X) : f z = f (pole false false) := by
    cases z with
    | base x => exact equal x
    | wing b x => exact ((wing_base b x).map f.continuous).eq.trans (equal x)
    | pole b i =>
      let x : X := Classical.arbitrary X
      have h : wing b x ⤳ pole b i := spec_pole (wing_mem_cap.mpr rfl) i
      exact ((h.map f.continuous).eq.symm.trans
        ((wing_base b x).map f.continuous).eq).trans (equal x)
  exact fun z w ↦ (same z).trans (same w).symm

/-- Every open neighbourhood contains a nonempty open part of a wing. -/
theorem noIsolated [Nontrivial X] [PreconnectedSpace X] [T1Space X] :
    ¬HasIsolatedPoint (Space X) := by
  rintro ⟨⟨z, hz⟩⟩
  cases z with
  | base x => cases (show wing false x = base x from hz.2.2.1 x rfl false)
  | pole b i =>
    let x : X := Classical.arbitrary X
    cases (show wing b x = pole b i from cap_sub hz rfl (wing_mem_cap.mpr rfl))
  | wing b x =>
    have ho : IsOpen ({x} : Set X) := by
      rw [show ({x} : Set X) = wing b ⁻¹' {wing b x} from
        Set.ext fun _ ↦ (wing_emb b).injective.eq_iff.symm]
      exact hz.2.1 b
    have hc : IsClopen ({x} : Set X) := ⟨isClosed_singleton, ho⟩
    exact singleton_ne_univ x (hc.eq_univ (singleton_nonempty x))

private theorem closed_point_base {z : Space X} (hz : IsClosed ({z} : Set (Space X))) :
    ∃ x, base x = z := by
  cases z with
  | base x => exact ⟨x, rfl⟩
  | wing b x =>
    have h : wing b x ⤳ pole b false := spec_pole (wing_mem_cap.mpr rfl) false
    cases (show pole b false = wing b x from h.mem_closed hz rfl)
  | pole b i =>
    have h : (pole b i : Space X) ⤳ pole b (!i) := spec_pole (pole_mem_cap.mpr rfl) _
    have he : (pole b (!i) : Space X) = pole b i := h.mem_closed hz rfl
    cases i <;> cases he

/-- Closed discrete sets lie in the base. Countable compactness there makes
them finite, and disjoint open neighbourhoods lift to disjoint bands. -/
theorem collectionwiseHausdorff [CountablyCompactSpace X] [T2Space X] :
    CollectionwiseHausdorffSpace (Space X) := by
  constructor
  intro D hc hd
  have hf : (base ⁻¹' D).Finite := by
    by_contra hi
    obtain ⟨x, _, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.exists_accPt_of_infinite
      (subset_univ _) hi
    exact isClosed_and_isDiscrete_iff_forall_not_accPt.mp
      ⟨hc.preimage base_cont, hd.preimage base_cont.continuousOn base_emb.injective⟩ x hx
  obtain ⟨U, hu, hp⟩ := hf.t2_separation
  choose f h using fun d : D ↦ closed_point_base X
    (isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr d.property) hd hc)
  have hm (d : D) : f d ∈ base ⁻¹' D := by
    rw [mem_preimage, h d]
    exact d.property
  have hi : Function.Injective f := fun i j he ↦ Subtype.ext
    ((h i).symm.trans ((congrArg base he).trans (h j)))
  refine ⟨fun d ↦ band (U (f d)), fun d ↦ band_open (hu _).2, fun d ↦ ?_, ?_⟩
  · rw [← h d]
    exact base_mem_band.mpr (hu _).1
  intro d e hde
  have hdj := disjoint_left.mp (hp (hm d) (hm e) (hi.ne hde))
  apply disjoint_left.mpr
  rintro (x | ⟨b, x⟩ | ⟨b, i⟩) h₁ h₂
  · exact hdj (base_mem_band.mp h₁) (base_mem_band.mp h₂)
  · exact hdj (wing_mem_band.mp h₁) (wing_mem_band.mp h₂)
  · exact pole_notMem_band h₁

end TopologyByExample.DoubleRay
