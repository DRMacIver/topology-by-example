/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Diagram.Maximum
public import TopologyByExample.Forcing.Cichon.Reflection.Forces
public import TopologyByExample.Forcing.Cichon.Reflection.SectionTransfer

/-!
# Forcing the diagram as a closed sentence

The same sentence works in every transitive model in the indicated
universe. Its meaning in terms of clopens and cylinders requires no
parameters. It agrees with the statement about the two ideals in all
models with certified charts, in particular in the reflected extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open Cichon Thinning Filter

/-- The closed sentence for the specified sequence of strict gaps and equalities. -/
def diagramSentence (e : Pattern 4) : ZFFormula :=
  (section_sentence.{u} e).exists_sentence.choose

theorem diagram_closed (e : Pattern 4) : (diagramSentence.{u} e).IsSentence :=
  (section_sentence.{u} e).exists_sentence.choose_spec.1

variable {N : Set ZFSet.{u}} [TransitiveModel N] {e : Pattern 4}

theorem satisfies_diagram :
    Satisfies N (diagramSentence.{u} e) ↔ SectionPattern N e :=
  (section_sentence.{u} e).exists_sentence.choose_spec.2 N

theorem HasCharts.satisfies_iff (h : HasCharts N) :
    Satisfies N (diagramSentence.{u} e) ↔ PatternIn N e :=
  satisfies_diagram.trans h.pattern_iff

variable {B : Type u} [CompleteBooleanAlgebra B] [Nontrivial B]
variable {p : Targets.{u} 4}

theorem forces_diagram (h : Cichon.Forces B p) (hc : BooleanCCC B) (he : p.Matches e) :
    ForcesCollapsed B (diagramSentence.{u} e) (fun _ _ => ∅) := by
  refine reflect_forces hc (Eventually.of_forall fun s _ => TransitiveModel.empty_mem
    s.model.carrier) ?_
  filter_upwards [reflect_section_pattern h hc he] with t ht using satisfies_diagram.mpr ht

/-- A ccc ground poset whose weakest condition forces the entire closed diagram. -/
theorem diagram_forcing (he : Pattern.Admissible.{u} e) :
    ∃ (M : CTM.{u}) (P : ForcingPoset M.carrier), HasCCC M.carrier P ∧
      TopologyByExample.Forcing.Forces P (diagramSentence.{u} e) P.one
        (fun _ => check P.one ∅) := by
  obtain ⟨B, _, hB, hc, h⟩ := maximum (Pattern.targets e he)
  have hp : ∀ᶠ s in hulls, ∃ P, Restriction s (BooleanForcing.poset B) P ∧
      HasCCC s.model.carrier P ∧ TopologyByExample.Forcing.Forces P
        (diagramSentence.{u} e) P.one (fun _ => check P.one ∅) :=
    forces_diagram h hc (Pattern.matches_targets e he)
  obtain ⟨s, P, _, hccc, hf⟩ := hp.exists
  exact ⟨s.model, P, hccc, hf⟩

/-- Every admissible pattern has a transitive witness with the intended ideals. -/
theorem diagram_model (he : Pattern.Admissible.{u} e) :
    ∃ M : CTM.{u}, HasCharts M.carrier ∧ PatternIn M.carrier e ∧
      Satisfies M.carrier (diagramSentence.{u} e) := by
  obtain ⟨B, _, hB, hc, h⟩ := maximum (Pattern.targets e he)
  let := frames_neBot hc
  obtain ⟨t, ht, ht'⟩ := ((eventually_charts B).and
    (reflect_section_pattern h hc (Pattern.matches_targets e he))).exists
  exact ⟨t.s.model.extend t.P t.generic, ht, ht.pattern_iff.mp ht', satisfies_diagram.mpr ht'⟩

theorem diagram_not_refutable (he : Pattern.Admissible.{u} e) :
    ¬ Provable zfcTheory (.not (diagramSentence.{u} e)) := by
  obtain ⟨M, _, _, hs⟩ := diagram_model he
  intro hp
  have hn : Satisfies M.carrier (.not (diagramSentence.{u} e)) :=
    hp.satisfies_of_sentences isSentence_zfcTheory satisfies_zfcTheory
  exact hn hs

private theorem other_pattern (e : Pattern 4) :
    ∃ f, Pattern.Admissible.{u} f ∧ e ≠ f := by
  by_cases h : e = ⊤
  · let f : Pattern 4 := fun i => decide (i.val = 0)
    refine ⟨f, Or.inl ⟨0, rfl⟩, ?_⟩
    intro he
    have h1 : (⊤ : Pattern 4) 1 = f 1 := congrFun (h.symm.trans he) 1
    contradiction
  exact ⟨⊤, Or.inl ⟨0, rfl⟩, h⟩

/-- A different diagram supplies a countermodel even when the requested
diagram has every gap closed. -/
theorem diagram_not_provable (e : Pattern 4) :
    ¬ Provable zfcTheory (diagramSentence.{u} e) := by
  obtain ⟨f, hf, he⟩ := other_pattern.{u} e
  obtain ⟨M, hm, hp, _⟩ := diagram_model hf
  intro h
  have hs : Satisfies M.carrier (diagramSentence.{u} e) :=
    h.satisfies_of_sentences isSentence_zfcTheory satisfies_zfcTheory
  exact he ((hm.satisfies_iff.mp hs).unique hp)

/-- The two witnesses are countable transitive models. First-order soundness
rules out both a proof of the closed diagram and a proof of its negation. -/
theorem diagram_independent (he : Pattern.Admissible.{u} e) :
    ¬ Provable zfcTheory (diagramSentence.{u} e) ∧
      ¬ Provable zfcTheory (.not (diagramSentence.{u} e)) :=
  ⟨diagram_not_provable e, diagram_not_refutable he⟩

end TopologyByExample.Forcing.Reflection
