/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Label.Checks

/-!
# The graph of the map inserting checks

The second coordinate is replaced by its check name. This is a
single graph belonging to the original ground.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open TransitiveModel

namespace BooleanStage

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {L : GroundLabels M.carrier}
  (F : BooleanStage P L) {p q r x y z : ZFSet.{u}}
  {G : Set ZFSet.{u}} (hG : IsGeneric P G)

/-- Graph sending each pair to its canonical condition in the named iteration. -/
def checkGraph : ZFSet.{u} :=
  ZFSet.pairSep (fun a b => ∃ p ∈ P.P, ∃ x ∈ L.X,
    a = ZFSet.pair p x ∧ b = ZFSet.pair p (check P.one x))
    F.total.P (twoStepPoset M P F.name).P

theorem checkGraph_mem : F.checkGraph ∈ M.carrier := by
  apply pairSep_mem _ F.total.P_mem (twoStepPoset M P F.name).P_mem
  have ht : Definable2 M.carrier (fun a b => ∃ p ∈ P.P, ∃ x ∈ L.X,
      a = ZFSet.pair p x ∧ ∃ t ∈ M.carrier, t = check P.one x ∧ b = ZFSet.pair p t) :=
    DefinablePred.bex_const trans P.P_mem (DefinablePred.bex_const trans L.mem
      ((Delta0Pred.isPair trans nonempty 1 0 2).toDefinable.and
        (DefinablePred.ex (((definable2_check P.one_mem).reindex
          (fun | 0 => 1 | _ => 0)).and (Delta0Pred.isPair trans nonempty 2 0 4).toDefinable))))
  refine ht.of_iff fun ρ _ => exists_congr fun p => and_congr_right fun _ =>
    exists_congr fun x => and_congr_right fun hx => and_congr_right fun _ => ?_
  exact ⟨fun ⟨_, _, he, hb⟩ => he ▸ hb,
    fun h => ⟨_, check_mem P.one_mem (trans L.mem hx), rfl, h⟩⟩

theorem mem_checkGraph (hp : p ∈ P.P) (hx : x ∈ L.X) :
    ZFSet.pair (ZFSet.pair p x) (ZFSet.pair p (check P.one x)) ∈ F.checkGraph :=
  ZFSet.mem_pairSep.mpr ⟨_, ZFSet.pair_mem_prod.mpr ⟨hp, hx⟩, _, F.pair_check hp hx,
    rfl, p, hp, x, hx, rfl, rfl⟩

theorem checkGraph_func :
    ZFSet.IsFunc F.total.P (twoStepPoset M P F.name).P F.checkGraph := by
  constructor
  · intro w hw
    obtain ⟨_, ha, _, hb, rfl, _⟩ := ZFSet.mem_pairSep.mp hw
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · intro a ha
    obtain ⟨p, hp, x, hx, rfl⟩ := ZFSet.mem_prod.mp ha
    refine ⟨_, F.mem_checkGraph hp hx, ?_⟩
    intro b hb
    obtain ⟨_, _, _, _, he, p', _, x', _, rfl, rfl⟩ := ZFSet.mem_pairSep.mp hb
    obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    rfl

theorem checkGraph_apply (hp : p ∈ P.P) (hx : x ∈ L.X) :
    apply F.checkGraph (ZFSet.pair p x) = ZFSet.pair p (check P.one x) :=
  apply_eq_of_mem (isFunction_of_isFunc F.checkGraph_func) (F.mem_checkGraph hp hx)

end BooleanStage

end TopologyByExample.Forcing
