/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Places

/-!
# A countable support iteration with two prescribed iterands

Use the general schedule and name selection of StageChoice. Either
iterand can vary with the stage model. Give a first-order presentation
of each, with the isomorphism condition bounded by the rank of its
carrier. One ground set then works throughout, even for a generic
other than the one ultimately used to construct the model.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open StageChoice StageReflection

variable {Φ Ψ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}

/-- An iteration specification with a single label bound. Each nonzero
limit has the first kind of iterand and its successor has the second. -/
theorem choose_iteration (M : CTM.{u}) (D : Presentation Φ) (E : Presentation Ψ)
    (hd : ∀ N Q, Φ N Q → Guard N Q) (he : ∀ N Q, Ψ N Q → Guard N Q) :
    ∃ S : CSIterSpec M (aleph2In M.carrier), ∃ A, AllPicOn (schedule S S) A ∧
      ∀ G (hg : FinalGeneric (schedule S S) G), ∀ α (ha : α ∈ aleph2In M.carrier),
        IsLimitOrdinal α → Φ (stage hg ha) (step hg ha) ∧
          ∀ hs : insert α α ∈ aleph2In M.carrier, Ψ (stage hg hs) (step hg hs) := by
  obtain ⟨d⟩ := exists_table aleph2In_mem (def_reply M D E)
  change Plan M D E at d
  exact ⟨d.iter, _, d.allPic hd he, fun _ hg _ ha hl ↦
    ⟨Plan.first hg ha hl, Plan.second hg ha hl⟩⟩

/-- An extension of a specified ground model with the power gap, continuum
ℵ₂, and both cardinal characteristics above ℵ₁. The witnesses retain the
full iteration and its stage properties for subsequent reflection arguments. -/
theorem scheduled_model (M : CTM.{u}) (hc : CHIn M.carrier)
    (hp : ¬ HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier))
    (D : Presentation Φ) (E : Presentation Ψ)
    (hd : ∀ N Q, Φ N Q → Guard N Q) (he : ∀ N Q, Ψ N Q → Guard N Q) :
    ∃ S : CSIterSpec M (aleph2In M.carrier), ∃ A, AllPicOn (schedule S S) A ∧
      ∃ G, ∃ hg : FinalGeneric (schedule S S) G,
        ContinuumEqAleph2In (M.extend _ hg).carrier ∧
        ¬ PowerAleph1EqContinuumIn (M.extend _ hg).carrier ∧
        ¬ BoundingNumberEqAleph1In (M.extend _ hg).carrier ∧
        ¬ SplittingNumberEqAleph1In (M.extend _ hg).carrier ∧
        (∀ α (ha : α ∈ aleph2In M.carrier), CHIn (stage hg ha).carrier) ∧
        (∀ α (ha : α ∈ aleph2In M.carrier), IsLimitOrdinal α →
          Φ (stage hg ha) (step hg ha)) ∧
        ∀ α (_ha : α ∈ aleph2In M.carrier), IsLimitOrdinal α →
          ∀ hs : insert α α ∈ aleph2In M.carrier, Ψ (stage hg hs) (step hg hs) := by
  obtain ⟨S, A, hs, ht⟩ := choose_iteration M D E hd he
  let P := csIterPoset M (schedule S S) (ZFSet.mem_insert _ _)
  obtain ⟨G, hg, _⟩ := exists_generic M P P.one_mem_P
  change FinalGeneric (schedule S S) G at hg
  obtain ⟨h₂, hpow, hb, hsplit⟩ := cardinals hg hc hs hp
  exact ⟨S, A, hs, G, hg, h₂, hpow, hb, hsplit, fun _ ha ↦
    csIter_ch_on _ hc hs ha (generic_upTo hg ha), fun α ha hl ↦ (ht G hg α ha hl).1,
    fun α ha hl ↦ (ht G hg α ha hl).2⟩

end TopologyByExample.Forcing.ENS
