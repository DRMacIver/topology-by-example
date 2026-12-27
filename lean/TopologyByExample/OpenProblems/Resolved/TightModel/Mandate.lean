/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.NameSyntax

/-!
# Prescribing a result in the extension of a candidate order

The test has two inputs in the extension, the generic filter
and one ground set. It can itself be used inside another test,
for example to quantify over branches after a proper forcing.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel TreePoset StageChoice ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H K N α β θ x y z A B f : ZFSet.{u}}
  {t s r w : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}


variable {C L g : ZFSet.{u}}

/-- Two arguments for a formula, with the second repeated. -/
def inputs (g x : ZFSet.{u}) := envCons g fun _ ↦ x

/-- The canonical name of the generic, for orders with empty maximum. -/
def GenericName (V : Set ZFSet.{u}) (C g : ZFSet.{u}) :=
  ∀ z ∈ V, z ∈ g ↔ ∃ p ∈ C, z = ZFSet.pair (check ∅ p) p

/-- The graph of the canonical name is uniform. -/
theorem genericName (ht : Term t) (hs : Term s) :
    Uniform fun V _ ρ ↦ GenericName V (t V ρ) (s V ρ) := by
  apply Term.binary (F := fun V _ ↦ GenericName V) _ ht hs
  unfold GenericName
  udef [checked]

/-- Comparison with the library name. -/
theorem generic_iff (Q : ForcingPoset V) (ho : Q.one = ∅) (hg : g ∈ V) :
    GenericName V Q.P g ↔ g = gDot Q.P Q.one := by
  have hm := gDot_mem Q
  rw [ho] at hm ⊢
  refine ⟨fun h ↦ ZFSet.ext fun z ↦ ⟨fun hz ↦ mem_gDot.mpr ((h z (trans hg hz)).mp hz),
    fun hz ↦ (h z (trans hm hz)).mpr (mem_gDot.mp hz)⟩, ?_⟩
  rintro rfl z _
  exact mem_gDot

/-- Demand a given formula of the generic filter and a ground object. -/
def Mandate (φ : ZFFormula) (V : Set ZFSet.{u}) (C L x : ZFSet.{u}) :=
  ∃ g ∈ V, GenericName V C g ∧ UniformForces V C L φ ∅ (inputs g (check ∅ x))

/-- Uniformity of the demand even as the order varies. -/
theorem mandate (φ : ZFFormula) (ht : Term t) (hs : Term s) (hr : Term r) :
    Uniform fun V _ ρ ↦ Mandate φ V (t V ρ) (s V ρ) (r V ρ) := by
  apply ternary (F := fun V _ ↦ Mandate φ V) _ ht hs hr
  have hd : Uniform.{u} fun V _ ρ ↦ UniformForces V (ρ 3) (ρ 4) φ (ρ 0)
      (inputs (ρ 2) (ρ 1)) := by
    refine (forcing φ 3 4 0 (fun | 0 => 2 | _ => 1)).of_iff fun _ _ _ _ ↦ ?_
    apply Iff.of_eq
    apply congrArg
    funext n
    cases n <;> rfl
  exact ((genericName (.var 1) (.var 0)).and
    ((checked (Term.var 3)).bind (Term.empty.bind hd))).ex

/-- A formula interpreted on its two actual arguments. -/
def Interprets (φ : ZFFormula)
    (R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → Prop) :=
  ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ∀ g ∈ V, ∀ x ∈ V,
    Realize V φ (inputs g x) ↔ R V g x

/-- Obtain a formula with the required interpretation. -/
theorem interprets
    {R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → Prop}
    (h : Uniform fun V _ ρ ↦ R V (ρ 0) (ρ 1)) :
    ∃ φ, Interprets φ R := by
  obtain ⟨φ, hf⟩ := h
  exact ⟨φ, fun V _ g hg x hx ↦ hf V (inputs g x) (by rintro (_ | _) <;> assumption)⟩

/-- The demand holds precisely when all generic extensions have the desired property. -/
theorem mandate_iff {M : CTM.{u}} (Q : ForcingPoset M.carrier) (ho : Q.one = ∅)
    {R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → Prop}
    {φ : ZFFormula} (h : Interprets φ R) (hx : x ∈ M.carrier) :
    Mandate φ M.carrier Q.P Q.le x ↔
      ∀ G, ∀ hg : IsGeneric Q G, R (M.extend _ hg).carrier (genericSet Q G) x := by
  let e := inputs (gDot Q.P Q.one) (check Q.one x)
  have he (i : ℕ) : e i ∈ M.carrier := by
    cases i
    · exact gDot_mem Q
    exact check_mem Q.one_mem hx
  have hn (i : ℕ) : IsName Q.P (e i) := by
    cases i
    · exact isName_gDot Q.one_mem_P
    exact isName_check Q.one_mem_P x
  have hh : Mandate φ M.carrier Q.P Q.le x ↔ Forces Q φ Q.one e := by
    rw [← uniformForces_iff_forces Q φ Q.one_mem he]
    unfold e
    constructor
    · rintro ⟨g, hg, hg', hf⟩
      obtain rfl := (generic_iff Q ho hg).mp hg'
      rw [ho] at hf ⊢
      exact hf
    intro hf
    refine ⟨_, gDot_mem Q, (generic_iff Q ho (gDot_mem Q)).mpr rfl, ?_⟩
    rw [ho] at hf ⊢
    exact hf
  rw [hh, forces_iff_forall_generic M Q φ Q.one_mem_P he hn]
  refine forall_congr' fun G ↦ forall_congr' fun hg ↦ ?_
  have heq : val G ∘ e = inputs (genericSet Q G) x := by
    funext i
    cases i
    · exact val_gDot hg.toIsFilter
    exact val_check hg.one_mem _
  rw [heq, imp_iff_right hg.one_mem]
  exact h (M.extend Q hg).carrier _ (genericSet_mem_genericExtension Q hg.toIsFilter) _
    (subset_genericExtension Q hg.one_mem hx)

end TopologyByExample.Forcing.TightIteration
