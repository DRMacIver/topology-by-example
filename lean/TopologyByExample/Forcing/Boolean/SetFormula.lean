/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.CheckTerm
public import TopologyByExample.Forcing.Boolean.Inclusion
public import TopologyByExample.Forcing.Boolean.Preservation
public import TopologyByExample.Forcing.Boolean.SetOrder
public import TopologyByExample.Forcing.Boolean.Uniform
public import TopologyByExample.Forcing.Capture.Frame.Formula.Logic
public import TopologyByExample.Forcing.Capture.Frame.Formula.Membership

/-!
# Uniform statements about forcing by inclusion

To use an order of sets inside another forcing assertion it is enough
to specify the carrier and its greatest element. The order relation is
recovered from the carrier, even for restrictions and lifts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel


open CaptureFormula TreePoset

namespace ForcingPoset

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {P : ForcingPoset V} {A o : ZFSet.{u}}

/-- The set coding inclusion on a family of sets. -/
def inclusionGraph (A : ZFSet.{u}) := ZFSet.pairSep (fun p q ↦ p ⊆ q) A A

theorem inclusionGraph_mem (ha : A ∈ V) : inclusionGraph A ∈ V :=
  pairSep_mem (by zfdef) ha ha

theorem inclusionGraph_term : Term.{u} fun _ _ ρ ↦ inclusionGraph (ρ 0) := by
  refine Term.of_mem (fun _ _ _ h ↦ inclusionGraph_mem (h 0)) ?_
  simp only [inclusionGraph, ZFSet.mem_pairSep]
  uform_auto

theorem ofInclusion_sets {ha : A ∈ V} {ho : o ∈ A} {h : ∀ ⦃p⦄, p ∈ A → p ⊆ o}
    (he : ∀ ⦃p⦄, p ∈ A → ∃ x, x ∈ p) : (ofInclusion ha ho h).SetOrder :=
  ⟨he, fun _ _ hp hq ↦ ofInclusion_le.trans
    ⟨fun k ↦ k.2.2, fun k ↦ ⟨hp, hq, k⟩⟩⟩

theorem SetOrder.lift (h : P.SetOrder) (hs : V ⊆ W) : (P.lift hs).SetOrder :=
  ⟨h.nonempty, h.le_iff⟩

theorem SetOrder.graph (h : P.SetOrder) : P.le = inclusionGraph P.P := by
  refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
  · obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp (P.le_subset hz)
    exact mem_relation.mpr ⟨hp, hq, (h.le_iff hp hq).mp hz⟩
  obtain ⟨p, hp, q, hq, rfl, he⟩ := ZFSet.mem_pairSep.mp hz
  exact (h.le_iff hp hq).mpr he

/-- The countable chain condition, expressed using the family alone. -/
def InclusionCCC (V : Set ZFSet.{u}) (A : ZFSet.{u}) : Prop :=
  ∀ B ∈ V, (B ⊆ A ∧ ∀ p ∈ B, ∀ q ∈ B, ¬ p = q → ¬ ∃ r ∈ A, r ⊆ p ∧ r ⊆ q) →
    HasInjectionIn V B ZFSet.omega

theorem uniform_inclusionCCC : Uniform.{u} fun V _ ρ ↦ InclusionCCC V (ρ 0) := by
  unfold InclusionCCC
  uform_auto [has_injection]

theorem inclusionCCC_iff (h : ∀ ⦃p q⦄, p ∈ P.P → q ∈ P.P → (P.Le p q ↔ p ⊆ q)) :
    InclusionCCC V P.P ↔ HasCCC V P := by
  refine forall_congr' fun B ↦ forall_congr' fun _ ↦ imp_congr_left ?_
  constructor
  · rintro ⟨hs, hd⟩
    refine ⟨hs, ?_⟩
    rintro p hp q hq hn ⟨r, hr, h₁, h₂⟩
    exact hd _ hp _ hq hn ⟨_, hr, (h hr (hs hp)).mp h₁, (h hr (hs hq)).mp h₂⟩
  rintro ⟨hs, hd⟩
  refine ⟨hs, ?_⟩
  rintro p hp q hq hn ⟨r, hr, h₁, h₂⟩
  exact hd _ hp _ hq hn ⟨_, hr, (h hr (hs hp)).mpr h₁, (h hr (hs hq)).mpr h₂⟩

theorem SetOrder.failsCCCIn_iff (h : P.SetOrder) (hs : V ⊆ W) :
    P.FailsCCCIn W ↔ ¬ InclusionCCC W P.P :=
  (P.failsCCCIn_iff hs).trans (not_congr (inclusionCCC_iff (h.lift hs).le_iff)).symm

end ForcingPoset

namespace TreePoset.Uniform

open ForcingPoset

variable {R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}
  (h : Uniform R)

/-- Forcing a property of a ground parameter by the inclusion order on `A`. -/
def OnSets (V : Set ZFSet.{u}) (A o x : ZFSet.{u}) : Prop :=
  h.Forced V A (inclusionGraph A) o fun _ ↦ check o x

theorem onSets : Uniform.{u} fun V _ ρ ↦ h.OnSets V (ρ 0) (ρ 1) (ρ 2) :=
  h.forced_terms (.var 0) inclusionGraph_term (.var 1) (.last (.checkName (.var 1) (.var 2)))

theorem onSets_iff {M : CTM.{u}} {P : ForcingPoset M.carrier} {x : ZFSet.{u}}
    (hs : P.SetOrder) (hx : x ∈ M.carrier) :
    h.OnSets M.carrier P.P P.one x ↔
      ∀ G, ∀ hg : IsGeneric P G, R (M.extend _ hg).carrier (fun _ ↦ x) := by
  rw [OnSets, ← hs.graph, h.forced_top_iff (P := P)
    (fun _ ↦ check_mem P.one_mem hx) (fun _ ↦ isName_check P.one_mem_P x)]
  exact forall₂_congr fun _ hg ↦ by simp only [Function.comp_def, val_check hg.one_mem]

end TreePoset.Uniform

end TopologyByExample.Forcing
