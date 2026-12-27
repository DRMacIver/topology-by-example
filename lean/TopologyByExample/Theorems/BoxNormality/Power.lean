/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Bases
public import Mathlib.Topology.Maps.Basic

/-!
# The box topology on a countable power

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BoxNormality

open Set Topology TopologicalSpace

/-- Sequences with the box topology. -/
@[ext] structure Power (T : Type*) where
  /-- The values of the sequence. -/
  val : ℕ → T

namespace Power

variable {T : Type*}

/-- A product of arbitrary subsets, viewed in the box power. -/
def box (U : ℕ → Set T) : Set (Power T) := {x | ∀ n, x.val n ∈ U n}

variable [TopologicalSpace T]

/-- All boxes whose factors are open. -/
def boxes (T : Type*) [TopologicalSpace T] : Set (Set (Power T)) :=
  {s | ∃ U, (∀ n, IsOpen (U n)) ∧ s = box U}

instance : TopologicalSpace (Power T) := generateFrom (boxes T)

/-- Every box of open sets is open. -/
theorem isOpen_box {U : ℕ → Set T} (h : ∀ n, IsOpen (U n)) : IsOpen (box U) :=
  isOpen_generateFrom_of_mem ⟨U, h, rfl⟩

/-- The open boxes form a basis. -/
theorem basis : IsTopologicalBasis (boxes T) := by
  have ht : univ ∈ boxes T := ⟨fun _ ↦ univ, fun _ ↦ isOpen_univ, by ext; simp [box]⟩
  have hi : ∀ ⦃s t⦄, s ∈ boxes T → t ∈ boxes T → s ∩ t ∈ boxes T := by
    rintro _ _ ⟨U, hU, rfl⟩ ⟨V, hV, rfl⟩
    refine ⟨fun n ↦ U n ∩ V n, fun n ↦ (hU n).inter (hV n), ?_⟩
    ext x
    simp [box, forall_and]
  simpa only [insert_eq_of_mem ht] using
    isTopologicalBasis_of_subbasis_of_inter (r := boxes T) rfl (fun _ hs _ h ↦ hi hs h)

/-- Coordinate projections are continuous. -/
theorem continuous_eval (n : ℕ) : Continuous (fun x : Power T ↦ x.val n) := by
  apply continuous_def.mpr
  intro s hs
  have he : (fun x : Power T ↦ x.val n) ⁻¹' s =
      box (fun i ↦ if i = n then s else univ) := by
    ext x
    constructor
    · intro hx i
      change x.val i ∈ if i = n then s else univ
      split_ifs with h
      · exact h.symm ▸ (show x.val n ∈ s from hx)
      trivial
    · intro h
      simpa using h n
  rw [he]
  exact isOpen_box fun i ↦ by split_ifs <;> first | exact hs | exact isOpen_univ

/-- The identity from the box to the ordinary product topology. -/
theorem continuous_val : Continuous (val : Power T → ℕ → T) :=
  continuous_pi continuous_eval

variable {S : Type*} [TopologicalSpace S]

/-- A coordinatewise embedding induces an embedding of the box powers. -/
theorem embedding {f : T → S} (hf : IsEmbedding f) :
    IsEmbedding (fun x : Power T ↦ (⟨f ∘ x.val⟩ : Power S)) := by
  let g (x : Power T) : Power S := ⟨f ∘ x.val⟩
  have hg : Continuous g := by
    apply basis.continuous_iff.mpr
    rintro _ ⟨U, hU, rfl⟩
    exact isOpen_box (U := fun n ↦ f ⁻¹' U n) fun n ↦ (hU n).preimage hf.continuous
  refine ⟨?_, fun x y h ↦ Power.ext (funext fun n ↦ hf.injective
    (congrArg (fun z : Power S ↦ z.val n) h))⟩
  refine ⟨TopologicalSpace.ext (funext fun s ↦ propext ?_)⟩
  rw [isOpen_induced_iff]
  constructor
  · intro hs
    rw [basis.isOpen_iff] at hs
    choose A hA hx hsA using fun x : s ↦ hs x.val x.property
    have h (x : s) : ∃ V : Set (Power S), IsOpen V ∧ g ⁻¹' V = A x := by
      obtain ⟨U, hU, h⟩ := hA x
      choose W hW hw using fun n ↦ hf.isInducing.isOpen_iff.mp (hU n)
      refine ⟨box W, isOpen_box hW, ?_⟩
      rw [h]
      ext z
      change (∀ n, f (z.val n) ∈ W n) ↔ ∀ n, z.val n ∈ U n
      simp_rw [← hw, mem_preimage]
    choose V hv hV using h
    refine ⟨⋃ x, V x, isOpen_iUnion hv, ?_⟩
    change g ⁻¹' (⋃ x, V x) = s
    rw [preimage_iUnion]
    simp_rw [hV]
    exact Subset.antisymm (iUnion_subset hsA) fun z hz ↦ mem_iUnion.mpr ⟨⟨z, hz⟩, hx _⟩
  · rintro ⟨_, hu, rfl⟩
    exact hu.preimage hg

end Power

end TopologyByExample.BoxNormality
