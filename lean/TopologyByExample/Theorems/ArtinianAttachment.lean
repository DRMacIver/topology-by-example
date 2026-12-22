/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianConstructions
import Mathlib.Tactic.TypeStar

/-!
# Attaching a finite chain below a specified point

For each marked point attach a separate finite chain with the first
$m+1$ of its points specialising to the mark. The rest of the chain is
incomparable with the original space. These attachments allow control of
cut points and of closed discrete subsets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- A space with finite chains indexed by the marks. The point at
position $m$ is the last point of its chain specialising to the mark. -/
inductive ChainAttachment {X ι : Type*} (a : ι → X) {n : ℕ} (m : Fin (n + 1)) where
  /-- A point of the original space. -/
  | old (x : X)
  /-- A point of the chain attached at the mark $a_i$. -/
  | arm (i : ι) (j : Fin (n + 1))

namespace ChainAttachment

variable {X ι : Type*} {a : ι → X} {n : ℕ} {m : Fin (n + 1)}

/-- The underlying set is a disjoint union. -/
def equivSum : ChainAttachment a m ≃ X ⊕ (ι × Fin (n + 1)) where
  toFun
    | old x => .inl x
    | arm i j => .inr (i, j)
  invFun := Sum.elim old (fun p ↦ arm p.1 p.2)
  left_inv := by rintro (_ | _); all_goals rfl
  right_inv := by rintro (_ | _); all_goals rfl

/-- Collapse each attached chain onto its mark. -/
def project : ChainAttachment a m → X
  | old x => x
  | arm i _ => a i

instance [Nonempty X] : Nonempty (ChainAttachment a m) := Nonempty.map old inferInstance

instance [Infinite X] : Infinite (ChainAttachment a m) :=
  Infinite.of_injective old fun _ _ h ↦ old.inj h

instance [Countable X] [Countable ι] : Countable (ChainAttachment a m) :=
  equivSum.injective.countable

/-- Only finitely many points are added for a finite family of marks. -/
theorem finite_compl [Finite ι] : (range (old : X → ChainAttachment a m))ᶜ.Finite :=
  (finite_range (fun p : ι × Fin (n + 1) ↦ (arm p.1 p.2 : ChainAttachment a m))).subset
    (by
        rintro (x | ⟨i, j⟩) h
        · exact (h (mem_range_self _)).elim
        exact ⟨(i, j), rfl⟩)

variable [TopologicalSpace X]

instance : TopologicalSpace (ChainAttachment a m) where
  IsOpen U := IsOpen (old ⁻¹' U) ∧
    (∀ i j k, j ≤ k → arm i k ∈ U → arm i j ∈ U) ∧
    ∀ i, old (a i) ∈ U → arm i m ∈ U
  isOpen_univ := by simp
  isOpen_inter U V h k := ⟨h.1.inter k.1,
    fun i j l hj he ↦ ⟨h.2.1 i j l hj he.1, k.2.1 i j l hj he.2⟩,
    fun i he ↦ ⟨h.2.2 i he.1, k.2.2 i he.2⟩⟩
  isOpen_sUnion S h := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h _ hu).1
    · rintro i j k hj ⟨U, hu, ht⟩
      exact ⟨U, hu, (h _ hu).2.1 i j k hj ht⟩
    rintro i ⟨U, hu, ht⟩
    exact ⟨U, hu, (h _ hu).2.2 i ht⟩

/-- The original space embeds as a closed subset. -/
theorem old_closed : IsClosedEmbedding (old : X → ChainAttachment a m) := by
  have hi : Function.Injective (old : X → ChainAttachment a m) := fun _ _ h ↦ old.inj h
  refine .of_continuous_injective_isClosedMap (continuous_def.mpr fun _ h ↦ h.1) hi ?_
  intro U hu
  rw [← isOpen_compl_iff]
  refine ⟨?_, by simp, by simp⟩
  rw [preimage_compl, preimage_image_eq _ hi]
  exact hu.isOpen_compl

/-- The projection collapsing the chains is continuous. -/
theorem continuous_project : Continuous (project : ChainAttachment a m → X) :=
  continuous_def.mpr fun _ h ↦ ⟨h, fun _ _ _ _ ht ↦ ht, fun _ ht ↦ ht⟩

