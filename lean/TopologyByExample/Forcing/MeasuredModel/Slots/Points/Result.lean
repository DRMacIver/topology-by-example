/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.QSetHitting
public import TopologyByExample.Forcing.MeasuredModel.Slots.Points.Stages
import TopologyByExample.Forcing.JointProfiles.Iterations

/-!
# An uncountable Q-set from point tests

At every stage the ground family avoids the slaloms used by the splitting tasks.
This has two consequences when CH fails in the final model. The graphs of the
functions form an uncountable Q-set, and the splitting tasks also give a hitting
family with no small hitting subfamily. Point tests at a single sequence of
lengths suffice, even when the iteration adds unsplit reals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MeasuredModel

open TransitiveModel ProperIteration CreatureModel CreatureQSet PartitionForcing

variable {M : CTM.{u}} {U : ZFSet.{u} → Set ℕ} {ι r b : ZFSet.{u}} {D : Params M.carrier}
  {F : SplittingPoset M} {T : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- Point tests suffice for the Q-set, the small meagre cover and failure of the
small hitting subfamily principle, independently of the bounding number. -/
theorem last_model_of_point_steps {hb : b ∈ M.carrier}
    (hAll : AllPic (F.withSplitting hb T))
    (hSm : (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)).P ⊆ Small M.carrier)
    (hR : Supplies T (RandomPoint.StepsFor Num.k))
    (hGCH : GCHIn M.carrier) (hBk : IsBookkeeping M b)
    (hB : Slots.Ground M.carrier ι r U) (hD : IsMeasured M U D) (hF : F.E = fullDescribed D)
    (hx : F.x = functions M.carrier U) (hw : F.s' = D.guardWidth)
    (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) G)
    (hnc : ¬ CHIn (M.extend _ hG).carrier) :
    ExistsQSetIn (M.extend _ hG).carrier ∧ MeagreCoveringEqAleph1In (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      ¬ SmallHittingSubfamiliesIn (M.extend _ hG).carrier := by
  have hCH := gchIn_implies_chIn hGCH
  have hA (β) (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) K
      (hK : IsGeneric (csIterPoset M (F.withSplitting hb T) hβ) K) :
      CreatureQSet.Avoiding (M.extend _ hK).carrier F.s' F.x := by
    rw [hw, hx, ← hD.functions]
    exact (valid_of_point_steps hAll hR hB hD hF hβ hK).avoiding
  have hn := hAll.not_smallHittingSubfamiliesIn hCH hG (ar_labels D)
    (F.cofinally_avoidsThin_of_valid hb hBk hF fun _ _ _ hK ↦
      valid_of_point_steps hAll hR hB hD hF _ hK)
  obtain ⟨hQ, hcov, hc, -⟩ := F.last_model_of_avoiding hb hAll hSm hA hGCH hBk.1 hBk.2 hG hnc
  exact ⟨hQ, hcov, hc, hn⟩

end TopologyByExample.Forcing.MeasuredModel
