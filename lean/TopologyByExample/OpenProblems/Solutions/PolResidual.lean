/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Data.Rat.Encodable
public import Mathlib.Order.Interval.Set.Infinite
public import Mathlib.Topology.CompactOpen
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.Topology.UnitInterval

/-!
# Residual avoidance of intervals in fiber images

Containing any fixed interval in a fiber image is a closed condition on continuous
maps into the unit interval when the domain and codomain of the underlying map
are compact. Testing nondegenerate intervals with rational endpoints suffices.
If maps taking only finitely many values on each fiber are dense, each of these
closed conditions is nowhere dense. The maps whose fiber images contain no
nondegenerate interval therefore form a comeagre Gδ set.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.PolResidual

section ClosedConditions

variable {X Y : Type} [TopologicalSpace X] [CompactSpace X]
  [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] {f : X → Y}

omit [CompactSpace Y] in
private theorem isClosed_has_fiber_value (hf : Continuous f) (t : ℝ) :
    IsClosed {p : C(X, unitInterval) × Y | t ∈ (fun x ↦ (p.1 x : ℝ)) '' (f ⁻¹' {p.2})} := by
  let A : Set ((C(X, unitInterval) × Y) × X) := {p | f p.2 = p.1.2 ∧ (p.1.1 p.2 : ℝ) = t}
  have hA : IsClosed A :=
    (isClosed_eq (hf.comp continuous_snd) (continuous_snd.comp continuous_fst)).inter
      (isClosed_eq (continuous_subtypeVal.comp
        ((continuous_fst.comp continuous_fst).eval continuous_snd)) continuous_const)
  have he : {p : C(X, unitInterval) × Y | t ∈ (fun x ↦ (p.1 x : ℝ)) '' (f ⁻¹' {p.2})} =
      Prod.fst '' A := by
    ext p
    constructor
    · rintro ⟨x, hx, he⟩
      exact ⟨(p, x), ⟨hx, he⟩, rfl⟩
    · rintro ⟨⟨q, x⟩, ⟨hx, he⟩, rfl⟩
      exact ⟨x, hx, he⟩
  rw [he]
  exact isClosedMap_fst_of_compactSpace A hA

/-- The maps whose image of some fiber contains a given closed interval. -/
private def containsInterval (f : X → Y) (a b : ℝ) : Set C(X, unitInterval) :=
  {u | ∃ y : Y, Icc a b ⊆ (fun x ↦ (u x : ℝ)) '' (f ⁻¹' {y})}

private theorem isClosed_containsInterval (hf : Continuous f) (a b : ℝ) :
    IsClosed (containsInterval f a b) := by
  let A : Set (C(X, unitInterval) × Y) :=
    ⋂ t ∈ Icc a b, {p | t ∈ (fun x ↦ (p.1 x : ℝ)) '' (f ⁻¹' {p.2})}
  have hA : IsClosed A := isClosed_iInter fun t ↦ isClosed_iInter fun _ ↦
    isClosed_has_fiber_value hf t
  have he : containsInterval f a b = Prod.fst '' A := by
    ext u
    constructor
    · rintro ⟨y, hy⟩
      exact ⟨(u, y), mem_iInter₂.mpr fun t ht ↦ hy ht, rfl⟩
    · rintro ⟨⟨v, y⟩, hv, rfl⟩
      exact ⟨y, fun _ ht ↦ mem_iInter₂.mp hv _ ht⟩
  rw [he]
  exact isClosedMap_fst_of_compactSpace A hA

private abbrev RatInterval := {p : ℚ × ℚ // p.1 < p.2}

omit [CompactSpace X] [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] in
private theorem no_interval_eq_iInter (f : X → Y) :
    {u : C(X, unitInterval) |
      ∀ y : Y, ∀ a b : ℝ, a < b → ¬ Icc a b ⊆ (fun x ↦ (u x : ℝ)) '' (f ⁻¹' {y})} =
      ⋂ p : RatInterval, (containsInterval f (p.val.1 : ℝ) (p.val.2 : ℝ))ᶜ := by
  ext u
  constructor
  · intro hu
    apply mem_iInter.mpr
    intro p
    rintro ⟨y, hy⟩
    exact hu y _ _ (Rat.cast_lt.mpr p.property) hy
  · intro hu y a b hab hsub
    obtain ⟨r, har, hrb⟩ := exists_rat_btwn hab
    obtain ⟨s, hrs, hsb⟩ := exists_rat_btwn hrb
    let p : RatInterval := ⟨(r, s), Rat.cast_lt.mp hrs⟩
    exact mem_iInter.mp hu p ⟨y, (Icc_subset_Icc har.le hsb.le).trans hsub⟩

/-- The maps whose fiber images contain no nondegenerate interval form a Gδ set. -/
theorem isGδ_no_interval (hf : Continuous f) :
    IsGδ {u : C(X, unitInterval) |
      ∀ y : Y, ∀ a b : ℝ, a < b → ¬ Icc a b ⊆ (fun x ↦ (u x : ℝ)) '' (f ⁻¹' {y})} := by
  rw [no_interval_eq_iInter]
  exact IsGδ.iInter_of_isOpen fun p ↦ (isClosed_containsInterval hf _ _).isOpen_compl

end ClosedConditions

/-- If maps taking finitely many values on each fiber are dense, then the maps whose
fiber images contain no nondegenerate interval form a comeagre set. -/
theorem comeager_no_interval {X Y : Type} [TopologicalSpace X] [CompactSpace X]
    [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    {f : X → Y} (hf : Continuous f)
    (h : Dense {u : C(X, unitInterval) | ∀ y : Y, (u '' (f ⁻¹' {y})).Finite}) :
    IsMeagre ({u : C(X, unitInterval) |
      ∀ y : Y, ∀ a b : ℝ, a < b → ¬ Icc a b ⊆ (fun x ↦ (u x : ℝ)) '' (f ⁻¹' {y})}ᶜ) := by
  rw [no_interval_eq_iInter, compl_iInter]
  simp only [compl_compl]
  refine isMeagre_iUnion fun p ↦ ?_
  have hc := isClosed_containsInterval hf (p.val.1 : ℝ) (p.val.2 : ℝ)
  have hd : Dense (containsInterval f (p.val.1 : ℝ) (p.val.2 : ℝ))ᶜ :=
    h.mono fun u hu ↦ by
      intro hyu
      obtain ⟨y, hy⟩ := hyu
      have hfin : ((fun x ↦ (u x : ℝ)) '' (f ⁻¹' {y})).Finite := by
        simpa only [image_image, Function.comp_def] using (hu y).image (fun t : unitInterval ↦
          (t : ℝ))
      exact (Icc_infinite (Rat.cast_lt.mpr p.property)).not_finite (hfin.subset hy)
  exact (isClosed_isNowhereDense_iff_compl.mpr ⟨hc.isOpen_compl, hd⟩).2.isMeagre

end TopologyByExample.OpenProblems.Solutions.PolResidual
