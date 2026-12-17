/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer031
public import VaughtConjecture.Layer066
public import VaughtConjecture.Layer100

/-!
# `VaughtConjecture.Layer108`

DAG-level consolidated bundle of 5 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.SemSchemeBoundaryInput
section _Consolidated_001

/-! # Proper boundary from two compatible legal input schemes

The inputs are two actual `SemScheme`s, their point placements, and literal
equality of their common face. Shared occurrence maps and row compatibility
are constructed from restriction; no semantic transport or lifting clause is
an input. The resulting boundary retains all old occurrences and is complete
at proper indices. It has no full-scope cells and is not yet an amalgam.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.SemSchemeBoundaryInput

open AmalgamationPlan AmalgamatedBoundaryPlan AmalgamatedBoundary
open Transform Value ExtOrd

noncomputable section

section Face

variable {m n : ℕ} (D : SemScheme n) (F : SemScheme m) (f : Fin m ↪ Fin n)
  (hv : Finset.univ.image f ∈ D.scheme.plan) (hf : D.restrictFace f hv = F)

/-- The original ordered occurrence map, transported through literal face equality. -/
def faceMap : Cell F.scheme ↪o Cell D.scheme := by
  subst F
  exact CellScheme.restrictFace.toCell D.scheme f hv

theorem faceMap_index (d : Cell F.scheme) :
    D.scheme.cell (faceMap D F f hv hf d) =
      ((F.scheme.scope d).image f, F.scheme.grade d) := by
  subst F
  exact (CellScheme.restrictFace.pushGraded_cell D.scheme f hv d).symm

theorem faceMap_exhaustive (d : Cell D.scheme)
    (hd : D.scheme.scope d ⊆ Finset.univ.image f) :
    ∃ i, faceMap D F f hv hf i = d := by
  subst F
  exact CellScheme.restrictFace.exists_toCell_eq D.scheme f hv hd

