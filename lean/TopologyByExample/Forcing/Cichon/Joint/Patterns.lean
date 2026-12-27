/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Joint.Strict
public import TopologyByExample.Forcing.Cichon.Reflection.ExactForcing
public import TopologyByExample.Forcing.Cichon.Reflection.Sentence
public import TopologyByExample.Forcing.Cichon.Reflection.Steps

/-!
# Simultaneous signed tests for a Cichoń pattern

The formulas for exact values take check names as parameters.
The gap sentences are closed. Uniqueness of cardinal minima makes
a wrong candidate pattern false in the very same generic extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Joint

open ZFSet

open Reflection Cichon Thinning

variable {M : CTM.{u}} (P : ForcingPoset M.carrier) (v : Fin 10 → ZFSet.{u})
  (hv : ∀ k, v k ∈ M.carrier) (e : Pattern 4) (tests : List (Pattern 4))

/-- Ask for the ten values as checked ground ordinals. -/
def valuesRequest : Request P where
  sign := true
  formula := valuesFormula.{u}
  env := check P.one ∘ v ∘ slot
  mem i := check_mem P.one_mem (hv (slot i))
  name i := isName_check P.one_mem_P (v (slot i))

/-- Ask for the closed statement for a candidate pattern, positively
for the intended pattern and negatively otherwise. -/
def patternRequest (d : Pattern 4) : Request P := by
  classical
  exact {
    sign := decide (e = d)
    formula := diagramSentence.{u} d
    env := fun _ => check P.one ∅
    mem := fun _ => check_mem P.one_mem (TransitiveModel.empty_mem _)
    name := fun _ => isName_check P.one_mem_P ∅ }

/-- One question about cardinal values plus a list of signed sentences. -/
def inspect : List (Request P) :=
  valuesRequest P v hv :: tests.map (patternRequest P e)

theorem inspect_holds (ht : HasTables M.carrier) (he : Gaps v e)
    {G : Set ZFSet.{u}} (hg : IsGeneric P G) (hm : ExactIn (M.extend P hg).carrier v) :
    Holds (inspect P v hv e tests) G := by
  classical
  have hc := (ht.mono hg.base_subset).charts
  rw [inspect, holds_cons]
  constructor
  · change Realize (M.extend P hg).carrier valuesFormula.{u}
      (val G ∘ (check P.one ∘ v ∘ slot))
    have hw : val G ∘ (check P.one ∘ v ∘ slot) = v ∘ slot :=
      funext fun _ => val_check hg.one_mem _
    rw [hw]
    exact (hc.realize_iff (fun i => hg.base_subset (hv i))).mpr hm
  · intro r hr
    obtain ⟨d, _, rfl⟩ := List.mem_map.mp hr
    have hp : PatternIn (M.extend P hg).carrier e := ⟨v, hm, he⟩
    have hb : Realize (M.extend P hg).carrier (diagramSentence.{u} d)
        (val G ∘ fun _ => check P.one ∅) ↔ e = d := by
      rw [realize_of_isSentence (diagram_closed d) _, hc.satisfies_iff]
      exact ⟨hp.unique, fun hd => hd ▸ hp⟩
    by_cases hd : e = d
    · simp only [Request.Holds, patternRequest, decide_eq_true hd, ↓reduceIte]
      exact hb.mpr hd
    · simp only [Request.Holds, patternRequest, decide_eq_false hd, Bool.false_eq_true,
        ↓reduceIte]
      exact mt hb.mp hd

/-- Each of the 512 patterns admits a strict joint certificate for its
values and any selection of positive and negative sentence tests. -/
theorem all_patterns_joint (e : Pattern 4) :
    ∃ (N : CTM.{u}) (Q : ForcingPoset N.carrier) (w : Fin 10 → ZFSet.{u})
      (hw : ∀ i, w i ∈ N.carrier), DiagramStep N Q w e ∧
        ∀ ds, value (strict Q :: inspect Q w hw e ds) = ⊤ := by
  obtain ⟨N, Q, w, _, h⟩ := diagram_step.{u} e
  refine ⟨N, Q, w, fun i => (h.cardinals i).1, h, fun ds => ?_⟩
  apply (value_eq_top_iff_forall_generic _).mpr
  intro G hg
  obtain ⟨hs, hm⟩ := h.extensions G hg
  rw [holds_cons, strict_holds_iff hg]
  exact ⟨hs, inspect_holds Q w _ _ _ h.tables h.gaps hg hm⟩

end TopologyByExample.Forcing.Joint
