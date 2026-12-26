/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.ReflectQuotient
public import TopologyByExample.Forcing.Capture.Localize.Words.Bounds

/-!
# Uniform reflection from a quotient

If a quotient condition forces the indicated implications,
one condition in the prefix generic suffices to reflect them to
ground forcing relations. The target of each implication is an event
on the prefix, so the conclusion uses the restricted condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStep

open TransitiveModel CaptureTraces CaptureFrame CaptureBorel CaptureLists
open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureSucc
open PartitionForcing
open Capture.Trace (Alphabet Budget)
open CaptureVertices (def_app app_mem graph)

open CaptureWords

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {X H E D F m t i j f p s : ZFSet.{u}} {G : Set ZFSet.{u}}
  {I : C.Iter f i} {J : C.Iter f j} {π : ZFSet.{u} → ZFSet.{u}}

/-- Reflect all the comparisons on one matching condition. This uses only
a presentation of the quotient and works over an arbitrary interval. -/
theorem reflect (hi : i ⊆ j) (hG : IsGeneric I.poset G)
    {Q : ForcingPoset (M.extend _ hG).carrier} (d : DenseMap (J.quotient I hG) Q π)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (ht : t ∈ tuples M.carrier X m)
    (hh : H ∈ M.carrier) (hd : D ∈ M.carrier)
    (he : Names J.poset X m H E) (hf : Names I.poset X m H F)
    (hp : Follows J i s G p)
    (h : ∀ K, IsGeneric Q K → π p ∈ K →
      ∀ a ∈ H, a ∉ D → Happens (apply E a) (d.inverse K) t → Happens (apply F a) G t) :
    ∃ r, Follows J i s G r ∧ Safe I J H E F D t r := by
  let Good q := J.poset.Le q p → ∀ a ∈ H, a ∉ D → At (apply E a) q t →
    ¬ Refutes I.poset (apply F a) (restrict q i) t
  have hp' := J.mem_iff.mp hp.mem
  have hv := hp'.mem
  have hi' := I.mem
  have ht' := trans (tuples_mem _ hx _ (trans omega_mem hm)) ht
  have he' := he.mem
  have hf' := hf.mem
  have hdef : Definable1 M.carrier Good := by
    unfold Good
    zfdef [definable_le J.poset, def_refutes I.poset, def_at, def_app, app_mem]
  have hgood : ∀ q ∈ (J.quotient I hG).P, Good q := by
    intro q hq' hl a ha had hat hr
    have hu := ((J.mem_quotient I hG).mp hq').2
    obtain ⟨K, hK, hk⟩ := exists_generic (M.extend _ hG) Q (d.mem _ hq')
    have hA := J.from_quotient I hi hG (d.inverse_generic hK)
    have hqa : q ∈ d.inverse K := ⟨hq', hk⟩
    have hpk := hA.upward hqa hl.mem_right hl
    exact hr.false (hf.borel _ ha).toCode hG.toIsFilter hu (h K hK hpk.2 a ha had ⟨_, hqa, hat⟩)
  obtain ⟨u, hu, hu'⟩ := J.reflect_quotient I hG hdef hgood
  obtain ⟨w, hw, hwu, hwp⟩ := hG.directed hu hp.cut
  have hw' := I.mem_iff.mp (hG.subset hw)
  have hsp := J.splice_le I hi hp' hwp
  refine ⟨_, ⟨hsp.mem_left, ?_, ?_⟩, fun a ha had q hq hl hat ↦ ?_⟩
  · rw [splice_cut hw']
    exact hw
  · rw [Matches, ← guide_restrict, splice_tail hw', guide_restrict]
    exact hp.match_guide
  have hle := J.cut_le I hl
  rw [splice_cut hw'] at hle
  by_contra hn
  obtain ⟨v, hv, hvq, hr⟩ := refute_of_not hn
  have hsp' := J.splice_le I hi (J.mem_iff.mp hq) hvq
  refine hu' _ hsp'.mem_left ?_ (hsp'.trans (hl.trans hsp)) a ha had
    ((he.borel _ ha).down hsp' hat) ?_
  · rw [splice_cut (I.mem_iff.mp hv)]
    exact hvq.trans (hle.trans hwu)
  rw [splice_cut (I.mem_iff.mp hv)]
  exact hr

end TopologyByExample.Forcing.CaptureStep
