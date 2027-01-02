/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Principles.Sentences

/-!
# Universal Baireness in a transitive model

We use countable powers of discrete alphabets as test spaces. Functions
are coded by their graphs. All neighbourhoods in a test are specified by
agreement on a finite initial segment. The Baire property is witnessed by
an open set with the same trace on an intersection of countably many
dense open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.UniversalBaire

open TransitiveModel

open TreePoset CaptureFormula FormulaMeta

/-- The two functions agree on the initial segment of length n. -/
def Same (n x y : ZFSet.{u}) : Prop := ∀ i ∈ n, apply x i = apply y i

/-- Openness among the branches X. -/
def BranchOpen (X U : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, x ∈ U → ∃ n ∈ ZFSet.omega, ∀ y ∈ X, Same n x y → y ∈ U

/-- Density among the branches X. -/
def BranchDense (X U : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, ∀ n ∈ ZFSet.omega, ∃ y ∈ X, Same n x y ∧ y ∈ U

/-- A continuous map from X into Baire space. -/
def BranchContinuous (X f : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, ∀ i ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
    ∀ y ∈ X, Same n x y → apply (apply f x) i = apply (apply f y) i

/-- The inverse image of A agrees with U on the intersection of the sets in D. -/
def Approximates (X f A U D : ZFSet.{u}) : Prop :=
  BranchOpen X U ∧
    (∀ i ∈ ZFSet.omega, BranchOpen X (apply D i) ∧ BranchDense X (apply D i)) ∧
    ∀ x ∈ X, (∀ i ∈ ZFSet.omega, x ∈ apply D i) → (apply f x ∈ A ↔ x ∈ U)

/-- A witness to the Baire property of the inverse image in the model. -/
def BaireIn (V : Set ZFSet.{u}) [TransitiveModel V] (X f A : ZFSet.{u}) : Prop :=
  ∃ U ∈ powersetIn V X, ∃ D ∈ funsIn V ZFSet.omega (powersetIn V X), Approximates X f A U D

/-- All continuous tests on powers of the given discrete alphabet. -/
def TestsIn (V : Set ZFSet.{u}) [TransitiveModel V] (I A : ZFSet.{u}) : Prop :=
  ∀ f ∈ funsIn V (funsIn V ZFSet.omega I) (omegaFunsIn V),
    BranchContinuous (funsIn V ZFSet.omega I) f → BaireIn V (funsIn V ZFSet.omega I) f A

/-- Universal Baireness in a transitive model. -/
def UniversalIn (V : Set ZFSet.{u}) [TransitiveModel V] (A : ZFSet.{u}) : Prop :=
  ∀ I ∈ V, TestsIn V I A

/-- The part of A eventually bounded by b. -/
def cut (A b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ EventuallyLe x b) A

/-- Universal Baireness on all eventually bounded pieces. -/
def LocalIn (V : Set ZFSet.{u}) [TransitiveModel V] (A : ZFSet.{u}) : Prop :=
  ∀ b ∈ omegaFunsIn V, UniversalIn V (cut A b)

/-- Universal Baireness can be tested on the eventually bounded pieces. -/
def GlobalizationIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∀ A ∈ V, A ⊆ omegaFunsIn V → LocalIn V A → UniversalIn V A

theorem cut_mem {V : Set ZFSet.{u}} [TransitiveModel V] {A b : ZFSet.{u}}
    (ha : A ∈ V) (hb : b ∈ V) : cut A b ∈ V := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  refine sep_mem_of_definable ?_ ha
  unfold EventuallyLe
  zfdef

@[zf_term] theorem term_cut
    {t s : ∀ V : Set ZFSet.{u}, [TransitiveModel V] → (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : Term t) (hs : Term s) : Term fun V _ ρ ↦ cut (t V ρ) (s V ρ) := by
  have h : Uniform.{u} fun _ _ ρ ↦ ρ 0 ⊆ ρ 1 ∧
      ∀ x ∈ ρ 1, x ∈ ρ 0 ↔ EventuallyLe x (ρ 2) := by uform_auto
  have hd : Uniform.{u} fun _ _ ρ ↦ ρ 0 = cut (ρ 1) (ρ 2) := by
    refine h.of_iff fun _ _ ρ _ ↦ ?_
    constructor
    · rintro ⟨hsub, h⟩
      exact ZFSet.ext fun x ↦ ⟨fun hx ↦ ZFSet.mem_sep.mpr ⟨hsub hx, (h x (hsub hx)).mp hx⟩,
        fun hx ↦ (h x (ZFSet.mem_sep.mp hx).1).mpr (ZFSet.mem_sep.mp hx).2⟩
    intro he
    rw [he]
    exact ⟨ZFSet.sep_subset, fun _ hx ↦ ⟨fun h ↦ (ZFSet.mem_sep.mp h).2,
      fun h ↦ ZFSet.mem_sep.mpr ⟨hx, h⟩⟩⟩
  exact ⟨fun V _ ρ hρ ↦ cut_mem (ht.mem V ρ hρ) (hs.mem V ρ hρ),
    app₃ (R := fun _ _ y a b ↦ y = cut a b) hd (.var 0) ht.shift hs.shift⟩

@[zf_formula] theorem uniform_baire : Uniform.{u} fun V _ ρ ↦ BaireIn V (ρ 0) (ρ 1) (ρ 2) := by
  unfold BaireIn Approximates BranchOpen BranchDense Same
  uform_auto

@[zf_formula] theorem uniform_universal : Uniform.{u} fun V _ ρ ↦ UniversalIn V (ρ 0) := by
  unfold UniversalIn TestsIn BranchContinuous Same
  uform_auto

@[zf_formula] theorem uniform_local : Uniform.{u} fun V _ ρ ↦ LocalIn V (ρ 0) := by
  unfold LocalIn
  uform_auto

theorem GlobalizationIn.exists_sentence : HasSentence GlobalizationIn.{u} :=
  HasSentence.of_uniform (by unfold GlobalizationIn; uform_auto)

end TopologyByExample.Forcing.UniversalBaire
