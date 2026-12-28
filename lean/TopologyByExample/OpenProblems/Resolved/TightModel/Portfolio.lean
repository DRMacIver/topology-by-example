/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Mathias.Spec
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Choices
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Places
public import TopologyByExample.OpenProblems.Resolved.TightModel.Response
public import TopologyByExample.OpenProblems.Resolved.TightModel.ResponseEval

/-!
# Tables for arguments chosen after the table is constructed

For a given prefix put a simultaneous response to each name in
a fixed pool in the table of StageChoice. The name actually used
may then depend on the table, for instance through a numbering of
the prefix conditions.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageChoice

variable {ξ η z u v d e y α β γ Ω F U D : ZFSet.{u}} {φ : ZFFormula}

/-- A definable choice of one name from the argument pool. -/
structure Target (M : CTM.{u}) (Ω : ZFSet.{u}) where
  /-- The selected name can depend on the stage and the prefix carrier. -/
  pick : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}
  /-- Its defining relation. -/
  graph : Definable3 M.carrier fun α C ξ ↦ ξ = pick α C
  /-- The name is among those answered by the table. -/
  inside : ∀ α ∈ M.carrier, ∀ C ∈ M.carrier, ∅ ∈ C →
    pick α C ∈ niceNamePool M.carrier C (check ∅ Ω)

/-- All the responses for a fixed prefix, with the additional Mathias bound. -/
def Complete (M : CTM.{u}) (φ : ZFFormula) (Ω α C L y : ZFSet.{u}) :=
  ∃ F ∈ M.carrier, ∃ U ∈ M.carrier, y = ZFSet.pair F U ∧
    U = (mathiasIterSpec M).stageB α C L ∧ IsFunction F ∧
      ∀ ξ ∈ niceNamePool M.carrier C (check ∅ Ω),
        ∃ z ∈ M.carrier, ZFSet.pair ξ z ∈ F ∧ Response φ M.carrier C L ξ z

/-- The graph of a set of simultaneous choices. -/
def Bundle (M : CTM.{u}) (φ : ZFFormula) (Ω x y : ZFSet.{u}) :=
  ∃ α ∈ M.carrier, ∃ C ∈ M.carrier, ∃ L ∈ M.carrier, x = request α C L ∧
    ∅ ∈ C ∧ Complete M φ Ω α C L y

/-- The ground table can be constructed by first-order collection. -/
theorem bundle_def (φ : ZFFormula) (hΩ : Ω ∈ M.carrier) :
    Definable2 M.carrier (Bundle M φ Ω) := by
  have hck := check_mem (empty_mem _) hΩ
  have hs : DefinablePred M.carrier fun ρ ↦
      ρ 0 = (mathiasIterSpec M).stageB (ρ 4) (ρ 3) (ρ 2) :=
    (mathiasIterSpec M).stageB_def.reindex (fun | 0 => 4 | 1 => 3 | 2 => 2 | _ => 0)
  have hf : Definable1 M.carrier IsFunction := (pureDelta0_isFunction 0).toDefinablePred
  have hu : Definable3 M.carrier fun B C A ↦ B = niceNamePool M.carrier C A :=
    (def_nice M.carrier).reindex fun | 0 => 1 | 1 => 2 | _ => 0
  unfold Bundle Complete request
  zfdef [hs, hf, hu]
  all_goals first
    | exact response_def φ |>.reindex (fun | 0 => 5 | 1 => 4 | 2 => 1 | _ => 0)
    | exact fun _ hp _ ha ↦ niceNamePool_mem (M := M.carrier) hp ha

/-- Every genuine prefix has a simultaneous response. -/
theorem bundle_exists (φ : ZFFormula) (hΩ : Ω ∈ M.carrier) (ha : α ∈ M.carrier)
    (P : ForcingPoset M.carrier) (ho : P.one = ∅) :
    ∃ y ∈ M.carrier, Bundle M φ Ω (request α P.P P.le) y := by
  have hc := check_mem (empty_mem _) hΩ
  let Z := niceNamePool M.carrier P.P (check ∅ Ω)
  have hz : Z ∈ M.carrier := niceNamePool_mem P.P_mem hc
  have hp := P.P_mem
  have hl := P.le_mem
  have hd : Definable2 M.carrier (Response φ M.carrier P.P P.le) := by
    have he : DefinablePred M.carrier fun ρ ↦
        Response φ M.carrier (ρ 0) (ρ 1) (ρ 2) (ρ 3) := response_def φ
    have he' : Definable2 M.carrier fun ξ y ↦ ∃ C ∈ M.carrier, ∃ L ∈ M.carrier,
        C = P.P ∧ L = P.le ∧ Response φ M.carrier C L ξ y := by
      zfdef
      exact he.reindex fun | 0 => 1 | 1 => 0 | 2 => 2 | _ => 3
    refine he'.of_iff fun _ _ ↦ ⟨?_, fun h ↦ ⟨_, hp, _, hl, rfl, rfl, h⟩⟩
    rintro ⟨_, _, _, _, rfl, rfl, h⟩
    exact h
  obtain ⟨Y, hy, h⟩ := collection_of_definable hd hz fun ξ hx ↦
    respond φ ho (trans hz hx) ((mem_niceNamePool hp hc).mp hx).2.2
  obtain ⟨F, hf, hfn, hv⟩ := exists_selector_of_definable hz hy hd h
  have hu := (mathiasIterSpec M).stageB_mem _ _ _ ha hp hl
  exact ⟨_, pair_mem hf hu, _, ha, _, hp, _, hl, rfl, ho ▸ P.one_mem_P,
    _, hf, _, hu, rfl, rfl, isFunction_of_isFunc hfn, fun ξ hx ↦
      ⟨_, trans hy (apply_mem_codomain hfn hx), pair_apply_mem (isFunction_of_isFunc hfn)
        ((dom_eq_of_isFunc hfn).symm ▸ hx), hv ξ hx⟩⟩

/-- The table selected before decoding the actual guesses. -/
abbrev Portfolio (φ : ZFFormula) (hΩ : Ω ∈ M.carrier) :=
  Table (aleph2In M.carrier) (bundle_def φ hΩ)

end TopologyByExample.Forcing.TightIteration
