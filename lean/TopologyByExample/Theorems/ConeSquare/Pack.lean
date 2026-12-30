/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.Taper

/-!
# Two quotients of the product of two cylinders

Over a pair of base points, first collapse both cube factors together
when both heights vanish. The map to the square of the variable cube
further collapses the individual factors with zero height.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare.Taper

variable {X : Type*} {h : X → I}

/-- Both base coordinates and both cube coordinates, before identifications. -/
abbrev Domain (X : Type*) := (X × X) × Q × Q

/-- The larger of the two heights. -/
def joint (h : X → I) (x : X × X) : I := max (h x.1) (h x.2)

/-- The joint height is zero exactly when both individual heights are zero. -/
theorem joint_zero (h : X → I) (x : X × X) :
    joint h x = 0 ↔ h x.1 = 0 ∧ h x.2 = 0 := by
  constructor
  · intro h'
    exact ⟨le_antisymm ((le_max_left _ _).trans_eq h') (unitInterval.nonneg _),
      le_antisymm ((le_max_right _ _).trans_eq h') (unitInterval.nonneg _)⟩
  · rintro ⟨ha, hb⟩
    rw [joint, ha, hb, max_self]

/-- Above the common zero set collapse both cubes together. -/
def pack (h : X → I) (z : Domain X) : Taper (joint h) :=
  project (joint h) (z.1, halves.symm z.2)

/-- Collapse each cube separately over the zero set in its own base. -/
def out (h : X → I) (z : Domain X) : Taper h × Taper h :=
  (project h (z.1.1, z.2.1), project h (z.1.2, z.2.2))

/-- The identifications in the common collapse. -/
theorem pack_eq (h : X → I) (z w : Domain X) :
    pack h z = pack h w ↔ z.1 = w.1 ∧ (joint h z.1 = 0 ∨ z.2 = w.2) := by
  unfold pack
  rw [project_eq]
  exact and_congr Iff.rfl (or_congr Iff.rfl halves.symm.injective.eq_iff)

/-- The identifications in the two separate collapses. -/
theorem out_eq (h : X → I) (z w : Domain X) :
    out h z = out h w ↔ z.1 = w.1 ∧
      (h z.1.1 = 0 ∨ z.2.1 = w.2.1) ∧ (h z.1.2 = 0 ∨ z.2.2 = w.2.2) := by
  unfold out
  rw [Prod.mk.injEq, project_eq, project_eq]
  constructor
  · rintro ⟨⟨ha, hb⟩, hc, hd⟩
    exact ⟨Prod.ext ha hc, hb, hd⟩
  · rintro ⟨ha, hb, hc⟩
    have h₁ := congrArg Prod.fst ha
    have h₂ := congrArg Prod.snd ha
    exact ⟨⟨h₁, hb⟩, h₂, hc⟩

/-- The two original cube parameters suffice to cover the common collapse. -/
theorem pack_surjective (h : X → I) : Surjective (pack h) := by
  intro y
  obtain ⟨⟨x, q⟩, rfl⟩ := project_surjective (joint h) y
  exact ⟨(x, halves q), congrArg (project (joint h)) (Prod.ext rfl (halves.symm_apply_apply _))⟩

/-- Independent parameters cover the whole square. -/
theorem out_surjective (h : X → I) : Surjective (out h) := by
  rintro ⟨x, y⟩
  obtain ⟨⟨a, q⟩, rfl⟩ := project_surjective h x
  obtain ⟨⟨b, r⟩, rfl⟩ := project_surjective h y
  exact ⟨((a, b), q, r), rfl⟩

variable [TopologicalSpace X]

/-- The maximum of the two heights is continuous. -/
theorem continuous_joint (hh : Continuous h) : Continuous (joint h) :=
  (hh.comp continuous_fst).max (hh.comp continuous_snd)

/-- Continuity of the common collapse. -/
theorem continuous_pack (hh : Continuous h) : Continuous (pack h) :=
  (continuous_project (continuous_joint hh)).comp
    (continuous_fst.prodMk (halves.symm.continuous.comp continuous_snd))

/-- Continuity of the two separate collapses. -/
theorem continuous_out (hh : Continuous h) : Continuous (out h) :=
  ((continuous_project hh).comp (continuous_fst.fst.prodMk continuous_snd.fst)).prodMk
    ((continuous_project hh).comp (continuous_fst.snd.prodMk continuous_snd.snd))

/-- A natural quotient map from the common collapse to the square. -/
theorem quotient [CompactSpace X] [T2Space X] (hh : Continuous h) :
    ∃ p : Taper (joint h) → Taper h × Taper h,
      Continuous p ∧ Surjective p ∧ ∀ z, p (pack h z) = out h z := by
  have hk (z w : Domain X) (hz : pack h z = pack h w) : out h z = out h w := by
    rw [pack_eq, joint_zero] at hz
    rw [out_eq]
    rcases hz with ⟨he, ⟨h₁, h₂⟩ | hq⟩
    · exact ⟨he, .inl h₁, .inl h₂⟩
    · exact ⟨he, .inr (congrArg Prod.fst hq), .inr (congrArg Prod.snd hq)⟩
  obtain ⟨p, hp, he⟩ := descend (continuous_pack hh) (pack_surjective h) (continuous_out hh) hk
  refine ⟨p, hp, fun y ↦ ?_, he⟩
  obtain ⟨z, rfl⟩ := out_surjective h y
  exact ⟨pack h z, he z⟩

end TopologyByExample.ConeSquare.Taper
