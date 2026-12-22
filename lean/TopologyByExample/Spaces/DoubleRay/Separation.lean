/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleRay
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.GenericPoints
public import Mathlib.Topology.Compactness.CountablyCompact
import TopologyByExample.Theorems.SparseTwin013

/-!
# Separation in the space with two wings

Closed discrete sets lie in the base and disjoint open expansions lift to
disjoint bands. For regular open neighbourhoods we shrink on the base or
a wing so that the interior of the closure on each wing omits a point.
This keeps the poles out of the interior of the closure in the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.DoubleRay

open Space

variable {X W : Type} [TopologicalSpace X] [TopologicalSpace W] {q : Link W X}

/-- Each point off the base specializes to a distinct pole. -/
theorem closed_discrete_base {D : Set (Space q)} (hc : IsClosed D) (hd : IsDiscrete D) :
    D ⊆ range base := by
  intro z hz
  have hs := isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr hz) hd hc
  cases z with
  | base x => exact ⟨x, rfl⟩
  | wing b x =>
    have h : wing (q := q) b x ⤳ pole b false := spec_pole (wing_mem_cap.mpr rfl) false
    cases (show pole b false = wing b x from h.mem_closed hs rfl)
  | pole b i =>
    have h : (pole b i : Space q) ⤳ pole b (!i) := spec_pole (pole_mem_cap.mpr rfl) _
    have he : (pole b (!i) : Space q) = pole b i := h.mem_closed hs rfl
    cases i <;> cases he

variable (q)

/-- Disjoint open expansions on the base lift to disjoint bands. -/
theorem collectionwiseHausdorff_of_base (h : CollectionwiseHausdorffSpace X) :
    CollectionwiseHausdorffSpace (Space q) := by
  constructor
  intro D hc hd
  let T := base ⁻¹' D
  obtain ⟨U, hu, hm, hp⟩ := h.expand T (hc.preimage base_cont)
    (hd.preimage base_cont.continuousOn base_emb.injective)
  choose f hf using fun d : D ↦ closed_discrete_base hc hd d.property
  let i (d : D) : T := ⟨f d, by
    change base (f d) ∈ D
    rw [hf]
    exact d.property⟩
  have hi : Function.Injective i := fun a b he ↦ Subtype.ext
    ((hf a).symm.trans ((congrArg base (congrArg Subtype.val he)).trans (hf b)))
  refine ⟨fun d ↦ band q (U (i d)), fun d ↦ band_open (hu _), fun d ↦ ?_, ?_⟩
  · rw [← hf d]
    exact base_mem_band.mpr (hm (i d))
  intro d e hde
  have hdj := disjoint_left.mp (hp (hi.ne hde))
  apply disjoint_left.mpr
  rintro (x | ⟨b, x⟩ | ⟨b, j⟩) h₁ h₂
  · exact hdj (base_mem_band.mp h₁) (base_mem_band.mp h₂)
  · exact hdj (wing_mem_band.mp h₁) (wing_mem_band.mp h₂)
  · exact pole_notMem_band h₁

/-- Closed discrete sets in a countably compact Hausdorff base are finite. -/
theorem collectionwiseHausdorff [CountablyCompactSpace X] [T2Space X] :
    CollectionwiseHausdorffSpace (Space q) := by
  apply collectionwiseHausdorff_of_base
  constructor
  intro D hc hd
  have hf : D.Finite := by
    by_contra hi
    obtain ⟨x, _, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.exists_accPt_of_infinite
      (subset_univ _) hi
    exact isClosed_and_isDiscrete_iff_forall_not_accPt.mp ⟨hc, hd⟩ x hx
  obtain ⟨U, hu, hp⟩ := hf.t2_separation
  exact ⟨fun d ↦ U d.val, fun d ↦ (hu _).2, fun d ↦ (hu _).1,
    fun i j h ↦ hp i.property j.property (Subtype.val_injective.ne h)⟩

/-- Specialization through the two wings forces real-valued maps to be constant. -/
theorem strong [Nonempty W] : StronglyConnectedSpace (Space q) := by
  constructor
  intro f
  have equal (x : X) : f (base x) = f (pole false false) := by
    obtain ⟨y, rfl⟩ := q.onto x
    exact ((wing_base false y).map f.continuous).eq.symm.trans
      ((spec_pole (wing_mem_cap.mpr rfl) false).map f.continuous).eq
  have same (z : Space q) : f z = f (pole false false) := by
    cases z with
    | base x => exact equal x
    | wing b y => exact ((wing_base b y).map f.continuous).eq.trans (equal _)
    | pole b i =>
      let y : W := Classical.arbitrary W
      have h : wing (q := q) b y ⤳ pole b i := spec_pole (wing_mem_cap.mpr rfl) i
      exact ((h.map f.continuous).eq.symm.trans
        ((wing_base b y).map f.continuous).eq).trans (equal _)
  exact fun z w ↦ (same z).trans (same w).symm

