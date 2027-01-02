/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Theory

/-!
# Full universes as test structures

Each object has a small family of members and each small family is
represented by an object. This is a strong external condition. It lets us
build test models with all the axioms except Foundation by changing the
membership relation. We never assume fullness of an arbitrary model of ZF.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

/-- An enumeration of an object by a small type. Repetitions are allowed. -/
structure Listing (M : MembershipModel.{u + 1}) (a : M.Domain) where
  /-- The index type lives in the smaller universe. -/
  Index : Type u
  /-- The elements of the object. -/
  elem : Index → M.Domain
  /-- Exactly the members of the object appear. -/
  spec : ∀ z, M.mem z a ↔ ∃ i, elem i = z

/-- Extensionality and closure under all small families, without well-foundedness. -/
class Full (M : MembershipModel.{u + 1}) : Prop where
  /-- Objects are determined by their members. -/
  ext : ∀ {a b}, (∀ x, M.mem x a ↔ M.mem x b) → a = b
  /-- Every object has a small enumeration. -/
  small : ∀ a, Nonempty (Listing M a)
  /-- Every small family has a range. -/
  ranges : ∀ {I : Type u} (f : I → M.Domain), ∃ a, ∀ x, M.mem x a ↔ ∃ i, f i = x

namespace Full

variable {M : MembershipModel.{u + 1}} [Full M]

/-- Work with an arbitrary enumeration in the metatheory. -/
def list (M : MembershipModel.{u + 1}) [Full M] (a : M.Domain) : Listing M a :=
  Classical.choice (small a)

/-- The set of values of a small family. -/
def range (M : MembershipModel.{u + 1}) [Full M] {I : Type u} (f : I → M.Domain) : M.Domain :=
  Classical.choose (ranges f)

theorem mem_range {I : Type u} (f : I → M.Domain) (x) :
    M.mem x (range M f) ↔ ∃ i, f i = x :=
  Classical.choose_spec (ranges f) x

theorem elem_mem (a : M.Domain) (i : (list M a).Index) :
    M.mem ((list M a).elem i) a :=
  ((list M a).spec _).mpr ⟨i, rfl⟩

/-- The image exists for every external function on the members of a set. -/
theorem image_exists (a : M.Domain) (f : M.Domain → M.Domain) :
    ∃ b, ∀ y, M.mem y b ↔ ∃ x, M.mem x a ∧ f x = y := by
  refine ⟨range M (fun i => f ((list M a).elem i)), fun y => ?_⟩
  rw [mem_range]
  constructor
  · rintro ⟨i, rfl⟩
    exact ⟨_, elem_mem a i, rfl⟩
  · rintro ⟨x, hx, rfl⟩
    obtain ⟨i, rfl⟩ := ((list M a).spec x).mp hx
    exact ⟨i, rfl⟩

/-- The collection property even for external relations. -/
theorem collect (a : M.Domain) (R : M.Domain → M.Domain → Prop)
    (h : ∀ x, M.mem x a → ∃ y, R x y) :
    ∃ b, ∀ x, M.mem x a → ∃ y, M.mem y b ∧ R x y := by
  let f := fun i => Classical.choose (h _ (elem_mem a i))
  refine ⟨range M f, fun x hx => ?_⟩
  obtain ⟨i, rfl⟩ := ((list M a).spec x).mp hx
  exact ⟨_, (mem_range f _).mpr ⟨i, rfl⟩, Classical.choose_spec (h _ (elem_mem a i))⟩

/-- Separation even for external predicates. -/
theorem separate (a : M.Domain) (P : M.Domain → Prop) :
    ∃ b, ∀ x, M.mem x b ↔ M.mem x a ∧ P x := by
  let f := fun i : {i // P ((list M a).elem i)} => (list M a).elem i.val
  refine ⟨range M f, fun x => ?_⟩
  rw [mem_range]
  constructor
  · rintro ⟨i, rfl⟩
    exact ⟨elem_mem a i.val, i.property⟩
  · rintro ⟨hx, hp⟩
    obtain ⟨i, rfl⟩ := ((list M a).spec x).mp hx
    exact ⟨⟨i, hp⟩, rfl⟩

/-- Functional replacement follows from collection and separation. -/
theorem replace (a : M.Domain) (R : M.Domain → M.Domain → Prop)
    (h : ∀ x, M.mem x a → ∃ y, R x y ∧ ∀ z, R x z → z = y) :
    ∃ b, ∀ y, M.mem y b ↔ ∃ x, M.mem x a ∧ R x y := by
  obtain ⟨c, hc⟩ := collect a R fun x hx =>
    let ⟨y, hy, _⟩ := h x hx
    ⟨y, hy⟩
  obtain ⟨b, hb⟩ := separate c fun y => ∃ x, M.mem x a ∧ R x y
  refine ⟨b, fun y => (hb y).trans ⟨And.right, fun hy => ⟨?_, hy⟩⟩⟩
  obtain ⟨x, hx, hxy⟩ := hy
  obtain ⟨z, hz, hxz⟩ := hc x hx
  obtain ⟨w, _, hw⟩ := h x hx
  exact (hw _ hxy).symm ▸ (hw _ hxz) ▸ hz

theorem union_exists (a : M.Domain) :
    ∃ b, ∀ x, M.mem x b ↔ ∃ y, M.mem y a ∧ M.mem x y := by
  let f := fun i : Σ i : (list M a).Index, (list M ((list M a).elem i)).Index =>
    (list M ((list M a).elem i.1)).elem i.2
  refine ⟨range M f, fun x => ?_⟩
  rw [mem_range]
  constructor
  · rintro ⟨⟨i, j⟩, rfl⟩
    exact ⟨_, elem_mem a i, elem_mem _ j⟩
  · rintro ⟨y, hy, hx⟩
    obtain ⟨i, rfl⟩ := ((list M a).spec y).mp hy
    obtain ⟨j, rfl⟩ := ((list M _).spec x).mp hx
    exact ⟨⟨i, j⟩, rfl⟩

theorem powerset_exists (a : M.Domain) :
    ∃ b, ∀ y, M.mem y b ↔ ∀ x, M.mem x y → M.mem x a := by
  let f := fun P : (list M a).Index → Prop =>
    range M (fun i : {i // P i} => (list M a).elem i.val)
  refine ⟨range M f, fun y => ?_⟩
  rw [mem_range]
  constructor
  · rintro ⟨P, rfl⟩ x hx
    obtain ⟨i, rfl⟩ := (mem_range _ _).mp hx
    exact elem_mem a i.val
  · intro h
    refine ⟨fun i => M.mem ((list M a).elem i) y, ext fun x => ?_⟩
    dsimp only [f]
    rw [mem_range]
    constructor
    · rintro ⟨i, rfl⟩
      exact i.property
    · intro hx
      obtain ⟨i, rfl⟩ := ((list M a).spec x).mp (h x hx)
      exact ⟨⟨i, hx⟩, rfl⟩

end Full

end TopologyByExample.Forcing.MembershipModel
