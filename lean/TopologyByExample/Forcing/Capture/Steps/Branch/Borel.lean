/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Rank.Frame
public import TopologyByExample.Forcing.Capture.Steps.Branch.Reports
public import TopologyByExample.Forcing.Capture.Steps.Branch.Value

/-!
# Measurability of the guide value of a Borel tree name

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureGuides

open CaptureVertices CaptureEvents

namespace Tall

variable {M : CTM.{u}} {G : Set ZFSet.{u}}
variable {Ω π α β γ k l a b n B C D E F X Y U R S T p q r x y z f m t : ZFSet.{u}}

variable (H : Tall M.carrier Ω π)
include H

open CaptureTraces CaptureFrame
open Capture.Trace (Large inhabited)

/-- The pure answer is the ultrafilter limit of the level reports. -/
theorem report_iff (A : CaptureGuides.Family M.carrier S B Ω π inhabited D)
    (ht : T ∈ M.carrier) (he : Code H.poset T E)
    (ha : α ∈ Ω) (hr : H.Reads T E α) (ht' : t ∈ T) :
    H.Value D E t ↔ Large (apply D α) (fun k ↦ H.report α E k t) := by
  have hE := he.mem
  have htv := trans ht ht'
  let Y := ZFSet.sep (fun k ↦ H.report α E k t) ZFSet.omega
  have hY : Y ∈ M.carrier := sep_mem_of_definable (by zfdef [H.def_report ha]) omega_mem
  have hy := (mem_powersetIn omega_mem).mpr (show Y ∈ M.carrier ∧ Y ⊆ ZFSet.omega from
    ⟨hY, ZFSet.sep_subset⟩)
  refine ⟨fun h ↦ ?_, H.value_of_large A htv he ha⟩
  refine ⟨Y, (H.value_iff A htv he ha hy ?_).mp h, fun _ h ↦ (ZFSet.mem_sep.mp h).2⟩
  intro k hk G hg hn
  exact (hr _ hk _ hg hn _ ht').trans (by simp only [Y, ZFSet.mem_sep, hk, true_and, report])

/-- Borel names on a tree have Borel pure values at every guide. -/
theorem borel_value (hb : Base M.carrier X S) (hs : Sections M.carrier X)
    (hm : m ∈ ZFSet.omega) (he : Borel H.poset X m E)
    (A : CaptureGuides.Family M.carrier S (tests M.carrier X S) Ω π inhabited D) :
    Test M.carrier X m (H.Value D E) := by
  have hx := hb.mem_X
  have ht := tuples_mem _ hx _ (trans omega_mem hm)
  obtain ⟨α, ha, hh⟩ := H.borel_level hx hm he
  obtain ⟨f, hf, hff, hv⟩ := hh _ ha (fun _ h ↦ h)
  have hd : Definable2 M.carrier fun k t ↦ t ∈ apply f k := by zfdef [def_app, app_mem]
  obtain ⟨Y, hy, hh⟩ := CaptureRank.Table.code hb hs hm hd
    fun _ hk ↦ Test.of_borel hx (trans omega_mem hm) (apply_mem_codomain hff hk)
  have hd := (A.limits _ ha _ (Capture.Trace.binary_row (hb.algebra hs) hy)).test
  refine (hb.read_tuples hm hd).of_iff fun t ht' ↦ ?_
  rw [ZFSet.mem_sep, and_iff_right (hb.tuples_sub hm ht')]
  have htv := trans ht ht'
  let W := ZFSet.sep (fun k ↦ t ∈ apply f k) ZFSet.omega
  have hw : W ∈ M.carrier := sep_mem_of_definable (by zfdef [def_app, app_mem]) omega_mem
  have hw' : W ∈ powersetIn M.carrier ZFSet.omega :=
    (mem_powersetIn omega_mem).mpr ⟨hw, ZFSet.sep_subset⟩
  have hr := H.value_iff A htv he.toCode ha hw' (by
    intro k hk G hg hn
    rw [← he.toCode.eval_iff, hv _ hk _ hg hn, show t ∈ apply f k ↔ k ∈ W from
      by simp only [W, ZFSet.mem_sep, hk, true_and]])
  rw [hr, (A.ultra _ ha).mem_iff hw']
  refine exists_congr fun Z ↦ and_congr_right fun hz ↦
    forall_congr' fun k ↦ forall_congr' fun hk ↦ ?_
  have hn := (A.ultra _ ha).nat hz hk
  exact (hh _ ht' _ hn).trans (by simp only [W, ZFSet.mem_sep, hn, true_and])

end Tall


end TopologyByExample.Forcing.CaptureBranch
