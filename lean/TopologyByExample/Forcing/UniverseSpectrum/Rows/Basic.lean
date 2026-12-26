/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Builds
public import TopologyByExample.Forcing.Universe.Pattern
import TopologyByExample.Forcing.Constructible.Axioms

/-!
# Forcing recipes over a common ground

Start all the profiles in any countable transitive model satisfying GCH and
containing a binary Souslin tree. Each later choice may use the particular
earlier generic. All steps are strict extensions, and every generic for each
step works.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

namespace UniverseProfile

/-- Common initial hypotheses for the thirteen-property constructions. -/
def CommonGround (M : CTM.{u}) : Prop :=
  GCHIn M.carrier ∧ ExistsBinarySouslinTreeIn M.carrier

theorem exists_commonGround : ∃ M : CTM.{u}, CommonGround M := by
  obtain ⟨M, _, hg, _, hD⟩ := exists_ctm_constructible.{u}
  exact ⟨M, hg, diamondIn_implies_existsBinarySouslinTreeIn hD⟩

/-- The same profile can be reached over every suitable ground by a nonempty
finite recipe with a uniform length. -/
def UniformlyPresented (v : UniverseProfile) : Prop :=
  CTM.Builds CommonGround fun N : CTM.{u} => v.Holds N.carrier

/-- A strict one-step construction from the specified model. -/
def Next (v : UniverseProfile) (M : CTM.{u}) : Prop :=
  M.Next fun N => v.Holds N.carrier

/-- A profile witnessed by a ground, a poset and a generic. -/
def Presented (v : UniverseProfile) : Prop :=
  ∃ (M : CTM.{u}) (P : ForcingPoset M.carrier) (G : Set ZFSet) (hG : IsGeneric P G),
    v.Holds (M.extend P hG).carrier

variable {v : UniverseProfile}

/-- Keep a witnessed prefix and give the final forcing in Boolean form. -/
theorem UniformlyPresented.boolean (h : UniformlyPresented.{u} v) {M : CTM.{u}}
    (hg : CommonGround M) :
    ∃ N : CTM.{u}, Nonempty (M.History N) ∧ ∃ P : ForcingPoset N.carrier,
      N.ForcesStrict P.booleanPoset (fun W => v.Holds W.carrier) :=
  CTM.Builds.last_boolean h hg

/-- A uniform certificate gives a particular realisation with the Boolean forcing. -/
theorem UniformlyPresented.presented (h : UniformlyPresented.{u} v) : Presented.{u} v := by
  obtain ⟨_, hg⟩ := exists_commonGround.{u}
  obtain ⟨N, _, P, hp⟩ := h.boolean hg
  obtain ⟨G, hG, _⟩ := exists_generic N _ P.booleanPoset.one_mem_P
  exact ⟨N, P.booleanPoset, G, hG, (hp G hG).2⟩

/-- Forgetting the ground and generic gives the original existential assertion. -/
theorem Presented.realised (h : Presented.{u} v) : Realised.{u} v := by
  obtain ⟨M, P, G, hG, hv⟩ := h
  exact ⟨M.extend P hG, hv⟩

namespace Pattern

/-- The strict extension forces the ordinary profile with `𝔠 = ℵ₂ < 2^ℵ₁`. -/
def Raised (x : Pattern) (sh : Bool) : Prop :=
  CTM.Builds CommonGround fun N : CTM.{u} ↦
    ContinuumEqAleph2In N.carrier ∧ (x.ordinary true sh).Holds N.carrier

variable {x : Pattern} {sh : Bool}

/-- A construction over CH that makes the continuum `ℵ₂` is a strict extension. -/
theorem Raised.of_ch (M : CTM.{u}) (P : ForcingPoset M.carrier) (hCH : CHIn M.carrier)
    (h : ∀ G (hG : IsGeneric P G), ContinuumEqAleph2In (M.extend P hG).carrier ∧
      ¬ PowerAleph1EqContinuumIn (M.extend P hG).carrier ∧
      (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend P hG).carrier) ∧
      x.Fits (M.extend P hG).carrier) :
    M.Next (fun N => ContinuumEqAleph2In N.carrier ∧ (x.ordinary true sh).Holds N.carrier) := by
  refine CTM.Next.of_change M P (fun hp ↦ continuumEqAleph2In_implies_not_chIn hp.1 hCH) ?_
  intro G hG
  obtain ⟨hc, hp, hT, hfit⟩ := h G hG
  exact ⟨hc, hfit.raised hc hp hT⟩

/-- Force a coding profile over CH. -/
theorem coding_of_ch (M : CTM.{u}) (P : ForcingPoset M.carrier) (hCH : CHIn M.carrier)
    (h : ∀ G (hG : IsGeneric P G), (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend P hG).carrier) ∧
      ExistsQSetIn (M.extend P hG).carrier ∧ TowerNumberEqAleph1In (M.extend P hG).carrier ∧
      x.Fits (M.extend P hG).carrier) : (x.coding sh).Next M := by
  refine CTM.Next.of_change M P (fun hp ↦ Bool.false_ne_true (hp.ch.mpr hCH)) ?_
  intro G hG
  obtain ⟨hT, hQ, ht, hfit⟩ := h G hG
  exact hfit.coding hT hQ ht

end Pattern

end UniverseProfile

end TopologyByExample.Forcing
