/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FlipPoints.Result
public import TopologyByExample.Forcing.LadderChains.Result
public import TopologyByExample.Forcing.PointChains.Last
public import TopologyByExample.Forcing.SplittingLimit.Result
public import TopologyByExample.Forcing.SplittingLimit.Sentence
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.NoNewReals.GCH

/-!
# Free sets of points under CH and Souslin's hypothesis

A point family in the extension consists of two sets of ground-model
reals. Both occur at some stage. Choose a later limit stage at which
the list gives the right name for the set of points. Either there is
already an uncountable free set or the chosen iterand adds one. It
remains free and uncountable in the final model.

For GCH with both compact point principles and the point family principle,
see also `UniverseProfile.exists_gch_ladder_points` for ladder uniformisation
and `FlipPoints.exists_gch_points_unpredictable` for unpredictability.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single

open TransitiveModel ProperIteration NoNewReals

variable {M : CTM.{u}} {b T F : ZFSet.{u}} (hb : b ∈ M.carrier)
  (hCH : CHIn M.carrier) (hbook : ListsNames M.carrier b) {G : Set ZFSet.{u}}
  (hG : IsGeneric (csIterPoset M (iteration hb) (ZFSet.mem_insert _ _)) G)

include hbook hCH hG

/-- A point family and its cover occur together at a stage listing the
correct name for its set of points. -/
theorem occurs (hT : T ∈ (M.extend _ hG).carrier) (hF : F ∈ (M.extend _ hG).carrier)
    (hf : IsPointFamilyIn (M.extend _ hG).carrier T F) :
    ∃ β, ∃ hβ : β ∈ aleph2In M.carrier, IsLimitOrdinal β ∧
      val (upTo (S := iteration hb) β G) (aux b β (csIterP M (iteration hb) β)) = T ∧
      T ∈ (M.extend _ (generic_upTo hG hβ)).carrier ∧
      F ∈ (M.extend _ (generic_upTo hG hβ)).carrier := by
  exact occurs_of_sites hCH hbook ((pic hb).chStages hCH) (noNew_iteration hb _)
    (small_conditions hb hCH) hG hT hF hf

/-- Every point family in the last model has an uncountable free set. -/
theorem free : PointFamiliesFreeIn (M.extend _ hG).carrier := by
  exact free_of_sites hCH hbook ((pic hb).chStages hCH) (noNew_iteration hb _)
    (small_conditions hb hCH) hG hb fun _ hβ hl ↦
      .mix_left (limits_mem aleph2In_mem) (ZFSet.mem_sep.mpr ⟨hβ, hl⟩)

end TopologyByExample.Forcing.PointProduct.Single

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel PointProduct.Single

/-- GCH and Souslin's hypothesis are compatible with the principle that
every point family has an uncountable free set. -/
theorem exists_gch_pointFamiliesFreeIn :
    ∃ N : CTM.{u}, GCHIn N.carrier ∧ (continuumHypothesis true).Holds N.carrier ∧
      PointFamiliesFreeIn N.carrier := by
  obtain ⟨M, -, hg, -⟩ := exists_ctm_constructible.{u}
  obtain ⟨b, hb, hl⟩ := exists_listsNames hg
  obtain ⟨G, hG, -⟩ := exists_generic M
    (csIterPoset M (iteration hb) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hch := gchIn_implies_chIn hg
  obtain ⟨hc, ht⟩ := last_model hb hch hG
  have hg' := (noNew_iteration hb _).gchIn_of_small hG hg
    ((pic hb).aleph2CC hch) (small_conditions hb hch _ _)
  exact ⟨_, hg', holds_continuumHypothesis hc true (iff_of_true rfl ht), free hb hch hl hG⟩

assert_standard_axioms exists_gch_pointFamiliesFreeIn

/-- CH and Souslin's hypothesis are compatible with the principle that
every point family has an uncountable free set. -/
theorem exists_ch_pointFamiliesFreeIn :
    ∃ N : CTM.{u}, (continuumHypothesis true).Holds N.carrier ∧
      PointFamiliesFreeIn N.carrier :=
  exists_gch_pointFamiliesFreeIn.imp fun _ h ↦ h.2

assert_standard_axioms exists_ch_pointFamiliesFreeIn

end TopologyByExample.Forcing.UniverseProfile
