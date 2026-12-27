/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Start.Positive
public import TopologyByExample.Forcing.Capture.Iteration.Projection.Maps
public import TopologyByExample.Forcing.Capture.Iteration.Projection.PositivePattern
public import TopologyByExample.Forcing.Capture.Localize.Transport.Descent
public import TopologyByExample.Forcing.Capture.Iteration.Wide.Accurate

/-!
# Trace orders and positive tests after a disjoint suffix

For a prefix chosen in a shorter preparation the old trace orders stay
ccc after adjoining the remaining pattern. A single pattern preserving
positivity gives positive possibilities in the corresponding prefix
whenever the suffix agrees with it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection

open TransitiveModel CaptureVertices CaptureTraces CaptureEvents CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureLocate CaptureRank CaptureWide CaptureStart

variable {M N : CTM.{u}} {C : Plan M.carrier true} {H : Set ZFSet.{u}}
  {i δ f X m E u : ZFSet.{u}} {I : C.Iter f i} {K : C.Iter f δ}

/-- The prefix has ccc trace orders even after the remaining generic pattern. -/
def TraceStable (I : C.Iter f i) (X : ZFSet.{u}) : Prop :=
  ∀ H, ∀ hH : IsGeneric (C.sys.tail I.mem) H, ∀ G,
    ∀ hG : IsGeneric (I.poset.lift (subset_genericExtension _ hH.one_mem) :
      ForcingPoset (M.extend _ hH).carrier) G, TraceCCC ((M.extend _ hH).extend _ hG).carrier X

/-- Change between two closed extensions of a common ground. The poset and
the vertices come from that ground. -/
theorem traceCCC_between {L : CTM.{u}} (h : ClosedOver N M) (ht : ClosedOver N L)
    (hs : M.carrier ⊆ L.carrier) (P : ForcingPoset N.carrier) {Q : ForcingPoset M.carrier}
    (he : Q = P.lift h.fixed.sub) (hc : HasCCC M.carrier Q) (hx : X ∈ N.carrier)
    (hp : ∀ G, ∀ hG : IsGeneric Q G, TraceCCC (M.extend _ hG).carrier X) :
    ∀ G, ∀ hG : IsGeneric (Q.lift hs) G, TraceCCC (L.extend _ hG).carrier X := by
  subst Q
  intro G hG
  have hc' := down_ccc h.fixed hc
  have hg : IsGeneric (P.lift h.fixed.sub) G := IsGeneric.of_lift hG
  have h₁ := h.fixed_after hc' hg
  have h₂ := ht.after hc' hG
  have hx' : X ∈ (N.extend _ (IsGeneric.of_lift hg)).carrier :=
    subset_genericExtension _ (IsGeneric.of_lift hg).one_mem hx
  exact h₂.toFixedCounts.traceCCC hx' (CaptureTransport.ccc_down h₁ hx' (hp _ hg)) h₂.thin

/-- A closed presentation of the prefix containing the vertex set suffices. -/
theorem traceStable_of_closed (h : ClosedOver N M) (P : ForcingPoset N.carrier)
    (he : I.poset = P.lift h.fixed.sub)
    (ht : ∀ H, ∀ hH : IsGeneric (C.sys.tail I.mem) H, ClosedOver N (M.extend _ hH))
    (hc : HasCCC M.carrier I.poset) (hx : X ∈ N.carrier)
    (hp : ∀ G, ∀ hG : IsGeneric I.poset G, TraceCCC (M.extend _ hG).carrier X) :
    TraceStable I X :=
  fun _ hH ↦ traceCCC_between h (ht _ hH) (subset_genericExtension _ hH.one_mem) P he hc hx hp

/-- A matching pattern precludes a thin set of possible answers at the prefix.
The countable support used in this argument is for just this one test. -/
theorem PositiveOn.portion (h : PositiveOn K X m E u)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (he : Code K.poset (tuples M.carrier X m) E) (hs : Safe I)
    (hH : IsGeneric (C.sys.tail I.mem) H) (ha : Agree u (System.total hH)) :
    ¬ Thin (M.extend _ hH).carrier X m fun t ↦ ∃ p ∈ I.poset.P,
      At (portion I.poset H (tuples M.carrier X m)
        (projected K i (tuples M.carrier X m) E)) p t := by
  intro hthin
  obtain ⟨D, hd, hdx, hc, hh⟩ := thin_down (hs.prepared.fixed hH) hx hm hthin
  have hmv := trans (omega_mem (M := M.carrier)) hm
  have ht := tuples_mem _ hx _ hmv
  have hp := I.poset.P_mem
  have hr := projected_mem K ht _ I.mem _ he.mem
  have hdef : Definable1 M.carrier fun w ↦ ∀ p ∈ I.poset.P,
      ∀ t ∈ tuples M.carrier X m, Distinct m t → CaptureVertices.Avoids m t D →
        ¬ At (projected K i (tuples M.carrier X m) E) (ZFSet.pair p w) t := by
    zfdef [definable_distinct, definable_avoids, def_at]
  obtain ⟨v, hv, hb⟩ := eventually_below hH hdef fun w hw p hp t ht hdis hav hAt ↦
    hh _ ht hdis hav ⟨_, hp, at_portion.mpr ⟨hp, ht, _, hw, hAt⟩⟩
  have hv' := hH.subset hv
  apply h _ (System.mem_poset.mp hv').1 (fun _ _ _ hk hk' ↦
    ha _ _ _ hk (System.sub_total hH hv hk'))
  refine ⟨_, hd, hdx, hc, fun t ht hdis hav h ↦ ?_⟩
  obtain ⟨p, hp, ha, hf⟩ := h
  obtain ⟨w, hw, hle, hAt⟩ := project_at I he ht hv' hp ha hf
  exact hb _ hw hle _ (I.mem_iff.mpr ((K.mem_iff.mp hp).cut I.mem)) _ ht hdis hav hAt

end TopologyByExample.Forcing.CaptureProjection
