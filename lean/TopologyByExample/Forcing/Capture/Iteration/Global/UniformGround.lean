/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Global.Eventual
public import TopologyByExample.Forcing.Capture.Iteration.Global.Uniform
import TopologyByExample.Forcing.Capture.Localize.Lists.Interpret

/-!
# A simultaneous ground slalom for every generic

Suppose that in each extension a single old list tracks an entire
family of words. Every condition in that generic can be strengthened
at each tuple to force a tail bound with a fixed threshold. This is a
first-order requirement on the condition and the old list. The chain
condition now gives one list for the name, valid in every extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWords

open TransitiveModel CaptureTraces CaptureEvents CaptureLists CapturePatterns
open CaptureIteration CaptureIteration.Plan PartitionForcing
open Capture.Trace (Alphabet Budget)
open CaptureVertices (def_app app_mem)
open Filter (atTop)

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {X Y H E D t m f j : ZFSet.{u}} {J : C.Iter f j} {G : Set ZFSet.{u}}

/-- An eventual bound in one generic holds above a fixed threshold
on a cone belonging to that generic. -/
theorem Captures.of_eventually (hg : IsGeneric J.poset G)
    (ha : Alphabet M.carrier Y H) (he : E ∈ M.carrier)
    (ht : t ∈ M.carrier) (hd : D ∈ M.carrier)
    (h : ∀ᶠ n in atTop, ∀ y, ZFSet.pair (zfNat n) y ∈ H →
      Happens (apply E (ZFSet.pair (zfNat n) y)) G t → ZFSet.pair (zfNat n) y ∈ D) :
    ∃ p ∈ G, Captures J Y H E t D p := by
  obtain ⟨k, hk⟩ := Filter.eventually_atTop.mp h
  let R p := ∀ n ∈ ZFSet.omega.{u}, zfNat k ⊆ n →
    ∀ y ∈ Y, ZFSet.pair n y ∈ H → At (apply E (ZFSet.pair n y)) p t → ZFSet.pair n y ∈ D
  have hr : Definable1 M.carrier R := by
    have hv := trans (omega_mem (M := M.carrier)) (zfNat_mem_omega k)
    have hh := ha.mem
    have hy := ha.values
    unfold R
    zfdef [def_at, def_app, app_mem]
  obtain ⟨p, hp, hp'⟩ := eventually_below hg hr fun q hq n hn hkn y _ hy hat ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact hk _ (zfNat_subset_iff.mp hkn) _ hy ⟨_, hq, hat⟩
  exact ⟨_, hp, _, zfNat_mem_omega k, fun n hn hkn y hy ha q hq hqp ↦
    hp' _ hq hqp _ hn hkn y hy ha⟩

/-- A simultaneous list in the ground model for each generic suffices
to give one list for the name itself. -/
theorem Global.of_ground (hc : HasCCC M.carrier J.poset) (hx : X ∈ M.carrier)
    (h : ∀ G, ∀ hg : IsGeneric J.poset G, ∀ m ∈ ZFSet.omega.{u}, ∀ c, Budget M.carrier c →
      ∀ Y H, Alphabet M.carrier Y H → ∀ F, Words (M.extend _ hg).carrier X m Y H F →
        ∃ L, Slim M.carrier Y c L ∧ Tracks (tuples (M.extend _ hg).carrier X m) F L) :
    Global J X := by
  intro m hm c hw Y H ha E he
  have ht := tuples_mem _ hx _ (trans omega_mem hm)
  obtain ⟨w, hw, hbw⟩ := hw.root
  let R L p := ∀ t ∈ tuples M.carrier X m,
    ∃ q ∈ J.poset.P, J.poset.Le q p ∧ Captures J Y H E t L q
  have hr : Definable2 M.carrier R := by
    have hp := J.poset.P_mem
    unfold R
    zfdef [definable_le J.poset, def_captures J ha.values ha.mem he.mem]
  have cover (G) (hg : IsGeneric J.poset G) :
      ∃ L, Slim M.carrier Y w L ∧ ∀ p ∈ G, R L p := by
    have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
    obtain ⟨F, hf, hh⟩ := he.words hx hm ha hg
    obtain ⟨L, hl, hL⟩ := h _ hg _ hm _ hw _ _ ha _ hf
    refine ⟨_, hl, fun p hp t ht' ↦ ?_⟩
    have ht'' : t ∈ tuples (M.extend _ hg).carrier X m := by rwa [tuples_ext hv hx hm]
    have hev : ∀ᶠ n in atTop, ∀ y, ZFSet.pair (zfNat n) y ∈ H →
        Happens (apply E (ZFSet.pair (zfNat n) y)) G t → ZFSet.pair (zfNat n) y ∈ L := by
      refine (hL _ ht'').mono fun n hn y hy he ↦ ?_
      rwa [← apply_eq_of_mem (isFunction_of_isFunc (hf.value (hv ha.values) ht''))
        ((hh _ hy _ ht').mp he)]
    obtain ⟨q, hq, hcap⟩ := Captures.of_eventually hg ha he.mem (trans ht ht') hl.mem hev
    obtain ⟨r, hr, hrp, hrq⟩ := hg.directed hp hq
    exact ⟨_, hg.subset hr, hrp, hcap.below hrq⟩
  obtain ⟨D, hd, hD⟩ := uniform_lists hc ha.values hw hbw hr cover
  refine ⟨_, hd, fun G hg t ht' ↦ ?_⟩
  obtain ⟨L, -, hl, p, hp, hp'⟩ := hD _ hg
  have hd' : Definable1 M.carrier (Captures J Y H E t D) := by
    have htv := trans ht ht'
    have hv := hd.mem
    zfdef [def_captures J ha.values ha.mem he.mem]
  obtain ⟨q, hq, hcap, -⟩ := hg.meets_definable_denseBelow hp hd' fun r hr hrp ↦ by
    obtain ⟨q, hq, hqr, hh⟩ := hp' _ hr hrp _ ht'
    exact ⟨_, hq, hqr, hh.enlarge hl⟩
  exact hcap.truth ha he hg hq

end TopologyByExample.Forcing.CaptureWords
