/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Start.Borel
public import TopologyByExample.Forcing.Capture.Frame.Events.Borel
import TopologyByExample.Forcing.Capture.Frame.Start.Positive
import TopologyByExample.Forcing.Capture.Frame.Events.Agreement
import TopologyByExample.Forcing.Capture.Frame.Rank.Thin

/-!
# Detecting positive events at one member of a cover

An order adding no countable sets has a simple detection theorem
for every cover. A positive Borel interpretation is old. Take a
condition forcing equality to it and any member of the cover
containing that condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection

open TransitiveModel CaptureEvents CaptureTraces CaptureStart

variable {V : CTM.{u}} {Q : ForcingPoset V.carrier} {X D : ZFSet.{u}}
  {R S : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Some single index recognizes witnesses on a positive set of
tuples whenever the original event has a positive interpretation. -/
def GuideDetection (Q : ForcingPoset V.carrier) (X D : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ m ∈ ZFSet.omega.{u}, ∀ E, Borel Q X m E →
    (∃ G, ∃ hg : IsGeneric Q G,
      Positive (V.extend _ hg).carrier X m (eval (tuples V.carrier X m) E G)) →
    ∃ k ∈ D, Positive V.carrier X m
      (ZFSet.sep (fun t ↦ ∃ p ∈ Q.P, R k p ∧ CaptureEvents.Forces Q E p t)
        (tuples V.carrier X m))

/-- Detection passes to a family recognizing at least the same conditions. -/
theorem GuideDetection.mono (h : GuideDetection Q X D R)
    (hs : ∀ k ∈ D, ∀ p ∈ Q.P, R k p → S k p) : GuideDetection Q X D S := by
  intro m hm E he hp
  obtain ⟨k, hk, hh⟩ := h _ hm _ he hp
  refine ⟨_, hk, positive_mono hh fun t ht ↦ ?_⟩
  obtain ⟨ht, p, hp, hr, hf⟩ := ZFSet.mem_sep.mp ht
  exact ZFSet.mem_sep.mpr ⟨ht, _, hp, hs _ hk _ hp hr, hf⟩

/-- If the forcing adds no countable subsets of old sets, any cover
of the conditions suffices to detect positive Borel events. -/
theorem GuideDetection.of_fixed (hx : X ∈ V.carrier)
    (h : ∀ G, ∀ hg : IsGeneric Q G, FixedCounts V.carrier (V.extend _ hg).carrier)
    (hc : ∀ p ∈ Q.P, ∃ k ∈ D, R k p) : GuideDetection Q X D R := by
  rintro m hm E he ⟨G, hg, hp⟩
  have hv := h _ hg
  have hm' := trans (omega_mem (M := V.carrier)) hm
  have ht := tuples_mem _ hx _ hm'
  let A := eval (tuples V.carrier X m) E G
  have hA : A ∈ V.carrier := by
    have hb := ((borel_iff hx hm).mp he).2 _ hg
    rw [hv.borel_eq hx hm] at hb
    exact trans (borel_mem _ hx _ hm') hb
  have hs := const_code Q hA (show A ⊆ tuples V.carrier X m from ZFSet.sep_subset)
  obtain ⟨p, hpg, hh⟩ := same_of_eq ht he.toCode hs hg (by
    ext t
    rw [hs.eval_iff, happens_const hg.toIsFilter])
  have hq := hg.subset hpg
  obtain ⟨k, hk, hr⟩ := hc _ hq
  refine ⟨_, hk, ?_⟩
  rintro B hb hb' ⟨a, ha, hi⟩
  obtain ⟨t, ht, hd, hav, ht'⟩ := hp _ (hv.sub hb) hb' ⟨_, hv.sub ha, hi⟩
  rw [tuples_ext hv.sub hx hm] at ht
  exact ⟨_, ht, hd, hav, ZFSet.mem_sep.mpr ⟨ht, _, hq, hr,
    (hh.forces ht).mpr (hs.forces (ZFSet.pair_mem_prod.mpr ⟨hq, ht'⟩))⟩⟩

/-- A countable subcover suffices even for forcings adding new reals. -/
theorem GuideDetection.of_countable_subcover (hx : X ∈ V.carrier)
    (hr : Definable2 V.carrier R) {A : ZFSet.{u}} (ha : A ∈ V.carrier) (had : A ⊆ D)
    (hc : IsCountableIn V.carrier A) (h : ∀ p ∈ Q.P, ∃ k ∈ A, R k p) :
    GuideDetection Q X D R := by
  rintro m hm E he ⟨G, hg, hp⟩
  by_contra hn
  let P k t := ∃ p ∈ Q.P, R k p ∧ CaptureEvents.Forces Q E p t
  have hd : Definable2 V.carrier P := by
    have hQ := Q.P_mem
    have hE := he.mem
    unfold P
    zfdef [hr, def_forces Q]
  obtain ⟨B, hb, hs, ⟨a, ha, hi⟩, ht⟩ := CaptureRank.thin_union hx (trans omega_mem hm)
    ha hc hd fun k hk ↦ CaptureRank.thin_iff.mpr fun h ↦ hn ⟨_, had hk, h⟩
  have hv : V.carrier ⊆ (V.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  obtain ⟨t, ht', he', hav, hh⟩ := hp _ (hv hb) hs ⟨_, hv ha, hi⟩
  rw [tuples_ext hv hx hm] at ht'
  obtain ⟨p, hp, hw⟩ := he.toCode.eval_iff.mp hh
  obtain ⟨k, hk, hrk⟩ := h _ (hg.subset hp)
  exact ht _ ht' he' hav ⟨_, hk, _, hg.subset hp, hrk, he.toCode.forces hw⟩

end TopologyByExample.Forcing.CaptureProjection
