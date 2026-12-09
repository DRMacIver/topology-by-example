/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Data.Finsupp.Encodable

/-!
# An uncountable family of reals independent modulo the integers

We extend `{1}` to a basis of `ℝ` over `ℚ` (a Hamel basis) and keep the basis elements other
than `1`. The resulting family `e : Γ → ℝ` is indexed by an uncountable type, and no nontrivial
integer combination of its members is an integer: if `∑ f γ • e γ = m` with `f` finitely
supported and `m ∈ ℤ`, then `f = 0`. Equivalently, the images of the `e γ` in `ℝ / ℤ` are
independent over `ℤ`. This is used for TBE-OP-2339.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Module

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2339

/-- There is an uncountable family of reals such that no nontrivial integer combination of its
members is an integer. -/
theorem exists_uncountable_indep_mod_int :
    ∃ (Γ : Type) (e : Γ → ℝ), Uncountable Γ ∧
      ∀ (f : Γ →₀ ℤ) (m : ℤ), Finsupp.linearCombination ℤ e f = m → f = 0 := by
  classical
  have hs : LinearIndepOn ℚ id ({1} : Set ℝ) := (linearIndepOn_singleton_iff ℚ).2 one_ne_zero
  set B := hs.extend (subset_univ _) with hB
  let b : Basis B ℚ ℝ := Basis.extend hs
  have hb : ∀ x, b x = (x : ℝ) := Basis.extend_apply_self hs
  have h1 : (1 : ℝ) ∈ B := Basis.subset_extend hs rfl
  let Γ := {x : B // (x : ℝ) ≠ 1}
  let φ : Option Γ → B := fun o => o.elim ⟨1, h1⟩ (fun γ => γ.val)
  have hφ : Function.Injective φ := by
    rintro (_ | ⟨x, hx⟩) (_ | ⟨y, hy⟩) h
    · rfl
    · exact absurd (congrArg Subtype.val h).symm hy
    · exact absurd (congrArg Subtype.val h) hx
    · simp only [Option.elim_some, φ] at h
      subst h
      rfl
  have hli : LinearIndependent ℤ (b ∘ φ) :=
    (b.linearIndependent.comp φ hφ).restrict_scalars' ℤ
  refine ⟨Γ, fun γ => (γ.val : ℝ), ?_, ?_⟩
  · rw [← not_countable_iff]
    intro hΓ
    have hBc : Countable B := by
      have : Function.Surjective φ := by
        intro x
        by_cases hx : (x : ℝ) = 1
        · exact ⟨none, Subtype.ext hx.symm⟩
        · exact ⟨some ⟨x, hx⟩, rfl⟩
      exact this.countable
    have : Countable ℝ := b.repr.toEquiv.injective.countable
    exact not_countable_iff.2 (inferInstance : Uncountable ℝ) this
  · intro f m hfm
    let g : Option Γ →₀ ℤ := f.mapDomain some - Finsupp.single none m
    have hg : Finsupp.linearCombination ℤ (b ∘ φ) g = 0 := by
      have he : (b ∘ φ) ∘ some = fun γ : Γ => (γ.val : ℝ) := by
        funext γ
        simp [φ, hb]
      simp only [g, map_sub, Finsupp.linearCombination_mapDomain, he, hfm,
        Finsupp.linearCombination_single]
      simp [φ, hb]
    have hg0 := linearIndependent_iff.1 hli g hg
    ext γ
    have := congrArg (fun l : Option Γ →₀ ℤ => l (some γ)) hg0
    simpa [g, Finsupp.mapDomain_apply_of_injective (Option.some_injective _) f γ] using this

end TopologyByExample.OpenProblems.Solutions.TbeOp2339
