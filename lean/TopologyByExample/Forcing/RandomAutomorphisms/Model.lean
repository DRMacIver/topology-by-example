/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Principles.TrivialAutomorphisms
public import TopologyByExample.Forcing.SuccessorRandom.Principles
import TopologyByExample.Forcing.JointProfiles.RandomValues
import TopologyByExample.Forcing.RandomAutomorphisms.Base
import TopologyByExample.Forcing.RandomAutomorphisms.FromRigidity

/-!
# Induced automorphisms together with supported splitting

Use the same extension by `ℵ₃` random reals both for rigidity over the previous model
and for supported splitting. Since the old continuum is only `ℵ₂`, rigidity gives
induced automorphisms. The profile has a Souslin tree and a large bounding number.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.UniverseProfile

/-- Add `ℵ₃` random reals to a prepared model. In the resulting extension every
automorphism is induced and supported splitting holds. -/
theorem exists_random_bounding_induced :
    ∃ N : CTM.{u}, (withTree false true true true false true false false).Holds N.carrier ∧
      AutomorphismsInducedIn N.carrier ∧ RandomAleph3PropertiesIn N.carrier := by
  obtain ⟨V, hV, ⟨T, hT, hTS⟩, hb, hc, hr⟩ := exists_prepared_base.{u}
  obtain ⟨G, hG, hN⟩ := hV.exists_generic
  have h2 := aleph2In_subset_aleph3In V.carrier
  have h1 := (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In).trans h2
  have hv := randomPoset_values_of_not_covering V (b := true) (iff_of_true rfl hb) hc
    aleph3In_mem isOrdinal_aleph3In (omega_subset_alephNatIn 3) h2 hG
  have hcell : (withTree false true true true false true false false).Cell
      (V.extend _ hG).carrier :=
    ⟨iff_of_false Bool.false_ne_true hN.not_chIn,
      iff_of_false Bool.false_ne_true (not_not_intro hN.powerAleph1), hv.splitting,
      hv.bounding, hv.dominating, hv.covering, hv.uniformity, hv.borel, hv.partition⟩
  have hQ := randomPoset_not_existsQSetIn V _ _ h1 hG
  have ht : ExistsBinarySouslinTreeIn (V.extend _ hG).carrier :=
    ⟨T, subset_genericExtension _ hG.one_mem hT,
      randomPoset_preserves_binarySouslinTree V _ _ hG hT hTS⟩
  exact ⟨_, hcell.holds ht hQ (UniverseProfile.tower hQ) rfl rfl rfl rfl,
    hr.automorphismsInducedIn (isCardinalIn_alephNatIn 3) aleph2In_mem isCardinalIn_aleph2In
      (omega_subset_alephNatIn 2)
      (alephNatIn_mem_of_lt (M := V.carrier) (m := 2) (n := 3) (by decide))
      hV.continuum.2 hG,
    hN.randomAleph3 hG⟩

end TopologyByExample.RandomAutomorphisms
