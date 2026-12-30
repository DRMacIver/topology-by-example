/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.UpperLowerSetTopology
public import Mathlib.Topology.Perfect
import Mathlib.Tactic.TypeStar

/-!
# An open tagged copy of a subspace

Over each point of a distinguished subspace, add a second point which
specialises to the original one. The extra points form an open copy of
the subspace. The first projection is a retraction onto the original copy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Topology Filter

namespace TopologyByExample.TaggedLayer

variable {J : Type*} (D : Set J)

/-- Ordinary points of `J` together with tagged points over `D`, using the
Sierpiński topology on the tag. -/
abbrev Space := {x : J × Prop // x.2 → x.1 ∈ D}

/-- The copy of the original space. -/
def ordinary (x : J) : Space D := ⟨(x, False), False.elim⟩

/-- The open copy of the distinguished subspace. -/
def tagged (x : D) : Space D := ⟨(x.val, True), fun _ ↦ x.property⟩

/-- Forget the tag. -/
def proj {D : Set J} (x : Space D) : J := x.val.1

/-- The projection retracts onto the original space. -/
theorem leftInverse : LeftInverse proj (ordinary D) := fun _ ↦ rfl

/-- The two copies are disjoint. -/
theorem tagged_ne_ordinary (x : D) (y : J) : tagged D x ≠ ordinary D y :=
  fun e ↦ (congrArg (fun z : Space D ↦ z.val.2) e : True = False).mp trivial

/-- Every point belongs to one of the two copies. -/
theorem ordinary_or_tagged (x : Space D) :
    x ∈ range (ordinary D) ∨ x ∈ range (tagged D) := by
  by_cases h : x.val.2
  · exact Or.inr ⟨⟨x.val.1, x.property h⟩, Subtype.ext (Prod.ext rfl (eq_true h).symm)⟩
  · exact Or.inl ⟨x.val.1, Subtype.ext (Prod.ext rfl (eq_false h).symm)⟩

variable [TopologicalSpace J]

/-- Continuity of the projection. -/
theorem continuous_proj : Continuous (proj : Space D → J) := continuous_subtypeVal.fst

/-- Continuity of the original inclusion. -/
theorem continuous_ordinary : Continuous (ordinary D) :=
  (continuous_id.prodMk continuous_const).subtype_mk _

/-- Continuity of the tagged inclusion. -/
theorem continuous_tagged : Continuous (tagged D) :=
  (continuous_subtypeVal.prodMk continuous_const).subtype_mk _

/-- The tagged inclusion is an open embedding. -/
theorem isOpenEmbedding_tagged : IsOpenEmbedding (tagged D) := by
  refine ⟨IsEmbedding.of_comp (continuous_tagged D) (continuous_proj D)
    IsEmbedding.subtypeVal, ?_⟩
  have he : range (tagged D) = (fun x : Space D ↦ x.val.2) ⁻¹' {True} := by
    ext x
    constructor
    · rintro ⟨y, rfl⟩
      rfl
    · intro h
      have ht : x.val.2 = True := h
      exact ⟨⟨_, x.property (ht.mpr trivial)⟩, Subtype.ext (Prod.ext rfl ht.symm)⟩
  rw [he]
  exact isOpen_singleton_true.preimage continuous_subtypeVal.snd

/-- Each tagged point specialises to the ordinary point below it. -/
theorem tagged_specializes (x : D) : tagged D x ⤳ ordinary D x.val :=
  (subtype_specializes_iff _ _).mpr ((specializes_refl x.val).prod
    ((Topology.IsUpperSet.specializes_iff_le (a := True) (b := False)).mpr (fun _ ↦ trivial)))

private theorem not_open_singleton {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [PerfectSpace A] {f : A → B} (hf : Continuous f) (hi : Injective f) (x : A) :
    ¬IsOpen ({f x} : Set B) := by
  intro h
  have ho := h.preimage hf
  rw [← image_singleton, preimage_image_eq _ hi, isOpen_singleton_iff_punctured_nhds] at ho
  exact (PerfectSpace.not_isolated x).ne ho

/-- If neither copy has an isolated point, their union has none. -/
theorem perfectSpace [PerfectSpace J] [PerfectSpace D] : PerfectSpace (Space D) := by
  apply perfectSpace_iff_forall_not_isolated.mpr
  intro x
  by_contra h
  rw [not_neBot, ← isOpen_singleton_iff_punctured_nhds] at h
  rcases ordinary_or_tagged D x with ⟨y, rfl⟩ | ⟨y, rfl⟩
  · exact not_open_singleton (continuous_ordinary D) (leftInverse D).injective y h
  · exact not_open_singleton (continuous_tagged D) (isOpenEmbedding_tagged D).injective y h

end TopologyByExample.TaggedLayer
