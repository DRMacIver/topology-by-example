/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# A power with the topology of separate continuity

Allow finitely many changes to the first projection on a product with
the natural numbers. Openness is tested along lines on which only one
coordinate varies. Each coordinate projection is continuous and each
line is an embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.CrossPower

/-- Each element of the base labels countably many coordinates. -/
abbrev Index (B : Type) := B × ℕ

/-- Finite modifications of the first projection. -/
@[ext]
structure Space (B : Type) where
  /-- The coordinate values. -/
  val : Index B → B
  /-- Only finitely many values differ from their labels. -/
  finite : {i | val i ≠ i.1}.Finite

/-- The unmodified first projection. -/
def base (B : Type) : Space B := ⟨Prod.fst, by simp⟩

variable {B : Type}

instance : Nonempty (Space B) := ⟨base B⟩

open Classical in
/-- Vary the coordinate at i, leaving all other coordinates fixed. -/
def line (f : Space B) (i : Index B) (x : B) : Space B where
  val := Function.update f.val i x
  finite := by
    refine (f.finite.insert i).subset ?_
    intro j hj
    by_cases h : j = i
    · exact Or.inl h
    · exact Or.inr (by simpa only [mem_ofPred_eq, Function.update_of_ne h] using hj)

open Classical in
theorem line_val (f : Space B) (i : Index B) (x : B) :
    (line f i x).val = Function.update f.val i x := rfl

@[simp] theorem line_self (f : Space B) (i : Index B) (x : B) :
    (line f i x).val i = x := by
  classical
  exact Function.update_self _ _ _

theorem line_other (f : Space B) (i : Index B) (x : B) {j : Index B} (h : j ≠ i) :
    (line f i x).val j = f.val j := by
  classical
  exact Function.update_of_ne h _ _

variable [TopologicalSpace B]

instance : TopologicalSpace (Space B) where
  IsOpen U := ∀ f i, IsOpen (line f i ⁻¹' U)
  isOpen_univ := by simp
  isOpen_inter _ _ hu hv f i := (hu f i).inter (hv f i)
  isOpen_sUnion S hs f i := by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hu ↦ hs U hu f i

/-- A set is open exactly when its trace on every line is open. -/
theorem isOpen_iff {U : Set (Space B)} :
    IsOpen U ↔ ∀ (f : Space B) (i : Index B), IsOpen (line f i ⁻¹' U) := Iff.rfl

theorem continuous_line (f : Space B) (i : Index B) : Continuous (line f i) :=
  continuous_def.mpr fun _ hu ↦ hu f i

/-- Evaluation on a line is either the identity or a constant. -/
theorem continuous_eval (i : Index B) : Continuous (fun f : Space B ↦ f.val i) := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff.mpr fun f j ↦ ?_
  rw [← preimage_comp]
  refine hu.preimage ?_
  by_cases h : i = j
  · subst j
    simpa only [Function.comp_def, line_self] using
      (show Continuous (fun x : B ↦ x) from continuous_id)
  · simpa only [Function.comp_def, line_other _ _ _ h] using
      (continuous_const (X := B) (y := f.val i))

/-- Each line is a copy of the base, with evaluation as a left inverse. -/
theorem embedding (f : Space B) (i : Index B) : IsEmbedding (line f i) := by
  have h : Function.LeftInverse (fun g : Space B ↦ g.val i) (line f i) := line_self f i
  exact h.isEmbedding (continuous_eval i) (continuous_line f i)

instance [T2Space B] : T2Space (Space B) :=
  T2Space.of_injective_continuous (f := Space.val) (fun _ _ h ↦ Space.ext h)
    (continuous_pi continuous_eval)

/-- A line through the first projection gives an embedded copy of the ultrafilter space. -/
theorem contains : ContainsBetaNat (Space (Ultrafilter ℕ)) :=
  ⟨_, embedding (base _) (pure 0, 0)⟩

end TopologyByExample.CrossPower
