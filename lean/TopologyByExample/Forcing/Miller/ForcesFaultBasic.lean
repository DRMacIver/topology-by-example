/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Fault
public import TopologyByExample.Forcing.Miller.ForcesFaultTruth

/-!
# Forcing a failure of approximation

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerApprox

open TransitiveModel

/-- Semantic forcing of the fault test, with validity guards for the two
varying names. The other parameters are ground objects. -/
def ForcesFault {A : Set ZFSet.{u}} [TransitiveModel A] (P : ForcingPoset A)
    (U V l i k z r : ZFSet.{u}) : Prop :=
  r ∈ P.P ∧ IsName P.P U ∧ IsName P.P V ∧
    ∀ G, IsGeneric P G → r ∈ G → Fault (val G U) (val G V) l i k z

theorem ForcesFault.mono {A : Set ZFSet.{u}} [TransitiveModel A] {P : ForcingPoset A}
    {U V l i k z r q : ZFSet.{u}} (h : ForcesFault P U V l i k z r) (hqr : P.Le q r) :
    ForcesFault P U V l i k z q :=
  ⟨hqr.mem_left, h.2.1, h.2.2.1, fun G hG hq ↦
    h.2.2.2 G hG (hG.upward hq hqr.mem_right hqr)⟩

/-- Uniform bounded predicate, with ω supplied as the final parameter. -/
def FaultTest (ρ : ℕ → ZFSet.{u}) : Prop :=
  ((∃ b ∈ ρ 3, ZFSet.pair (ρ 4) b ∈ ρ 1) ∨ (∀ b ∈ ρ 6, ZFSet.pair (ρ 4) b ∉ ρ 1)) ∧
    ¬ ∃ a ∈ ρ 2, ∀ j ∈ ρ 4, (j ∈ ρ 5 ↔ ZFSet.pair a j ∈ ρ 0)

theorem faultTest_bounded : PureDelta0 FaultTest.{u} :=
  ((PureDelta0.bex 3 (PureDelta0.pair_mem 5 0 2)).or
    (PureDelta0.ball 6 (PureDelta0.pair_mem 5 0 2).not)).and
      (PureDelta0.bex 2 (PureDelta0.ball 5
        ((PureDelta0.mem 0 7).iff (PureDelta0.pair_mem 1 0 2)))).not

/-- Names interpreting the predicate. -/
def faultNames (one U V l i k z : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => U
  | 1 => V
  | 2 => check one l
  | 3 => check one i
  | 4 => check one k
  | 5 => check one z
  | _ => check one ZFSet.omega

variable (M : CTM.{u}) (P : ForcingPoset M.carrier) {U V l i k z : ZFSet.{u}}

theorem faultNames_mem (hU : U ∈ M.carrier) (hV : V ∈ M.carrier) (hl : l ∈ M.carrier)
    (hi : i ∈ M.carrier) (hk : k ∈ M.carrier) (hz : z ∈ M.carrier) :
    ∀ j, faultNames P.one U V l i k z j ∈ M.carrier
  | 0 => hU
  | 1 => hV
  | 2 => check_mem P.one_mem hl
  | 3 => check_mem P.one_mem hi
  | 4 => check_mem P.one_mem hk
  | 5 => check_mem P.one_mem hz
  | _ + 6 => check_mem P.one_mem omega_mem

theorem faultNames_name (hUn : IsName P.P U) (hVn : IsName P.P V) (l i k z : ZFSet.{u}) :
    ∀ j, IsName P.P (faultNames P.one U V l i k z j)
  | 0 => hUn
  | 1 => hVn
  | 2 => isName_check P.one_mem_P l
  | 3 => isName_check P.one_mem_P i
  | 4 => isName_check P.one_mem_P k
  | 5 => isName_check P.one_mem_P z
  | _ + 6 => isName_check P.one_mem_P ZFSet.omega

theorem faultNames_val (U V l i k z : ZFSet.{u}) {G} (hG : IsGeneric P G) :
    FaultTest (val G ∘ faultNames P.one U V l i k z) ↔ Fault (val G U) (val G V) l i k z := by
  simp only [FaultTest, Function.comp_apply, faultNames, val_check hG.one_mem, Fault]

/-- The fault in a generic extension is witnessed by a condition in the generic. -/
theorem forcesFault_truth (hU : U ∈ M.carrier) (hUn : IsName P.P U)
    (hV : V ∈ M.carrier) (hVn : IsName P.P V) (hl : l ∈ M.carrier)
    (hi : i ∈ M.carrier) (hk : k ∈ M.carrier) (hz : z ∈ M.carrier)
    {G} (hG : IsGeneric P G) :
    Fault (val G U) (val G V) l i k z ↔ ∃ r ∈ G, ForcesFault P U V l i k z r := by
  refine ⟨fun h ↦ ?_, fun ⟨_, hr, hf⟩ ↦ hf.2.2.2 G hG hr⟩
  obtain ⟨r, hr, hh⟩ := (bounded_truth M P faultTest_bounded (faultNames_mem M P hU hV hl hi hk hz)
    (faultNames_name M P hUn hVn l i k z) hG).mp ((faultNames_val M P U V l i k z hG).mpr h)
  exact ⟨r, hr, hG.subset hr, hUn, hVn, fun H hH h ↦
    (faultNames_val M P U V l i k z hH).mp (hh H hH h)⟩

end TopologyByExample.Forcing.MillerApprox
