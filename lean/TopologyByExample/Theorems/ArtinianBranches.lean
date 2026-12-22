/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianConstructions
public import TopologyByExample.Theorems.HasClosedPoint
import Mathlib.Tactic.TypeStar

/-!
# Joining branches to marked points

To join a branch to a marked point, adjoin one point specialising both
to the mark and to the entire branch. The branch and the original space
are closed, while the joining point is isolated. In particular this
construction works even if neither space has a closed point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- Add one copy of $T$ and a joining point at each mark in $X$. -/
inductive Branches {X ι : Type*} (a : ι → X) (T : Type*) where
  /-- An original point. -/
  | old (x : X)
  /-- The point joining a branch to the mark. -/
  | joint (i : ι)
  /-- A point of a branch. -/
  | tip (i : ι) (t : T)

namespace Branches

variable {X ι T : Type*} {a : ι → X}

/-- The underlying disjoint union. -/
def equivSum : Branches a T ≃ X ⊕ ι ⊕ (ι × T) where
  toFun
    | old x => .inl x
    | joint i => .inr (.inl i)
    | tip i t => .inr (.inr (i, t))
  invFun := Sum.elim old (Sum.elim joint (fun p ↦ tip p.1 p.2))
  left_inv := by rintro (_ | _ | _) <;> rfl
  right_inv := by rintro (_ | (_ | _)) <;> rfl

/-- Collapse the branches to their respective marks. -/
def project : Branches a T → X
  | old x => x
  | joint i | tip i _ => a i

/-- A whole branch, including its joining point. -/
def branch (a : ι → X) (T : Type*) (i : ι) : Set (Branches a T) :=
  insert (joint i) (range (tip i))

@[simp] theorem old_not_branch {i : ι} {x : X} : old x ∉ branch a T i := by simp [branch]

@[simp] theorem joint_branch {i j : ι} : joint j ∈ branch a T i ↔ j = i := by simp [branch]

@[simp] theorem tip_branch {i j : ι} {t : T} : tip j t ∈ branch a T i ↔ j = i := by
  simp [branch, eq_comm]

variable [TopologicalSpace X] [TopologicalSpace T]

instance : TopologicalSpace (Branches a T) where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ (∀ i, IsOpen (tip i ⁻¹' U)) ∧
    (∀ i, old (a i) ∈ U → joint i ∈ U) ∧ ∀ i t, tip i t ∈ U → joint i ∈ U
  isOpen_univ := by simp
  isOpen_inter U V h k := ⟨h.1.inter k.1, fun i ↦ (h.2.1 i).inter (k.2.1 i),
    fun i ht ↦ ⟨h.2.2.1 i ht.1, k.2.2.1 i ht.2⟩,
    fun i t ht ↦ ⟨h.2.2.2 i t ht.1, k.2.2.2 i t ht.2⟩⟩
  isOpen_sUnion S h := by
    refine ⟨?_, fun i ↦ ?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h _ hu).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h _ hu).2.1 i
    · rintro i ⟨U, hu, ht⟩
      exact ⟨U, hu, (h _ hu).2.2.1 i ht⟩
    rintro i t ⟨U, hu, ht⟩
    exact ⟨U, hu, (h _ hu).2.2.2 i t ht⟩

