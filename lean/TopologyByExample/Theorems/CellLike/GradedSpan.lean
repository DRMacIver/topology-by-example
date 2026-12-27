/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Monomials

/-!
# Spans of homogeneous families

Over the two-element field finite sums describe the span exactly.
We record its submodule structure, an induction principle and the
comparison with the earlier description of bases.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset
open scoped symmDiff

namespace Family

variable {X Y : SSet.{0}} {I J : Type*} {p q : ℕ} {x y : H X} (U : Family X I)

/-- The subspace spanned by the entries in a given degree. -/
def span (n : ℕ) : Submodule F (H X) where
  carrier := {x | ∃ s, U.At n s ∧ U.total s = x}
  zero_mem' := ⟨∅, fun _ h ↦ (notMem_empty _ h).elim, U.total_empty⟩
  add_mem' := by
    classical
    rintro _ _ ⟨s, hs, rfl⟩ ⟨t, ht, rfl⟩
    exact ⟨s ∆ t, U.at_add hs ht, U.total_add s t⟩
  smul_mem' := by
    intro c _ h
    rcases F_cases c with e | e
    · rw [e, zero_smul]
      exact ⟨∅, fun _ h ↦ (notMem_empty _ h).elim, U.total_empty⟩
    · rwa [e, one_smul]

theorem mem_span : x ∈ U.span p ↔ ∃ s, U.At p s ∧ U.total s = x := Iff.rfl

theorem val_mem (i : I) : U.val i ∈ U.span (U.deg i) :=
  ⟨{i}, by simp [At], U.total_singleton i⟩

theorem val_mem_of {i : I} (e : U.deg i = p) : U.val i ∈ U.span p :=
  e ▸ U.val_mem i

theorem span_pure (h : x ∈ U.span p) : Pure p x.val := by
  obtain ⟨s, hs, rfl⟩ := h
  exact U.total_pure hs

variable {U} {V : Family X J}

theorem spans_iff : U.Spans p ↔ ∀ x : H X, Pure p x.val → x ∈ U.span p := Iff.rfl

@[elab_as_elim] theorem span_induction {motive : H X → Prop} (h : x ∈ U.span p)
    (zero : motive 0)
    (val : ∀ i, U.deg i = p → motive (U.val i))
    (add : ∀ x y, motive x → motive y → motive (x + y)) : motive x := by
  classical
  obtain ⟨s, hs, rfl⟩ := h
  rw [total]
  induction s using Finset.induction_on with
  | empty => rw [sum_empty]; exact zero
  | @insert i s hi ih =>
    rw [sum_insert hi]
    exact add _ _ (val _ (hs _ (mem_insert_self _ _)))
      (ih fun _ h ↦ hs _ (mem_insert_of_mem h))

theorem span_le {W : Submodule F (H X)} (h : ∀ i, U.deg i = p → U.val i ∈ W) :
    U.span p ≤ W := by
  rintro _ ⟨s, hs, rfl⟩
  exact W.sum_mem fun i hi ↦ h i (hs i hi)

theorem span_mono (h : ∀ i, U.val i ∈ V.span (U.deg i)) (n : ℕ) :
    U.span n ≤ V.span n :=
  span_le fun i e ↦ e ▸ h i

theorem span_pull (f : Y ⟶ X) {z : H Y} :
    z ∈ (U.pull f).span p ↔ ∃ x ∈ U.span p, act f x = z := by
  constructor
  · rintro ⟨s, hs, rfl⟩
    exact ⟨U.total s, ⟨s, hs, rfl⟩, (U.total_pull _ _).symm⟩
  · rintro ⟨_, ⟨s, hs, rfl⟩, rfl⟩
    exact ⟨s, hs, U.total_pull _ _⟩

end Family

end TopologyByExample.CellLike
