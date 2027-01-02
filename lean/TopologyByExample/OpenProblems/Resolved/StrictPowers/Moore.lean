/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Principles.TrivialAutomorphisms
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Resolved.StrictPowers.Gap
import TopologyByExample.Forcing.AutomorphismModels.Silver.PowerRows
import TopologyByExample.OpenProblems.Resolved.Helpers.OcaTrivial

/-!
# The strict power inequality with only trivial autohomeomorphisms of ℕ*

The iteration of Silver and Cohen forcing preserves the gap between the
continuum and the power of ℵ₁ while ensuring that every automorphism of
the quotient of the power set of ℕ by finite sets is induced by a relation
with finite rows. Such a relation gives a bijection of cofinite subsets
inducing the dual autohomeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.StrictPowers

open Cardinal Forcing PearlTopologyProceedings2 TrivialAutomorphisms Solutions.OcaTrivial

/-- The Cohen and Silver model witnesses the two hypotheses together. -/
noncomputable def mooreConsistent :
    ConsistentWithZFC ((2 : Cardinal.{0}) ^ ℵ₀ < 2 ^ ℵ₁ ∧ AutomorphismsInduced) :=
  (joint (R := fun M _ => AutomorphismsInducedIn M) AutomorphismsInducedIn.exists_sentence
    automorphismsInducedIn_univ_iff (by
      obtain ⟨M, hp, _, ha, _⟩ := TrivialInPowerRows.exists_tree_automorphismsInduced.{0} true
      exact ⟨M, hp.largePower.mp rfl, ha⟩)).some

/-- TBE-OP-0565 fails. The strict inequality holds and every autohomeomorphism is trivial. -/
theorem moore (h : (2 : Cardinal.{0}) ^ ℵ₀ < 2 ^ ℵ₁ ∧ AutomorphismsInduced) :
    ¬ OxfordMoore1WeakChImpliesNontrivialAutohomeoBetaNatRemainder := by
  intro hex
  obtain ⟨g, hg⟩ := hex h.1
  obtain ⟨r, hr, hrg⟩ := h.2 _ (liftedAut_phiOf g)
  exact hg (isTrivial_of_addMap g r hr hrg)

end TopologyByExample.OpenProblems.Resolved.StrictPowers
