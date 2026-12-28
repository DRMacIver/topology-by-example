/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Words.AtTuple
public import TopologyByExample.Forcing.Capture.Localize.Words.Segments
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Propagation of ordinary localization through a guided interval

Choose a pattern extending the suffix guide of the given condition.
The exact discrepancy witness has empty prefix, so it can be combined
with a condition capturing the projected word. This gives a dense
set of conditions capturing the original word at each fixed tuple.
No chain condition on the pattern order is required.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWords

open TransitiveModel CaptureTraces CaptureEvents CaptureIteration CaptureIteration.Plan
open CapturePatterns PartitionForcing CaptureStart
open CaptureLists (Names)
open Capture.Trace (Alphabet Budget)

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {X Y H E i j m f p t : ZFSet.{u}} {c : ℕ → ℕ}
  {I : C.Iter f i} {J : C.Iter f j}

/-- Extend the guide of any condition to a generic pattern over the lower cut. -/
theorem matching_pattern (hs : I.Stable) (hp : p ∈ J.poset.P) :
    ∃ N : CTM.{u}, FixedCounts M.carrier N.carrier ∧ ∃ s ∈ N.carrier,
      C.Pattern i s ∧ Matches i j s p C.indices := by
  have htail := System.mono (sdiff_mem C.sys.coords I.mem)
    (interval_sub (fun _ h ↦ h : i ⊆ i) J.sub) ((J.mem_iff.mp hp).suffix J.mem I.mem)
  obtain ⟨K, hk, hpk⟩ := exists_generic M (C.sys.tail I.mem) htail
  exact ⟨M.extend _ hk, (hs _ hk).1, _, System.total_mem hk,
    pattern_of_generic hk, System.sub_total hk hpk⟩

/-- The upper forcing densely admits a ground bound at any given tuple. -/
theorem Strong.capture (h : Strong I J X) (hi : i ⊆ j)
    (hp : HasProjection I J X) (hs : I.Stable) (hl : PrefixLocalizes I)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (hc : Budget M.carrier c)
    (ha : Alphabet M.carrier Y H) (he : Names J.poset X m H E)
    (ht : t ∈ tuples M.carrier X m) (hpm : p ∈ J.poset.P) :
    ∃ L, Slim M.carrier Y c L ∧ ∃ r, J.poset.Le r p ∧ Captures J Y H E t L r := by
  have hv := J.mem_iff.mp hpm
  obtain ⟨N, hn, s, hsm, hpat, hw'⟩ := matching_pattern hs hpm
  obtain ⟨F, hf⟩ := hp N.carrier hn _ hsm hpat _ hm _ _ ha _ he
  obtain ⟨w, hw, hwc⟩ := hc.root
  obtain ⟨L, hl', hL⟩ := h N.carrier hn _ hsm hpat _ hm _ hw _ _ ha _ he _ hf
  obtain ⟨q, hq, hq', hsq, hsafe⟩ := hL _ ht
  obtain ⟨A, hA, u, hu, hu'⟩ := hl.capture hx hm hw ha hf.names ht
    (I.mem_iff.mpr (hv.cut I.mem))
  have huq : I.poset.Le u (restrict q i) := by
    rw [hq']
    exact I.poset.le_one _ hu.mem_left
  obtain ⟨r, hr, hrq, hru, -⟩ := J.meet_over I hi hv (J.mem_iff.mp hq) hu huq
    (hw'.agree hsq hpat.fn)
  obtain ⟨D, hd, hD⟩ := merge_pair ha.values hl' hA hw hwc
  rw [← hru] at hu'
  exact ⟨_, hd, _, hr, (hu'.of_safe (hsafe.mono hrq)).enlarge hD⟩

/-- Every upper generic meets the dense set of captures. The resulting list
can depend on the generic and the tuple. -/
theorem Strong.pointwise (h : Strong I J X) (hi : i ⊆ j) (hp : HasProjection I J X)
    (hs : I.Stable) (hl : PrefixLocalizes I) (hc : HasCCC M.carrier J.poset)
    (hx : X ∈ M.carrier) : Pointwise J X := by
  intro G hg m hm c hw Y H ha F hf t ht
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have ht' := ht
  rw [tuples_ext hv hx hm] at ht'
  obtain ⟨E, he, he'⟩ := CaptureRead.names hc hg hx hm ha hf
  obtain ⟨γ, hγ⟩ := hw.code
  have hd : Definable1 M.carrier fun q ↦
      ∃ L ∈ slaloms M.carrier Y c, Captures J Y H E t L q := by
    have htv := trans (tuples_mem _ hx _ (trans omega_mem hm)) ht'
    have hS := slaloms_mem ha.values hγ
    zfdef [def_captures J ha.values ha.mem he.mem]
  obtain ⟨q, hq, ⟨L, hL, hcap⟩, -⟩ := hg.meets_definable_denseBelow hg.one_mem hd
    fun p hpm _ ↦ by
      obtain ⟨L, hL, r, hr, hr'⟩ := h.capture hi hp hs hl hx hm hw ha he ht' hpm
      exact ⟨_, hr.mem_left, hr, _, (mem_slaloms ha.values).mpr hL, hr'⟩
  refine ⟨_, (mem_slaloms ha.values).mp hL, (hcap.truth ha he hg hq).mono fun n hn ↦ ?_⟩
  have htn := pair_apply_mem_of_isFunc (hf.value (hv ha.values) ht) (zfNat_mem_omega n)
  have ha' := hf.allowed _ ht htn
  exact hn _ ha' ((he' _ ha' _ ht').mpr htn)

/-- With wide guides, soundness supplies stability. Thus a single ordinary
localization assumption at the initial cut suffices throughout the interval. -/
theorem segments_of_seed {C : Plan M.carrier true} {I : C.Iter f i} {J : C.Iter f j}
    (B : LocalizationHypotheses J i X) (hx : X ∈ M.carrier) (hl : PrefixLocalizes I)
    (step : ∀ k, ∀ K : C.Iter f (insert k k), i ⊆ k → insert k k ⊆ j →
      CaptureStep.LocalEstimate K X) :
    SegmentsFrom J i X := by
  refine segments_of_local B hx step fun k K hik hk ih ↦ ?_
  have BK := B.cut K (J.ord.isTransitive _ hk)
  have hs := (BK.sound.cut hik).stable rfl I
  have hh := (ih _ I (fun _ ha ↦ ha) hik).pointwise hik
    (projection BK I (fun _ ha ↦ ha) hik hx) hs hl (BK.sound.ccc K) hx
  exact hh.prefixLocalizes hx

end TopologyByExample.Forcing.CaptureWords
