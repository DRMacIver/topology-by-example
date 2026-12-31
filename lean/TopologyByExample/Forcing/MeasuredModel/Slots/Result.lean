/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.QSetHitting
public import TopologyByExample.Forcing.MeasuredModel.Slots.Preservation
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.CreatureTower.Covering
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.PointKept.Keeps
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.SuppliedRates.Avoiding
import TopologyByExample.Forcing.SuppliedRates.Splitting

/-!
# The measured profile from tests with values

The tests serve two purposes. They keep the splitting number small in the last model and
preserve avoidance of narrow slaloms throughout the iteration. The second conclusion is
enough for the splitting tasks, both for coding subsets of the uncountable `Q`-set and for
avoiding thin sets. It allows measured trees at other stages of the iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MeasuredModel

open TransitiveModel ProperIteration CreatureModel CreatureQSet PartitionForcing
open UniverseProfile SuppliedRates

variable {M : CTM.{u}} {U : ZFSet.{u} → Set ℕ} {ι r b : ZFSet.{u}} {D : Params M.carrier}
  {F : SplittingPoset M} {S T : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- The guard for measured splitting tasks is narrow. Hence all initial segments validate
these tasks, including those following stages of measured trees. -/
theorem SlottedStages.valid (hS : SlottedStages F S) (hAll : AllPic S)
    (hB : Slots.Ground M.carrier ι r U) (hD : IsMeasured M U D) (hF : F.E = fullDescribed D)
    {β : ZFSet.{u}} (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hG : IsGeneric (csIterPoset M S hβ) G) : D.Valid (M.extend _ hG).carrier := by
  have h1 := iter_aleph1 hAll.proper hβ hG
  refine .of_narrow h1 hD.labels (PointKept.narrow_fix hD) ?_
  rw [hD.functions]
  exact avoiding_of_suppliedR hB.toIsBase h1 (hS.suppliedR hAll hB hD hF hβ hG)

/-- Arbitrarily late Laver stages give Borel's conjecture. Using unbounded reals
and preserving interval tests instead keeps the bounding number small. In both cases
the iteration produces a hitting family without a small hitting subfamily. -/
theorem SlottedStages.holds {hb : b ∈ M.carrier} (hS : SlottedStages F (F.withSplitting hb T))
    (hAll : AllPic (F.withSplitting hb T))
    (hSm : (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)).P ⊆ Small M.carrier)
    {bc : Bool} (hL : bc = true → LaverStages (F.withSplitting hb T))
    (hU : bc = false → Cofinally (F.withSplitting hb T) AddsUnbounded)
    (hr : bc = false → Supplies T fun N Q ↦ RowHitting.RowPreserving N.carrier Q)
    (hGCH : GCHIn M.carrier) (hBk : IsBookkeeping M b)
    (hB : Slots.Ground M.carrier ι r U) (hD : IsMeasured M U D) (hF : F.E = fullDescribed D)
    (hx : F.x = functions M.carrier U) (hw : F.s' = D.guardWidth)
    (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) G)
    {sh : Bool} (ht : sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) :
    (withQSet true bc true false true bc false sh).Holds (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      ¬ SmallHittingSubfamiliesIn (M.extend _ hG).carrier := by
  have hCH := gchIn_implies_chIn hGCH
  have hA (β) (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) K
      (hK : IsGeneric (csIterPoset M (F.withSplitting hb T) hβ) K) :
      CreatureQSet.Avoiding (M.extend _ hK).carrier F.s' F.x := by
    rw [hw, hx, ← hD.functions]
    exact (hS.valid hAll hB hD hF hβ hK).avoiding
  have hn := hAll.not_smallHittingSubfamiliesIn hCH hG (ar_labels D)
    (F.cofinally_avoidsThin_of_valid hb hBk hF fun _ _ _ hK ↦ hS.valid hAll hB hD hF _ hK)
  cases bc
  · have hd := hAll.not_dominating hCH hG (hU rfl)
    obtain ⟨hQ, hcov, hm, hbnd, hs, hc, -⟩ := F.last_model_of_rows hb hAll hSm hA
      (fun _ _ _ ↦ (hr rfl).mono fun _ _ h ↦ RowHitting.RowPreservingFor.on (h _))
      hGCH hBk.1 hBk.2 hG
    have hf := Bool.false_ne_true
    exact ⟨(InvariantValues.of_large (iff_of_true rfl hs) (iff_of_false hf (not_not_intro hbnd))
      (iff_of_false hf (not_not_intro hcov)) (iff_of_true rfl hm) hd
      (not_borelIn_of_boundingNumberEqAleph1In hbnd)).holds_withQSet hc hQ
        (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hbnd) ht, hc, hn⟩
  have hbd := hAll.not_bounding hCH hG fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, h⟩ := hL rfl α hα
    exact ⟨β, hβ, hαβ, fun _ K hK ↦ h K hK ▸ addsDominating_laver⟩
  obtain ⟨hQ, hcov, hc, -⟩ := F.last_model_of_avoiding hb hAll hSm hA hGCH hBk.1 hBk.2 hG
    fun h ↦ hbd (chIn_implies_boundingNumberEqAleph1In h)
  have hs : SplittingNumberEqAleph1In (M.extend _ hG).carrier :=
    splittingNumberEqAleph1In_of_suppliedR hB.toIsBase
      (subset_genericExtension _ hG.one_mem) (iter_aleph1 hAll.proper _ hG)
      (hS.suppliedR hAll hB hD hF _ hG)
  have hBo := hS.borelIn hAll (hL rfl) hCH hD hF hG
  exact ⟨(InvariantValues.of_laver hs hbd hBo).holds_withQSet hc hQ
    (CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov) ht, hc, hn⟩

end TopologyByExample.Forcing.MeasuredModel
