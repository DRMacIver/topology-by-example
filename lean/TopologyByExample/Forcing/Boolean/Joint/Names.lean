/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Joint.Request
public import TopologyByExample.Forcing.Boolean.Name
public import TopologyByExample.Forcing.Layer007

/-!
# Asking questions with named parameters

A uniform formula and a family of `P.Name`s give a signed question. Its Boolean
value and its satisfaction relation are the ones used by `Joint`. The common
case of a question about the generic filter with ground parameters has a
direct constructor. No choice of names is needed at the application site.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {G : Set ZFSet.{u}} {φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}

namespace Joint.Request

/-- A positive request with well-formed parameters. -/
def ofNames (ψ : ZFFormula) (ρ : ℕ → P.Name) : Joint.Request P where
  sign := true
  formula := ψ
  env i := (ρ i).code
  mem i := (ρ i).mem
  name i := (ρ i).isName

theorem ofNames_holds (ψ : ZFFormula) (ρ : ℕ → P.Name) (hg : IsGeneric P G) :
    (ofNames ψ ρ).Holds G ↔
      Realize (genericExtension V P.P G) ψ (fun n ↦ (ρ n).eval hg) :=
  Iff.rfl

/-- A true request already holds throughout a basic neighbourhood of this generic. -/
theorem exists_condition (r : Joint.Request P) (hg : IsGeneric P G) (h : r.Holds G) :
    ∃ p ∈ G, ∀ H, IsGeneric P H → p ∈ H → r.Holds H := by
  obtain ⟨p, hp, hv⟩ := (hg.point_apply _).mp ((r.point_value hg).mpr h)
  exact ⟨p, hp, fun _ hh hp' ↦ (r.point_value hh).mp ⟨p, hp', hv⟩⟩

end Joint.Request

namespace PureFormula

/-- Ask for a uniformly definable property of named sets. -/
def request (hφ : PureFormula φ) (ρ : ℕ → P.Name) : Joint.Request P :=
  .ofNames hφ.exists_formula.choose ρ

theorem request_holds (hφ : PureFormula φ) (ρ : ℕ → P.Name) (hg : IsGeneric P G) :
    (hφ.request ρ).Holds G ↔
      φ (genericExtension V P.P G) (fun n ↦ (ρ n).eval hg) :=
  hφ.exists_formula.choose_spec _ (isTransitiveClass_genericExtension trans P.P G)
    _ fun n ↦ (ρ n).eval_mem hg

theorem point_request (hφ : PureFormula φ) (ρ : ℕ → P.Name) (hg : IsGeneric P G) :
    hg.point (hφ.request ρ).value ↔
      φ (genericExtension V P.P G) (fun n ↦ (ρ n).eval hg) :=
  ((hφ.request ρ).point_value hg).trans (hφ.request_holds ρ hg)

/-- A truth at a generic persists below some condition, with all named
parameters interpreted at the new generic. -/
theorem exists_condition_of_names (hφ : PureFormula φ) (ρ : ℕ → P.Name)
    (hg : IsGeneric P G) (h : φ (genericExtension V P.P G) (fun i ↦ (ρ i).eval hg)) :
    ∃ p ∈ G, ∀ H, ∀ hh : IsGeneric P H, p ∈ H →
      φ (genericExtension V P.P H) (fun i ↦ (ρ i).eval hh) := by
  obtain ⟨p, hp, he⟩ := (hφ.request ρ).exists_condition hg ((hφ.request_holds ρ hg).mpr h)
  exact ⟨p, hp, fun H hh hp' ↦ (hφ.request_holds ρ hh).mp (he H hh hp')⟩

variable {σ : ℕ → ZFSet.{u}}

/-- A request about the generic filter followed by ground parameters. -/
def genericRequest (hφ : PureFormula φ) (P : ForcingPoset V) (hσ : ∀ n, σ n ∈ V) :
    Joint.Request P :=
  hφ.request (P.genericName.cons fun n ↦ P.checkName (hσ n))

theorem genericRequest_holds (hφ : PureFormula φ) (hσ : ∀ n, σ n ∈ V) (hg : IsGeneric P G) :
    (hφ.genericRequest P hσ).Holds G ↔
      φ (genericExtension V P.P G) (envCons (genericSet P G) σ) := by
  unfold genericRequest
  rw [hφ.request_holds _ hg, ForcingPoset.Name.eval_cons]
  simp

/-- A condition suffices to keep a statement about the generic filter true. -/
theorem exists_condition (hφ : PureFormula φ) (hσ : ∀ n, σ n ∈ V) (hg : IsGeneric P G)
    (h : φ (genericExtension V P.P G) (envCons (genericSet P G) σ)) :
    ∃ p ∈ G, ∀ H, IsGeneric P H → p ∈ H →
      φ (genericExtension V P.P H) (envCons (genericSet P H) σ) := by
  obtain ⟨p, hp, he⟩ := (hφ.genericRequest P hσ).exists_condition hg
    ((hφ.genericRequest_holds hσ hg).mpr h)
  exact ⟨p, hp, fun H hh hp' ↦ (hφ.genericRequest_holds hσ hh).mp (he H hh hp')⟩

end PureFormula

/-- The bounded case, with any finite list of parameters. -/
theorem PureDelta0.exists_condition {ψ : (ℕ → ZFSet.{u}) → Prop} (hψ : PureDelta0 ψ)
    (hg : IsGeneric P G) {l : List ZFSet.{u}} (hl : ∀ x ∈ l, x ∈ V)
    (h : ψ (envCons (genericSet P G) (envOfList l))) :
    ∃ p ∈ G, ∀ H, IsGeneric P H → p ∈ H → ψ (envCons (genericSet P H) (envOfList l)) := by
  have hm (n) : envOfList l n ∈ V := by
    rw [envOfList, List.getD_eq_getElem?_getD]
    cases he : l[n]? with
    | none => exact empty_mem _
    | some x => exact hl x (List.mem_of_getElem? he)
  exact hψ.toPureFormula.exists_condition hm hg h

end TopologyByExample.Forcing
