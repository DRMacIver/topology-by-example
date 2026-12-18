/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Data.List.Infix

/-!
# A tree with alternating limits of the focal points

At each node, the children are linked in a ray by isolated points. The
focal points of successive children converge along the two parities to
two different points below the limit of the rest of the ray.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ParityTree

/-- The four kinds of points. Addresses are written in reverse order. -/
inductive Space
  /-- The limit of the child spaces with their focal points removed. -/
  | p (w : List ℕ)
  /-- A lower point receiving one parity of the focal points. -/
  | r (w : List ℕ) (b : Bool)
  /-- The focal point of a cone. -/
  | q (w : List ℕ)
  /-- A link between two consecutive children. -/
  | e (w : List ℕ) (j : ℕ)

open ParityTree.Space

/-- The address of a point in the tree. -/
@[simp] def addr : Space → List ℕ
  | p w | r w _ | q w | e w _ => w

/-- All points at and below the node in the tree, excluding links at proper ancestors. -/
def cone (w : List ℕ) : Set Space := {x | w <:+ addr x}

/-- A cone without its focal point. -/
def Y (w : List ℕ) : Set Space := cone w \ {q w}

/-- The two classes of indices for focal limits. -/
def parity (j : ℕ) : Bool := decide (j % 2 = 0)

instance : Countable Space := by
  let f : Space → List ℕ × (Bool ⊕ Bool ⊕ ℕ)
    | p w => (w, .inl true)
    | q w => (w, .inl false)
    | r w b => (w, .inr (.inl b))
    | e w i => (w, .inr (.inr i))
  apply Function.Injective.countable (f := f)
  intro x y
  cases x <;> cases y <;> simp [f]

instance : Nontrivial Space := ⟨p [], q [], by simp⟩

/-- The conditions defining open sets. -/
structure Rules (U : Set Space) : Prop where
  /-- The focal point forces the entire cone. -/
  focal : ∀ w, q w ∈ U → cone w ⊆ U
  /-- Each lower point forces the corresponding limit. -/
  lower : ∀ w b, r w b ∈ U → p w ∈ U
  /-- All sufficiently late children occur, possibly without their focal points. -/
  tail : ∀ w, p w ∈ U → ∀ᶠ j in atTop, Y (j :: w) ⊆ U
  /-- The lower point also forces late focal points of the appropriate parity. -/
  extra : ∀ w b, r w b ∈ U → ∀ᶠ j in atTop, parity j = b → q (j :: w) ∈ U
  /-- The left endpoint of each link forces the link. -/
  outgoing : ∀ w j, p (j :: w) ∈ U → e w j ∈ U
  /-- The right endpoint of each link forces the link. -/
  incoming : ∀ w j, q (0 :: (j + 1) :: w) ∈ U → e w j ∈ U

instance : TopologicalSpace Space where
  IsOpen := Rules
  isOpen_univ := ⟨fun _ _ ↦ subset_univ _, fun _ _ _ ↦ trivial,
    fun _ _ ↦ Eventually.of_forall fun _ ↦ subset_univ _,
    fun _ _ _ ↦ Eventually.of_forall fun _ _ ↦ trivial, fun _ _ _ ↦ trivial,
    fun _ _ _ ↦ trivial⟩
  isOpen_inter U V hu hv := by
    exact ⟨fun w h ↦ subset_inter (hu.focal w h.1) (hv.focal w h.2),
      fun w b h ↦ ⟨hu.lower w b h.1, hv.lower w b h.2⟩,
      fun w h ↦ ((hu.tail w h.1).and (hv.tail w h.2)).mono fun _ i ↦ subset_inter i.1 i.2,
      fun w b h ↦ ((hu.extra w b h.1).and (hv.extra w b h.2)).mono fun _ i hh ↦
        ⟨i.1 hh, i.2 hh⟩,
      fun w j h ↦ ⟨hu.outgoing w j h.1, hv.outgoing w j h.2⟩,
      fun w j h ↦ ⟨hu.incoming w j h.1, hv.incoming w j h.2⟩⟩
  isOpen_sUnion S hs := by
    constructor
    · rintro w ⟨U, hu, h⟩ x hx
      exact mem_sUnion_of_mem ((hs _ hu).focal w h hx) hu
    · rintro w b ⟨U, hu, h⟩
      exact mem_sUnion_of_mem ((hs _ hu).lower w b h) hu
    · rintro w ⟨U, hu, h⟩
      exact ((hs _ hu).tail w h).mono fun _ i _ hi ↦ mem_sUnion_of_mem (i hi) hu
    · rintro w b ⟨U, hu, h⟩
      exact ((hs _ hu).extra w b h).mono fun _ i hh ↦ mem_sUnion_of_mem (i hh) hu
    · rintro w j ⟨U, hu, h⟩
      exact mem_sUnion_of_mem ((hs _ hu).outgoing w j h) hu
    · rintro w j ⟨U, hu, h⟩
      exact mem_sUnion_of_mem ((hs _ hu).incoming w j h) hu

theorem rules {U : Set Space} (h : IsOpen U) : Rules U := h

@[simp] theorem mem_cone {x : Space} {w : List ℕ} : x ∈ cone w ↔ w <:+ addr x := Iff.rfl

@[simp] theorem p_mem_Y (w : List ℕ) : p w ∈ Y w := by simp [Y]

@[simp] theorem r_mem_Y (w : List ℕ) (b : Bool) : r w b ∈ Y w := by simp [Y]

@[simp] theorem e_mem_Y (w : List ℕ) (j : ℕ) : e w j ∈ Y w := by simp [Y]

theorem child_subset (w : List ℕ) (j : ℕ) : cone (j :: w) ⊆ Y w := by
  intro x hx
  refine ⟨(List.suffix_cons j w).trans (mem_cone.mp hx), ?_⟩
  rintro rfl
  have h := (mem_cone.mp hx).length_le
  simp at h

theorem decompose {x : Space} {w : List ℕ} (h : x ∈ Y w) :
    x = p w ∨ (∃ b, x = r w b) ∨ (∃ i, x = e w i) ∨ ∃ i, x ∈ cone (i :: w) := by
  obtain ⟨u, hu⟩ := mem_cone.mp h.1
  induction u using List.reverseRecOn with
  | nil =>
    simp only [List.nil_append] at hu
    cases x <;> simp_all [Y]
  | append_singleton v i _ =>
    exact .inr (.inr (.inr ⟨i, v, by simpa using hu⟩))

theorem open_edge (w : List ℕ) (j : ℕ) : IsOpen {e w j} := by
  constructor <;> simp

theorem open_root : IsOpen (Y []) := by
  have he : Y [] = {q []}ᶜ := by ext; simp [Y]
  rw [he]
  constructor
  · intro w h x hx
    rintro rfl
    exact h (congrArg q (by simpa using mem_cone.mp hx))
  · simp
  · intro w _
    refine Eventually.of_forall fun i _ hx ↦ ?_
    rintro rfl
    simp [Y] at hx
  · exact fun _ _ _ ↦ Eventually.of_forall fun _ _ ↦ by simp
  all_goals simp

end TopologyByExample.ParityTree
