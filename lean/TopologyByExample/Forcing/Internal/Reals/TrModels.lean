/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.TrPreservation
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.Internal.Reals.Tr
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.AutomorphismModels.Silver.LargeCover
import TopologyByExample.Forcing.FilledTowers.CanjarQSetRows
import TopologyByExample.Forcing.FilledTowers.QSetRows
import TopologyByExample.Forcing.TowerAutomorphisms.Rows

/-!
# Forcing both values of triviality of automorphisms

Silver forcing and the tower forcings give opposite values of the same sentence, even with
the continuum and the profile of the model fixed. We give four such pairs of models, varying
the splitting number and Souslin's hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal.Tr

open UniverseProfile

/-- In each of four profiles with an uncountable Q-set and continuum ℵ₂ we can choose
the value of `Tr` freely. Here `s` means that the splitting number is ℵ₁, and `sh` means
that there are no Souslin trees. -/
theorem exists_model (s sh trivial : Bool) : ∃ N : CTM.{u},
    (withQSet s false true true true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ (Tr N.carrier ↔ trivial) := by
  cases trivial
  · obtain ⟨N, hp, hc, hn⟩ : ∃ N : CTM.{u},
        (withQSet s false true true true false false sh).Holds N.carrier ∧
          ContinuumEqAleph2In N.carrier ∧ NontrivialAutomorphismIn N.carrier := by
      cases s
      · exact exists_nontrivialAutomorphism_qset_largeSplitting sh
      · exact exists_nontrivialAutomorphism_qset sh
    exact ⟨N, hp, hc, by simp [not_iff.mpr hn]⟩
  · obtain ⟨N, hp, hc, ht, -⟩ :=
      BranchingTower.exists_qSet_largeCover_automorphismsInduced.{u} s sh
    exact ⟨N, hp, hc, by simp [iff_automorphismsInducedIn.mpr ht]⟩

assert_standard_axioms exists_model

end TopologyByExample.Forcing.Internal.Tr
