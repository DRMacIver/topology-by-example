/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Clutch

/-!
# Clutch decomposition and the two pole restrictions

Contract each disk and use homotopy invariance to obtain a trivialization
from its pole. Restriction to the equator then gives a transition between
the two pole bundles. Thus every bundle occurs by clutching.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped OnePoint unitInterval ComplexConjugate
open Metric

variable {G : Type} [Group G] {X : Base G} {χ : G →* Circle}
  {E F : Bundle X}

/-- Radial contraction in the disk. -/
def shrink (t : I) (z : Disk) : Disk := ⟨(t : ℝ) • (z : ℂ), mem_closedBall_zero_iff.mpr (by
  rw [norm_smul, Real.norm_of_nonneg t.property.1]
  exact (mul_le_of_le_one_left (norm_nonneg _) t.property.2).trans
    (mem_closedBall_zero_iff.mp z.property))⟩

theorem shrink_one (z : Disk) : shrink 1 z = z := Subtype.ext (one_smul ℝ _)

theorem shrink_zero (z : Disk) : shrink 0 z = polar 0 1 :=
  Subtype.ext ((zero_smul ℝ _).trans (zero_smul ℝ _).symm)

theorem continuous_shrink : Continuous (uncurry shrink) :=
  (continuous_fst.subtypeVal.smul continuous_snd.subtypeVal).subtype_mk _

theorem shrink_eq (t : I) (u : Circle) (z : Disk) :
    shrink t (rim u * z) = rim u * shrink t z :=
  Subtype.ext (mul_smul_comm (t : ℝ) (u : ℂ) (z : ℂ)).symm

/-- Inclusion of the centre of the disk. -/
abbrev centre (X : Base G) (χ : G →* Circle) : Base.Map X (X.prod (disk χ)) :=
  X.sectionAt (Y := disk χ) (y := polar 0 1) (fun g ↦
    (polar_rotate 0 (χ g) 1).symm.trans (polar_zero _ _))

/-- Inclusion of the inner pole. -/
abbrev south (X : Base G) (χ : G →* Circle) :=
  ((innerChart χ).along X).comp (centre X χ)

/-- Inclusion of the outer pole. -/
abbrev north (X : Base G) (χ : G →* Circle) :=
  ((outerChart χ).along X).comp (centre X χ)

theorem south_apply (x : X) : south X χ x = (x, ((0 : ℂ) : OnePoint ℂ)) :=
  Prod.ext rfl (congrArg OnePoint.some (zero_smul ℝ (1 : ℂ)))

theorem north_apply (x : X) : north X χ x = (x, ∞) := by
  change (x, recip (conj ((0 : ℝ) • (1 : ℂ)))) = _
  simp

/-- Bundle isomorphism from a restriction to the centre. -/
theorem disk_iso (P : Bundle (X.prod (disk χ))) :
    ((P.pull (centre X χ)).over (disk χ)).Iso P := by
  let f : I → Base.Map (X.prod (disk χ)) (X.prod (disk χ)) :=
    fun t ↦ ⟨fun p ↦ (p.1, shrink t p.2), continuous_fst.prodMk
      (continuous_shrink.comp (continuous_const.prodMk continuous_snd)),
      fun g p ↦ Prod.ext rfl (shrink_eq t (χ g) p.2)⟩
  have h : Continuous (fun p : I × X.prod (disk χ) ↦ f p.1 p.2) :=
    continuous_snd.fst.prodMk (continuous_shrink.comp (continuous_fst.prodMk continuous_snd.snd))
  have h₀ : f 0 = (centre X χ).comp (X.fst (disk χ)) :=
    Base.Map.ext fun _ ↦ Prod.ext rfl (shrink_zero _)
  have h₁ : f 1 = Base.ident _ := Base.Map.ext fun _ ↦ Prod.ext rfl (shrink_one _)
  have e := P.family_iso f h 0 1
  rw [h₀, h₁] at e
  exact e

theorem rim_chart (X : Base G) (χ : G →* Circle) :
    ((innerChart χ).along X).comp ((boundary χ).along X) =
      ((outerChart χ).along X).comp ((boundary χ).along X) :=
  Base.Map.ext fun p ↦ Prod.ext rfl (agree_rim p.2)

/-- Every bundle on a compactified complex line comes from equatorial clutching. -/
theorem decomposition (P : Bundle (X.prod (sphere χ))) :
    ∃ a : Clutch χ (P.pull (south X χ)) (P.pull (north X χ)), Nonempty (Display a P) := by
  obtain ⟨l⟩ := Bridge.nonempty (disk_iso (P.pull ((innerChart χ).along X)))
  obtain ⟨r⟩ := Bridge.nonempty (disk_iso (P.pull ((outerChart χ).along X)))
  let j := (boundary χ).along X
  let f : Base.Map (X.prod (equator χ)) (X.prod (sphere χ)) :=
    ((innerChart χ).along X).comp j
  let g : Base.Map (X.prod (equator χ)) (X.prod (sphere χ)) :=
    ((outerChart χ).along X).comp j
  have he : ∀ p, P.p (f p) = P.p (g p) := fun p ↦
    congrArg P.p (congrArg (fun h : Base.Map _ _ ↦ h p) (rim_chart X χ))
  let b : Bridge (P.pull f) (P.pull g) :=
    ⟨⟨fun _ ↦ 1, continuous_const,
        fun p v h ↦ (DFunLike.congr_fun (he p).symm v).trans h, fun _ _ _ _ ↦ rfl⟩,
      ⟨fun _ ↦ 1, continuous_const,
        fun p v h ↦ (DFunLike.congr_fun (he p) v).trans h, fun _ _ _ _ ↦ rfl⟩,
      fun _ _ _ ↦ rfl, fun _ _ _ ↦ rfl⟩
  let a := ((l.pull j).trans b).trans (r.pull j).symm
  refine ⟨a, ⟨⟨l, r, fun x z v hv ↦ ?_⟩⟩⟩
  have h : P.p (f (x, z)) (l.f.a (x, rim z) v) = l.f.a (x, rim z) v :=
    l.f.maps (x, rim z) v hv
  rw [he] at h
  exact (r.right (x, rim z) _ h).symm

theorem south_clutch (a : Clutch χ E F) :
    pull (south X χ) (clutch a) = k E := by
  have e := ((realize a).choose_spec.some.lo.iso.pull (centre X χ)).symm.eq
  exact (pull_k _ _).trans e

theorem north_clutch (a : Clutch χ E F) :
    pull (north X χ) (clutch a) = k F := by
  have e := ((realize a).choose_spec.some.hi.iso.pull (centre X χ)).symm.eq
  exact (pull_k _ _).trans e

end TopologyByExample.MaltsevCompact.K
