/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
import TopologyByExample.Theorems.SparseTwin007

/-!
# Collapsing a closed set to a point by evaluation

Use the evaluations of all real continuous functions vanishing on a closed set as coordinates.
The resulting image is Tychonoff and each of these functions descends to it. If the collapsed
point is a Gδ, complete regularity expresses the singleton as a zero set, whose preimage gives
the original closed set as a zero set.

This file was written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.Seam

open TkachukCpVol4

/-- In a Tychonoff space each Gδ point is a zero set. -/
theorem singleton_zero {Y : Type} [TopologicalSpace Y] [T35Space Y] (p : Y)
    (hp : IsGδ ({p} : Set Y)) :
    ∃ f : Y → ℝ, Continuous f ∧ ∀ y, f y = 0 ↔ y = p := by
  obtain ⟨U, ho, hu⟩ := hp.eq_iInter_nat
  have hmem : ∀ n, p ∈ U n := mem_iInter.mp (hu ▸ mem_singleton p)
  choose u hcont hzero hone using fun n ↦
    CompletelyRegularSpace.completely_regular_isOpen p (U n) (ho n) (hmem n)
  let g (n : ℕ) : C(Y, ℝ) :=
    ⟨fun y ↦ (u n y : ℝ), continuous_subtypeVal.comp (hcont n)⟩
  obtain ⟨f, -, hf⟩ := Morita.exists_continuous_zero_iff_forall g
    (fun n y ↦ (u n y).property.1)
  refine ⟨f, f.continuous, fun y ↦ (hf y).trans ⟨fun h ↦ ?_, ?_⟩⟩
  · apply mem_singleton_iff.mp
    rw [hu]
    refine mem_iInter.mpr fun n ↦ ?_
    by_contra hy
    have h1 : u n y = 1 := hone n hy
    have h0 : (u n y : ℝ) = 0 := h n
    simp [h1] at h0
  · intro hy n
    rw [hy]
    change (u n p : ℝ) = 0
    rw [hzero]
    rfl

/-- Collapse a closed set while retaining all continuous real functions vanishing on it. -/
theorem exists_collapse {X : Type} [TopologicalSpace X] [T35Space X]
    (A : Set X) (hc : IsClosed A) (hne : A.Nonempty) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (q : X → Y) (p : Y),
      T35Space Y ∧ Continuous q ∧ Function.Surjective q ∧ (∀ x, q x = p ↔ x ∈ A) ∧
      ∀ f : X → ℝ, Continuous f → (∀ x, q x = p → f x = 0) →
        ∃ g : Y → ℝ, Continuous g ∧ ∀ x, g (q x) = f x := by
  obtain ⟨a, ha⟩ := hne
  let V := {f : X → ℝ // Continuous f ∧ ∀ x ∈ A, f x = 0}
  let e : X → V → ℝ := fun x v ↦ v.val x
  have he : Continuous e := continuous_pi fun v ↦ v.property.1
  let q := rangeFactorization e
  have hq : Continuous q := he.rangeFactorization
  have hA (x : X) : q x = q a ↔ x ∈ A := by
    constructor
    · intro h
      by_contra hx
      obtain ⟨u, hu, hu0, hu1⟩ := CompletelyRegularSpace.completely_regular x A hc hx
      let v : V := ⟨fun z ↦ (u z : ℝ) - 1,
        (continuous_subtypeVal.comp hu).sub continuous_const, fun z hz ↦ by
          have h1 : u z = 1 := hu1 hz
          simp [h1]⟩
      have hz : v.val x = v.val a := congrArg (fun t : range e ↦ t.val v) h
      rw [v.property.2 a ha] at hz
      change (u x : ℝ) - 1 = 0 at hz
      simp [hu0] at hz
    · intro hx
      apply Subtype.ext
      funext v
      exact (v.property.2 x hx).trans (v.property.2 a ha).symm
  refine ⟨range e, inferInstance, q, q a, inferInstance, hq,
    rangeFactorization_surjective, hA, ?_⟩
  intro f hf hf0
  let v : V := ⟨f, hf, fun x hx ↦ hf0 x ((hA x).mpr hx)⟩
  exact ⟨fun t ↦ t.val v, (continuous_apply v).comp continuous_subtypeVal, fun _ ↦ rfl⟩

end TopologyByExample.OpenProblems.Solutions.Seam
