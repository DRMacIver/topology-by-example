/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Theorems.ClosureCoverImages
public import TopologyByExample.Theorems.ClosureIntersections

/-!
# Enlarging the points of an open set to Hausdorff fibres

Over an open patch use the product, and off the patch retain the
original neighbourhoods with all their fibres. If the patch misses
a nonempty open set, superconnectedness passes to the enlargement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenFibres

open OpenExtension

variable {X Y : Type*}

/-- The fibre of a point off the patch is a singleton. -/
abbrev Space (U : Set X) (Y : Type*) := {p : X × OpenExtension Y // p.2 ≠ point ↔ p.1 ∈ U}

variable {U : Set X}

/-- The original copy of the fibre at any point of the patch. -/
def fibre {x : X} (h : x ∈ U) (y : Y) : Space U Y :=
  ⟨(x, OpenExtension.some y), iff_of_true (some_ne_point y) h⟩

/-- The unique point above a point outside the patch. -/
def single {x : X} (h : x ∉ U) : Space U Y :=
  ⟨(x, point), iff_of_false (not_not.mpr rfl) h⟩

/-- Collapse every fibre off the patch. -/
def collapse (U : Set X) (p : X × Y) : Space U Y := by
  classical
  exact if h : p.1 ∈ U then fibre h p.2 else single h

/-- The collapse covers the enlargement. -/
theorem onto [Nonempty Y] : Function.Surjective (collapse U (Y := Y)) := by
  classical
  rintro ⟨⟨x, z⟩, hz⟩
  cases z with
  | point =>
    have h : x ∉ U := fun h ↦ hz.mpr h rfl
    exact ⟨(x, Classical.arbitrary Y), by simp [collapse, h, single]⟩
  | coe y =>
    have h : x ∈ U := hz.mp (some_ne_point y)
    exact ⟨(x, y), by simp [collapse, h, fibre]⟩

variable [TopologicalSpace X] [TopologicalSpace Y]

/-- Over the patch the second coordinate of the collapse is the old one. -/
theorem continuous_collapse (hu : IsOpen U) : Continuous (collapse U (Y := Y)) := by
  classical
  refine continuous_induced_rng.mpr ?_
  have hf : Continuous (fun p : X × Y ↦ (collapse U p).val.1) := by
    convert continuous_fst (X := X) (Y := Y) using 1
    funext p
    unfold collapse
    split <;> rfl
  refine hf.prodMk (continuous_def.mpr fun s hs ↦ ?_)
  by_cases h : point ∈ s
  · rw [hs.2 h, preimage_univ]
    exact isOpen_univ
  have he : (fun p : X × Y ↦ (collapse U p).val.2) ⁻¹' s = U ×ˢ (OpenExtension.some ⁻¹' s) := by
    ext p
    by_cases hp : p.1 ∈ U <;> simp [collapse, hp, fibre, single, h]
  rw [he]
  exact hu.prod hs.1

