/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.NamedModel
public import TopologyByExample.Forcing.Logic.Consequences

/-!
# Completeness of the membership calculus

If an assertion holds in every model of a theory of sentences,
it has a derivation in the project Hilbert system. It is enough
to consider countable structures. The conclusion may have free
variables. Restricting the models to transitive or well-founded
structures would invalidate this argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

open ZFFormula

variable {T : ZFFormula → Prop} {p q r : ZFFormula}


open Henkin

/-- A model for which the variables can name every element. -/
def MembershipModel.Enumerated (M : MembershipModel.{u}) : Prop :=
  ∃ e : Nat → M.Domain, ∀ x, ∃ n, e n = x

theorem countermodel (ht : ∀ φ, T φ → φ.IsSentence) (h : ¬ Provable T p) :
    ∃ M : MembershipModel.{0}, M.Enumerated ∧ M.Models T ∧ ¬ M.Holds p := by
  have hv : Viable T p.not := fun e => h e.reductio
  obtain ⟨H, hn⟩ := hv.realize ht
  exact ⟨H.model, ⟨H.name, H.named⟩, H.models ht,
    fun he => (H.neg p).mp hn ((H.assigned p).mp (he H.name))⟩

theorem Provable.of_models (ht : ∀ φ, T φ → φ.IsSentence)
    (h : ∀ M : MembershipModel.{0}, M.Models T → M.Holds p) : Provable T p := by
  apply Classical.byContradiction
  intro hn
  obtain ⟨M, _, hm, he⟩ := countermodel ht hn
  exact he (h M hm)

theorem provable_iff_models (ht : ∀ φ, T φ → φ.IsSentence) :
    Provable T p ↔ ∀ M : MembershipModel.{0}, M.Models T → M.Holds p :=
  ⟨fun hp _ hm => hm.sound hp, Provable.of_models ht⟩

theorem provable_iff_countable (ht : ∀ φ, T φ → φ.IsSentence) :
    Provable T p ↔ ∀ M : MembershipModel.{0}, M.Enumerated → M.Models T → M.Holds p := by
  refine ⟨fun hp _ _ hm => hm.sound hp, fun h => ?_⟩
  apply Classical.byContradiction
  intro hn
  obtain ⟨M, he, hm, hf⟩ := countermodel ht hn
  exact hf (h M he hm)

/-- Logical compactness. The finite fragments may have models in a
larger universe. The whole theory has a countable model. -/
theorem model_of_finite_models (ht : ∀ φ, T φ → φ.IsSentence)
    (h : ∀ Γ : List ZFFormula, (∀ φ ∈ Γ, T φ) →
      ∃ M : MembershipModel.{u}, M.Models (fun φ => φ ∈ Γ)) :
    ∃ M : MembershipModel.{0}, M.Enumerated ∧ M.Models T := by
  have hn : ¬ Provable T bot := by
    intro hb
    obtain ⟨Γ, hΓ, hproof⟩ := hb.finite
    obtain ⟨M, hm⟩ := h Γ hΓ
    exact hm.consistent hproof
  obtain ⟨M, he, hm, _⟩ := countermodel ht hn
  exact ⟨M, he, hm⟩

namespace AxiomSystem

variable {S : AxiomSystem}

/-- Start a formal proof by taking an arbitrary membership model of the named theory. -/
theorem prove (S : AxiomSystem)
    (h : ∀ M : MembershipModel.{0}, M.Models S.theory → M.Holds p) : Provable S.theory p :=
  Provable.of_models (fun _ => S.isSentence) h

theorem independent_iff_models (hs : p.IsSentence) : S.Independent p ↔
    (∃ M : MembershipModel.{0}, M.Enumerated ∧ M.Models S.theory ∧ M.Holds p) ∧
    (∃ M : MembershipModel.{0}, M.Enumerated ∧ M.Models S.theory ∧ ¬ M.Holds p) := by
  constructor
  · rintro ⟨h, k⟩
    obtain ⟨M, he, hm, hn⟩ := countermodel (fun _ => S.isSentence) k
    exact ⟨⟨M, he, hm, Classical.byContradiction fun h => hn ((M.holds_not hs).mpr h)⟩,
      countermodel (fun _ => S.isSentence) h⟩
  · rintro ⟨⟨M, _, hm, hp⟩, ⟨N, _, hn, hq⟩⟩
    exact independent_of_models hm hp hn hq

end AxiomSystem

end TopologyByExample.Forcing
