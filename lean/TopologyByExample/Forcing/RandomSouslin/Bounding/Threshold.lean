/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GenericLSpace.Separated
public import TopologyByExample.Forcing.RandomSouslin.Bounding.MeasuredRelation
public import TopologyByExample.Forcing.RandomSouslin.Bounding.Order

/-!
# The threshold order preserves tight systems of finite sequences

Thin the conditions to a family for which two separated finite sets of ordinals suffice for
compatibility. The thin relations from the random tree name permit the copies argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

open TransitiveModel Approximation SubOstaszewski
open TopologyByExample.Forcing.CompactLSpaces

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (m : MeasureRep.{u, v} M.carrier P)
  {p₀ E S b s₀ : ZFSet.{u}}

local notation "V" => M.carrier
local notation "W" => aleph1In M.carrier
local notation "Seqs" => finSeqs ZFSet.omega

/-- The order of finite sequences with thresholds for a name of a transitive Souslin relation
keeps every tight system of finite sequences of splitting nodes. -/
theorem keepsSystem_thresholdPoset (h₀ : IsForcedTransitive M P p₀ E)
    (hs₀ : Adm m p₀ E s₀) (hP : HasCCC M.carrier P)
    (h : IsSplittingNodes V S) (ht : ∀ b ∈ W, IsTight V Seqs
      (objects V S b) (lefts V S b) (rights V S b)) (hb : b ∈ W) :
    KeepsSystem (thresholdPoset m h₀.toIsForcedRelation s₀ hs₀) Seqs
      (objects V S b) (lefts V S b) (rights V S b) := by
  refine keepsSystem_of_sequences (isApprox h.mem (trans aleph1In_mem hb) h.coherent)
    fun D hD F hF hf ↦ ?_
  obtain ⟨f, I, k, K, hK, γ, hγ, hKW, hu, hk, hfm, hff, hI, hc⟩ :=
    thresholdPoset_thinning m h₀.toIsForcedRelation hs₀ hF hf (fun _ h ↦ h)
  let k' := (2 * k) ^ 2
  have hk' : 0 < k' := by positivity
  have hD' : IsCopySystem V S W (relatedAt m p₀ E k') :=
    ⟨h, h₀.thinRelation m hP hk', ht, _, _,
      h₀.thinRelation m hP (by positivity), h₀.boundsPredecessors m hk'⟩
  refine hD'.good_of_separated hb (h₀.thinRelation m hP hk) (h₀.boundsPredecessors m hk) hD
    hF hf hK hKW hu hfm hff hI hγ fun ξ hξ η hη hlarge hsmall ↦ ?_
  refine hc ξ hξ η hη hlarge fun i hi j hj ↦ ⟨(hsmall i hi j hj).1, fun r hr he ↦ ?_⟩
  exact lt_of_not_ge fun hle ↦ (hsmall i hi j hj).2 (pair_mem_pairSep.mpr
    ⟨apply_mem_aleph (hff i) (hKW hξ), apply_mem_aleph (hff j) (hKW hη), r, hr.mem_left, hr,
      .inr he, hle⟩)

assert_standard_axioms keepsSystem_thresholdPoset

end TopologyByExample.Forcing