/-- Every open neighbourhood contains a nonempty open part of a wing. -/
theorem noIsolated_of_wing [Nonempty W] (h : ¬HasIsolatedPoint W) :
    ¬HasIsolatedPoint (Space q) := by
  rintro ⟨⟨z, hz⟩⟩
  cases z with
  | base x =>
    obtain ⟨y, rfl⟩ := q.onto x
    cases (show wing false y = base (q.map y) from hz.2.2.1 y rfl false)
  | pole b i =>
    let y : W := Classical.arbitrary W
    cases (show wing b y = pole b i from cap_sub hz rfl (wing_mem_cap.mpr rfl))
  | wing b x =>
    refine h ⟨x, ?_⟩
    rw [show ({x} : Set W) = wing b ⁻¹' {wing (q := q) b x} from
      Set.ext fun _ ↦ (wing_emb b).injective.eq_iff.symm]
    exact hz.2.1 b

/-- In a nontrivial preconnected T₁ wing no singleton is open. -/
theorem noIsolated [Nontrivial W] [PreconnectedSpace W] [T1Space W] :
    ¬HasIsolatedPoint (Space q) := by
  apply noIsolated_of_wing
  rintro ⟨⟨x, ho⟩⟩
  have hc : IsClopen ({x} : Set W) := ⟨isClosed_singleton, ho⟩
  exact singleton_ne_univ x (hc.eq_univ (singleton_nonempty x))

private theorem cap_regular [Nonempty W] (b : Bool) :
    interior (closure (cap (q := q) b)) ⊆ cap b := by
  have side {a : Bool} {x : W} (hx : wing a x ∈ interior (closure (cap (q := q) b))) :
      a = b := by
    obtain ⟨_, ⟨y, rfl⟩, hy⟩ := mem_closure_iff.mp (interior_subset hx) _
      (wing_emb a).isOpen_range (mem_range_self x)
    exact wing_mem_cap.mp hy
  rintro (x | ⟨a, x⟩ | ⟨a, i⟩) hx
  · obtain ⟨y, rfl⟩ := q.onto x
    have hf := side ((wing_base false y).mem_open isOpen_interior hx)
    have ht := side ((wing_base true y).mem_open isOpen_interior hx)
    exact (Bool.false_ne_true (hf.trans ht.symm)).elim
  · exact wing_mem_cap.mpr (side hx)
  · apply pole_mem_cap.mpr
    exact side (x := Classical.arbitrary W)
      (cap_sub isOpen_interior hx (wing_mem_cap.mpr rfl))

