/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.ExactForcing
public import TopologyByExample.Forcing.Cichon.Reflection.Sentence
public import TopologyByExample.Forcing.Cichon.Reflection.Steps

/-!
# All 512 patterns as actual forcing assertions and independent sentences

The ten cardinal values and the pattern are forced by the same condition
on the same poset. The cardinals are named with check names. The pattern
itself uses no parameters. These results include the all-equal pattern
even in the absence of any ambient continuum hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open Cichon Thinning

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {v : Fin 10 → ZFSet.{u}} {e : Pattern 4}

theorem DiagramStep.satisfies (h : DiagramStep M P v e) :
    M.ForcesStrict P (fun N => HasCharts N.carrier ∧ PatternIn N.carrier e ∧
      Satisfies N.carrier (diagramSentence.{u} e)) := by
  intro G hg
  obtain ⟨hs, ht, hp⟩ := h.pattern G hg
  exact ⟨hs, ht.charts, hp, ht.charts.satisfies_iff.mpr hp⟩

theorem DiagramStep.forces_diagram (h : DiagramStep M P v e) :
    TopologyByExample.Forcing.Forces P (diagramSentence.{u} e) P.one (fun _ => check P.one ∅) := by
  refine (forces_iff_forall_generic M P _ P.one_mem_P
    (fun _ => check_mem P.one_mem (TransitiveModel.empty_mem M.carrier))
    (fun _ => isName_check P.one_mem_P ∅)).mpr ?_
  intro G hg _
  exact (realize_of_isSentence (diagram_closed e) _).mpr (h.satisfies G hg).2.2.2

theorem DiagramStep.forces_values (h : DiagramStep M P v e) :
    TopologyByExample.Forcing.Forces P valuesFormula.{u} P.one (check P.one ∘ v ∘ slot) := by
  refine (forces_iff_forall_generic M P _ P.one_mem_P
    (fun i => check_mem P.one_mem (h.cardinals (slot i)).1)
    (fun i => isName_check P.one_mem_P (v (slot i)))).mpr ?_
  intro G hg hG
  have he : val G ∘ (fun i => check P.one (v (slot i))) = v ∘ slot :=
    funext fun i => val_check hG _
  rw [he]
  obtain ⟨hs, hx⟩ := h.extensions G hg
  exact ((h.tables.mono hs.1).charts.realize_iff (fun i => hs.1 (h.cardinals i).1)).mpr hx

/-- A single forcing, with an honest name for each value and a parameter-free
assertion about the diagram. The extra countably closed option is needed
only for making every entry equal to ℵ₁. -/
theorem all_diagram_forcing (e : Pattern 4) :
    ∃ (M : CTM.{u}) (P : ForcingPoset M.carrier) (v : Fin 10 → ZFSet.{u}),
      (HasCCC M.carrier P ∨ IsSigmaClosed M.carrier P) ∧ DiagramStep M P v e ∧
      TopologyByExample.Forcing.Forces P valuesFormula.{u} P.one (check P.one ∘ v ∘ slot) ∧
      TopologyByExample.Forcing.Forces P (diagramSentence.{u} e) P.one
        (fun _ => check P.one ∅) := by
  obtain ⟨M, P, v, hp, h⟩ := diagram_step.{u} e
  exact ⟨M, P, v, hp, h, h.forces_values, h.forces_diagram⟩

/-- The construction can also run in the Boolean presentation. -/
theorem all_diagram_byRecipe (e : Pattern 4) :
    CTM.ByRecipe fun N : CTM.{u} => HasCharts N.carrier ∧ PatternIn N.carrier e ∧
      Satisfies N.carrier (diagramSentence.{u} e) := by
  obtain ⟨M, P, _, _, h⟩ := diagram_step.{u} e
  exact CTM.Next.byRecipe (M := M)
    ⟨P.booleanPoset, (M.forcesStrict_boolean_iff P _).mpr h.satisfies⟩

theorem all_diagram_model (e : Pattern 4) :
    ∃ M : CTM.{u}, HasCharts M.carrier ∧ PatternIn M.carrier e ∧
      Satisfies M.carrier (diagramSentence.{u} e) := by
  obtain ⟨_, N, h, _⟩ := (all_diagram_byRecipe.{u} e).realise
  exact ⟨N, h⟩

/-- Each setting of the nine gaps gives a sentence independent of ZFC. -/
theorem all_diagram_independent (e : Pattern 4) :
    ¬ Provable zfcTheory (diagramSentence.{u} e) ∧
      ¬ Provable zfcTheory (.not (diagramSentence.{u} e)) := by
  refine ⟨diagram_not_provable e, fun hp => ?_⟩
  obtain ⟨M, _, _, hs⟩ := all_diagram_model.{u} e
  have hn : Satisfies M.carrier (.not (diagramSentence.{u} e)) :=
    hp.satisfies_of_sentences isSentence_zfcTheory satisfies_zfcTheory
  exact hn hs

end TopologyByExample.Forcing.Reflection
