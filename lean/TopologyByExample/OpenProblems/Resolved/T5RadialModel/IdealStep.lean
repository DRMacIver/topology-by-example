/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Ladder
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Tall

/-!
# The column dichotomy from a simultaneous ladder forcing

A coordinate for every increasing ladder suffices. Reflection is applied
only before the forcing. The unbounded set and the finite intersections
are absolute for all subsequent stages.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Columns

open TransitiveModel StageReflection ProperIteration CohenSymmetry

variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ T R B i : ZFSet.{u}}

/-- Every initial segment of B is almost contained in some term of the ladder. -/
def Local (κ R B : ZFSet.{u}) : Prop :=
  ∀ γ ∈ κ, ∃ α ∈ κ, Set.Finite {x | x ∈ B ∧ x ∈ γ ∧ ZFSet.pair α x ∉ R}

/-- The assertion required of the first iterand in a two-stage block. -/
def IdealStep (M : CTM.{u}) (Q : ForcingPoset M.carrier) : Prop :=
  ∀ R ∈ M.carrier, R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) →
    Increasing (aleph1In M.carrier) R → Hits M.carrier (aleph1In M.carrier) R →
      ∀ G (hG : IsGeneric Q G), ∃ B ∈ (M.extend Q hG).carrier, Large (aleph1In M.carrier) B ∧
        Local (aleph1In M.carrier) R B

/-- Local almost containment in orthogonal rows implies almost disjointness from
every bounded column. -/
theorem Local.avoid (hl : Local κ R B) (hb : B ⊆ κ) (h : Bounded κ T)
    (ho : Orthogonal κ R T) : Avoid κ T B := by
  intro i hi
  obtain ⟨γ, hg, hs⟩ := h i hi
  obtain ⟨α, ha, hf⟩ := hl γ hg
  refine (hf.union (ho α ha i hi)).subset fun x hx ↦ ?_
  by_cases hxr : ZFSet.pair α x ∈ R
  · exact .inr ⟨hb hx.1, hxr, hx.2⟩
  exact .inl ⟨hx.1, hs _ (hb hx.1) hx.2, hxr⟩

/-- The positive-intersection form of tallness gives the finite-exception
test of the simultaneous forcing. -/
theorem Hits.tall (h : Hits V (aleph1In V) R) (D : ENS.Ladder V)
    (he : ∀ α ∈ aleph1In V, ∀ x ∈ aleph1In V, D.Has i α x ↔ ZFSet.pair α x ∈ R) :
    D.Tall i := by
  intro B hm hs hu
  obtain ⟨δ, hd, hi⟩ := h B hm ⟨hs, hu⟩
  refine ⟨δ, hd, fun e he' ↦ ?_⟩
  have hf := IsFiniteIn.finite ((mem_finSubsetsIn aleph1In_mem).mp he').2.2
  by_contra! hn
  exact hi (hf.subset fun x hx ↦ hn x hx.1 ((he _ hd x (hs hx.1)).mpr hx.2))

/-- Every ladder occurs as a coordinate of this simultaneous family. -/
def Full (D : ENS.Ladder V) : Prop :=
  ∀ R ∈ V, R ⊆ ZFSet.prod (aleph1In V) (aleph1In V) → Increasing (aleph1In V) R →
    ∃ i ∈ D.I, ∀ α ∈ aleph1In V, ∀ x ∈ aleph1In V, D.Has i α x ↔ ZFSet.pair α x ∈ R

/-- The model argument for column thinning. No preservation of tallness by
the subsequent stages is required. -/
theorem dichotomy_of_limits {M : CTM.{u}} {I X : CSIterSpec M (aleph2In M.carrier)}
    {G : Set ZFSet.{u}} {L : ZFSet.{u}}
    (hG : FinalGeneric (schedule I X) G)
    (hc : CHIn M.carrier) (hp : AllPicOn (schedule I X) L)
    (hi : ∀ α (ha : α ∈ aleph2In M.carrier), IsLimitOrdinal α →
      IdealStep (stage hG ha) (step hG ha)) :
    Dichotomy (M.extend _ hG).carrier := by
  have he : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    iter_aleph1 hp.proper _ hG
  unfold Dichotomy
  rw [he]
  intro T ht hs hb htl
  obtain ⟨δ, hd, hl, hc', hm, ht', hdiag⟩ := prepare hG hc hp ht hs htl
  have he' : aleph1In (stage hG hd).carrier = aleph1In M.carrier :=
    iter_aleph1 hp.proper _ (generic_upTo hG hd)
  rw [← he'] at ht' hdiag
  obtain ⟨R, hr, hr', hinc, hhit, ho⟩ := exists_ladder hc' hm hdiag ht'
  have hi' := hi δ hd hl R hr hr' hinc hhit
  obtain ⟨H, hH, hsub⟩ := exists_step hG hd
  obtain ⟨B, hB, hb', hloc⟩ := hi' H hH
  rw [he'] at hb' hloc ho
  exact ⟨B, hsub hB, hb', hloc.avoid hb'.1 hb ho⟩

/-- A presentation with a uniform supply of iterands is a special case. -/
theorem dichotomy {M : CTM.{u}} {I X : CSIterSpec M (aleph2In M.carrier)}
    {G : Set ZFSet.{u}} {L : ZFSet.{u}}
    (hG : FinalGeneric (schedule I X) G)
    (hc : CHIn M.carrier) (hp : AllPicOn (schedule I X) L)
    (hi : ProperIteration.Supplies I IdealStep) :
    Dichotomy (M.extend _ hG).carrier :=
  dichotomy_of_limits hG hc hp fun _ ha hl ↦ at_limit hG hi ha hl

end TopologyByExample.Forcing.Columns
