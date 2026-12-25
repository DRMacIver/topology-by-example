/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Tower.Join

/-!
# Flattening any realised finite history

Keep a complete embedding of each prefix into the single ground
forcing. Pulling the final generic back along that map recovers
the filter of the prefix, hence also the second coordinate of
every join.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

namespace CTM

variable {M N K U V : CTM.{u}}

namespace Step

/-- Starting with a particular first step, absorb the tail one stage at a time. -/
def flatten {N K : CTM.{u}} (s : Step M N) (t : History N K) : Step M K :=
  match t with
  | .nil _ => s
  | .cons r rest => (s.join r).result.flatten rest

theorem flatten_append (s : Step M N) (t : History N K) (u : History K U) :
    s.flatten (t.append u) = (s.flatten t).flatten u := by
  induction t with
  | nil => rfl
  | cons r rest ih => exact ih (s.join r).result u

/-- Include a prefix in the flattened order. The map is coded in the initial ground. -/
def initial {N K : CTM.{u}} (s : Step M N) (t : History N K) :
    CompleteEmbedding s.poset (s.flatten t).poset :=
  match t with
  | .nil _ => CompleteEmbedding.id s.poset
  | .cons r rest => ((s.join r).result.initial rest).comp (s.join r).stage.first

theorem initial_preimage (s : Step M N) (t : History N K) :
    (s.initial t).preimage (s.flatten t).filter = s.filter := by
  induction t with
  | nil =>
    ext p
    change (p ∈ s.poset.P ∧ apply (CompleteEmbedding.id s.poset).fn p ∈
      s.filter) ↔ p ∈ s.filter
    constructor
    · rintro ⟨hp, h⟩
      rwa [CompleteEmbedding.id_apply hp] at h
    · intro h
      have hp := s.generic.subset h
      exact ⟨hp, by rwa [CompleteEmbedding.id_apply hp]⟩
  | cons r rest ih =>
    let j := s.join r
    exact (CompleteEmbedding.preimage_comp (j.result.initial rest) j.stage.first _).trans
      ((congrArg j.stage.first.preimage (ih j.result)).trans j.first)

/-- Recover the original generic of a chosen intermediate step using only
the final filter and the projection data. -/
theorem recover (s : Step M N) (r : Step N K) (t : History K U) :
    let j := s.join r
    j.projection.push (j.stage.second
      ((j.result.initial t).preimage (s.flatten (.cons r t)).filter)) = r.filter := by
  dsimp only
  rw [flatten, initial_preimage]
  exact (s.join r).second

end Step

end CTM

end TopologyByExample.Forcing
