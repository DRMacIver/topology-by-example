/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Free
public import TopologyByExample.Forcing.FreeHechler.Hechler
public import TopologyByExample.Forcing.Definability.Uniform
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.Capture.Frame.Formula.Membership
import TopologyByExample.Forcing.Capture.Iteration.Basic.GuideFormula

/-!
# Presentations of iterands

Keep the sets of stems and of side conditions with a relation coding the iterand. This
lets elementary submodels read the coordinates without any convention on the enumeration
of a copy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel TreePoset CaptureFormula

namespace Hechler

private theorem uniform_le : Uniform.{u} fun _ _ ρ ↦ HLe (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold HLe FS snoc
  uform_auto [CaptureIteration.words_term]

/-- The property of a specified enumeration being a copy of Hechler forcing. -/
theorem uniform_isCopy : Uniform.{u} fun V _ ρ ↦ IsCopy V (ρ 0) (ρ 1) (ρ 2) := by
  have h : Uniform.{u} fun V _ ρ ↦
      (∀ i ∈ ρ 1, ∃ s ∈ FS, ∃ f ∈ funsIn V FS ZFSet.omega,
        ZFSet.pair i (ZFSet.pair s f) ∈ ρ 2) ∧
      (∀ s ∈ FS, ∀ f ∈ funsIn V FS ZFSet.omega, ∃ i ∈ ρ 1,
        ZFSet.pair i (ZFSet.pair s f) ∈ ρ 2) ∧
      (∃ f ∈ funsIn V FS ZFSet.omega, (∀ s ∈ FS, apply f s = ∅) ∧
        ZFSet.pair ∅ (ZFSet.pair ∅ f) ∈ ρ 2) ∧
      ∀ i ∈ ρ 1, ∀ j ∈ ρ 1, ∀ s ∈ FS, ∀ t ∈ FS,
        ∀ f ∈ funsIn V FS ZFSet.omega, ∀ g ∈ funsIn V FS ZFSet.omega,
        ZFSet.pair i (ZFSet.pair s f) ∈ ρ 2 → ZFSet.pair j (ZFSet.pair t g) ∈ ρ 2 →
          (ZFSet.pair i j ∈ ρ 0 ↔ HLe s f t g) := by
    unfold FS
    uform_auto [uniform_le, CaptureIteration.words_term]
  exact h.of_iff fun _ _ _ _ ↦
    ⟨fun ⟨a, b, c, d⟩ ↦ ⟨a, b, c, d⟩, fun ⟨a, b, c, d⟩ ↦ ⟨a, b, c, d⟩⟩

end Hechler

namespace FreePoset

/-- The property of a specified enumeration being a copy of a free set order. -/
theorem uniform_isCopy : Uniform.{u} fun _ _ ρ ↦ IsCopy (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  have h : Uniform.{u} fun _ _ ρ ↦
      (∀ i ∈ ρ 3, ∃ s ∈ ρ 0, ∃ f ∈ ρ 1, ZFSet.pair i (ZFSet.pair s f) ∈ ρ 4) ∧
      (∀ s ∈ ρ 0, ∀ f ∈ ρ 1, ∃ i ∈ ρ 3, ZFSet.pair i (ZFSet.pair s f) ∈ ρ 4) ∧
      (∃ z ∈ ρ 3, z = ∅ ∧ z ∈ ρ 0 ∧ z ∈ ρ 1 ∧ ZFSet.pair z (ZFSet.pair z z) ∈ ρ 4) ∧
      ∀ i ∈ ρ 3, ∀ j ∈ ρ 3, ∀ s ∈ ρ 0, ∀ t ∈ ρ 0, ∀ f ∈ ρ 1, ∀ g ∈ ρ 1,
        ZFSet.pair i (ZFSet.pair s f) ∈ ρ 4 → ZFSet.pair j (ZFSet.pair t g) ∈ ρ 4 →
          (ZFSet.pair i j ∈ ρ 2 ↔ FLe s f t g) := by
    unfold FLe
    uform_auto
  exact h.of_iff fun _ _ _ _ ↦
    ⟨fun ⟨a, b, c, d⟩ ↦ ⟨a, b, c, d⟩, fun ⟨a, b, c, d⟩ ↦ ⟨a, b, c, d⟩⟩

/-- The finite subsets of a parameter are given by a uniform term. -/
theorem term_fin : Term.{u} fun V _ ρ ↦ finSubsetsIn V (ρ 0) := by
  refine Term.of_mem (fun _ _ _ h ↦ finSubsetsIn_mem (h 0)) ?_
  refine Uniform.of_iff (P := fun V _ ρ ↦ ρ 0 ⊆ ρ 1 ∧ IsFiniteIn V (ρ 0)) (by uform_auto)
    fun V _ ρ hρ ↦ ?_
  exact ((mem_finSubsetsIn (hρ 1)).trans (and_iff_right (hρ 0))).symm

/-- A uniform term for the finite free subsets of a relation. -/
theorem term_free : Term.{u} fun V _ ρ ↦ freeParts V (ρ 0) := by
  refine Term.of_mem (fun _ _ _ h ↦ freeParts_mem (h 0)) ?_
  simp only [freeParts, ZFSet.mem_sep]
  uform_auto [term_fin]

/-- A uniform term for the bounded subsets of a relation. -/
theorem term_bounded : Term.{u} fun V _ ρ ↦ boundedSets V (ρ 0) := by
  refine Term.of_mem (fun _ _ _ h ↦ boundedSets_mem (h 0)) ?_
  simp only [boundedSets, ZFSet.mem_sep, BoundedSetIn, FinitePartIn]
  uform_auto

/-- Thinness is uniform in the relation. -/
theorem uniform_thin : Uniform.{u} fun V _ ρ ↦ Thin V (ρ 0) := by
  have h : Uniform.{u} fun V _ ρ ↦
      (∀ p ∈ ρ 0, ∃ a ∈ aleph1In V, ∃ b ∈ aleph1In V, p = ZFSet.pair a b ∧ a ∈ b) ∧
      (∀ A ∈ V, A ⊆ aleph1In V → BoundedSetIn V (aleph1In V) (ρ 0) A → IsCountableIn V A) ∧
      ∀ c ∈ V, FinitePartIn V (aleph1In V) c → ∀ a ∈ aleph1In V,
        ∃ b ∈ aleph1In V, a ∈ b ∧ ∀ x ∈ c, ZFSet.pair x b ∉ ρ 0 := by
    unfold BoundedSetIn FinitePartIn
    uform_auto
  exact h.of_iff fun _ _ _ hρ ↦
    ⟨fun ⟨a, b, c⟩ ↦ ⟨hρ 0, a, b, c⟩, fun h ↦ ⟨h.sub, h.bounded, h.above⟩⟩

end FreePoset

namespace Book

/-- A presentation records the relation, the enumeration and its two coordinate spaces. -/
@[expose] def Presentation (V : Set ZFSet.{u}) [TransitiveModel V] (R z : ZFSet.{u}) : Prop :=
  ∃ S ∈ V, ∃ e ∈ V, ∃ A ∈ V, ∃ P ∈ V,
    z = ZFSet.pair (ZFSet.pair S e) (ZFSet.pair A P) ∧
    ((S = ∅ ∧ A = Hechler.FS ∧ P = funsIn V Hechler.FS ZFSet.omega ∧
      Hechler.IsCopy V R (aleph1In V) e) ∨
    (S ≠ ∅ ∧ FreePoset.Thin V S ∧ A = FreePoset.freeParts V S ∧ P = FreePoset.promises V S ∧
      FreePoset.IsCopy A P R (aleph1In V) e))

/-- The presentation relation is uniformly first-order definable. -/
theorem uniform_presentation : Uniform.{u} fun V _ ρ ↦ Presentation V (ρ 1) (ρ 0) := by
  unfold Presentation Hechler.FS FreePoset.promises
  uform_auto [Hechler.uniform_isCopy, FreePoset.uniform_isCopy, FreePoset.uniform_thin,
    FreePoset.term_free, FreePoset.term_bounded, FreePoset.term_fin, CaptureIteration.words_term]

end Book
end TopologyByExample.Forcing
