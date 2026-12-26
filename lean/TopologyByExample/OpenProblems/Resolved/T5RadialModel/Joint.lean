/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Lift
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Sentence

/-!
# Combining both steps of the iteration

The stage immediately after each reflection point still has CH. The
space forcing there supplies isolating witnesses which remain valid
in the final model.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.IncidenceTable

open TransitiveModel

open StageReflection StageChoice ProperIteration

/-- The fourth clause in the final model of a scheduled iteration. -/
theorem discrete_final {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)}
    {G : Set ZFSet.{u}} {L : ZFSet.{u}} (hG : FinalGeneric S G)
    (hc : CHIn M.carrier) (hp : AllPicOn S L)
    (hi : ∀ α (ha : α ∈ aleph2In M.carrier), IsLimitOrdinal α →
      RowHitting.TotallyProper (stage hG ha).carrier (step hG ha))
    (hq : ∀ α (_ha : α ∈ aleph2In M.carrier), IsLimitOrdinal α →
      ∀ hs : insert α α ∈ aleph2In M.carrier, ENS.SpaceStep (stage hG hs) (step hG hs)) :
    DiscreteIn (M.extend _ hG).carrier := by
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    iter_aleph1 hp.proper _ hG
  have h2 : aleph2In (M.extend _ hG).carrier = aleph2In M.carrier := hp.alephNatIn_eq hc hG 2
  unfold DiscreteIn
  rw [h1, h2]
  intro X hx hx₁ hx₂ T ht hb hsel
  obtain ⟨γ, ha, hl, hs, Y, hy, U, hu, hyγ, hsl, hv⟩ :=
    stage_base hG hc hp hi hx hx₁ hx₂ ht hb hsel
  let N := stage hG hs
  have hn : aleph1In N.carrier = aleph1In M.carrier :=
    iter_aleph1 hp.proper _ (generic_upTo hG hs)
  have hm := ground_subset hG hs
  obtain ⟨f, hf, hf'⟩ := hasInjectionIn_of_mem_cardSuccIn
    (aleph1In_mem (M := M.carrier)) ha
  have hj : HasInjectionIn N.carrier Y (aleph1In M.carrier) :=
    hasInjectionIn_trans hy (hm (trans aleph2In_mem ha)) (hm aleph1In_mem)
      (hasInjectionIn_of_subset hy hyγ) ⟨f, hm hf, hf'⟩
  have hch : CHIn N.carrier := csIter_ch_on S hc hp hs (generic_upTo hG hs)
  obtain ⟨H, hH, hsub⟩ := exists_step hG hs
  rw [← hn] at hj hsl hb hv ⊢
  exact from_step hch (hq γ ha hl hs) hH hsub (hn.trans h1.symm) hy hu hj hsl hb hv

/-- The exact interface for the remaining simultaneous forcing. -/
abbrev SpacePresentation :=
  Presentation.{u} fun N Q ↦ Guard N Q ∧ ENS.SpaceStep N Q

/-- Existence of a model satisfying the sentence, from the space presentation. -/
theorem model_of_presentation (h : Nonempty SpacePresentation.{u}) :
    ∃ M : CTM.{u}, Holds M.carrier := by
  obtain ⟨E⟩ := h
  obtain ⟨M, hm, he⟩ := Columns.common_with E (fun _ _ h ↦ h.1)
    (fun N ↦ ContinuumEqAleph2In N.carrier ∧ DiscreteIn N.carrier)
    (fun hG hc hp h₂ hi hx ↦ ⟨h₂, discrete_final hG hc hp hi
      (fun α ha hl hs ↦ (hx α ha hl hs).2)⟩)
  exact ⟨M, hm, he⟩

/-- Joint certificate from a uniform presentation of the simultaneous space forcing. -/
def consistentOfPresentation (h : Nonempty SpacePresentation.{0}) :
    ConsistentWithZFC Principle := by
  have hs := principle_sentence.choose_spec
  refine ⟨_, hs.1, hs.2.1, ?_⟩
  obtain ⟨M, hm⟩ := model_of_presentation h
  exact ⟨M, (hs.2.2 M.carrier).mpr hm⟩

end TopologyByExample.Forcing.IncidenceTable
