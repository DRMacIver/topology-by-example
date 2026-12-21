/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EventualLabels
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.LabelHomogeneous
import TopologyByExample.Spaces.SparseTwin024
import Mathlib.Topology.Homeomorph.Quotient

/-!
# Homogeneity of eventually alternating labels

A permutation of the coordinates and independent right translations preserve
eventual equality and commute with the left action. When such a homeomorphism
matches two points in the same class of eventual translates, it preserves
that class and descends to the orbit space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter

namespace TopologyByExample.EventualLabels

open LabelCover (motion motion_smul match_entry)

variable {G : Type*} [Group G]

private theorem translate_eq (g : G) {x y : LabelCover.Total G}
    (h : x.val =ᶠ[atTop] y.val) : (g • x).val =ᶠ[atTop] (g • y).val := by
  filter_upwards [h] with n hn
  rw [LabelCover.smul_val, LabelCover.smul_val, hn]

private theorem tail_iff (x : Total G) (z : LabelCover.Total G) :
    (∃ g : G, z.val =ᶠ[atTop] (g • LabelCover.first G).val) ↔
    ∃ g : G, z.val =ᶠ[atTop] (g • x.val).val := by
  obtain ⟨a, ha⟩ := x.property
  constructor
  · rintro ⟨b, hb⟩
    refine ⟨b * a⁻¹, hb.trans ?_⟩
    simpa only [← mul_smul, inv_mul_cancel_right] using (translate_eq (b * a⁻¹) ha).symm
  · rintro ⟨b, hb⟩
    refine ⟨b * a, hb.trans ?_⟩
    rw [mul_smul]
    exact translate_eq b ha

private theorem motion_eq (π : ℕ ≃ ℕ) (u : ℕ → G) {x y : LabelCover.Total G}
    (h : x.val =ᶠ[atTop] y.val) : (motion π u x).val =ᶠ[atTop] (motion π u y).val := by
  filter_upwards [π.injective.nat_tendsto_atTop.eventually h] with n hn
  exact congrArg (Option.map (· * u n)) hn

private def restrict (π : ℕ ≃ ℕ) (u : ℕ → G) {x y : Total G}
    (h : motion π u x.val = y.val) : Total G ≃ₜ Total G :=
  (motion π u).subtype fun z ↦ by
    change (∃ g : G, z.val =ᶠ[atTop] (g • LabelCover.first G).val) ↔
      ∃ g : G, (motion π u z).val =ᶠ[atTop] (g • LabelCover.first G).val
    rw [tail_iff x, tail_iff y, ← h]
    refine exists_congr fun g ↦ ?_
    rw [← motion_smul]
    refine ⟨motion_eq π u, fun hz ↦ ?_⟩
    have hi : ((motion π u).symm (motion π u z)).val =ᶠ[atTop]
        ((motion π u).symm (motion π u (g • x.val))).val :=
      motion_eq π.symm (fun n ↦ (u (π.symm n))⁻¹) hz
    simpa only [Homeomorph.symm_apply_apply] using hi

/-- Any two orbits of eventual translates are related by a homeomorphism. -/
theorem homogeneous : HomogeneousSpace (Space G) := by
  refine ⟨fun p q ↦ ?_⟩
  obtain ⟨x, rfl⟩ := quotient_covering.surjective p
  obtain ⟨y, rfl⟩ := quotient_covering.surjective q
  obtain ⟨π, hπ⟩ := ConeSeq.exists_perm x.val.blanks x.val.labels y.val.blanks y.val.labels
  choose u hu using fun n ↦ match_entry (x.val.val (π n)) (y.val.val n) (hπ n)
  have h : motion π u x.val = y.val := LabelCover.Total.ext (funext hu)
  let e := restrict π u h
  have he (g : G) (z : Total G) : e (g • z) = g • e z := Subtype.ext (motion_smul π u g z.val)
  refine ⟨Homeomorph.Quotient.congr e ?_, congrArg project (show e x = y from Subtype.ext h)⟩
  intro z w
  simp only [MulAction.orbitRel_apply, MulAction.mem_orbit_iff]
  refine exists_congr fun g ↦ ?_
  rw [← he]
  exact e.injective.eq_iff.symm

end TopologyByExample.EventualLabels
