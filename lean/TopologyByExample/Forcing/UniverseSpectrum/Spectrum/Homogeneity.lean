/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Spectrum.Lottery
public import TopologyByExample.Forcing.Boolean.Reflector.Homogeneity
import TopologyByExample.Forcing.Boolean.Reflector.Endpoints

/-!
# Homogeneity and the thirteen-property spectrum

An application of the zero-one argument in Vinicius de Oliveira Rodrigues,
*Teoria dos Conjuntos*, Theorem 16.1.24. The endpoint model determines a profile,
so every profile event is invariant under regularly dense self-embeddings.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open ForcingPoset

namespace UniverseProfile

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- A regularly dense self-embedding preserves the endpoint universe. -/
theorem invariant_value (v : UniverseProfile) (i : CompleteEmbedding P P) (hi : i.RegularDense) :
    i.internalHom (v.value P) = v.value P := by
  apply eq_of_point
  intro G hg
  refine (i.evaluates_values hg _).trans ?_
  change (i.preimage_isGeneric hg).point (v.value P) ↔ hg.point (v.value P)
  rw [v.point_value _ (i.preimage_isGeneric hg), v.point_value _ hg, hi.extend_preimage hg]

/-- At most one profile is possible for this forcing over the fixed ground. -/
theorem unique_of_homogeneous (h : P.IsDenselyHomogeneous) {v w : UniverseProfile}
    (hv : v.value P ≠ ⊥) (hw : w.value P ≠ ⊥) : v = w := by
  obtain ⟨_, ⟨G, hg, rfl⟩, he⟩ := (w.value_ne_bot_iff P).mp hw
  apply Holds.unique _ he
  rw [← v.point_value P hg, h.top_of_invariant hv v.invariant_value, map_top]
  exact True.intro

/-- A forcing with two possible profiles cannot have this kind of symmetry. -/
theorem Spectrum.not_homogeneous {s : List UniverseProfile} (hs : Spectrum P s) {v w}
    (hv : v ∈ s) (hw : w ∈ s) (h : v ≠ w) : ¬ P.IsDenselyHomogeneous :=
  fun hm ↦ h (unique_of_homogeneous hm (hs.possible v hv) (hs.possible w hw))

/-- The poset whose completion has every realised profile as a possible outcome is not densely
homogeneous. -/
theorem not_homogeneous_of_profiles (hs : Spectrum P.booleanPoset profiles) :
    ¬ P.IsDenselyHomogeneous := fun h ↦
  hs.not_homogeneous (v := continuumHypothesis false) (w := martinAxiom) (by decide +kernel)
    (by decide +kernel) (by decide) h.boolean

end UniverseProfile

end TopologyByExample.Forcing
