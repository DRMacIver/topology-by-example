/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Lower
public import TopologyByExample.Forcing.FanGuides.Perfect
public import TopologyByExample.Forcing.LadderRows.TwoIterands
public import TopologyByExample.Forcing.ConvergenceModels.Iterations
import TopologyByExample.Forcing.BoundedQSet.Iterate
import TopologyByExample.Forcing.FanGuides.Size
import TopologyByExample.Forcing.MixedRows.Construction
import TopologyByExample.Forcing.PartitionPromise.Decisive
import TopologyByExample.Forcing.PartitionPromise.Rows
import TopologyByExample.Forcing.ProperPreservation.TotallyProper
import TopologyByExample.Forcing.Sacks.ThinTrees
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Guided prediction in an iteration with ladder uniformisation

Use diamond twice. The ladder index set is chosen where all bits are present. A correct
prediction of a guide omits a bit, so at the predicted model height every ladder iterand
keeps guides. Perfect tree iterands preserve them at all heights. Both kinds of iterands
also preserve indexed rows and satisfy the slalom property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PartitionPromise ProperIteration ProperPreservation
  LadderPoset MixedRows
open _root_.TopologyByExample.Forcing.SplittingColumns

variable {M : CTM.{u}} {A : CSIterSpec M (aleph2In M.carrier)} {Q : ForcingPoset M.carrier}
  {G : Set ZFSet.{u}} {E L d p : ZFSet.{u}}

/-- Both perfect tree orders are finitely decisive. -/
theorem PerfectStep.decisive (h : PerfectStep M Q) : FinitelyDecisive M.carrier Q := by
  rcases h with rfl | rfl
  · exact promisePoset_finitelyDecisive
  · exact finitelyDecisive_sacksPoset

/-- Both perfect tree orders are large enough to encode all finite words. -/
theorem PerfectStep.words (h : PerfectStep M Q) :
    HasInjectionIn M.carrier (finSeqs (aleph1In M.carrier)) Q.P := by
  rcases h with rfl | rfl
  · exact words_inject_promise
  · exact words_inject_sacks

/-- The guide at a height outside the ladder index set is kept at every stage. -/
theorem keep_mixed {D γ Λ δ : ZFSet.{u}} (S : System M.carrier E L)
    (hA : Supplies A PerfectStep) (hprop : CSIterAllProper M (S.mixedTwo true A A))
    (hδ : δ ∉ E) (h : Growth M.carrier (aleph1In M.carrier) D γ Λ) :
    IterandsKeepAt (S.mixedTwo true A A) (aleph1In M.carrier) (finSubsetsIn M.carrier D)
      (markSet (aleph1In M.carrier) γ) (widthSet M.carrier (aleph1In M.carrier) D γ Λ) δ := by
  let a := aleph1In M.carrier
  let B := finSubsetsIn M.carrier D
  let W := widthSet M.carrier a D γ Λ
  let Φ (N : CTM.{u}) (P : ForcingPoset N.carrier) := aleph1In N.carrier = a →
    Widths N.carrier a B (markSet a γ) W → KeepsAtHeight N P a B (markSet a γ) W δ
  have ha : Supplies A Φ := by
    refine hA.mono fun N Q' hQ he hW ↦ ?_
    obtain ⟨hk, hω⟩ := hQ.keep hW
    exact keepsAtHeight_of_keepsGuides δ hW hk hω (he ▸ hQ.words)
  have hl : Supplies (S.spec A.κ_mem A.κ_ord) Φ := by
    refine S.supplies A.κ_mem A.κ_ord fun N hMN he hW ↦ ?_
    have h' := keepsAtHeight_ladder hW (S.up hMN he) hδ
    rwa [he] at h'
  intro ξ hξ K hK
  have hV : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hW := (h.up hV).widths
  rw [h.widthSet_eq hV, fins_eq hV h.range] at hW
  exact alternate_stage (supplies_limitMix ha ha) (supplies_limitSuccMix hl hl) hξ hK
    (iter_aleph1 hprop (ZFSet.mem_insert_of_mem _ hξ) hK) hW

/-- The final model has a guided predictor and small testing families. -/
theorem guidedIn_mixed (S : System M.carrier E L) (hA : Supplies A PerfectStep)
    (hd : DiamondTable M.carrier d p) (hE : ∀ δ ∈ E, apply d δ = δ) (hc : CHIn M.carrier)
    (hAll : CHStages (S.mixedTwo true A A))
    (hG : IsGeneric (csIterPoset M (S.mixedTwo true A A) (ZFSet.mem_insert _ _)) G) :
    GuidedIn (M.extend _ hG).carrier ∧ SmallTestsIn (M.extend _ hG).carrier := by
  let C := S.spec A.κ_mem A.κ_ord
  have ht : TotalStages (limitSuccMix C C) :=
    supplies_limitSuccMix (S.supplies_totallyProper _ _) (S.supplies_totallyProper _ _)
  have hsl : Slalom M.carrier (M.extend _ hG).carrier :=
    BoundedQSet.slalom_iteration_of_proper hAll.proper (fun γ hγ K hK H hH ↦ ht.mixed_stage
      (Φ := fun N Q ↦ ∀ H (hH : IsGeneric Q H), Slalom N.carrier (N.extend Q hH).carrier)
      (hA.mono fun _ _ h _ hH ↦ h.decisive.slalom hH)
      (fun _ _ h _ hH ↦ slalom_of_totallyProper h hH) hγ hK H hH) _ (ZFSet.mem_insert _ _) G hG
  refine ⟨guidedIn_of_keeps hAll.proper hd (fun hne ↦ keep_mixed S hA hAll.proper
    fun hδ ↦ hne (hE _ hδ)) hc hG hsl, smallTestsIn_of_chStages hAll ?_ hG⟩
  intro γ hγ K hK
  exact ht.mixed_stage (Φ := fun N Q ↦ IndexedRows.RowPreserving N.carrier Q)
    (hA.mono fun _ _ h ↦
      IndexedRows.rowPreserving_of_meetsTraces (meetsTraces_of_finitelyDecisive h.decisive))
    (fun _ _ h ↦ IndexedRows.rowPreserving_of_totallyProper h) hγ hK

assert_standard_axioms guidedIn_mixed

end TopologyByExample.Forcing.FanIteration
