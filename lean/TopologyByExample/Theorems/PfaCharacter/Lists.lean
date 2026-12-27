/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCharacter.Keys

/-!
# Lists witnessing an answer in a cofinal set

For each finite initial chain, test which lists contain all the labels needed by a
continuation in the specified set. A witness for one such list contributes only countably
many further parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PfaCharacter

open Set Topology TopologicalSpace OrdinalCombinatorics CompactHausdorff

variable {X : Type} [TopologicalSpace X]

open Position

/-- The marks of s outside p have their labels in l. -/
def Covers (p s : Position X) (l : List (Label X)) : Prop :=
  p.marks ⊆ s.marks ∧ ∀ m ∈ s.marks, m ∉ p.marks →
    m.y ∈ l ∧ ∀ b ∈ p.marks, b.y.index < m.y.index

/-- Lists with a witness extending the lower chain by marks at the top. -/
def options (D : Set (Position X)) (p : Position X) : Set (List (Label X)) :=
  {l | ∃ s ∈ D, Covers p s l}

variable {D : Set (Position X)} {p : Position X}

/-- A condition realizing a given list whenever one exists. -/
def witness (D : Set (Position X)) (p : Position X) (l : List (Label X)) : Position X := by
  classical
  exact if h : l ∈ options D p then Classical.choose h else p

theorem witness_spec {l : List (Label X)} (h : l ∈ options D p) :
    witness D p l ∈ D ∧ Covers p (witness D p l) l := by
  classical
  rw [witness, dite_eq_left h]
  exact Classical.choose_spec h

/-- Data needed to replay responses supported by a given record. -/
def requests (D : Set (Position X)) (A : Record X) : Record X :=
  ⋃ p ∈ seen A, insert (test (options D p))
    (⋃ l : List (labels A), (witness D p (l.map Subtype.val)).parameters)

theorem count_requests (D : Set (Position X)) {A : Record X} (ha : A.Countable) :
    (requests D A).Countable := by
  have : Countable (labels A) := count_labels ha
  exact (count_seen ha).biUnion fun p _ ↦
    (countable_iUnion fun l ↦ count_parameters _).insert _

theorem option_request {F : Record X} (h : p.keys ⊆ F) :
    test (options D p) ∈ requests D F :=
  mem_iUnion₂.mpr ⟨p, h, mem_insert _ _⟩

theorem witness_request {F : Record X} (hp : p.keys ⊆ F)
    {l : List (Label X)} (hl : ∀ y ∈ l, y ∈ labels F) :
    (witness D p l).parameters ⊆ requests D F := by
  let v := l.attach.map fun z ↦ (⟨z.val, hl _ z.property⟩ : labels F)
  have he : v.map Subtype.val = l := by simp [v, Function.comp_def]
  intro z hz
  refine mem_iUnion₂.mpr ⟨p, hp, mem_insert_of_mem _ (mem_iUnion.mpr ⟨v, ?_⟩)⟩
  rwa [he]

end TopologyByExample.PfaCharacter
