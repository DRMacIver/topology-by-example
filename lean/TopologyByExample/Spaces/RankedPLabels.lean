/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPHeights
public import TopologyByExample.Spaces.RankedPRows

/-!
# Trees with real-indexed branches and the earlier-rank sparsity rule

The support test only mentions earlier labels. A countable set
of coordinates can absorb countably many exceptional labels.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

/-- A label is a rooted tree with a rank and an auxiliary tag at every node. -/
inductive Label (A : Type)
  | node (r : Height) (a : A) (J : Set ℝ) (f : J → Label A)

variable {A : Type}

/-- The prescribed rank at the root. -/
def rank : Label A → Height
  | .node r _ _ _ => r

/-- The auxiliary tag at the root. -/
def tag : Label A → A
  | .node _ a _ _ => a

/-- The set of immediate subtrees. -/
def supp : Label A → Set (Label A)
  | .node _ _ _ f => range f

theorem supp_small (d : Label A) : #(supp d) ≤ 𝔠 := by
  cases d with
  | node _ _ J f => exact mk_range_le.trans ((mk_set_le J).trans_eq mk_real)

theorem realize (S : Set (Label A)) (hs : #S ≤ 𝔠) (r : Height) (a : A) :
    ∃ d : Label A, rank d = r ∧ tag d = a ∧ supp d = S := by
  obtain ⟨e⟩ := (Cardinal.le_def S ℝ).mp (hs.trans_eq mk_real.symm)
  let g := Equiv.ofInjective e e.injective
  refine ⟨.node r a (range e) (fun i ↦ (g.symm i).val), rfl, rfl, ?_⟩
  ext i
  constructor
  · rintro ⟨j, rfl⟩
    exact (g.symm j).property
  intro hi
  exact ⟨g ⟨i, hi⟩, congrArg Subtype.val (g.symm_apply_apply ⟨i, hi⟩)⟩

/-- A countable test at the given support leaves only countably many exceptions.
The test itself can be enlarged to contain all exceptions. -/
def SparseAt (S : Set (Label A)) (b : Label A) : Prop :=
  ∃ K : Set (Label A), K.Countable ∧ ∀ d ∈ S, Agree (supp d) (supp b) K → d ∈ K

/-- Validity requirements at a given rank. -/
def step (r : Height) (prev : ∀ t, t < r → Label A → Prop) (d : Label A) : Prop :=
  (∀ a ∈ supp d, ∃ h : rank a < r, prev (rank a) h a) ∧
  ∀ b (h : rank b < r), prev (rank b) h b → SparseAt (supp d) b

/-- Admission relative to an assigned rank. -/
def accepted : Height → Label A → Prop := WellFoundedLT.fix step

/-- The root is admitted at its own rank. -/
def Valid (d : Label A) : Prop := accepted (rank d) d

theorem valid_iff (d : Label A) : Valid d ↔
    (∀ a ∈ supp d, rank a < rank d ∧ Valid a) ∧
      ∀ b, rank b < rank d → Valid b → SparseAt (supp d) b := by
  change WellFoundedLT.fix step (rank d) d ↔ _
  rw [WellFoundedLT.fix_eq]
  simp only [step, Valid, accepted, exists_prop]

end TopologyByExample.RankedP
