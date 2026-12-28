/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Stable
public import Mathlib.LinearAlgebra.Basis.VectorSpace

/-!
# Covering stable subsystems by free ones

Choose a vector-space basis in each degree of the subsystem,
and a free generator for each basis element. Extending these
assignments gives the desired map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

theorem finiteDegrees_sigma (I : ℕ → Type) (h : ∀ n, Finite (I n)) :
    FiniteDegrees (@Sigma.fst ℕ I) := by
  intro p
  let f : {i : Σ n, I n // i.1 ≤ p} → Σ n : Fin (p + 1), I n.val :=
    fun i ↦ ⟨⟨i.val.1, Nat.lt_succ_of_le i.property⟩, i.val.2⟩
  let g : (Σ n : Fin (p + 1), I n.val) → Σ n, I n := fun i ↦ ⟨i.1.val, i.2⟩
  exact Finite.of_injective f fun _ _ e ↦ Subtype.ext (congrArg g e)

namespace Generators.Stable

variable {P : Generators} {p q n : ℕ} (U : P.Stable)

/-- Basis indices in degree p. -/
abbrev Ind (p : ℕ) := Module.Free.ChooseBasisIndex F (U.part p)

/-- A vector-space basis for the individual degree. -/
def basis (p : ℕ) : Module.Basis (U.Ind p) F (U.part p) :=
  Module.Free.chooseBasis _ _

theorem finite_ind (p : ℕ) : Finite (U.Ind p) :=
  Finite.of_injective _ (U.basis p).injective

/-- Free generators covering this subsystem. -/
abbrev cover : Generators where
  I := Σ n, U.Ind n
  deg := Sigma.fst
  finite := finiteDegrees_sigma _ U.finite_ind

/-- The assignment on each generator. -/
def vec (i : U.cover.I) : P.V (U.cover.deg i) := (U.basis i.1 i.2).val

theorem vec_mem (i : U.cover.I) : U.vec i ∈ U.part (U.cover.deg i) :=
  (U.basis _ _).property

theorem vec_ne_zero (i : U.cover.I) : U.vec i ≠ 0 := fun e ↦
  (U.basis i.1).ne_zero i.2 (Subtype.ext e)

theorem cover_starts (h : ∀ p, p < n → U.part p = ⊥) : U.cover.Starts n := by
  intro i
  by_contra! hi
  have he := U.vec_mem i
  rw [h _ hi, Submodule.mem_bot] at he
  exact U.vec_ne_zero i he

/-- Extend the assignment by freeness. -/
def projection : U.cover.Map P := extend U.vec

theorem projection_gen (i : U.cover.I) : U.projection.atDegree _ (U.cover.gen i) = U.vec i :=
  extend_gen U.vec i

theorem projection_mem (x : U.cover.V p) : U.projection.atDegree p x ∈ U.part p := by
  rw [projection, extend_formula]
  exact (U.part p).sum_mem fun i _ ↦ U.closed _ (U.vec_mem i)

/-- Linear section on the chosen basis. -/
def sectionAt (p : ℕ) : U.part p →ₗ[F] U.cover.V p :=
  (U.basis p).constr F fun i ↦ U.cover.gen ⟨p, i⟩

theorem section_basis (i : U.Ind p) :
    U.sectionAt p (U.basis p i) = U.cover.gen ⟨p, i⟩ := by
  rw [sectionAt, Module.Basis.constr_basis]

theorem projection_section (x : U.part p) :
    U.projection.atDegree p (U.sectionAt p x) = x.val := by
  have he : (U.projection.atDegree p).comp (U.sectionAt p) = (U.part p).subtype := by
    apply (U.basis p).ext
    intro i
    rw [LinearMap.comp_apply, section_basis]
    exact U.projection_gen ⟨p, i⟩
  exact LinearMap.congr_fun he x

theorem projection_iff {x : P.V p} :
    (∃ y, U.projection.atDegree p y = x) ↔ x ∈ U.part p := by
  constructor
  · rintro ⟨y, rfl⟩
    exact U.projection_mem _
  · intro hx
    exact ⟨_, U.projection_section ⟨x, hx⟩⟩

end Generators.Stable

end TopologyByExample.CellLike
