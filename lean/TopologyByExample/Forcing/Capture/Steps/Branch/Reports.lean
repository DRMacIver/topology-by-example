/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Lists.Matrix
public import TopologyByExample.Forcing.Capture.Localize.Lists.Names
public import TopologyByExample.Forcing.Capture.Steps.Branch.Values

/-!
# Reading Borel words at a common level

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

open CaptureTraces CaptureLists

/-- The event is decided on every node of the level, for all tuples. -/
def Reads (T E α : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega, ∀ G, IsGeneric H.poset G → cone Ω π α k ∈ G →
    ∀ t ∈ T, (Happens E G t ↔ CaptureEvents.Forces H.poset E (cone Ω π α k) t)

/-- A single level suffices for countably many Borel names. -/
theorem common_borel (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (hY : Y ∈ M.carrier)
    (hc : IsCountableIn M.carrier Y) (hE : E ∈ M.carrier)
    (he : ∀ a ∈ Y, Borel H.poset X m (apply E a)) :
    ∃ α ∈ Ω, ∀ a ∈ Y, H.Reads (tuples M.carrier X m) (apply E a) α := by
  let T := tuples M.carrier X m
  have ht := tuples_mem _ hx _ (trans omega_mem hm)
  have hB := borel_mem _ hx _ (trans omega_mem hm)
  have hP := H.poset.P_mem
  let P a p := ∃ y ∈ borel M.carrier X m,
    Same H.poset T (apply E a) (ZFSet.prod H.poset.P y) p
  have hd : Definable2 M.carrier P := by
    unfold P T
    zfdef [def_same H.poset ht, def_product, product_mem, def_app, app_mem]
  obtain ⟨α, ha, hh⟩ := H.common hY hc hd (by
    intro a ha p hp
    obtain ⟨G, hg, hp'⟩ := exists_generic M H.poset hp
    obtain ⟨q, hq, y, hy, hs⟩ := H.locally ht (he _ ha).toCode hB
      (fun _ ↦ borel_sub hx (trans omega_mem hm)) (fun _ ↦ H.old_borel hx hm (he _ ha)) hg
    obtain ⟨r, hr, hrp, hrq⟩ := hg.directed hp' hq
    exact ⟨_, hg.subset hr, hrp, _, hy, hs.mono hrq⟩)
    (fun _ _ _ _ h ⟨_, hy, hh⟩ ↦ ⟨_, hy, hh.mono h⟩)
  refine ⟨_, ha, ?_⟩
  intro a ha' k hk G hg hn t ht'
  obtain ⟨y, hy, hs⟩ := hh _ ha (fun _ h ↦ h) _ hk _ ha'
  have hb := const_code H.poset (trans hB hy) (borel_sub hx (trans omega_mem hm) hy)
  have hcode := (he _ ha').toCode
  refine ⟨fun h ↦ (hs.forces ht').mpr ?_, fun h ↦ h.truth hcode.mem (trans ht ht') hg hn⟩
  have h' := hcode.eval_iff.mpr h
  rw [hs.eq ht hcode hb hg hn, hb.eval_iff, happens_const hg.toIsFilter] at h'
  exact hb.forces (ZFSet.pair_mem_prod.mpr ⟨hg.subset hn, h'⟩)

/-- The report on a level of the tree. -/
def report (α E k t : ZFSet.{u}) : Prop :=
  CaptureEvents.Forces H.poset E (cone Ω π α k) t

/-- Uniform definition of the report. -/
theorem def_report (ha : α ∈ Ω) : Definable3 M.carrier (H.report α) := by
  have ha' := trans H.levels.indices ha
  have hc : ∀ α ∈ M.carrier, ∀ k ∈ M.carrier, cone Ω π α k ∈ M.carrier :=
    fun _ ha _ hk ↦ cone_mem H.levels.indices H.levels.mem ha hk
  unfold report
  zfdef [def_cone H.levels.indices H.levels.mem, hc, def_forces H.poset]

/-- Reports at a reading level are Borel. -/
theorem report_test (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (he : Borel H.poset X m E)
    (ha : α ∈ Ω) (hr : H.Reads (tuples M.carrier X m) E α) (hk : k ∈ ZFSet.omega) :
    Test M.carrier X m (H.report α E k) := by
  obtain ⟨G, hg, hn⟩ := exists_generic M H.poset (mem_cones H.levels ha hk)
  exact (Test.of_borel hx (trans omega_mem hm) (H.old_borel hx hm he hg)).of_iff
    fun _ ht ↦ he.toCode.eval_iff.trans (hr _ hk _ hg hn _ ht)

/-- The reports of a family of words form a Borel array. -/
theorem reports (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (he : Names H.poset X m Y E) (ha : α ∈ Ω)
    (hr : ∀ a ∈ Y, H.Reads (tuples M.carrier X m) (apply E a) α) :
    Rows M.carrier X m Y (fun k a ↦ H.report α (apply E a) k) := by
  have hE := he.mem
  refine ⟨by zfdef [H.def_report ha, def_app, app_mem],
    fun _ hk _ hy ↦ H.report_test hx hm (he.borel _ hy) ha (hr _ hy) hk, ?_⟩
  intro k hk t ht j hj x y hx hy he₁ he₂
  obtain ⟨G, hg, hn⟩ := exists_generic M H.poset (mem_cones H.levels ha hk)
  exact (he.reads _ hg _ ht _ hj).unique
    ⟨hx, (hr _ hx _ hk _ hg hn _ ht).mpr he₁⟩ ⟨hy, (hr _ hy _ hk _ hg hn _ ht).mpr he₂⟩

end Tall


end TopologyByExample.Forcing.CaptureBranch
