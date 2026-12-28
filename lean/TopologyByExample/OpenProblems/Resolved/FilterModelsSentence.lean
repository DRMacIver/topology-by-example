/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilterModelsRows
public import TopologyByExample.Forcing.TreePoset.Definable
import TopologyByExample.Forcing.Bridge.AgreementInSyntax

/-!
# A small ultrafilter base and no small maximal almost disjoint family

Two statements about a transitive model: some nonprincipal ultrafilter on `ω` has a base of
size `ℵ₁`, and no uncountable almost disjoint family of size `ℵ₁` is maximal. One sentence
expresses their conjunction in all transitive models.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.AlmostDisjointness

open Forcing TransitiveModel TreePoset

/-- Some nonprincipal ultrafilter of the model has a base of size at most `ℵ₁`. -/
@[expose]
def SmallBase (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∃ U ∈ V, HasInjectionIn V U (aleph1In V) ∧ (∀ A ∈ U, IsInfiniteSubOmega A) ∧
    (∀ A ∈ U, ∀ B ∈ U, ∃ C ∈ U, C ⊆ A ∧ C ⊆ B) ∧
      ∀ X ∈ V, X ⊆ ZFSet.omega → ∃ B ∈ U, B ⊆ X ∨ ∀ k ∈ B, k ∉ X

/-- No uncountable almost disjoint family of size at most `ℵ₁` in the model is maximal. -/
@[expose]
def NoSmallFamily (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∀ 𝒜 ∈ V, HasInjectionIn V 𝒜 (aleph1In V) → ¬ IsCountableIn V 𝒜 →
    (∀ a ∈ 𝒜, IsInfiniteSubOmega a) → (∀ a ∈ 𝒜, ∀ b ∈ 𝒜, a = b ∨ Thin a b) →
      ∃ X ∈ V, IsInfiniteSubOmega X ∧ ∀ a ∈ 𝒜, Thin a X

section Combinators

variable {P Q : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}

private theorem all (hP : Uniform P) : Uniform fun V _ ρ ↦ ∀ x ∈ V, P V (envCons x ρ) :=
  hP.not.ex.not.of_iff fun _ _ _ _ ↦ by push Not; rfl

private theorem imp (hP : Uniform P) (hQ : Uniform Q) : Uniform fun V _ ρ ↦ P V ρ → Q V ρ :=
  (hP.not.or hQ).of_iff fun _ _ _ _ ↦ imp_iff_not_or.symm

end Combinators

private theorem uniform_injection : Uniform.{u} fun V _ ρ ↦ HasInjectionIn V (ρ 0) (ρ 1) :=
  (Uniform.bounded ((PureDelta0.isFunc 1 2 0).and (PureDelta0.ball 1 (PureDelta0.ball 2
    (PureDelta0.ball 4 ((PureDelta0.pair_mem 2 0 3).imp
      ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.eq 2 1)))))))).ex.of_iff
        fun _ _ _ _ ↦ Iff.rfl

private theorem uniform_base : Uniform.{u} fun V _ ρ ↦ ∃ U ∈ V, HasInjectionIn V U (ρ 1) ∧
    (∀ A ∈ U, A ⊆ ρ 0 ∧ ∀ n ∈ ρ 0, ∃ k ∈ A, n ∈ k) ∧
    (∀ A ∈ U, ∀ B ∈ U, ∃ C ∈ U, C ⊆ A ∧ C ⊆ B) ∧
      ∀ X ∈ V, X ⊆ ρ 0 → ∃ B ∈ U, B ⊆ X ∨ ∀ k ∈ B, k ∉ X := by
  have h1 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∀ A ∈ ρ 0, A ⊆ ρ 1 ∧ ∀ n ∈ ρ 1, ∃ k ∈ A, n ∈ k :=
    .ball 0 ((PureDelta0.subset 0 2).and (.ball 2 (.bex 1 (PureDelta0.mem 1 0))))
  have h2 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∀ A ∈ ρ 0, ∀ B ∈ ρ 0, ∃ C ∈ ρ 0, C ⊆ A ∧ C ⊆ B :=
    .ball 0 (.ball 1 (.bex 2 ((PureDelta0.subset 0 2).and (PureDelta0.subset 0 1))))
  have h3 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ρ 0 ⊆ ρ 2 → ∃ B ∈ ρ 1, B ⊆ ρ 0 ∨ ∀ k ∈ B, k ∉ ρ 0 :=
    (PureDelta0.subset 0 2).imp (.bex 1 ((PureDelta0.subset 0 1).or
      (.ball 0 (PureDelta0.mem 0 2).not)))
  exact ((uniform_injection.reindex (fun | 0 => 0 | _ => 2)).and ((Uniform.bounded h1).and
    ((Uniform.bounded h2).and (all (.bounded h3))))).ex

