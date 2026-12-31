/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.Faces
public import TopologyByExample.Theorems.ConeSquare.Gluing

/-!
# Joining two cubes along a common Z-embedded cube

Unknotting presents each piece as a cylinder on the intersection.
The union is then one cylinder of twice the length.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare

open Unknot

variable {X Y K L : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace K] [TopologicalSpace L]

private abbrev J := Icc (-1 : ℝ) 1

private def negHalf (z : I × X) : J × X :=
  (⟨-z.1.val, neg_le_neg z.1.property.2, (neg_nonpos.mpr z.1.property.1).trans zero_le_one⟩, z.2)

private def posHalf (z : I × X) : J × X :=
  (⟨z.1.val, (neg_nonpos.mpr zero_le_one).trans z.1.property.1, z.1.property.2⟩, z.2)

omit [TopologicalSpace X] in
private theorem negHalf_injective : Injective (negHalf (X := X)) := by
  intro x y h
  have he := congrArg (fun z : J × X ↦ z.1.val) h
  have hh := congrArg Prod.snd h
  exact Prod.ext (Subtype.ext (neg_injective he)) hh

omit [TopologicalSpace X] in
private theorem posHalf_injective : Injective (posHalf (X := X)) := by
  intro x y h
  have he := congrArg (fun z : J × X ↦ z.1.val) h
  have hh := congrArg Prod.snd h
  exact Prod.ext (Subtype.ext he) hh

omit [TopologicalSpace X] in
private theorem halves_cover : Covers (negHalf (X := X)) posHalf := by
  intro z
  rcases le_total z.1.val 0 with hz | hz
  · let t : I := ⟨-z.1.val, neg_nonneg.mpr hz, neg_le.mp z.1.property.1⟩
    exact .inl ⟨(t, z.2), Prod.ext (Subtype.ext (neg_neg _)) rfl⟩
  · exact .inr ⟨(⟨z.1.val, hz, z.1.property.2⟩, z.2), Prod.ext (Subtype.ext rfl) rfl⟩

omit [TopologicalSpace X] in
private theorem halves_overlap {x y : I × X} :
    negHalf x = posHalf y ↔ ∃ t : X, (0, t) = x ∧ (0, t) = y := by
  constructor
  · intro h
    have he : -x.1.val = y.1.val := congrArg (fun z : J × X ↦ z.1.val) h
    have hh := congrArg Prod.snd h
    have hz : y.1.val = 0 :=
      le_antisymm (he.symm.trans_le (neg_nonpos.mpr x.1.property.1)) y.1.property.1
    have hz' : x.1.val = 0 := neg_eq_zero.mp (he.trans hz)
    exact ⟨x.2, Prod.ext (Subtype.ext hz'.symm) rfl, Prod.ext (Subtype.ext hz.symm) hh⟩
  · rintro ⟨t, rfl, rfl⟩
    exact Prod.ext (Subtype.ext neg_zero) rfl

/-- Two compact cubes glued along a third cube that is a Z-set in each
piece form another Hilbert cube. -/
theorem IsCube.double [T2Space Y] [CompactSpace X] [T2Space X]
    (hx : IsCube X) (hk : IsCube K) (hl : IsCube L)
    {f : K → Y} {g : L → Y} (hf : Continuous f) (hfi : Injective f)
    (hg : Continuous g) (hgi : Injective g) (hc : Covers f g)
    {i : X → K} {j : X → L} (hi : Continuous i) (hii : Injective i)
    (hz : IsZSet (range i)) (hj : Continuous j) (hji : Injective j) (hw : IsZSet (range j))
    (he : ∀ a b, f a = g b ↔ ∃ x, i x = a ∧ j x = b) : IsCube Y := by
  obtain ⟨u, hu⟩ := hk.collar hx hi hii hz
  obtain ⟨v, hv⟩ := hl.collar hx hj hji hw
  have hcov : Covers (f ∘ u) (g ∘ v) := by
    intro y
    rcases hc y with ⟨a, rfl⟩ | ⟨b, rfl⟩
    · exact .inl ⟨u.symm a, congrArg f (u.apply_symm_apply a)⟩
    · exact .inr ⟨v.symm b, congrArg g (v.apply_symm_apply b)⟩
  have htr (a b : I × X) : f (u a) = g (v b) ↔ negHalf a = posHalf b := by
    rw [he, halves_overlap]
    apply exists_congr
    intro x
    rw [← hu, ← hv, u.injective.eq_iff, v.injective.eq_iff]
  have hn : Continuous (negHalf (X := X)) := by unfold negHalf; fun_prop
  have hp : Continuous (posHalf (X := X)) := by unfold posHalf; fun_prop
  obtain ⟨e, -, -⟩ := glue (hf.comp u.continuous) (hfi.comp u.injective)
    (hg.comp v.continuous) (hgi.comp v.injective) hcov hn negHalf_injective hp
    posHalf_injective halves_cover htr
  let p : J ≃ₜ I := iccHomeoI _ _ (neg_lt_self zero_lt_one)
  exact hx.interval.of_homeomorph (e.trans (p.prodCongr (Homeomorph.refl X)))

end TopologyByExample.ConeSquare
