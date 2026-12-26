/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Spectrum.Lottery
public import TopologyByExample.Forcing.Cichon.Reflector.Homogeneity
import TopologyByExample.Forcing.Cichon.Reflector.Endpoints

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

/-- The 93-profile lottery cannot have this kind of symmetry. -/
theorem not_homogeneous_of_snapshot (hs : Spectrum P snapshot) :
    ¬ P.IsDenselyHomogeneous := by
  intro hm
  have hl : snapshot.length = 93 := listed_eq_snapshot ▸ listed_length
  have hn : snapshot.Nodup := listed_eq_snapshot ▸ listed_nodup
  generalize snapshot = s at hs hl hn
  match s with
  | [] | [_] => simp at hl
  | a :: b :: t =>
    have he : a = b := unique_of_homogeneous hm (hs.possible a (List.mem_cons_self ..))
      (hs.possible b (List.mem_cons_of_mem _ (List.mem_cons_self ..)))
    exact (List.nodup_cons.mp hn).1 (he ▸ List.mem_cons_self ..)

/-- The obstruction applies to the presentation returned by `snapshot_spectrum`. -/
theorem not_homogeneous_of_boolean_snapshot (hs : Spectrum P.booleanPoset snapshot) :
    ¬ P.IsDenselyHomogeneous :=
  fun h ↦ not_homogeneous_of_snapshot hs h.boolean

end UniverseProfile

end TopologyByExample.Forcing
