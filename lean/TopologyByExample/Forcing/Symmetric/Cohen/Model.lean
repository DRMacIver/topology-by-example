/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Cohen.Finite
public import TopologyByExample.Forcing.Logic.Transitive
public import TopologyByExample.Forcing.Model.Countable

/-!
# The basic Cohen model and independence of Choice

The starting model need only satisfy ZF. We use external countability to
construct a generic and to compare incompatible values of names. The output
is still externally countable and satisfies ZF plus the negation of the
well-ordering principle. The unprovability statements concern the project's
first-order calculus. All constructions take place in Lean's ambient universe.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace Symmetric

namespace Cohen

variable {Δ : Set ZFSet.{u} → Prop}

/-- The basic Cohen model, with its failure of Choice recorded in its type. -/
def model (M : CTMOf Δ) {G : Set ZFSet.{u}} (hG : IsGeneric (forcing M.carrier) G) :
    CTMOf (fun N ↦ ¬ ChoiceIn N) :=
  ((system M.carrier).extend (M := M) hG).withHypothesis (no_choice M.countable hG)

/-- One and the same model satisfies all the indicated sentences, including
every instance of the two schemas. -/
theorem models (M : CTMOf Δ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (forcing M.carrier) G) :
    AxiomSystem.zfNotChoice.TrueIn (model M hG).carrier :=
  (AxiomSystem.zfNotChoice.trueIn_iff TransitiveZF.nonempty).mpr
    ((TransitiveZF.models_zfNotChoice_iff _).mpr (model M hG).holds)

theorem exists_model (M : CTMOf Δ) :
    ∃ N : CTMOf.{u} (fun N ↦ ¬ ChoiceIn N), M.carrier ⊆ N.carrier ∧
      AxiomSystem.zfNotChoice.TrueIn N.carrier := by
  obtain ⟨G, hg, _⟩ := exists_generic_of_countable M.countable (forcing M.carrier)
    (forcing M.carrier).one_mem_P
  exact ⟨model M hg, (system M.carrier).subset hg, models M hg⟩

end Cohen

end Symmetric

/-- A countable transitive countermodel to Choice. -/
theorem exists_ctm_zfNotChoice :
    ∃ M : CTMOf.{u} (fun N ↦ ¬ ChoiceIn N), AxiomSystem.zfNotChoice.TrueIn M.carrier := by
  obtain ⟨M⟩ := exists_ctm.{u}
  obtain ⟨N, _, hN⟩ := Symmetric.Cohen.exists_model M
  exact ⟨N, hN⟩

/-- Independence of the ordinal-surjection sentence from ZF in the first-order calculus. -/
theorem independent_choice :
    ¬ Provable zfTheory zfcChoice ∧ ¬ Provable zfTheory (.not zfcChoice) := by
  constructor
  · obtain ⟨M, _⟩ := exists_ctm_zfNotChoice.{0}
    intro h
    exact M.holds ((satisfies_zfcChoice_iff TransitiveZF.trans).mp
      (h.satisfies_of_sentences isSentence_zfTheory satisfies_zfTheory))
  · obtain ⟨M⟩ := exists_ctm.{0}
    intro h
    have hn : Satisfies M.carrier (.not zfcChoice) :=
      h.satisfies_of_sentences isSentence_zfTheory satisfies_zfTheory
    exact hn ((satisfies_zfcChoice_iff TransitiveZF.trans).mpr TransitiveModel.choice)

end TopologyByExample.Forcing