private theorem wing_trace {q : Link W X} {S : Set (Space q)} {y : W} {b : Bool}
    (h : wing b y ∈ interior (closure S)) : y ∈ interior (closure (wing b ⁻¹' S)) := by
  have hs : wing b ⁻¹' interior (closure S) ⊆ closure (wing b ⁻¹' S) :=
    (preimage_mono interior_subset).trans (wing_open b).preimage_closure_subset_closure_preimage
  exact interior_maximal hs (isOpen_interior.preimage (wing_cont b)) h

private theorem band_bound {V U : Set X}
    (h : interior (closure (q.map ⁻¹' V)) ⊆ q.map ⁻¹' U)
    {y : W} (hy : y ∉ interior (closure (q.map ⁻¹' V))) :
    interior (closure (band q V)) ⊆ band q U := by
  have trace {b : Bool} {x : W} (hx : wing b x ∈ interior (closure (band q V))) :
      x ∈ interior (closure (q.map ⁻¹' V)) := by
    have ht := wing_trace hx
    rwa [show wing b ⁻¹' band q V = q.map ⁻¹' V by ext; simp] at ht
  rintro (x | ⟨b, x⟩ | ⟨b, i⟩) hx
  · obtain ⟨w, rfl⟩ := q.onto x
    exact base_mem_band.mpr (h (trace ((wing_base false w).mem_open isOpen_interior hx)))
  · exact wing_mem_band.mpr (h (trace hx))
  · exact (hy (trace (cap_sub isOpen_interior hx (wing_mem_cap.mpr rfl)))).elim

private theorem wing_bound [Nonempty W] (b : Bool) {V U : Set W}
    (h : interior (closure V) ⊆ U) {y : W} (hy : y ∉ interior (closure V)) :
    interior (closure (wing (q := q) b '' V)) ⊆ wing b '' U := by
  have trace {x : W} (hx : wing (q := q) b x ∈ interior (closure (wing b '' V))) :
      x ∈ interior (closure V) := by
    have ht := wing_trace hx
    rwa [preimage_image_eq _ (wing_emb b).injective] at ht
  have hs : wing (q := q) b '' V ⊆ cap b := (image_subset_range _ _).trans subset_union_left
  intro z hz
  rcases cap_regular q b (interior_mono (closure_mono hs) hz) with ⟨x, rfl⟩ | ⟨i, rfl⟩
  · exact mem_image_of_mem _ (h (trace hz))
  · exact (hy (trace (cap_sub isOpen_interior hz (wing_mem_cap.mpr rfl)))).elim

/-- Shrink with control on the interior of the closure upstairs, omitting at
least one point there to keep the poles out of the resulting regular open. -/
private def Shrink : Prop :=
  ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ V, IsOpen V ∧ x ∈ V ∧
    interior (closure (q.map ⁻¹' V)) ⊆ q.map ⁻¹' U ∧ ∃ y, y ∉ interior (closure (q.map ⁻¹' V))

private theorem regular_shrink [Nontrivial X] [RegularSpace X] [T1Space X] :
    Shrink q := by
  intro U hu x hx
  obtain ⟨y, hy⟩ := exists_ne x
  obtain ⟨V, ⟨hv, ho⟩, hs⟩ := (hasBasis_opens_closure x).mem_iff.mp
    ((hu.inter (isOpen_compl_singleton (x := y))).mem_nhds ⟨hx, hy.symm⟩)
  obtain ⟨w, rfl⟩ := q.onto y
  have hk : interior (closure (q.map ⁻¹' V)) ⊆ q.map ⁻¹' (U ∩ {q.map w}ᶜ) :=
    interior_subset.trans ((q.proper.continuous.closure_preimage_subset V).trans (preimage_mono hs))
  exact ⟨V, ho, hv, fun _ hm ↦ (hk hm).1, w, fun hm ↦ (hk hm).2 rfl⟩

private theorem semiregular_of_shrink [Nonempty W] (hb : Shrink q) (hw : Shrink (Link.refl W)) :
    SemiregularSpace (Space q) := by
  refine semiregularSpace_iff_isRegularOpen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ hr ↦ hr.isOpen) ?_)
  intro z U hz hu
  have small : ∃ V, IsOpen V ∧ z ∈ V ∧ interior (closure V) ⊆ U := by
    cases z with
    | base x =>
      obtain ⟨V, hv, hx, hs, y, hy⟩ := hb _ hu.1 x hz
      exact ⟨band q V, band_open hv, base_mem_band.mpr hx, (band_bound q hs hy).trans (band_sub hu)⟩
    | wing b x =>
      obtain ⟨V, hv, hx, hs, y, hy⟩ := hw _ (hu.2.1 b) x hz
      exact ⟨wing b '' V, wing_open b _ hv, mem_image_of_mem _ hx,
        (wing_bound q b (U := wing b ⁻¹' U) (V := V) hs hy).trans (image_subset_iff.mpr Subset.rfl)⟩
    | pole b i =>
      exact ⟨cap b, cap_open b, pole_mem_cap.mpr rfl, (cap_regular q b).trans (cap_sub hu hz)⟩
  obtain ⟨V, hv, hx, hs⟩ := small
  exact ⟨_, isRegularOpen_interior_closure V, interior_maximal subset_closure hv hx, hs⟩

/-- Regularity allows the necessary shrinking on the base and the wings. -/
theorem semiregular [Nontrivial X] [RegularSpace X] [T1Space X]
    [Nontrivial W] [RegularSpace W] [T1Space W] : SemiregularSpace (Space q) :=
  semiregular_of_shrink q (regular_shrink q) (regular_shrink _)

/-- For the identity link a proper regular open neighbourhood suffices.
The absence of a focal point ensures that every point has such neighbourhoods. -/
theorem semiregular_refl (X : Type) [TopologicalSpace X] [Nonempty X] [SemiregularSpace X]
    (hn : ¬HasFocalPoint X) : SemiregularSpace (Space (Link.refl X)) := by
  suffices h : Shrink (Link.refl X) from semiregular_of_shrink _ h h
  intro U hu x hx
  have aux : ∃ V, IsOpen V ∧ x ∈ V ∧ ∃ y, y ∉ V := by
    by_contra! he
    exact hn ⟨x, fun y ↦ specializes_iff_forall_open.mpr fun V ho h ↦ he V ho h y⟩
  obtain ⟨V, hv, hxv, y, hy⟩ := aux
  obtain ⟨B, hB, hxB, hs⟩ :=
    SemiregularSpace.isTopologicalBasis.exists_subset_of_mem_open (show x ∈ U ∩ V from ⟨hx, hxv⟩)
      (hu.inter hv)
  change interior (closure B) = B at hB
  refine ⟨B, hB ▸ isOpen_interior, hxB, ?_, y, ?_⟩
  · change interior (closure B) ⊆ U
    rw [hB]
    exact hs.trans inter_subset_left
  · change y ∉ interior (closure B)
    rw [hB]
    exact fun h ↦ hy (hs h).2

end TopologyByExample.DoubleRay
