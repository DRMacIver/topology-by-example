/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Joint.Semantics
public import TopologyByExample.Forcing.Boolean.Lottery.Coin
public import TopologyByExample.Forcing.UniverseSpectrum.Spectrum.Sentence

/-!
# Testing one profile against one forcing

The Boolean value can be computed either by meeting thirteen
requests or by interpreting the single closed sentence. It is nonzero
exactly for the profiles reached by this forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.UniverseProfile

universe u

variable {M : CTM.{u}} (v : UniverseProfile) (P : ForcingPoset M.carrier)
  {G : Set ZFSet.{u}} {p : ZFSet.{u}}

/-- The tests in the field order of the existing universe profile. -/
def requests : List (Joint.Request P) :=
  [Test.ch.request P v.ch, Test.power.request P v.largePower,
   Test.splitting.request P v.smallSplitting, Test.tower.request P v.largeTower,
   Test.bounding.request P v.largeBounding, Test.dominating.request P v.largeDominating,
   Test.covering.request P v.largeCovering, Test.uniformity.request P v.largeUniformity,
   Test.noQSet.request P v.noQSet, Test.borel.request P v.borel, Test.martin.request P v.martin,
   Test.souslin.request P v.souslinHypothesis, Test.partition.request P v.closedPartition]

theorem holds_requests (hg : IsGeneric P G) :
    Joint.Holds (v.requests P) G ↔ v.Holds (M.extend P hg).carrier := by
  simp only [requests, Joint.holds_cons, SentenceFor.holds _ P hg,
    and_iff_left Joint.holds_nil]
  constructor
  · rintro ⟨ch, a, s, t, b, d, c, n, q, l, m, o, k⟩
    exact ⟨ch, a, s, t, b, d, c, n, q, l, m, o, k⟩
  · rintro ⟨ch, a, s, t, b, d, c, n, q, l, m, o, k⟩
    exact ⟨ch, a, s, t, b, d, c, n, q, l, m, o, k⟩

/-- Boolean truth value of the entire row. -/
def value : P.completion := Joint.value (v.requests P)

theorem point_value (hg : IsGeneric P G) :
    hg.point (v.value P) ↔ v.Holds (M.extend P hg).carrier :=
  (Joint.point_value _ hg).trans (v.holds_requests P hg)

theorem value_eq_sentence :
    v.value P = P.truthValue (sentence.{u} v).formula
      (ρ := fun _ => ∅) (fun _ => TransitiveModel.empty_mem _) := by
  apply ForcingPoset.eq_of_point
  intro G hg
  rw [v.point_value P hg, P.point_truthValue _ _ (fun _ => isName_empty _) hg]
  exact (v.sentence_iff (M.extend P hg).carrier _).symm

theorem le_value_iff (hp : p ∈ P.P) :
    P.atCondition hp ≤ v.value P ↔
      Forces P (sentence.{u} v).formula p (fun _ => ∅) := by
  rw [value_eq_sentence, P.atCondition_le_truthValue _ _ hp]

theorem value_ne_bot_iff :
    v.value P ≠ ⊥ ↔ ∃ N ∈ P.outcomes, v.Holds N.carrier := by
  rw [value, Joint.value_ne_bot_iff_exists_generic]
  constructor
  · rintro ⟨G, hg, h⟩
    exact ⟨_, ⟨G, hg, rfl⟩, (v.holds_requests P hg).mp h⟩
  · rintro ⟨_, ⟨G, hg, rfl⟩, h⟩
    exact ⟨G, hg, (v.holds_requests P hg).mpr h⟩

theorem disjoint {v w : UniverseProfile} (hne : v ≠ w) :
    Disjoint (v.value P) (w.value P) := by
  by_contra h
  obtain ⟨G, hg, a, b⟩ := (Joint.overlap_iff _ _).mp h
  exact hne (((v.holds_requests P hg).mp a).unique ((w.holds_requests P hg).mp b))

end TopologyByExample.Forcing.UniverseProfile
