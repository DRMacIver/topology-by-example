/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompatibility.Comparison
import all TopologyByExample.Theorems.AlphaFrechet
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Countable tests of the comparison relation

Each essential compact test can be replaced by a countable Hausdorff
strongly Fréchet space with only one nonisolated point, itself in the
fourth gap. These tests compare the successful partners of arbitrary
nonempty α₄ spaces by inclusion as well as by equality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha.Compatibility

open Replacement Companion

/-- A countable partner testing exactly the same products. -/
theorem countable_test (i : Essential) :
    ∃ u : TopologicalSpace ℕ, @Arity.Witness ℕ u ∧ @Represents ℕ (Piece i.val) u _ := by
  let v := Orthogonal.topology i.val.val
  let u := @focus ℕ v 0
  let _ : TopologicalSpace ℕ := u
  have ht : T2Space ℕ := @focus_t2 ℕ v 0
  have hf : FrechetUrysohnSpace ℕ := @focus_frechet ℕ v 0
  have ho (b : ℕ) (hb : b ≠ 0) : IsOpen {b} := fun h ↦ (hb (Eq.symm h)).elim
  have c : Code 0 i.val.val :=
    ⟨Equiv.refl ℕ, i.val.property, fun S ↦
      (@focus_iff ℕ v 0 S).trans (Orthogonal.converges_iff _ _)⟩
  have hr := c.represents ho
  have ha := (hr.profile .four).mp i.property.1
  have hn : ¬Space .three ℕ := fun h ↦ i.property.2 ((hr.profile .three).mpr h)
  refine ⟨u, ⟨inferInstance, ht, ⟨0, fun h ↦ ?_, ho⟩, StronglyFrechetUrysohn.of_alphaFour, hn⟩,
    hr⟩
  have : DiscreteTopology ℕ := discreteTopology_iff_isOpen_singleton.mpr fun b ↦
    if hb : b = 0 then hb ▸ h else ho b hb
  exact hn (two_three (one_two firstCountable))

/-- Replace an essential compact test on the left of a fixed factor. -/
theorem replace_test {Y : Type} [TopologicalSpace Y] {i : Essential}
    (h : Represents Y (Piece i.val)) (Z : Type*) [TopologicalSpace Z] :
    Space .four (Y × Z) ↔ Space .four (Piece i.val × Z) :=
  (Alpha.space_iff (Homeomorph.prodComm Y Z)).trans
    ((h.prod_iff (k := .four) nofun).symm.trans
      (Alpha.space_iff (Homeomorph.prodComm Z _)))

/-- One fixed system of countable tests for the whole comparison relation. -/
theorem countable_comparison :
    ∃ (T : Essential → Type) (_ : ∀ i, TopologicalSpace (T i)), (∀ i, Arity.Witness (T i)) ∧
      ∀ (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X], Space .four Y →
        (∀ i, Space .four (T i × X) → Space .four (T i × Y)) →
          ∀ (Z : Type*) [TopologicalSpace Z], Space .four (Z × X) → Space .four (Z × Y) := by
  choose u hu hr using countable_test
  refine ⟨fun _ ↦ ℕ, u, hu, fun X Y _ _ _ hy h ↦ compare hy ?_⟩
  intro i
  let _ : TopologicalSpace ℕ := u i
  exact fun hx ↦ (replace_test (i := i) (hr i) Y).mp
    (h i ((replace_test (i := i) (hr i) X).mpr hx))

end TopologyByExample.Alpha.Compatibility
