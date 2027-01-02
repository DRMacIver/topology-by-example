/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.MpProfiles
public import TopologyByExample.Forcing.Internal.Reals.ReapingTower
public import TopologyByExample.Forcing.Internal.Reals.TrModels
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The possible pairs of Menger productivity and triviality at continuum ℵ₂

Every model of productivity with this continuum has a small reaping family and
a large dominating number. These give, inside that very model, a nontrivial
automorphism. The other three pairs are realised. Moreover the value of triviality
can be varied while keeping productivity false and the universe profile fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open UniverseProfile

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The obstruction holds already for dominating number at most ℵ₂.
Under productivity, the first Miller principle supplies a nontrivial automorphism. -/
theorem Mp.not_tr_of_dominating (h : Mp M) (hd : DominatingNumberLeAleph2In M) : ¬ Tr M :=
  Tr.not_of_reaping (Mp.reaping_of_dominating h hd)
    fun h' ↦ Mp.not_of_dominatingNumberEqAleph1In h' h

/-- The two properties cannot both hold at continuum ℵ₂. -/
theorem Mp.not_tr (h : Mp M) (hc : ContinuumEqAleph2In M) : ¬ Tr M :=
  Mp.not_tr_of_dominating h (Mp.dominating_of_bound hc.2)

/-- In four fixed profiles, productivity fails and triviality can be prescribed. -/
theorem Tr.exists_model_not_mp (s sh trivial : Bool) : ∃ N : CTM.{u},
    (withQSet s false true true true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ Mp N.carrier ∧ (Tr N.carrier ↔ trivial) := by
  obtain ⟨N, hv, hc, ht⟩ := Tr.exists_model.{u} s sh trivial
  exact ⟨N, hv, hc, fun h ↦ Bool.false_ne_true (Mp.profile h hc hv).2.1.symm, ht⟩

/-- Exactly three combinations of the two statements are possible at continuum ℵ₂.
The excluded combination is ruled out in all transitive models by `Mp.not_tr`. -/
theorem Mp.exists_pair_iff (productive trivial : Bool) :
    (∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧ (Mp N.carrier ↔ productive) ∧
      (Tr N.carrier ↔ trivial)) ↔ ¬ (productive ∧ trivial) := by
  constructor
  · rintro ⟨N, hc, hp, ht⟩ ⟨hp', ht'⟩
    exact Mp.not_tr (hp.mpr hp') hc (ht.mpr ht')
  · intro hh
    cases productive
    · obtain ⟨N, -, hc, hp, ht⟩ := Tr.exists_model_not_mp.{u} true true trivial
      exact ⟨N, hc, by simp [hp], ht⟩
    · obtain ⟨N, -, hc, hp⟩ := Mp.exists_matched.{u} false true true true
      exact ⟨N, hc, hp, iff_of_false (Mp.not_tr (hp.mpr rfl) hc) fun h ↦ hh ⟨rfl, h⟩⟩

assert_standard_axioms Mp.not_tr_of_dominating
assert_standard_axioms Mp.not_tr
assert_standard_axioms Mp.exists_pair_iff

end TopologyByExample.Forcing.Internal