private theorem uniform_family : Uniform.{u} fun V _ ρ ↦ ∀ 𝒜 ∈ V, HasInjectionIn V 𝒜 (ρ 1) →
    ¬ IsCountableIn V 𝒜 → (∀ a ∈ 𝒜, a ⊆ ρ 0 ∧ ∀ n ∈ ρ 0, ∃ k ∈ a, n ∈ k) →
    (∀ a ∈ 𝒜, ∀ b ∈ 𝒜, a = b ∨ ∃ k ∈ ρ 0, ∀ i ∈ a, i ∈ b → i ∈ k) →
      ∃ X ∈ V, (X ⊆ ρ 0 ∧ ∀ n ∈ ρ 0, ∃ k ∈ X, n ∈ k) ∧
        ∀ a ∈ 𝒜, ∃ k ∈ ρ 0, ∀ i ∈ a, i ∈ X → i ∈ k := by
  have h1 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∀ A ∈ ρ 0, A ⊆ ρ 1 ∧ ∀ n ∈ ρ 1, ∃ k ∈ A, n ∈ k :=
    .ball 0 ((PureDelta0.subset 0 2).and (.ball 2 (.bex 1 (PureDelta0.mem 1 0))))
  have h2 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∀ a ∈ ρ 0, ∀ b ∈ ρ 0, a = b ∨ ∃ k ∈ ρ 1, ∀ i ∈ a, i ∈ b → i ∈ k :=
    .ball 0 (.ball 1 ((PureDelta0.eq 1 0).or (.bex 3 (.ball 2
      ((PureDelta0.mem 0 2).imp (PureDelta0.mem 0 1))))))
  have h3 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      (ρ 0 ⊆ ρ 2 ∧ ∀ n ∈ ρ 2, ∃ k ∈ ρ 0, n ∈ k) ∧
        ∀ a ∈ ρ 1, ∃ k ∈ ρ 2, ∀ i ∈ a, i ∈ ρ 0 → i ∈ k :=
    ((PureDelta0.subset 0 2).and (.ball 2 (.bex 1 (PureDelta0.mem 1 0)))).and
      (.ball 1 (.bex 3 (.ball 1 ((PureDelta0.mem 0 3).imp (PureDelta0.mem 0 1)))))
  exact all (imp (uniform_injection.reindex (fun | 0 => 0 | _ => 2)) (imp uniform_countable.not
    (imp (.bounded h1) (imp (.bounded h2) (Uniform.bounded h3).ex))))

/-- One sentence says in every transitive model that there is a small ultrafilter base and
that no small almost disjoint family is maximal. -/
theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧ ∀ V : Set ZFSet.{u},
    ∀ [TransitiveModel V], (Satisfies V φ ↔ SmallBase V ∧ NoSmallFamily V) := by
  have hw := Uniform.subst (F := fun _ _ ↦ ZFSet.omega.{u}) (fun _ ↦ omega_mem)
    (.bounded (PureDelta0.isOmega 0)) (uniform_base.and uniform_family)
  have h : Uniform.{u} fun V _ _ ↦ SmallBase V ∧ NoSmallFamily V :=
    (Uniform.subst (fun _ ↦ aleph1In_mem) uniform_aleph1 hw).of_iff fun _ _ _ _ ↦ Iff.rfl
  obtain ⟨φ, hφ⟩ := h
  exact ⟨_, isSentence_closeAll φ, fun V _ ↦ realize_closeAll (nonempty (M := V)) φ.freeBound φ
    (SmallBase V ∧ NoSmallFamily V) (hφ V) (fun _ ↦ ∅) (fun _ ↦ empty_mem V)⟩

end TopologyByExample.OpenProblems.Resolved.AlmostDisjointness
