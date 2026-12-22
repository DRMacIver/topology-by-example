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
# Tails above prescribed points

Attach a separate copy of a space above each of a family of points.
Each original point is retained, and collapsing the added copies gives
a retraction. With finitely many copies, Artinian spaces are preserved.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology Function

namespace TopologyByExample

/-- Give each selected point a copy of the tail space above it in specialisation order. -/
inductive UpperTails {X ι : Type*} (a : ι → X) (T : Type*) where
  /-- An original point. -/
  | old (x : X)
  /-- A point in the tail over the indicated position. -/
  | tip (i : ι) (t : T)

namespace UpperTails

variable {X ι T : Type*} {a : ι → X}

/-- Forget the attachment of the tails. -/
def equivSum : UpperTails a T ≃ X ⊕ (ι × T) where
  toFun
    | old x => .inl x
    | tip i t => .inr (i, t)
  invFun := Sum.elim old (fun p ↦ tip p.1 p.2)
  left_inv := by rintro (_ | _) <;> rfl
  right_inv := by rintro (_ | _) <;> rfl

/-- Collapse the tails to their attachment points. -/
def project : UpperTails a T → X
  | old x => x
  | tip i _ => a i

variable [TopologicalSpace X] [TopologicalSpace T]

instance : TopologicalSpace (UpperTails a T) where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ (∀ i, IsOpen (tip i ⁻¹' U)) ∧
    ∀ i t, tip i t ∈ U → old (a i) ∈ U
  isOpen_univ := by simp
  isOpen_inter U V h k := ⟨h.1.inter k.1, fun i ↦ (h.2.1 i).inter (k.2.1 i),
    fun i t ht ↦ ⟨h.2.2 i t ht.1, k.2.2 i t ht.2⟩⟩
  isOpen_sUnion S h := by
    refine ⟨?_, fun i ↦ ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h _ hu).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h _ hu).2.1 i
    rintro i t ⟨U, hu, ht⟩
    exact ⟨U, hu, (h _ hu).2.2 i t ht⟩