/-- Equality includes every actual shared row argument, and bottom outside its lower set. -/
theorem faceMap_total (c d : Cell F.scheme) :
    AmalgamatedBoundaryRows.total D.rows (faceMap D F f hv hf c)
      (faceMap D F f hv hf d) = AmalgamatedBoundaryRows.total F.rows c d := by
  subst F
  classical
  change AmalgamatedBoundaryRows.total D.rows
      (CellScheme.restrictFace.toCell D.scheme f hv c)
      (CellScheme.restrictFace.toCell D.scheme f hv d) = _
  by_cases h : GradedLe ((D.restrictFace f hv).scheme.cell d)
      ((D.restrictFace f hv).scheme.cell c)
  · have h' := CellScheme.restrictFace.gradedLe_of_restrictFace D.scheme f hv h
    rw [AmalgamatedBoundaryRows.total_below _ _ ⟨_, h'⟩,
      AmalgamatedBoundaryRows.total_below _ _ ⟨_, h⟩]
    rfl
  · rw [AmalgamatedBoundaryRows.total_outside _ _ _ h,
      AmalgamatedBoundaryRows.total_outside _ _ _ (fun h' =>
        h ((CellScheme.restrictFace.gradedLe_restrictFace_iff D.scheme f hv).mpr h'))]

end Face

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} (s : Step A)

/-- Geometric presentation of two legal coatom inputs with one literal common face.
There are no output consistency, completion, or lifting fields. -/
structure Input (m nL nR : ℕ) where
  left : SemScheme nL
  right : SemScheme nR
  common : SemScheme m
  placeLeft : Fin nL ↪ ι
  placeRight : Fin nR ↪ ι
  imageLeft : Finset.univ.image placeLeft = A.erase s.a
  imageRight : Finset.univ.image placeRight = A.erase s.b
  commonLeft : Fin m ↪ Fin nL
  commonRight : Fin m ↪ Fin nR
  visibleLeft : Finset.univ.image commonLeft ∈ left.scheme.plan
  visibleRight : Finset.univ.image commonRight ∈ right.scheme.plan
  faceLeft : left.restrictFace commonLeft visibleLeft = common
  faceRight : right.restrictFace commonRight visibleRight = common
  commute : commonLeft.trans placeLeft = commonRight.trans placeRight
  intersection : (Finset.univ.image commonLeft).image placeLeft =
    A.erase s.a ∩ A.erase s.b
  planLeft : left.scheme.plan.image (Finset.image placeLeft) = s.left
  planRight : right.scheme.plan.image (Finset.image placeRight) = s.right

namespace Input

variable {s} {m nL nR : ℕ} (I : Input s m nL nR)

abbrev leftScheme := pointImage I.left.scheme I.placeLeft I.imageLeft
abbrev rightScheme := pointImage I.right.scheme I.placeRight I.imageRight
abbrev leftRows := PointImageSemantics.rows I.left.scheme I.placeLeft I.imageLeft I.left.rows
abbrev rightRows := PointImageSemantics.rows I.right.scheme I.placeRight I.imageRight I.right.rows

private theorem common_image_right :
    (Finset.univ.image I.commonRight).image I.placeRight =
      A.erase s.a ∩ A.erase s.b := by
  rw [Finset.image_image, ← I.intersection, Finset.image_image]
  exact congrArg (fun e : Fin m ↪ ι => Finset.univ.image e) I.commute.symm

private theorem image_common (T : Finset (Fin m)) :
    (T.image I.commonLeft).image I.placeLeft =
      (T.image I.commonRight).image I.placeRight := by
  rw [Finset.image_image, Finset.image_image]
  exact congrArg (fun e : Fin m ↪ ι => T.image e) I.commute

/-- The overlap is derived from the actual restricted occurrence enumerations. -/
def shared : Overlap I.leftScheme I.rightScheme I.common.scheme.card where
  f := (faceMap I.left I.common I.commonLeft I.visibleLeft I.faceLeft).toEmbedding
  g := (faceMap I.right I.common I.commonRight I.visibleRight I.faceRight).toEmbedding
  f_mono := (faceMap I.left I.common I.commonLeft I.visibleLeft I.faceLeft).strictMono
  g_mono := (faceMap I.right I.common I.commonRight I.visibleRight I.faceRight).strictMono
  shared d := by
    change ((I.left.scheme.cell
        (faceMap I.left I.common I.commonLeft I.visibleLeft I.faceLeft d)).1.image I.placeLeft,
        (I.left.scheme.cell
          (faceMap I.left I.common I.commonLeft I.visibleLeft I.faceLeft d)).2) =
      ((I.right.scheme.cell
        (faceMap I.right I.common I.commonRight I.visibleRight I.faceRight d)).1.image I.placeRight,
        (I.right.scheme.cell
          (faceMap I.right I.common I.commonRight I.visibleRight I.faceRight d)).2)
    rw [faceMap_index I.left I.common I.commonLeft I.visibleLeft I.faceLeft d,
      faceMap_index I.right I.common I.commonRight I.visibleRight I.faceRight d]
    exact Prod.ext (image_common I _) rfl
  left_exhaustive d hd := by
    apply faceMap_exhaustive
    apply (Finset.image_subset_image_iff I.placeLeft.injective).mp
    rw [I.intersection]
    exact Finset.subset_inter
      (by rw [← I.imageLeft]; exact Finset.image_subset_image (Finset.subset_univ _)) hd
  right_exhaustive d hd := by
    apply faceMap_exhaustive
    apply (Finset.image_subset_image_iff I.placeRight.injective).mp
    rw [common_image_right I]
    exact Finset.subset_inter hd
      (by rw [← I.imageRight]; exact Finset.image_subset_image (Finset.subset_univ _))

theorem compatible : AmalgamatedBoundaryRows.Compatible s I.leftScheme I.rightScheme
    I.shared I.leftRows I.rightRows := by
  intro c d
  exact (PointImageSemantics.total_eq I.left.scheme I.placeLeft I.imageLeft I.left.rows
    (I.shared.f c) (I.shared.f d)).trans
    (((faceMap_total I.left I.common I.commonLeft I.visibleLeft I.faceLeft c d).trans
      (faceMap_total I.right I.common I.commonRight I.visibleRight I.faceRight c d).symm).trans
      (PointImageSemantics.total_eq I.right.scheme I.placeRight I.imageRight I.right.rows
        (I.shared.g c) (I.shared.g d)).symm)

abbrev boundary := AmalgamatedBoundary.scheme s I.leftScheme I.rightScheme I.shared
  I.planLeft I.planRight
abbrev rows := AmalgamatedBoundaryRows.rows s I.leftScheme I.rightScheme I.shared
  I.planLeft I.planRight I.leftRows I.rightRows I.compatible

def leftFace : ExactSemanticFace I.leftRows I.rows :=
  AmalgamatedBoundarySemantics.leftFace s I.leftScheme I.rightScheme I.shared
    I.planLeft I.planRight I.leftRows I.rightRows I.compatible

def rightFace : ExactSemanticFace I.rightRows I.rows :=
  AmalgamatedBoundarySemantics.rightFace s I.leftScheme I.rightScheme I.shared
    I.planLeft I.planRight I.leftRows I.rightRows I.compatible

theorem consistent : I.rows.IsConsistent :=
  AmalgamatedBoundarySemantics.consistent s I.leftScheme I.rightScheme I.shared
    I.planLeft I.planRight I.leftRows I.rightRows I.compatible
    (PointImageSemantics.consistent _ _ _ _ I.left.consistent)
    (PointImageSemantics.consistent _ _ _ _ I.right.consistent)

theorem coded : I.rows.IsCoded :=
  AmalgamatedBoundarySemantics.coded s I.leftScheme I.rightScheme I.shared
    I.planLeft I.planRight I.leftRows I.rightRows I.compatible
    (PointImageSemantics.coded _ _ _ _ I.left.rows_coded)
    (PointImageSemantics.coded _ _ _ _ I.right.rows_coded)

theorem proper (d : Cell I.boundary) : I.boundary.scope d ≠ A :=
  AmalgamatedBoundary.scope_proper s I.leftScheme I.rightScheme I.shared
    I.planLeft I.planRight d

theorem complete_proper {J : Finset ι × ℕ} (hJ : J ∈ Plan.gradedPlan I.boundary.plan)
    (hproper : J.1 ≠ A) : ∃ d, I.boundary.cell d = J :=
  AmalgamatedBoundary.complete_proper s I.leftScheme I.rightScheme I.shared
    I.planLeft I.planRight
    (pointImage_complete _ _ _ I.left.complete)
    (pointImage_complete _ _ _ I.right.complete) hJ hproper

theorem covered (d : Cell I.boundary) :
    I.boundary.scope d ⊆ A.erase s.a ∨ I.boundary.scope d ⊆ A.erase s.b := by
  rcases AmalgamatedBoundaryRows.covered s I.leftScheme I.rightScheme I.shared
    I.planLeft I.planRight d with ⟨d, rfl⟩ | ⟨d, rfl⟩
  · exact Or.inl (by
      change (I.boundary.cell _).1 ⊆ _
      rw [AmalgamatedBoundary.left_index s I.leftScheme I.rightScheme I.shared
        I.planLeft I.planRight d]
      exact I.leftScheme.isPlan.subset_of_mem (I.leftScheme.scope_mem_plan d))
  · exact Or.inr (by
      change (I.boundary.cell _).1 ⊆ _
      rw [AmalgamatedBoundary.right_index s I.leftScheme I.rightScheme I.shared
        I.planLeft I.planRight d]
      exact I.rightScheme.isPlan.subset_of_mem (I.rightScheme.scope_mem_plan d))

theorem grade_le (d : Cell I.boundary) : I.boundary.grade d ≤ max nL nR := by
  rcases AmalgamatedBoundaryRows.covered s I.leftScheme I.rightScheme I.shared
    I.planLeft I.planRight d with ⟨d, rfl⟩ | ⟨d, rfl⟩
  · change (I.boundary.cell _).2 ≤ _
    rw [AmalgamatedBoundary.left_index s I.leftScheme I.rightScheme I.shared
      I.planLeft I.planRight d]
    have hd : I.left.scheme.grade d ≤ nL := by
      simpa using (I.left.scheme.grade_le_card_scope d).trans (Finset.card_le_univ _)
    exact hd.trans (le_max_left _ _)
  · change (I.boundary.cell _).2 ≤ _
    rw [AmalgamatedBoundary.right_index s I.leftScheme I.rightScheme I.shared
      I.planLeft I.planRight d]
    have hd : I.right.scheme.grade d ≤ nR := by
      simpa using (I.right.scheme.grade_le_card_scope d).trans (Finset.card_le_univ _)
    exact hd.trans (le_max_right _ _)

include I in
theorem card_left : (A.erase s.a).card = nL := by
  rw [← I.imageLeft, Finset.card_image_of_injective _ I.placeLeft.injective]
  exact Finset.card_fin nL

include I in
theorem card_right : (A.erase s.b).card = nR := by
  rw [← I.imageRight, Finset.card_image_of_injective _ I.placeRight.injective]
  exact Finset.card_fin nR

theorem left_visible : A.erase s.a ∈ I.boundary.plan :=
  Finset.mem_union_left _ (Finset.mem_union_left _ s.left_plan.domain_mem)

theorem right_visible : A.erase s.b ∈ I.boundary.plan :=
  Finset.mem_union_left _ (Finset.mem_union_right _ s.right_plan.domain_mem)

theorem intersection_visible : A.erase s.a ∩ A.erase s.b ∈ I.boundary.plan := by
  rw [AmalgamatedBoundaryPlan.erased_inter s]
  exact Finset.mem_union_left _ (Finset.mem_union_left _ s.common_left)

theorem proper_scope_cover {C : Finset ι} (hC : C ∈ I.boundary.plan) (hne : C ≠ A) :
    C ⊆ A.erase s.a ∨ C ⊆ A.erase s.b := by
  change C ∈ s.left ∪ s.right ∪ {A} at hC
  rcases Finset.mem_union.mp hC with hC | hC
  · exact (Finset.mem_union.mp hC).imp s.left_plan.subset_of_mem s.right_plan.subset_of_mem
  · exact False.elim (hne (Finset.mem_singleton.mp hC))

/-- The proper-target lifting hypotheses come from the original legal inputs. -/
theorem proper_lift {CI BJ : Finset ι × ℕ}
    (hCI : CI ∈ Plan.gradedPlan I.boundary.plan)
    (hBJ : BJ ∈ Plan.gradedPlan I.boundary.plan) (h : GradedLe CI BJ)
    (hne : CI ≠ BJ) (hB : BJ.1 ≠ A)
    (p : I.boundary.below CI → ExtOrd) (q : I.boundary.below BJ → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow I.rows CI p) (hq : RespectsSemanticsBelow I.rows BJ q)
    (hγ : extVisibilityReplace γ BJ.2 BJ.2 = γ)
    (ha : ∀ d, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ q', RespectsSemanticsBelow I.rows BJ q' ∧
      (∀ d, min (q' d) γ = min (q d) γ) ∧
      ∀ d, q' (CellScheme.below.mono h d) = p d :=
  AmalgamatedBoundarySemantics.proper_lift s I.leftScheme I.rightScheme I.shared
    I.planLeft I.planRight I.leftRows I.rightRows I.compatible
    (PointImageSemantics.bountiful _ _ _ _ I.left.complete I.left.bountiful)
    (PointImageSemantics.bountiful _ _ _ _ I.right.complete I.right.bountiful)
    hCI hBJ h hne hB p q γ hp hq hγ ha

end Input
end
end VaughtConjecture.Knight.SemSchemeBoundaryInput

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.CoatomBoundaryPresentation
section _Consolidated_002

/-! # Deriving the placed boundary from abstract coatom inputs

The two embeddings and literal common-face restrictions determine every
geometric field of `SemSchemeBoundaryInput.Input`. No plan, overlap map,
semantic compatibility, or old-face lifting hypothesis is supplied separately.
This constructs the proper boundary, not full-scope rows or an amalgam type.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.CoatomBoundaryPresentation

open AmalgamationPlan AmalgamatedBoundaryPlan SemSchemeBoundaryInput

noncomputable section

variable {n : ℕ}

theorem exists_missing (f : Fin (n + 1) ↪ Fin (n + 2)) :
    ∃ a, Finset.univ.image f = Finset.univ.erase a := by
  classical
  have hc : (Finset.univ \ Finset.univ.image f).card = 1 := by
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ _),
      Finset.card_image_of_injective _ f.injective]
    simp
  obtain ⟨a, ha⟩ := Finset.card_eq_one.mp hc
  refine ⟨a, ?_⟩
  ext x
  have hx := Finset.ext_iff.mp ha x
  simp only [Finset.mem_sdiff, Finset.mem_univ, true_and, Finset.mem_singleton] at hx
  simp only [Finset.mem_erase, Finset.mem_univ, and_true]
  tauto

def missing (f : Fin (n + 1) ↪ Fin (n + 2)) : Fin (n + 2) :=
  Classical.choose (exists_missing f)

theorem image_missing (f : Fin (n + 1) ↪ Fin (n + 2)) :
    Finset.univ.image f = Finset.univ.erase (missing f) :=
  Classical.choose_spec (exists_missing f)

variable (C : CoatomPair n)

theorem missing_ne : missing C.f₁ ≠ missing C.f₂ := by
  intro h
  apply C.ne
  rw [image_missing, image_missing, h]

/-- Commutation and cardinalities force the shared image to be the full intersection. -/
theorem common_image :
    (Finset.univ.image C.g₁).image C.f₁ =
      (Finset.univ.erase (missing C.f₁)).erase (missing C.f₂) := by
  classical
  have hcomm : (Finset.univ.image C.g₁).image C.f₁ =
      (Finset.univ.image C.g₂).image C.f₂ := by
    rw [Finset.image_image, Finset.image_image]
    exact congrArg (fun e : Fin n ↪ Fin (n + 2) => Finset.univ.image e) C.comm
  apply Finset.eq_of_subset_of_card_le
  · intro x hx
    have hl : x ∈ Finset.univ.image C.f₁ :=
      Finset.image_subset_image (Finset.subset_univ _) hx
    have hr : x ∈ Finset.univ.image C.f₂ :=
      Finset.image_subset_image (Finset.subset_univ _) (hcomm ▸ hx)
    rw [image_missing] at hl hr
    exact Finset.mem_erase.mpr ⟨(Finset.mem_erase.mp hr).1, hl⟩
  · rw [Finset.card_image_of_injective _ C.f₁.injective,
      Finset.card_image_of_injective _ C.g₁.injective,
      Finset.card_erase_of_mem (Finset.mem_erase.mpr
        ⟨(missing_ne C).symm, Finset.mem_univ _⟩),
      Finset.card_erase_of_mem (Finset.mem_univ _)]
    simp

/-- Only literal legal input schemes and their visible common restriction. -/
structure Data where
  left : SemScheme (n + 1)
  right : SemScheme (n + 1)
  common : SemScheme n
  visibleLeft : Finset.univ.image C.g₁ ∈ left.scheme.plan
  visibleRight : Finset.univ.image C.g₂ ∈ right.scheme.plan
  faceLeft : left.restrictFace C.g₁ visibleLeft = common
  faceRight : right.restrictFace C.g₂ visibleRight = common

namespace Data

variable {C} (D : Data C)

theorem common_image_right :
    (Finset.univ.image C.g₂).image C.f₂ =
      (Finset.univ.erase (missing C.f₁)).erase (missing C.f₂) := by
  rw [← common_image C, Finset.image_image, Finset.image_image]
  exact congrArg (fun e : Fin n ↪ Fin (n + 2) => Finset.univ.image e) C.comm.symm

theorem common_plan :
    Plan.restrictPlan (D.left.scheme.plan.image (Finset.image C.f₁))
        ((Finset.univ.erase (missing C.f₁)).erase (missing C.f₂)) =
      Plan.restrictPlan (D.right.scheme.plan.image (Finset.image C.f₂))
        ((Finset.univ.erase (missing C.f₁)).erase (missing C.f₂)) := by
  rw [← common_image C, restrictPlan_image,
    ← image_restrictFace_plan D.left.scheme C.g₁ D.visibleLeft]
  rw [common_image C, ← common_image_right (C := C), restrictPlan_image,
    ← image_restrictFace_plan D.right.scheme C.g₂ D.visibleRight]
  have hl := congrArg (fun E : SemScheme n => E.scheme.plan) D.faceLeft
  have hr := congrArg (fun E : SemScheme n => E.scheme.plan) D.faceRight
  change (D.left.scheme.restrictFace C.g₁ D.visibleLeft).plan = _ at hl
  change (D.right.scheme.restrictFace C.g₂ D.visibleRight).plan = _ at hr
  rw [hl, hr, Finset.image_image, Finset.image_image]
  congr 1
  funext T
  simp only [Function.comp_apply, Finset.image_image]
  exact congrArg (fun e : Fin n ↪ Fin (n + 2) => T.image e) C.comm

/-- The step plan is derived, including its common restriction equation. -/
def step : Step (Finset.univ : Finset (Fin (n + 2))) where
  a := missing C.f₁
  b := missing C.f₂
  ha := Finset.mem_univ _
  hb := Finset.mem_univ _
  different := missing_ne C
  left := D.left.scheme.plan.image (Finset.image C.f₁)
  right := D.right.scheme.plan.image (Finset.image C.f₂)
  left_plan := image_missing C.f₁ ▸ Plan.isPlan_image C.f₁ D.left.scheme.isPlan
  right_plan := image_missing C.f₂ ▸ Plan.isPlan_image C.f₂ D.right.scheme.isPlan
  common_left := common_image C ▸ Finset.mem_image_of_mem _ D.visibleLeft
  common_right := common_image_right (C := C) ▸ Finset.mem_image_of_mem _ D.visibleRight
  common := common_plan D

/-- Canonical adapter to the proper-boundary constructor; all geometry is proved. -/
def input : Input D.step n (n + 1) (n + 1) where
  left := D.left
  right := D.right
  common := D.common
  placeLeft := C.f₁
  placeRight := C.f₂
  imageLeft := image_missing C.f₁
  imageRight := image_missing C.f₂
  commonLeft := C.g₁
  commonRight := C.g₂
  visibleLeft := D.visibleLeft
  visibleRight := D.visibleRight
  faceLeft := D.faceLeft
  faceRight := D.faceRight
  commute := C.comm
  intersection := by
    rw [AmalgamatedBoundaryPlan.erased_inter]
    exact common_image C
  planLeft := rfl
  planRight := rfl

end Data

/-- Compatible stage types provide the raw input data, with their original schemes literal.
The labels are not extended here. -/
def of_compatible {α : Ordinal.{0}} {pa pb : S α (n + 1)}
    (h : C.Compatible pa pb) : Data C := by
  classical
  let r := Classical.choose h
  have hl := (Classical.choose_spec h).1
  have hr := (Classical.choose_spec h).2
  let vl := Classical.choose (face_of_typeMap_eq_some C.g₁ hl)
  let vr := Classical.choose (face_of_typeMap_eq_some C.g₂ hr)
  exact ⟨pa.scheme, pb.scheme, r.scheme, vl, vr,
    Classical.choose_spec (face_of_typeMap_eq_some C.g₁ hl),
    Classical.choose_spec (face_of_typeMap_eq_some C.g₂ hr)⟩

end
end VaughtConjecture.Knight.CoatomBoundaryPresentation

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.WholeDonorBoundary
section _Consolidated_003

/-! # The ordered inherited boundary from literal legal input faces

Generalizes `SemSchemeBoundaryInput` beyond coatom geometry, reusing its
restriction-derived face maps. The inputs give actual schemes, a common literal
face, point placements and a common support plan. Shared rows, exact semantic
faces, consistency, coding and lawful pasting are outputs, not hypotheses.

This constructs no mixed owners and does not claim bountifulness of the union.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.WholeDonorBoundary

open AmalgamationPlan Transform Value ExtOrd
open AmalgamatedBoundary (Overlap pointImage pointImage_complete)
open SemSchemeBoundaryInput (faceMap faceMap_index faceMap_exhaustive faceMap_total)
noncomputable section

variable {ι : Type*} [DecidableEq ι] (A B C : Finset ι)
variable (R : Finset (Finset ι))

/-- Two legal inputs on arbitrary faces with one literal common face.
Only point placements, plan restrictions, and input equalities are fields;
output consistency, row compatibility, and lower-domain transport are derived. -/
structure Input (m nL nR : ℕ) where
  isPlan : Plan.IsPlan A R
  left : SemScheme nL
  right : SemScheme nR
  common : SemScheme m
  placeLeft : Fin nL ↪ ι
  placeRight : Fin nR ↪ ι
  imageLeft : Finset.univ.image placeLeft = B
  imageRight : Finset.univ.image placeRight = C
  commonLeft : Fin m ↪ Fin nL
  commonRight : Fin m ↪ Fin nR
  visibleLeft : Finset.univ.image commonLeft ∈ left.scheme.plan
  visibleRight : Finset.univ.image commonRight ∈ right.scheme.plan
  faceLeft : left.restrictFace commonLeft visibleLeft = common
  faceRight : right.restrictFace commonRight visibleRight = common
  commute : commonLeft.trans placeLeft = commonRight.trans placeRight
  intersection : (Finset.univ.image commonLeft).image placeLeft =
    B ∩ C
  planLeft : Plan.restrictPlan R B = left.scheme.plan.image (Finset.image placeLeft)
  planRight : Plan.restrictPlan R C = right.scheme.plan.image (Finset.image placeRight)

namespace Input

variable {A B C R} {m nL nR : ℕ} (I : Input A B C R m nL nR)

abbrev leftScheme := pointImage I.left.scheme I.placeLeft I.imageLeft
abbrev rightScheme := pointImage I.right.scheme I.placeRight I.imageRight
abbrev leftRows := PointImageSemantics.rows I.left.scheme I.placeLeft I.imageLeft I.left.rows
abbrev rightRows := PointImageSemantics.rows I.right.scheme I.placeRight I.imageRight I.right.rows

private theorem common_image_right :
    (Finset.univ.image I.commonRight).image I.placeRight =
      B ∩ C := by
  rw [Finset.image_image, ← I.intersection, Finset.image_image]
  exact congrArg (fun e : Fin m ↪ ι => Finset.univ.image e) I.commute.symm

private theorem image_common (T : Finset (Fin m)) :
    (T.image I.commonLeft).image I.placeLeft =
      (T.image I.commonRight).image I.placeRight := by
  rw [Finset.image_image, Finset.image_image]
  exact congrArg (fun e : Fin m ↪ ι => T.image e) I.commute

/-- The overlap is derived from the actual restricted occurrence enumerations. -/
def shared : Overlap I.leftScheme I.rightScheme I.common.scheme.card where
  f := (faceMap I.left I.common I.commonLeft I.visibleLeft I.faceLeft).toEmbedding
  g := (faceMap I.right I.common I.commonRight I.visibleRight I.faceRight).toEmbedding
  f_mono := (faceMap I.left I.common I.commonLeft I.visibleLeft I.faceLeft).strictMono
  g_mono := (faceMap I.right I.common I.commonRight I.visibleRight I.faceRight).strictMono
  shared d := by
    change ((I.left.scheme.cell
        (faceMap I.left I.common I.commonLeft I.visibleLeft I.faceLeft d)).1.image I.placeLeft,
        (I.left.scheme.cell
          (faceMap I.left I.common I.commonLeft I.visibleLeft I.faceLeft d)).2) =
      ((I.right.scheme.cell
        (faceMap I.right I.common I.commonRight I.visibleRight I.faceRight d)).1.image I.placeRight,
        (I.right.scheme.cell
          (faceMap I.right I.common I.commonRight I.visibleRight I.faceRight d)).2)
    rw [faceMap_index I.left I.common I.commonLeft I.visibleLeft I.faceLeft d,
      faceMap_index I.right I.common I.commonRight I.visibleRight I.faceRight d]
    exact Prod.ext (image_common I _) rfl
  left_exhaustive d hd := by
    apply faceMap_exhaustive
    apply (Finset.image_subset_image_iff I.placeLeft.injective).mp
    rw [I.intersection]
    exact Finset.subset_inter
      ((Finset.image_subset_image (Finset.subset_univ _)).trans
        (Finset.subset_of_eq I.imageLeft)) hd
  right_exhaustive d hd := by
    apply faceMap_exhaustive
    apply (Finset.image_subset_image_iff I.placeRight.injective).mp
    rw [common_image_right I]
    exact Finset.subset_inter hd
      ((Finset.image_subset_image (Finset.subset_univ _)).trans
        (Finset.subset_of_eq I.imageRight))

theorem compatible : OrderedFaceBoundaryRows.Compatible I.leftScheme I.rightScheme
    I.shared I.leftRows I.rightRows := by
  intro c d
  exact (PointImageSemantics.total_eq I.left.scheme I.placeLeft I.imageLeft I.left.rows
    (I.shared.f c) (I.shared.f d)).trans
    (((faceMap_total I.left I.common I.commonLeft I.visibleLeft I.faceLeft c d).trans
      (faceMap_total I.right I.common I.commonRight I.visibleRight I.faceRight c d).symm).trans
      (PointImageSemantics.total_eq I.right.scheme I.placeRight I.imageRight I.right.rows
        (I.shared.g c) (I.shared.g d)).symm)

theorem leftPlan_le : I.leftScheme.plan ⊆ R := by
  intro S hS
  change S ∈ I.left.scheme.plan.image (Finset.image I.placeLeft) at hS
  rw [← I.planLeft] at hS
  exact (Finset.mem_inter.mp hS).1

theorem rightPlan_le : I.rightScheme.plan ⊆ R := by
  intro S hS
  change S ∈ I.right.scheme.plan.image (Finset.image I.placeRight) at hS
  rw [← I.planRight] at hS
  exact (Finset.mem_inter.mp hS).1

abbrev boundary := OrderedFaceBoundary.scheme I.leftScheme I.rightScheme I.shared
  R I.isPlan I.leftPlan_le I.rightPlan_le
abbrev rows := OrderedFaceBoundaryRows.rows I.leftScheme I.rightScheme I.shared
  R I.isPlan I.leftPlan_le I.rightPlan_le I.leftRows I.rightRows I.compatible

def leftFace : ExactSemanticFace I.leftRows I.rows :=
  OrderedFaceBoundarySemantics.leftFace I.leftScheme I.rightScheme I.shared
    R I.isPlan I.leftPlan_le I.rightPlan_le I.leftRows I.rightRows I.compatible

def rightFace : ExactSemanticFace I.rightRows I.rows :=
  OrderedFaceBoundarySemantics.rightFace I.leftScheme I.rightScheme I.shared
    R I.isPlan I.leftPlan_le I.rightPlan_le I.leftRows I.rightRows I.compatible

theorem consistent : I.rows.IsConsistent :=
  OrderedFaceBoundarySemantics.consistent I.leftScheme I.rightScheme I.shared
    R I.isPlan I.leftPlan_le I.rightPlan_le I.leftRows I.rightRows I.compatible
    (PointImageSemantics.consistent _ _ _ _ I.left.consistent)
    (PointImageSemantics.consistent _ _ _ _ I.right.consistent)

theorem coded : I.rows.IsCoded :=
  OrderedFaceBoundarySemantics.coded I.leftScheme I.rightScheme I.shared
    R I.isPlan I.leftPlan_le I.rightPlan_le I.leftRows I.rightRows I.compatible
    (PointImageSemantics.coded _ _ _ _ I.left.rows_coded)
    (PointImageSemantics.coded _ _ _ _ I.right.rows_coded)

theorem left_order : StrictMono I.leftFace.map :=
  OrderedFaceBoundary.left_order I.leftScheme I.rightScheme I.shared
    R I.isPlan I.leftPlan_le I.rightPlan_le

theorem right_order : StrictMono I.rightFace.map :=
  OrderedFaceBoundary.right_order I.leftScheme I.rightScheme I.shared
    R I.isPlan I.leftPlan_le I.rightPlan_le

theorem shared_cell (d : Cell I.common.scheme) :
    I.leftFace.map (I.shared.f d) = I.rightFace.map (I.shared.g d) :=
  OrderedFaceBoundaryRows.shared_cell I.leftScheme I.rightScheme I.shared
    R I.isPlan I.leftPlan_le I.rightPlan_le d

/-- A complete target vector is lawful precisely when both literal inputs are. -/
theorem respects_iff (p : Cell I.boundary → ExtOrd) :
    RespectsSemantics I.rows p ↔
      RespectsSemantics I.left.rows (p ∘ I.leftFace.map) ∧
      RespectsSemantics I.right.rows (p ∘ I.rightFace.map) := by
  rw [OrderedFaceBoundarySemantics.respects_iff]
  exact and_congr
    (PointImageSemantics.respects_iff _ _ _ _ _)
    (PointImageSemantics.respects_iff _ _ _ _ _)

def paste (p : Cell I.left.scheme → ExtOrd) (q : Cell I.right.scheme → ExtOrd) :
    Cell I.boundary → ExtOrd :=
  OrderedFaceBoundarySemantics.paste I.leftScheme I.rightScheme I.shared
    R I.isPlan I.leftPlan_le I.rightPlan_le p q

theorem paste_left (p : Cell I.left.scheme → ExtOrd) (q : Cell I.right.scheme → ExtOrd)
    (d : Cell I.left.scheme) : I.paste p q (I.leftFace.map d) = p d :=
  OrderedFaceBoundarySemantics.paste_left I.leftScheme I.rightScheme I.shared
    R I.isPlan I.leftPlan_le I.rightPlan_le p q d

theorem paste_right (p : Cell I.left.scheme → ExtOrd) (q : Cell I.right.scheme → ExtOrd)
    (h : ∀ i, p (I.shared.f i) = q (I.shared.g i)) (d : Cell I.right.scheme) :
    I.paste p q (I.rightFace.map d) = q d :=
  OrderedFaceBoundarySemantics.paste_right I.leftScheme I.rightScheme I.shared
    R I.isPlan I.leftPlan_le I.rightPlan_le p q h d

/-- The selected inherited display needs agreement only on the literal common face. -/
theorem paste_respects {p : Cell I.left.scheme → ExtOrd} {q : Cell I.right.scheme → ExtOrd}
    (hp : RespectsSemantics I.left.rows p) (hq : RespectsSemantics I.right.rows q)
    (h : ∀ i, p (I.shared.f i) = q (I.shared.g i)) :
    RespectsSemantics I.rows (I.paste p q) := by
  apply (I.respects_iff _).mpr
  constructor
  · have he : I.paste p q ∘ I.leftFace.map = p := funext (I.paste_left p q)
    exact he.symm ▸ hp
  · have he : I.paste p q ∘ I.rightFace.map = q := funext (I.paste_right p q h)
    exact he.symm ▸ hq

/-- No selected source inventory is needed to paste arbitrary compatible lawful inputs. -/
theorem exists_section {p : Cell I.left.scheme → ExtOrd} {q : Cell I.right.scheme → ExtOrd}
    (hp : RespectsSemantics I.left.rows p) (hq : RespectsSemantics I.right.rows q)
    (h : ∀ i, p (I.shared.f i) = q (I.shared.g i)) :
    ∃ t, RespectsSemantics I.rows t ∧
      (∀ d, t (I.leftFace.map d) = p d) ∧ ∀ d, t (I.rightFace.map d) = q d :=
  ⟨I.paste p q, I.paste_respects hp hq h, I.paste_left p q, I.paste_right p q h⟩

theorem left_mem {J : Finset ι × ℕ} (hJ : J ∈ Plan.gradedPlan R) (hB : J.1 ⊆ B) :
    J ∈ Plan.gradedPlan I.leftScheme.plan := by
  obtain ⟨hm, hp, hc⟩ := Plan.mem_gradedPlan.mp hJ
  refine Plan.mem_gradedPlan.mpr ⟨?_, hp, hc⟩
  change J.1 ∈ I.left.scheme.plan.image (Finset.image I.placeLeft)
  rw [← I.planLeft]
  exact Finset.mem_inter.mpr ⟨hm, Finset.mem_powerset.mpr hB⟩

theorem right_mem {J : Finset ι × ℕ} (hJ : J ∈ Plan.gradedPlan R) (hC : J.1 ⊆ C) :
    J ∈ Plan.gradedPlan I.rightScheme.plan := by
  obtain ⟨hm, hp, hc⟩ := Plan.mem_gradedPlan.mp hJ
  refine Plan.mem_gradedPlan.mpr ⟨?_, hp, hc⟩
  change J.1 ∈ I.right.scheme.plan.image (Finset.image I.placeRight)
  rw [← I.planRight]
  exact Finset.mem_inter.mpr ⟨hm, Finset.mem_powerset.mpr hC⟩

/-- Exactly the old point scopes are occupied; no mixed owner is hidden in this boundary. -/
theorem occupied_iff {J : Finset ι × ℕ} (hJ : J ∈ Plan.gradedPlan R) :
    (∃ d, I.boundary.cell d = J) ↔ J.1 ⊆ B ∨ J.1 ⊆ C := by
  constructor
  · rintro ⟨d, rfl⟩
    rcases OrderedFaceBoundaryRows.covered I.leftScheme I.rightScheme I.shared
      R I.isPlan I.leftPlan_le I.rightPlan_le d with ⟨d, rfl⟩ | ⟨d, rfl⟩
    · exact Or.inl (by
        rw [OrderedFaceBoundary.left_index]
        exact I.leftScheme.isPlan.subset_of_mem (I.leftScheme.scope_mem_plan d))
    · exact Or.inr (by
        rw [OrderedFaceBoundary.right_index]
        exact I.rightScheme.isPlan.subset_of_mem (I.rightScheme.scope_mem_plan d))
  · intro h
    apply OrderedFaceBoundary.complete_on_input I.leftScheme I.rightScheme I.shared
      R I.isPlan I.leftPlan_le I.rightPlan_le
      (pointImage_complete _ _ _ I.left.complete)
      (pointImage_complete _ _ _ I.right.complete)
    exact h.imp (I.left_mem hJ) (I.right_mem hJ)

/-- Every lifting problem whose upper scope stays inside either original face
is inherited at the original cap, for arbitrary lawful target-local ambients. -/
theorem inherited_lift {CI BJ : Finset ι × ℕ}
    (hCI : CI ∈ Plan.gradedPlan R) (hBJ : BJ ∈ Plan.gradedPlan R)
    (h : GradedLe CI BJ) (hne : CI ≠ BJ) (hscope : BJ.1 ⊆ B ∨ BJ.1 ⊆ C)
    (p : I.boundary.below CI → ExtOrd) (q : I.boundary.below BJ → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow I.rows CI p) (hq : RespectsSemanticsBelow I.rows BJ q)
    (hγ : extVisibilityReplace γ BJ.2 BJ.2 = γ)
    (ha : ∀ d, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ q', RespectsSemanticsBelow I.rows BJ q' ∧
      (∀ d, min (q' d) γ = min (q d) γ) ∧
      ∀ d, q' (CellScheme.below.mono h d) = p d := by
  rcases hscope with hl | hr
  · exact I.leftFace.lift hl (I.left_mem hCI (h.1.trans hl)) (I.left_mem hBJ hl) h hne
      (PointImageSemantics.bountiful _ _ _ _ I.left.complete I.left.bountiful)
      p q γ hp hq hγ ha
  · exact I.rightFace.lift hr (I.right_mem hCI (h.1.trans hr)) (I.right_mem hBJ hr) h hne
      (PointImageSemantics.bountiful _ _ _ _ I.right.complete I.right.bountiful)
      p q γ hp hq hγ ha

end Input
end
end VaughtConjecture.Knight.WholeDonorBoundary

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.OrderedFaceRestriction
section _Consolidated_004

/-! # Literal ordered restrictions of the inherited boundary

An occurrence-exact semantic face with a strictly increasing occurrence map
and the correct plan restricts literally to its input cell scheme. The
restricted occurrence map is the installed map, even when the input is not
an initial segment. Rows are recovered on every original lower-domain argument.

Both faces of `WholeDonorBoundary` satisfy these hypotheses. No legality of
the incomplete boundary, or of a future mixed completion, is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.OrderedFaceRestriction

open AmalgamationPlan Transform Value ExtOrd
open CellScheme.restrictFace (toCell belowMap)

variable {m n : ℕ} {B : Finset (Fin n)}
variable (D : SemScheme m) (K : CellScheme (ι := Fin n) Finset.univ)
  (sem : Semantics K) (f : Fin m ↪ Fin n) (hB : Finset.univ.image f = B)
  (F : ExactSemanticFace (PointImageSemantics.rows D.scheme f hB D.rows) sem)
  (hmono : StrictMono F.map)
  (hplan : Plan.restrictPlan K.plan B = D.scheme.plan.image (Finset.image f))

include hB hplan in
theorem visible : Finset.univ.image f ∈ K.plan := by
  have hh : B ∈ Plan.restrictPlan K.plan B := by
    rw [hplan, ← hB]
    exact Finset.mem_image.mpr ⟨_, D.scheme.isPlan.domain_mem, rfl⟩
  exact hB ▸ (Finset.mem_inter.mp hh).1

theorem scope_map (c : Cell D.scheme) : K.scope (F.map c) ⊆ Finset.univ.image f := by
  change (K.cell (F.map c)).1 ⊆ _
  rw [F.index c]
  exact Finset.image_subset_image (Finset.subset_univ _)

include F hmono in
theorem card_face :
    (K.restrictFace f (visible D K f hB hplan)).card = D.scheme.card :=
  CellScheme.restrictFace.card_restrictFace_of_emb K f (visible D K f hB hplan)
    hmono (scope_map D K sem f hB F)
    (fun d hd => F.exhaustive d (hB ▸ hd))

theorem toCell_eq (c : Cell D.scheme) :
    toCell K f (visible D K f hB hplan)
      (Fin.cast (card_face D K sem f hB F hmono hplan).symm c) = F.map c :=
  CellScheme.restrictFace.toCell_cast_eq_of_emb K f (visible D K f hB hplan)
    hmono (scope_map D K sem f hB F) (card_face D K sem f hB F hmono hplan) c

include F hmono in
/-- Literal cell-scheme equality, not just an equivalence of lawful sections. -/
theorem scheme_eq : K.restrictFace f (visible D K f hB hplan) = D.scheme := by
  refine CellScheme.ext_of_components ?_ (card_face D K sem f hB F hmono hplan) ?_
  · apply Finset.image_injective (Finset.image_injective f.injective)
    rw [image_restrictFace_plan, hB, hplan]
  · intro c
    rw [CellScheme.restrictFace.cell_eq, toCell_eq D K sem f hB F hmono hplan]
    apply Prod.ext
    · apply Finset.image_injective f.injective
      rw [CellScheme.image_pullCell_fst K f (scope_map D K sem f hB F c)]
      exact congrArg Prod.fst (F.index c)
    · change K.grade (F.map c) = D.scheme.grade c
      exact congrArg Prod.snd (F.index c)

private theorem E_congr {c c' : Cell K} (h : c = c') (x : K.below (K.cell c)) :
    sem.E c x = sem.E c' ⟨x.1, h ▸ x.2⟩ := by
  subst h
  rfl

/-- Every restricted row argument is exactly the corresponding original argument. -/
theorem row_eq (c : Cell D.scheme) (d : D.scheme.below (D.scheme.cell c)) :
    (sem.restrictFace f (visible D K f hB hplan)).E
      (Fin.cast (card_face D K sem f hB F hmono hplan).symm c)
      ⟨Fin.cast (card_face D K sem f hB F hmono hplan).symm d.1, by
        rw [CellScheme.cell_cast_of_eq (scheme_eq D K sem f hB F hmono hplan) d.1,
          CellScheme.cell_cast_of_eq (scheme_eq D K sem f hB F hmono hplan) c]
        exact d.2⟩ = D.rows.E c d := by
  refine (E_congr K sem (toCell_eq D K sem f hB F hmono hplan c) _).trans ?_
  have hr := F.row c (PointImageSemantics.belowEquiv D.scheme f hB c d)
  refine (congrArg (sem.E (F.map c)) (Subtype.ext ?_)).trans hr
  exact toCell_eq D K sem f hB F hmono hplan d.1

end VaughtConjecture.Knight.OrderedFaceRestriction

namespace VaughtConjecture.Knight.WholeDonorBoundary.Input

open AmalgamationPlan

variable {n m nL nR : ℕ} {B C : Finset (Fin n)}
  {R : Finset (Finset (Fin n))} (I : Input Finset.univ B C R m nL nR)

theorem left_visible : Finset.univ.image I.placeLeft ∈ I.boundary.plan :=
  OrderedFaceRestriction.visible I.left I.boundary I.placeLeft I.imageLeft I.planLeft

theorem right_visible : Finset.univ.image I.placeRight ∈ I.boundary.plan :=
  OrderedFaceRestriction.visible I.right I.boundary I.placeRight I.imageRight I.planRight

theorem restrict_left : I.boundary.restrictFace I.placeLeft I.left_visible = I.left.scheme :=
  OrderedFaceRestriction.scheme_eq I.left I.boundary I.rows I.placeLeft I.imageLeft
    I.leftFace I.left_order I.planLeft

theorem restrict_right : I.boundary.restrictFace I.placeRight I.right_visible = I.right.scheme :=
  OrderedFaceRestriction.scheme_eq I.right I.boundary I.rows I.placeRight I.imageRight
    I.rightFace I.right_order I.planRight

end VaughtConjecture.Knight.WholeDonorBoundary.Input

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.WholeDonorAttachment
section _Consolidated_005

/-! # Literal attachment of a whole donor to a private context

The plan is attached along the literal common root; occurrences and rows use
the ordered union in `WholeDonorBoundary`, not `requestInventory`. No labels,
catalogue, model, or receiving predicate are needed for this input adapter.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.WholeDonorAttachment
open AmalgamationPlan Transform Value ExtOrd
noncomputable section
variable {n N : ℕ} (e : Fin n ↪ Fin N)

abbrev privateScope : Finset (Fin (N + 1)) := Finset.univ.image Fin.castSuccEmb
abbrev donorScope : Finset (Fin (N + 1)) := Finset.univ.image (onePointProj e)
abbrev rootScope : Finset (Fin (N + 1)) := Finset.univ.image (e.trans Fin.castSuccEmb)

theorem private_card : (privateScope (N := N)).card = N := by
  rw [privateScope, Finset.card_image_of_injective _ Fin.castSuccEmb.injective]
  exact Finset.card_fin N

theorem donor_card : (donorScope e).card = n + 1 := by
  rw [donorScope, Finset.card_image_of_injective _ (onePointProj e).injective]
  exact Finset.card_fin (n + 1)

theorem fresh_private : Fin.last N ∉ privateScope (N := N) := by
  rw [privateScope, image_castSuccEmb_univ]
  exact Finset.notMem_erase _ _

theorem fresh_donor : Fin.last N ∈ donorScope e :=
  Finset.mem_image.mpr ⟨Fin.last n, Finset.mem_univ _, onePointProj_last e⟩

theorem root_private : rootScope e ⊆ privateScope (N := N) := by
  intro x hx
  obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hx
  exact Finset.mem_image_of_mem _ (Finset.mem_univ (e i))

theorem root_left_image : (Finset.univ.image e).image Fin.castSuccEmb = rootScope e := by
  rw [Finset.image_image]
  rfl

theorem root_right_image :
    (Finset.univ.image (Fin.castSuccEmb : Fin n ↪ Fin (n + 1))).image (onePointProj e) =
      rootScope e := by
  rw [Finset.image_image]
  congr 1
  funext i
  exact onePointProj_castSucc e i

theorem commute : e.trans Fin.castSuccEmb = Fin.castSuccEmb.trans (onePointProj e) := by
  apply Function.Embedding.ext
  intro i
  exact (onePointProj_castSucc e i).symm

theorem intersection : privateScope (N := N) ∩ donorScope e = rootScope e := by
  rw [donorScope, univ_image_onePointProj]
  ext x
  simp only [Finset.mem_inter, Finset.mem_union, Finset.mem_singleton]
  constructor
  · rintro ⟨hp, hr | rfl⟩
    · exact hr
    · exact (fresh_private hp).elim
  · intro hr
    exact ⟨root_private e hr, Or.inl hr⟩

theorem union : (Finset.univ : Finset (Fin (N + 1))) = privateScope ∪ donorScope e := by
  rw [donorScope, univ_image_onePointProj, ← Finset.union_assoc,
    Finset.union_eq_left.mpr (root_private e)]
  exact image_castSuccEmb_union_last.symm

theorem private_proper : privateScope (N := N) ≠ Finset.univ := by
  intro he
  exact fresh_private (he.symm ▸ Finset.mem_univ (Fin.last N))

theorem donor_proper (h : n + 1 < N) : donorScope e ≠ Finset.univ := by
  intro he
  have hc := donor_card e
  rw [he, Finset.card_fin] at hc
  omega

section Plans
variable {a b c : ℕ} (D : SemScheme b) (Q : SemScheme a)
variable (f : Fin a ↪ Fin b) (g : Fin b ↪ Fin c)
variable (hf : Finset.univ.image f ∈ D.scheme.plan) (he : D.restrictFace f hf = Q)

include he in
/-- Plan equality is derived from literal semantic restriction. -/
theorem pushed_root_plan :
    Plan.restrictPlan (D.scheme.plan.image (Finset.image g)) (Finset.univ.image (f.trans g)) =
      Q.scheme.plan.image (Finset.image (f.trans g)) := by
  have hc : (Finset.univ.image f).image g = Finset.univ.image (f.trans g) := by
    rw [Finset.image_image]; rfl
  rw [← hc, restrictPlan_image, ← image_restrictFace_plan D.scheme f hf]
  have hp := congrArg (fun S : SemScheme a => S.scheme.plan) he
  change ((D.restrictFace f hf).scheme.plan.image (Finset.image f)).image (Finset.image g) = _
  rw [hp, Finset.image_image]
  congr 1
  funext V
  simp only [Function.comp_apply, Finset.image_image]
  rfl
end Plans

variable (P : SemScheme N) (D : SemScheme (n + 1)) (Q : SemScheme n)
variable (hp : Finset.univ.image e ∈ P.scheme.plan)
variable (hd : Finset.univ.image Fin.castSuccEmb ∈ D.scheme.plan)
variable (hpr : P.restrictFace e hp = Q) (hdr : D.restrictFace Fin.castSuccEmb hd = Q)

include hpr hdr in
theorem exists_plan : ∃ R : Finset (Finset (Fin (N + 1))),
    Plan.IsPlan Finset.univ R ∧ privateScope ∈ R ∧
    Plan.restrictPlan R privateScope = P.scheme.plan.image (Finset.image Fin.castSuccEmb) ∧
    donorScope e ∈ R ∧
    Plan.restrictPlan R (donorScope e) = D.scheme.plan.image (Finset.image (onePointProj e)) := by
  have hP := Plan.isPlan_image Fin.castSuccEmb P.scheme.isPlan
  have hroot : rootScope e ∈ P.scheme.plan.image (Finset.image Fin.castSuccEmb) :=
    Finset.mem_image.mpr ⟨_, hp, root_left_image e⟩
  have hD : Plan.IsPlan (rootScope e ∪ {Fin.last N})
      (D.scheme.plan.image (Finset.image (onePointProj e))) := by
    rw [← univ_image_onePointProj]
    exact Plan.isPlan_image _ D.scheme.isPlan
  have hrootD : rootScope e ∈ D.scheme.plan.image (Finset.image (onePointProj e)) :=
    Finset.mem_image.mpr ⟨_, hd, root_right_image e⟩
  have heq : Plan.restrictPlan (D.scheme.plan.image (Finset.image (onePointProj e)))
      (rootScope e) =
      Plan.restrictPlan (P.scheme.plan.image (Finset.image Fin.castSuccEmb)) (rootScope e) := by
    rw [pushed_root_plan P Q e Fin.castSuccEmb hp hpr, commute e]
    simpa only [← commute e] using
      pushed_root_plan D Q Fin.castSuccEmb (onePointProj e) hd hdr
  obtain ⟨R, hr, hleft, hl, hright, hr'⟩ :=
    hP.attach_one_over_face hroot fresh_private hD hrootD heq
  rw [image_castSuccEmb_union_last] at hr
  rw [← univ_image_onePointProj] at hright hr'
  exact ⟨R, hr, hleft, hl, hright, hr'⟩

def plan : Finset (Finset (Fin (N + 1))) := Classical.choose (exists_plan e P D Q hp hd hpr hdr)

theorem plan_spec : Plan.IsPlan Finset.univ (plan e P D Q hp hd hpr hdr) ∧
    privateScope ∈ plan e P D Q hp hd hpr hdr ∧
    Plan.restrictPlan (plan e P D Q hp hd hpr hdr) privateScope =
      P.scheme.plan.image (Finset.image Fin.castSuccEmb) ∧
    donorScope e ∈ plan e P D Q hp hd hpr hdr ∧
    Plan.restrictPlan (plan e P D Q hp hd hpr hdr) (donorScope e) =
      D.scheme.plan.image (Finset.image (onePointProj e)) :=
  Classical.choose_spec (exists_plan e P D Q hp hd hpr hdr)

/-- The ordered whole-input boundary with the requested literal placements. -/
def input : WholeDonorBoundary.Input Finset.univ privateScope (donorScope e)
    (plan e P D Q hp hd hpr hdr) n N (n + 1) where
  isPlan := (plan_spec e P D Q hp hd hpr hdr).1
  left := P
  right := D
  common := Q
  placeLeft := Fin.castSuccEmb
  placeRight := onePointProj e
  imageLeft := rfl
  imageRight := rfl
  commonLeft := e
  commonRight := Fin.castSuccEmb
  visibleLeft := hp
  visibleRight := hd
  faceLeft := hpr
  faceRight := hdr
  commute := commute e
  intersection := (root_left_image e).trans (intersection e).symm
  planLeft := (plan_spec e P D Q hp hd hpr hdr).2.2.1
  planRight := (plan_spec e P D Q hp hd hpr hdr).2.2.2.2

local notation "I" => input e P D Q hp hd hpr hdr

def privateOccurrence : Cell P.scheme ↪o Cell (I).boundary :=
  OrderEmbedding.ofStrictMono (I).leftFace.map (I).left_order

def donorOccurrence : Cell D.scheme ↪o Cell (I).boundary :=
  OrderEmbedding.ofStrictMono (I).rightFace.map (I).right_order

theorem private_index (c : Cell P.scheme) :
    (I).boundary.cell (privateOccurrence e P D Q hp hd hpr hdr c) =
      ((P.scheme.scope c).image Fin.castSuccEmb, P.scheme.grade c) := (I).leftFace.index c

theorem donor_index (c : Cell D.scheme) :
    (I).boundary.cell (donorOccurrence e P D Q hp hd hpr hdr c) =
      ((D.scheme.scope c).image (onePointProj e), D.scheme.grade c) := (I).rightFace.index c

def privateBelow (c : Cell P.scheme) (d : P.scheme.below (P.scheme.cell c)) :
    (I).boundary.below ((I).boundary.cell (privateOccurrence e P D Q hp hd hpr hdr c)) :=
  (I).leftFace.belowMap c (PointImageSemantics.belowEquiv P.scheme Fin.castSuccEmb rfl c d)

def donorBelow (c : Cell D.scheme) (d : D.scheme.below (D.scheme.cell c)) :
    (I).boundary.below ((I).boundary.cell (donorOccurrence e P D Q hp hd hpr hdr c)) :=
  (I).rightFace.belowMap c (PointImageSemantics.belowEquiv D.scheme (onePointProj e) rfl c d)

theorem private_row (c : Cell P.scheme) (d : P.scheme.below (P.scheme.cell c)) :
    (I).rows.E (privateOccurrence e P D Q hp hd hpr hdr c)
      (privateBelow e P D Q hp hd hpr hdr c d) = P.rows.E c d :=
  ((I).leftFace.row c (PointImageSemantics.belowEquiv P.scheme Fin.castSuccEmb rfl c d)).trans
    (PointImageSemantics.row P.scheme Fin.castSuccEmb rfl P.rows c d)

theorem donor_row (c : Cell D.scheme) (d : D.scheme.below (D.scheme.cell c)) :
    (I).rows.E (donorOccurrence e P D Q hp hd hpr hdr c)
      (donorBelow e P D Q hp hd hpr hdr c d) = D.rows.E c d :=
  ((I).rightFace.row c (PointImageSemantics.belowEquiv D.scheme (onePointProj e) rfl c d)).trans
    (PointImageSemantics.row D.scheme (onePointProj e) rfl D.rows c d)

/-- The actual occurrence maps identify precisely the literal root maps. -/
theorem shared_occurrence (c : Cell Q.scheme) :
    privateOccurrence e P D Q hp hd hpr hdr (SemSchemeBoundaryInput.faceMap P Q e hp hpr c) =
      donorOccurrence e P D Q hp hd hpr hdr
        (SemSchemeBoundaryInput.faceMap D Q Fin.castSuccEmb hd hdr c) := (I).shared_cell c

theorem private_exhaustive (c : Cell (I).boundary) (hc : (I).boundary.scope c ⊆ privateScope) :
    ∃ d, privateOccurrence e P D Q hp hd hpr hdr d = c := (I).leftFace.exhaustive c hc

theorem donor_exhaustive (c : Cell (I).boundary) (hc : (I).boundary.scope c ⊆ donorScope e) :
    ∃ d, donorOccurrence e P D Q hp hd hpr hdr d = c := (I).rightFace.exhaustive c hc

end
end VaughtConjecture.Knight.WholeDonorAttachment

end

end _Consolidated_005
