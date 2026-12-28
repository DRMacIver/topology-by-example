/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Semantics
public import TopologyByExample.Forcing.Capture.Frame.Formula.Syntax
public import TopologyByExample.Forcing.Iteration.Maximum

/-!
# Interpreting definable expressions in a generic extension

A uniform relation gives a Boolean value, and a uniformly definable operation
on sets gives a name. The maximum principle also handles relations with
nonunique witnesses. A single name works simultaneously in all extensions
containing the specified condition.

The parameter environment consists of names. A formula is interpreted in
the extension, including its quantifiers and its model-dependent operations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open TreePoset CaptureFormula

variable {M : CTM.{u}} (P : ForcingPoset M.carrier) (ρ : ℕ → P.Name)
  {p : ZFSet.{u}} {G : Set ZFSet.{u}}

theorem Name.mem_extend {Q : ForcingPoset M.carrier} (τ : Q.Name) (hg : IsGeneric Q G) :
    τ.eval hg ∈ (M.extend Q hg).carrier :=
  τ.eval_mem hg

/-- Evaluate a uniformly definable assertion at the given names. -/
def boolean (R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop)
    (hR : Uniform R) : P.completion :=
  P.truthValue hR.choose (ρ := fun n ↦ (ρ n).code) (fun n ↦ (ρ n).mem)

@[forcing_simps high]
theorem point_boolean (R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
    (ℕ → ZFSet.{u}) → Prop) (hR : Uniform R) (hg : IsGeneric P G) :
    hg.point (P.boolean ρ R hR) ↔ R (M.extend P hg).carrier (fun n ↦ (ρ n).eval hg) :=
  (P.point_truthValue hR.choose (ρ := fun n ↦ (ρ n).code)
    (fun n ↦ (ρ n).mem) (fun n ↦ (ρ n).isName) hg).trans
    (hR.choose_spec (M.extend P hg).carrier _ fun n ↦ (ρ n).eval_mem hg)

theorem atCondition_le_boolean (hp : p ∈ P.P)
    (R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop) (hR : Uniform R) :
    P.atCondition hp ≤ P.boolean ρ R hR ↔
      ∀ G (hg : IsGeneric P G), p ∈ G → R (M.extend P hg).carrier (fun n ↦ (ρ n).eval hg) := by
  simp only [le_iff_point, forcing_simps]

section Witness

variable (R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
    ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop)
  (hR : Uniform fun V _ e ↦ R V (e 0) (fun i ↦ e (i + 1)))

include hR

/-- The maximum principle with a fixed condition and arbitrary named parameters. -/
theorem witnessAt (hp : p ∈ P.P)
    (h : ∀ G (hg : IsGeneric P G), p ∈ G →
      ∃ x ∈ (M.extend P hg).carrier, R (M.extend P hg).carrier x (fun i ↦ (ρ i).eval hg)) :
    ∃ τ : P.Name, ∀ G (hg : IsGeneric P G), p ∈ G →
      R (M.extend P hg).carrier (τ.eval hg) (fun i ↦ (ρ i).eval hg) := by
  have hf : PureFormula (fun V e ↦ Realize V hR.choose e) :=
    ⟨_, fun _ _ _ _ ↦ Iff.rfl⟩
  have key {H} (hh : IsGeneric P H) (x) (hx : x ∈ (M.extend P hh).carrier) :=
    hR.choose_spec (M.extend P hh).carrier (envCons x fun i ↦ (ρ i).eval hh)
      (by rintro (_ | i); exacts [hx, (ρ i).eval_mem hh])
  obtain ⟨t, ht, hn, hs⟩ :=
    (P.uniform_name_iff hf (ν := fun i ↦ (ρ i).code) (fun i ↦ (ρ i).mem)
      (fun i ↦ (ρ i).isName) hp).mp fun H hh hpH ↦ by
        obtain ⟨x, hx, hR'⟩ := h H hh hpH
        exact ⟨x, hx, (key hh x hx).mpr hR'⟩
  exact ⟨⟨t, ht, hn⟩, fun H hh hpH ↦
    (key hh _ ⟨t, ht, hn, rfl⟩).mp (hs H hh hpH)⟩

/-- Choose a name for a witness in every extension. -/
theorem witness
    (h : ∀ G (hg : IsGeneric P G),
      ∃ x ∈ (M.extend P hg).carrier, R (M.extend P hg).carrier x (fun i ↦ (ρ i).eval hg)) :
    ∃ τ : P.Name, ∀ G (hg : IsGeneric P G),
      R (M.extend P hg).carrier (τ.eval hg) (fun i ↦ (ρ i).eval hg) := by
  obtain ⟨τ, ht⟩ := P.witnessAt ρ R hR P.one_mem_P (fun G hg _ ↦ h G hg)
  exact ⟨τ, fun G hg ↦ ht G hg hg.one_mem⟩

end Witness

variable (t : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u})
  (ht : Term t)

include ht in
theorem exists_nameOfTerm : ∃ τ : P.Name, ∀ G (hg : IsGeneric P G),
    τ.eval hg = t (M.extend P hg).carrier (fun i ↦ (ρ i).eval hg) :=
  P.witness ρ (fun V _ x e ↦ x = t V e) ht.graph fun _ hg ↦
    ⟨_, ht.mem (M.extend P hg).carrier _ (fun i ↦ (ρ i).eval_mem hg), rfl⟩

/-- A name whose interpretation is obtained by applying a uniformly definable
operation to the interpretations of the parameters. -/
def nameOfTerm : P.Name := (P.exists_nameOfTerm ρ t ht).choose

@[simp, forcing_simps]
theorem eval_nameOfTerm (hg : IsGeneric P G) :
    (P.nameOfTerm ρ t ht).eval hg = t (M.extend P hg).carrier (fun i ↦ (ρ i).eval hg) :=
  (P.exists_nameOfTerm ρ t ht).choose_spec G hg

end TopologyByExample.Forcing.ForcingPoset
