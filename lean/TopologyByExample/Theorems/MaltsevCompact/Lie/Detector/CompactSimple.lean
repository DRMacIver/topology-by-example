/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Detector.Simple
public import TopologyByExample.Theorems.MaltsevCompact.Lie.Detector.Complexification
public import TopologyByExample.Theorems.MaltsevCompact.Lie.Detector.Detect

/-!
# Simplicity from cyclic third homology and trivial characters

For a connected compact matrix group with trivial complex characters,
the complexified Lie algebra has zero centre. If the third integral
homology is cyclic, every ideal is trivial or the whole algebra. Thus
the complexification is simple whenever it is nonzero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

namespace TopologyByExample.MaltsevCompact.Lie

attribute [local instance 100] LieRing.ofAssociativeRing

variable {ι : Type} [Fintype ι] [DecidableEq ι] {S : Closed ι}

open CWGMV Module

namespace Model

variable {G : Type} [TopologicalSpace G] [Group G] [CompactSpace G] [ConnectedSpace G]
  (R : Model G ι)

omit [ConnectedSpace G] in
theorem cyclic_range (h : IsAddCyclic (H G 3)) : IsAddCyclic (H R.group.carrier 3) := by
  let e : G ≃ₜ R.group.carrier := (R.cont.isClosedEmbedding R.inj).isEmbedding.toHomeomorph
  let f := Homeomorph.singularHomologyEquiv ℤ e 3
  exact isAddCyclic_of_surjective f f.surjective

omit [ConnectedSpace G] in
theorem cx_ne_bot (hp : 0 < finrank ℝ R.group.alg) : R.group.cx ≠ ⊥ := by
  intro he
  have hz := Submodule.finrank_eq_zero.mpr he
  rw [R.group.cx_finrank] at hz
  exact hp.ne' hz

/-- Positive dimension and trivial characters force an infinite cyclic subgroup
in the third integral homology. -/
theorem third_contains_int (hχ : ∀ χ : G →* ℂ, Continuous χ → ∀ g, χ g = 1)
    (hp : 0 < finrank ℝ R.group.alg) :
    ∃ f : ℤ →ₗ[ℤ] H G 3, Function.Injective f := by
  have hi : MatrixIdeal R.group R.group.cx := ⟨le_rfl,
    fun _ hx _ hy ↦ R.group.cx_bracket hx hy⟩
  obtain ⟨a, ha, _⟩ := hi.detect R.connected (R.centreFree hχ) (R.cx_ne_bot hp)
  have hu : Function.Injective (push a 3) := by
    intro x y e
    apply ha
    rw [← push_comp, ← push_comp, e]
  let e : G ≃ₜ R.group.carrier := (R.cont.isClosedEmbedding R.inj).isEmbedding.toHomeomorph
  let f := Homeomorph.singularHomologyEquiv ℤ e 3
  let t := topEquiv SpecialTwo.sphere (by decide)
  exact ⟨f.symm.toLinearMap.comp ((push a 3).comp t.symm.toLinearMap),
    f.symm.injective.comp (hu.comp t.symm.injective)⟩

theorem simple_of_cyclic (hχ : ∀ χ : G →* ℂ, Continuous χ → ∀ g, χ g = 1)
    (h : IsAddCyclic (H G 3)) (hp : 0 < finrank ℝ R.group.alg) :
    LieAlgebra.IsSimple ℂ R.group.cxLie := by
  have hc := R.centreFree hχ
  exact Closed.cx_simple hc (R.cx_ne_bot hp)
    (fun _ hi ↦ hi.dichotomy R.connected hc (R.cyclic_range h))

end Model

end TopologyByExample.MaltsevCompact.Lie
