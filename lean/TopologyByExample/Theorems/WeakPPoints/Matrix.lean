/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.Sizes
public import Mathlib.Data.Finset.Powerset

/-!
# Matrices of step families

A tag is a finite set of colours. At each row, a finite pattern consists of
an exact tag and a collection of labels that should hold simultaneously.
A hat function specifies which colours are required by each finite group of
labels. We impose the constraints of all subgroups at once.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

variable {κ : Cardinal.{0}} {C L I J X Y : Type}

/-- An arbitrary finite requirement on every finite set of labels. -/
abbrev Hat (L C : Type) := Finset L → Finset C

/-- A row assignment is allowed when every nonempty subpattern of its labels
requires only colours from the specified tag. -/
def Allowed (H : Hat L C) (p : Finset L) (s : Finset C) : Prop :=
  ∀ q ⊆ p, q.Nonempty → H q ⊆ s

variable {H : Hat L C} {p q : Finset L} {s : Finset C}

theorem allowed_empty (H : Hat L C) (s : Finset C) : Allowed H ∅ s := by
  rintro q h ⟨a, ha⟩
  exact (Finset.notMem_empty a (h ha)).elim

theorem Allowed.mono (h : Allowed H p s) (hq : q ⊆ p) : Allowed H q s :=
  fun _ ht ↦ h _ (ht.trans hq)

/-- One admissible prescription in a single row. -/
structure Test (H : Hat L C) where
  /-- Labels to be present. -/
  labels : Finset L
  /-- The prescribed tag. -/
  tag : Finset C
  /-- The labels are compatible with the tag. -/
  valid : Allowed H labels tag

/-- Every finite pattern of labels can be prescribed at some tag. -/
def Test.forLabels (H : Hat L C) (p : Finset L) : Test H := by
  classical
  exact ⟨p, p.powerset.biUnion H, fun q hq _ _ hx ↦
    Finset.mem_biUnion.mpr ⟨q, Finset.mem_powerset.mpr hq, hx⟩⟩

/-- A matrix with rows indexed by `I`, on ground `X`. -/
structure Matrix (I X L C : Type) where
  /-- The tag at each point and in each row. -/
  tag : I → X → Finset C
  /-- The set for each label in each row. -/
  entry : I → L → Set X

namespace Matrix

variable (A : Matrix I X L C)

/-- Points realizing a prescribed test in one row. -/
def cell (i : I) (t : Test H) := {x | A.tag i x = t.tag ∧ ∀ a ∈ t.labels, x ∈ A.entry i a}

/-- The simultaneous realization of prescribed tests on finitely many rows. -/
def box (F : Finset I) (g : I → Test H) := {x | ∀ i ∈ F, x ∈ A.cell i (g i)}

/-- The step-family constraints, with independence on distinct rows. -/
structure Independent (κ : Cardinal.{0}) (H : Hat L C) : Prop where
  /-- Arbitrary allowed assignments have many witnesses. -/
  large : ∀ (F : Finset I) (g : I → Test H), κ ≤ #(A.box F g)
  /-- Each finite group of labels forces its colours outside a small set. -/
  small : ∀ i (p : Finset L), p.Nonempty →
    Below κ {x | (∀ a ∈ p, x ∈ A.entry i a) ∧ ¬H p ⊆ A.tag i x}

/-- Transport the ground of a matrix. -/
def reindex (e : Y ≃ X) : Matrix I Y L C :=
  ⟨fun i y ↦ A.tag i (e y), fun i a ↦ e ⁻¹' A.entry i a⟩

theorem Independent.reindex {A : Matrix I X L C} (h : A.Independent κ H) (e : Y ≃ X) :
    (A.reindex e).Independent κ H := by
  constructor
  · intro F g
    exact (h.large F g).trans_eq (mk_preimage_equiv e (A.box F g)).symm
  · exact fun i p hp ↦ (h.small i p hp).preimage e.injective

end Matrix

end TopologyByExample.WeakPPoints