/-- The original space is closed. -/
theorem old_closed : IsClosedEmbedding (old : X → Branches a T) := by
  have hi : Function.Injective (old : X → Branches a T) := fun _ _ h ↦ old.inj h
  refine .of_continuous_injective_isClosedMap (continuous_def.mpr fun _ h ↦ h.1) hi ?_
  intro U hu
  rw [← isOpen_compl_iff]
  refine ⟨?_, fun i ↦ ?_, by simp, by simp⟩
  · rw [show old ⁻¹' (old '' U : Set (Branches a T))ᶜ = Uᶜ by ext; simp]
    exact hu.isOpen_compl
  rw [show tip i ⁻¹' (old '' U : Set (Branches a T))ᶜ = univ by ext; simp]
  exact isOpen_univ

/-- Each copy of the branch space is closed. -/
theorem tip_closed (i : ι) : IsClosedEmbedding (tip i : T → Branches a T) := by
  have hi : Function.Injective (tip i : T → Branches a T) := fun _ _ h ↦ (tip.inj h).2
  refine .of_continuous_injective_isClosedMap (continuous_def.mpr fun _ h ↦ h.2.1 i) hi ?_
  intro U hu
  rw [← isOpen_compl_iff]
  refine ⟨?_, fun j ↦ ?_, by simp, by simp⟩
  · rw [show old ⁻¹' (tip i '' U : Set (Branches a T))ᶜ = univ by ext; simp]
    exact isOpen_univ
  by_cases h : i = j
  · subst j
    rw [preimage_compl, preimage_image_eq _ hi]
    exact hu.isOpen_compl
  rw [show tip j ⁻¹' (tip i '' U : Set (Branches a T))ᶜ = univ by ext; simp [h]]
  exact isOpen_univ

/-- Each branch together with its joining point is open. -/
theorem open_branch (i : ι) : IsOpen (branch a T i) := by
  refine ⟨?_, fun j ↦ ?_, by simp, by simp⟩
  · rw [show old ⁻¹' branch a T i = ∅ by ext; simp]
    exact isOpen_empty
  by_cases h : j = i
  · rw [show tip j ⁻¹' branch a T i = univ by ext; simp [h]]
    exact isOpen_univ
  rw [show tip j ⁻¹' branch a T i = ∅ by ext; simp [h]]
  exact isOpen_empty

/-- Every joining point is isolated. -/
theorem open_joint (i : ι) : IsOpen ({joint i} : Set (Branches a T)) := by
  refine ⟨?_, fun j ↦ ?_, by simp, by simp⟩
  · rw [show old ⁻¹' ({joint i} : Set (Branches a T)) = ∅ by ext; simp]
    exact isOpen_empty
  rw [show tip j ⁻¹' ({joint i} : Set (Branches a T)) = ∅ by ext; simp]
  exact isOpen_empty

/-- Each joining point specialises to its mark. -/
theorem to_mark (i : ι) : (joint i : Branches a T) ⤳ old (a i) :=
  specializes_iff_forall_open.mpr fun _ h ↦ h.2.2.1 i

/-- Each joining point specialises to the whole corresponding copy. -/
theorem to_tip (i : ι) (t : T) : (joint i : Branches a T) ⤳ tip i t :=
  specializes_iff_forall_open.mpr fun _ h ↦ h.2.2.2 i t

/-- Criterion for continuity out of a space with branches. -/
theorem continuous_of_parts {B : Type*} [TopologicalSpace B] {f : Branches a T → B}
    (hx : Continuous (f ∘ old)) (ht : ∀ i, Continuous (f ∘ tip i))
    (hc : ∀ i, f (joint i) ⤳ f (old (a i)))
    (hj : ∀ i t, f (joint i) ⤳ f (tip i t)) : Continuous f :=
  continuous_def.mpr fun _ ho ↦ ⟨ho.preimage hx, fun i ↦ ho.preimage (ht i),
    fun i ↦ (hc i).mem_open ho, fun i t ↦ (hj i t).mem_open ho⟩

/-- Collapsing the branches is continuous. -/
theorem continuous_project : Continuous (project : Branches a T → X) :=
  continuous_of_parts continuous_id (fun _ ↦ continuous_const)
    (fun _ ↦ specializes_rfl) (fun _ _ ↦ specializes_rfl)

instance [T0Space X] [T0Space T] : T0Space (Branches a T) := by
  refine (t0Space_iff_inseparable _).mpr ?_
  intro x y h
  cases x with
  | old x =>
    obtain ⟨z, rfl⟩ := h.specializes.mem_closed old_closed.isClosed_range (mem_range_self x)
    exact congrArg old (h.map continuous_project).eq
  | joint i => exact (show y = joint i from h.specializes'.mem_open (open_joint i)
      (mem_singleton _)).symm
  | tip i t =>
    obtain ⟨z, rfl⟩ := h.specializes.mem_closed (tip_closed i).isClosed_range (mem_range_self t)
    exact congrArg _ (((tip_closed (a := a) i).isEmbedding.isInducing.inseparable_iff.mp h).eq)

/-- If neither space has a closed point, neither does the extension. -/
theorem no_closed (hx : ¬HasClosedPoint X) (ht : ¬HasClosedPoint T) :
    ¬HasClosedPoint (Branches a T) := by
  intro _
  obtain ⟨z, hz⟩ := HasClosedPoint.exists_isClosed (X := Branches a T)
  cases z with
  | old x =>
    rw [← image_singleton, ← old_closed.isClosed_iff_image_isClosed] at hz
    exact hx ⟨x, hz⟩
  | joint i =>
    have he : (old (a i) : Branches a T) = joint i := (to_mark i).mem_closed hz (mem_singleton _)
    contradiction
  | tip i t =>
    rw [← image_singleton, ← (tip_closed i).isClosed_iff_image_isClosed] at hz
    exact ht ⟨t, hz⟩

instance [ArtinianSpace X] [ArtinianSpace T] [Finite ι] : ArtinianSpace (Branches a T) := by
  let : TopologicalSpace ι := ⊥
  have : DiscreteTopology ι := ⟨rfl⟩
  have : ArtinianSpace ι := inferInstanceAs (WellFoundedLT (TopologicalSpace.Opens ι))
  have : ArtinianSpace (ι ⊕ ι × T) := ArtinianSpace.sum_iff.mpr
    ⟨inferInstance, ArtinianSpace.prod⟩
  let f : ι ⊕ ι × T → Branches a T := Sum.elim joint (fun p ↦ tip p.1 p.2)
  have hc : Continuous f := continuous_sum_dom.mpr
    ⟨continuous_of_discreteTopology, continuous_prod_of_discrete_left.mpr
      fun i ↦ (tip_closed i).continuous⟩
  refine ArtinianSpace.of_cover old_closed.continuous hc ?_
  rintro (x | i | ⟨j, t⟩)
  · exact Or.inl (mem_range_self _)
  · exact Or.inr ⟨Sum.inl i, rfl⟩
  exact Or.inr ⟨Sum.inr (j, t), rfl⟩

end Branches

end TopologyByExample