/-- An initial segment of a single attachment is open. -/
theorem open_segment (i : ι) (k : Fin (n + 1)) :
    IsOpen ((arm i : _ → ChainAttachment a m) '' Iic k) := by
  refine ⟨?_, ?_, by simp⟩
  · rw [show old ⁻¹' ((arm i : _ → ChainAttachment a m) '' Iic k) = ∅ by ext; simp]
    exact isOpen_empty
  rintro j l t hl ⟨s, hs, h⟩
  obtain ⟨rfl, rfl⟩ := arm.inj h
  exact ⟨l, hl.trans hs, rfl⟩

/-- The entire attached chain is open. -/
theorem open_arm (i : ι) : IsOpen (range (arm i : _ → ChainAttachment a m)) := by
  simpa using open_segment (a := a) (m := m) i ⊤

/-- The original specialisation order is unchanged. -/
@[simp] theorem old_spec {x y : X} : (old x : ChainAttachment a m) ⤳ old y ↔ x ⤳ y :=
  old_closed.isEmbedding.isInducing.specializes_iff

/-- No original point specialises to a point in an attached chain. -/
theorem no_spec (x : X) (i : ι) (j : Fin (n + 1)) :
    ¬ (old x : ChainAttachment a m) ⤳ arm i j := by
  intro h
  obtain ⟨_, he⟩ := h.mem_open (open_arm i) (mem_range_self j)
  contradiction

/-- The order on the new points is the disjoint sum of the finite chains. -/
@[simp] theorem arm_spec {i i' : ι} {j k : Fin (n + 1)} :
    (arm i j : ChainAttachment a m) ⤳ arm i' k ↔ i = i' ∧ j ≤ k := by
  refine ⟨fun h ↦ ?_, ?_⟩
  · obtain ⟨_, hj, he⟩ := h.mem_open (open_segment i' k) (mem_image_of_mem _ self_mem_Iic)
    obtain ⟨rfl, rfl⟩ := arm.inj he
    exact ⟨rfl, hj⟩
  rintro ⟨rfl, hj⟩
  exact specializes_iff_forall_open.mpr fun _ h ↦ h.2.1 _ j k hj

/-- The initial segment through position $m$ specialises to the mark. -/
theorem below (i : ι) {j : Fin (n + 1)} (h : j ≤ m) :
    (arm i j : ChainAttachment a m) ⤳ old (a i) :=
  specializes_iff_forall_open.mpr fun _ hu ht ↦ hu.2.1 _ _ _ h (hu.2.2 _ ht)

/-- The union of the original space with the initial parts of the chains is open. -/
theorem open_initial :
    IsOpen {x : ChainAttachment a m | match x with
      | old _ => True
      | arm _ j => j ≤ m} := by
  exact ⟨isOpen_univ, fun _ _ _ h h' ↦ h.trans h', fun _ _ ↦ le_refl m⟩

/-- A new point specialises to an old point exactly through its mark. -/
@[simp] theorem across {i : ι} {j : Fin (n + 1)} {x : X} :
    (arm i j : ChainAttachment a m) ⤳ old x ↔ j ≤ m ∧ a i ⤳ x :=
  ⟨fun h ↦ ⟨h.mem_open open_initial trivial, h.map continuous_project⟩,
    fun h ↦ (below i h.1).trans (old_spec.mpr h.2)⟩

instance [T0Space X] : T0Space (ChainAttachment a m) := by
  refine (t0Space_iff_inseparable _).mpr ?_
  rintro (x | ⟨i, j⟩) (y | ⟨k, l⟩) h
  · exact congrArg old ((h.map continuous_project).eq)
  · exact (no_spec x k l h.specializes).elim
  · exact (no_spec y i j h.specializes').elim
  obtain ⟨rfl, hjl⟩ := arm_spec.mp h.specializes
  exact congrArg _ (hjl.antisymm (arm_spec.mp h.specializes').2)

instance [Finite ι] [ArtinianSpace X] : ArtinianSpace (ChainAttachment a m) := by
  let S := (range (old : X → ChainAttachment a m))ᶜ
  have : Finite S := finite_compl.to_subtype
  have : ArtinianSpace S := inferInstanceAs (WellFoundedLT (TopologicalSpace.Opens S))
  exact ArtinianSpace.of_cover old_closed.continuous (continuous_subtypeVal (p := fun z ↦ z ∈ S))
    fun z ↦ or_iff_not_imp_left.mpr fun h ↦ ⟨⟨z, h⟩, rfl⟩

end ChainAttachment

end TopologyByExample
