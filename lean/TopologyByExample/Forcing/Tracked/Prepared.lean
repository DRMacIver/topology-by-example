/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Joint
public import TopologyByExample.Forcing.Tracked.Ultra
public import TopologyByExample.Forcing.Tracked.Persists
public import TopologyByExample.Forcing.CompactChains.Order
import TopologyByExample.Forcing.Tracked.TrackFree
import TopologyByExample.Forcing.Tracked.Descend.Result
import TopologyByExample.Forcing.Tracked.Closed

/-!
# The jointly prepared point stage

Transfer along the coding of the preparatory forcing. Its countable
closure keeps the assumptions on the tracked space and the ultrafilter
list. When there is still no free sequence, a section property
in that extension gives the simultaneous closure required for the
second forcing. Tracks suffice for this property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel TreePoset FarRelationRows CompactPoints

open CompactPoints.Cells

variable {T : Space.{u}} {N : CTM.{u}} {Q : ForcingPoset N.carrier} {H : Set ZFSet.{u}}

/-- Transfer a proof of the product section property in the preparatory
extension to jointly prepared levels for any coded copy of the order. -/
theorem prepared_of_reaches (A : Preparation Q) (hCH : CHIn N.carrier) (hT : T.Good N.carrier)
    (hc : T.Close N.carrier) (hH : IsGeneric Q H) (hn : NoFree (N.extend Q hH).carrier A.R)
    (h : ∀ G (hG : IsGeneric A.start.poset G), IsCountablyClosedIn N.carrier A.start.poset →
      let V := (N.extend _ hG).carrier
      T.Close V → PointList V A.R A.k → NoFree V A.R → A.z ∈ V → IsUltra V (· ∈ A.z) →
        T.Good V ∧ ReachesUltra V T A.R A.k A.z) :
    ∃ k I, Prepared (N.extend Q hH).carrier A.R k I ∧
      Joint (N.extend Q hH).carrier T A.R k I := by
  obtain ⟨H', hH', he⟩ := A.copy.exists_extend hH
  have key {U U' : Set ZFSet.{u}} [TransitiveModel U] [TransitiveModel U'] (e : U = U')
      (h : NoFree U A.R → ∃ k I, Prepared U A.R k I ∧ Joint U T A.R k I) :
      NoFree U' A.R → ∃ k I, Prepared U' A.R k I ∧ Joint U' T A.R k I := e ▸ h
  refine key he (fun hn' ↦ ?_) hn
  have hP := descend_isCountablyClosed A.start.points A.start.mem A.start.ultra A.start.noFree
  have hw : realsIn (N.extend _ hH').carrier = realsIn N.carrier :=
    countablyClosed_powersetIn_omega_eq N _ hP hH'
  have hc' := close_of_closed hT hc hP hH'
  have hz := subset_genericExtension _ hH'.one_mem A.start.mem
  obtain ⟨hT', hu⟩ := h _ hH' hP hc' (PointList.extend A.start.points hP hH') hn' hz
    (isUltra_iff hw A.start.ultra)
  exact ⟨A.k, exists_joint hCH A.start.points A.start.mem A.start.ultra A.start.away
    A.start.noFree hH' hT hT' hc' hn' hu⟩

/-- The preparatory forcing supplies jointly prepared levels if the free
sequence is still absent. -/
theorem prepared_joint (A : Preparation Q) (hCH : CHIn N.carrier) (hT : T.Good N.carrier)
    (hc : T.Close N.carrier) (hl : T.Persists N.carrier) (hH : IsGeneric Q H)
    (hn : NoFree (N.extend Q hH).carrier A.R) :
    ∃ k I, Prepared (N.extend Q hH).carrier A.R k I ∧
      Joint (N.extend Q hH).carrier T A.R k I := by
  refine prepared_of_reaches A hCH hT hc hH hn fun G hG hp hc' K hF hz hu ↦ ?_
  have ht := hl.of_closed hp hG
  exact ⟨ht.toGood, reachesUltra ht hc' K hF hz hu⟩

end TopologyByExample.Forcing.Tracked
