/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.Internal
public import TopologyByExample.Forcing.Cichon.Families.Small

/-!
# Real-coded ideals and their four cardinal invariants

The underlying points form a set X in the model, with an internal
surjection to X from Baire space. Codes are Baire reals, and a member
of the ideal is any subset of one coded section. The cardinal properties
quantify over actual sets of points in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

open ZFSet

/-- A family of ideal members covering the whole space. -/
def CoveringIn (X : ZFSet.{u}) (J : ZFSet.{u} → Prop) (F : ZFSet.{u}) : Prop :=
  (∀ S ∈ F, J S) ∧ ∀ x ∈ X, ∃ S ∈ F, x ∈ S

/-- A set of points outside the ideal. -/
def NonIn (X : ZFSet.{u}) (J : ZFSet.{u} → Prop) (S : ZFSet.{u}) : Prop :=
  S ⊆ X ∧ ¬ J S

/-- A family cofinal among all internal ideal members under inclusion. -/
def CofinalIn (N : Set ZFSet.{u}) (J : ZFSet.{u} → Prop) (F : ZFSet.{u}) : Prop :=
  (∀ S ∈ F, J S) ∧ ∀ A ∈ N, J A → ∃ S ∈ F, A ⊆ S

/-- A family of ideal members with no upper bound in the ideal. -/
def AdditiveIn (N : Set ZFSet.{u}) (J : ZFSet.{u} → Prop) (F : ZFSet.{u}) : Prop :=
  (∀ S ∈ F, J S) ∧ ∀ A ∈ N, J A → ∃ S ∈ F, ¬ S ⊆ A

/-- Inclusion of the two coded sections, tested on all internal reals. -/
def InclusionIn (N : Set ZFSet.{u}) (r : (ℕ → ℕ) → (ℕ → ℕ) → Prop)
    (a b : ℕ → ℕ) : Prop := ∀ x, Inside N x → r a x → r b x

/-- A Baire set contained in the section of an internal code. -/
def IdealIn (N : Set ZFSet.{u}) [TransitiveModel N] (r : (ℕ → ℕ) → (ℕ → ℕ) → Prop)
    (S : ZFSet.{u}) : Prop :=
  S ⊆ omegaFunsIn N ∧ ∃ c, Inside N c ∧ ∀ f ∈ S, ∀ x, ReadsReal f x → r c x

/-- A set in X whose inverse image under p lies in a coded section. -/
def ProjectedIn (N : Set ZFSet.{u}) [TransitiveModel N] (r : (ℕ → ℕ) → (ℕ → ℕ) → Prop)
    (X p S : ZFSet.{u}) : Prop :=
  S ⊆ X ∧ ∃ c, Inside N c ∧ ∀ f ∈ omegaFunsIn N, apply p f ∈ S → ∀ x, ReadsReal f x → r c x

/-- A presentation of an ideal by a definable relation on internal codes and points.
The map p lets the point space differ from the space of codes. -/
structure Presentation (N : Set ZFSet.{u}) [TransitiveModel N]
    (r : (ℕ → ℕ) → (ℕ → ℕ) → Prop) (X p : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → Prop) (J : ZFSet.{u} → Prop) : Prop where
  /-- The set of points is internal. -/
  space : X ∈ N
  /-- The map interpreting Baire reals as points is internal. -/
  map_mem : p ∈ N
  /-- Every point has a real presentation. -/
  onto : IsSurjection (omegaFunsIn N) X p
  /-- The membership test for the sections is internal. -/
  tests : Definable2 N R
  /-- The sections of R generate the ideal by taking subsets. -/
  basis : ∀ S, J S ↔ S ⊆ X ∧ ∃ c ∈ omegaFunsIn N, ∀ x ∈ S, R c x
  /-- The tests on graphs agree with the relation on the reals they code. -/
  reads : ∀ c ∈ omegaFunsIn N, ∀ f ∈ omegaFunsIn N, ∀ a x, ReadsReal c a → ReadsReal f x →
    (R c (apply p f) ↔ r a x)

end TopologyByExample.Forcing.Reflection