/-- The old points form an open subspace. -/
theorem old_open : IsOpenEmbedding (old : X → UpperTails a T) := by
  have hi : Injective (old : X → UpperTails a T) := fun _ _ h ↦ old.inj h
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.1) hi ?_
  intro U hu
  refine ⟨by rwa [preimage_image_eq _ hi], fun i ↦ ?_, by simp⟩
  rw [show tip i ⁻¹' (old '' U : Set (UpperTails a T)) = ∅ by ext; simp]
  exact isOpen_empty

/-- Each new tail is a closed subspace. -/
theorem tip_closed (i : ι) : IsClosedEmbedding (tip i : T → UpperTails a T) := by
  have hi : Injective (tip i : T → UpperTails a T) := fun _ _ h ↦ (tip.inj h).2
  refine .of_continuous_injective_isClosedMap (continuous_def.mpr fun _ h ↦ h.2.1 i) hi ?_
  intro U hu
  rw [← isOpen_compl_iff]
  refine ⟨?_, fun j ↦ ?_, by simp⟩
  · rw [show old ⁻¹' (tip i '' U : Set (UpperTails a T))ᶜ = univ by ext; simp]
    exact isOpen_univ
  by_cases h : i = j
  · subst j
    rw [preimage_compl, preimage_image_eq _ hi]
    exact hu.isOpen_compl
  rw [show tip j ⁻¹' (tip i '' U : Set (UpperTails a T))ᶜ = univ by ext; simp [h]]
  exact isOpen_univ

/-- Each added point is a specialisation of its attachment point. -/
theorem across (i : ι) (t : T) : (old (a i) : UpperTails a T) ⤳ tip i t :=
  specializes_iff_forall_open.mpr fun _ h ↦ h.2.2 i t

/-- Check continuity on the parts and at the attachments. -/
theorem continuous_of_parts {B : Type*} [TopologicalSpace B] {f : UpperTails a T → B}
    (hx : Continuous (f ∘ old)) (ht : ∀ i, Continuous (f ∘ tip i))
    (ha : ∀ i t, f (old (a i)) ⤳ f (tip i t)) : Continuous f :=
  continuous_def.mpr fun _ ho ↦ ⟨ho.preimage hx, fun i ↦ ho.preimage (ht i),
    fun i t ↦ (ha i t).mem_open ho⟩

/-- The projection onto the old subspace is continuous. -/
theorem continuous_project : Continuous (project : UpperTails a T → X) :=
  continuous_of_parts continuous_id (fun _ ↦ continuous_const) (fun _ _ ↦ specializes_rfl)

/-- Every original point has its original specialisations among the old points. -/
@[simp] theorem old_spec {x y : X} : (old x : UpperTails a T) ⤳ old y ↔ x ⤳ y :=
  old_open.isEmbedding.isInducing.specializes_iff

/-- A tail retains its specialisation relation. -/
@[simp] theorem tip_spec {x y : T} {i : ι} :
    (tip i x : UpperTails a T) ⤳ tip i y ↔ x ⤳ y :=
  (tip_closed i).isEmbedding.isInducing.specializes_iff

instance [T0Space X] [T0Space T] : T0Space (UpperTails a T) := by
  refine (t0Space_iff_inseparable _).mpr ?_
  intro x y h
  cases x with
  | old x =>
    obtain ⟨z, rfl⟩ := h.specializes'.mem_open old_open.isOpen_range (mem_range_self x)
    exact congrArg old (h.map continuous_project).eq
  | tip i t =>
    obtain ⟨z, rfl⟩ := h.specializes.mem_closed (tip_closed i).isClosed_range (mem_range_self t)
    exact congrArg _ (((tip_closed (a := a) i).isEmbedding.isInducing.inseparable_iff.mp h).eq)

instance [ArtinianSpace X] [ArtinianSpace T] [Finite ι] : ArtinianSpace (UpperTails a T) := by
  let : TopologicalSpace ι := ⊥
  have : DiscreteTopology ι := ⟨rfl⟩
  have : ArtinianSpace ι := inferInstanceAs (WellFoundedLT (TopologicalSpace.Opens ι))
  have : ArtinianSpace (ι × T) := ArtinianSpace.prod
  let f : ι × T → UpperTails a T := fun p ↦ tip p.1 p.2
  have hc : Continuous f := continuous_prod_of_discrete_left.mpr fun i ↦ (tip_closed i).continuous
  refine ArtinianSpace.of_cover old_open.continuous hc ?_
  rintro (x | ⟨j, t⟩)
  · exact Or.inl (mem_range_self _)
  exact Or.inr ⟨(j, t), rfl⟩

/-- A closed point of the old space survives exactly if it has no attached tail. -/
theorem old_closed [Nonempty T] {x : X} :
    IsClosed ({old x} : Set (UpperTails a T)) ↔ IsClosed ({x} : Set X) ∧ x ∉ range a := by
  constructor
  · intro h
    refine ⟨by simpa [preimage] using h.preimage old_open.continuous, ?_⟩
    rintro ⟨i, rfl⟩
    have e : tip i (Classical.arbitrary T) = old (a i) :=
      (across i _).mem_closed h (mem_singleton _)
    contradiction
  rintro ⟨h, hx⟩
  rw [← isOpen_compl_iff]
  refine ⟨?_, fun i ↦ ?_, fun i _ _ he ↦ hx ⟨i, old.inj he⟩⟩
  · rw [show old ⁻¹' ({old x} : Set (UpperTails a T))ᶜ = ({x} : Set X)ᶜ by ext; simp]
    exact h.isOpen_compl
  rw [show tip i ⁻¹' ({old x} : Set (UpperTails a T))ᶜ = univ by ext; simp]
  exact isOpen_univ

end UpperTails

end TopologyByExample