instance [T2Space X] [T2Space Y] : T2Space (Space U Y) where
  t2 p q hpq := by
    by_cases h : p.val.1 = q.val.1
    · have hn : p.val.2 ≠ q.val.2 := fun e ↦ hpq (Subtype.ext (Prod.ext h e))
      have hm : p.val.1 ∈ U := by
        by_contra hx
        have he : p.val.2 = point := not_not.mp (mt p.property.mp hx)
        have he' : q.val.2 = point := not_not.mp (mt q.property.mp (h ▸ hx))
        exact hn (he.trans he'.symm)
      obtain ⟨y, hy⟩ :=
        (show p.val.2 ∈ range OpenExtension.some by rw [range_some]; exact p.property.mpr hm)
      obtain ⟨z, hz⟩ :=
        (show q.val.2 ∈ range OpenExtension.some by rw [range_some]; exact q.property.mpr (h ▸ hm))
      obtain ⟨V, W, hv, hw, hyv, hzw, hd⟩ :=
        t2_separation (show y ≠ z from fun e ↦
          hn (hy.symm.trans ((congrArg OpenExtension.some e).trans hz)))
      have hc : Continuous (fun p : Space U Y ↦ p.val.2) := continuous_subtypeVal.snd
      exact ⟨_, _, (isOpenEmbedding_some.isOpenMap _ hv).preimage hc,
        (isOpenEmbedding_some.isOpenMap _ hw).preimage hc, ⟨_, hyv, hy⟩, ⟨_, hzw, hz⟩,
        ((disjoint_image_iff some_injective).mpr hd).preimage _⟩
    obtain ⟨V, W, hv, hw, hpv, hqw, hd⟩ := t2_separation h
    have hc : Continuous (fun p : Space U Y ↦ p.val.1) := continuous_subtypeVal.fst
    exact ⟨_, _, hv.preimage hc, hw.preimage hc, hpv, hqw, hd.preimage _⟩

/-- Products and Hausdorff images preserve H-closedness. -/
theorem hClosed [Nonempty Y] (hu : IsOpen U) (hx : HClosedSpace X) (hy : HClosedSpace Y) :
    HClosedSpace (Space U Y) := by
  have := hx.t2
  have := hy.t2
  exact ⟨inferInstance, (hx.prod hy).quasiHClosed.image (continuous_collapse hu) onto⟩

/-- The projection is open, since the collapse followed by projection is open. -/
theorem open_projection [Nonempty Y] (hu : IsOpen U) :
    IsOpenMap (fun p : Space U Y ↦ p.val.1) := by
  intro W hw
  have he : (fun p : Space U Y ↦ p.val.1) '' W = Prod.fst '' (collapse U ⁻¹' W) := by
    conv_lhs => rw [← image_preimage_eq W onto, image_image]
    congr 1
    funext p
    unfold collapse
    split <;> rfl
  rw [he]
  exact isOpenMap_fst _ (hw.preimage (continuous_collapse hu))

private theorem closure_single {x : X} (hx : x ∉ U) {W : Set (Space U Y)}
    (hm : x ∈ closure ((fun p ↦ p.val.1) '' W)) : single hx ∈ closure W := by
  refine mem_closure_iff.mpr fun A ha h ↦ ?_
  obtain ⟨T, ht, rfl⟩ := ha
  obtain ⟨B, C, hb, hc, hxb, hpc, hs⟩ := isOpen_prod_iff.mp ht x point h
  obtain ⟨_, hyb, p, hp, rfl⟩ := mem_closure_iff.mp hm B hb hxb
  exact ⟨p, hs ⟨hyb, by rw [hc.2 hpc]; trivial⟩, hp⟩

/-- Common adherent points can be chosen outside the patch. -/
theorem superconnected [SuperconnectedSpace X] [Nonempty Y] (hu : IsOpen U)
    {V : Set X} (hv : IsOpen V) (hn : V.Nonempty) (hd : Disjoint U V) :
    SuperconnectedSpace (Space U Y) := by
  constructor
  intro S hf _ ho
  let π := fun p : Space U Y ↦ p.val.1
  obtain ⟨x, hx⟩ := SuperconnectedSpace.meet (insert V (Set.image π '' S))
    ((hf.image _).insert V) (insert_nonempty _ _) (by
      rintro W (rfl | ⟨W, hw, rfl⟩)
      · exact ⟨hv, hn⟩
      exact ⟨open_projection hu _ (ho W hw).1, (ho W hw).2.image _⟩)
  have h : x ∉ U := fun h ↦ (disjoint_iff_inter_eq_empty.mp hd ▸
    mem_closure_iff.mp (hx V (mem_insert _ _)) U hu h : (∅ : Set X).Nonempty).ne_empty rfl
  exact ⟨single h, fun W hw ↦ closure_single h
    (hx _ (.inr (mem_image_of_mem (Set.image π) hw)))⟩

end TopologyByExample.OpenFibres
