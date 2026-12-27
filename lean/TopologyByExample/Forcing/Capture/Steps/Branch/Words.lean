/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Start.Fibres
public import TopologyByExample.Forcing.Capture.Steps.Branch.Lists
public import TopologyByExample.Forcing.Capture.Steps.Branch.Reports
public import TopologyByExample.Forcing.Capture.Steps.Branch.Value

/-!
# Pure localization of Borel words for the tree forcing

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
variable {Ω π α β γ η k l a b n B C D E F X Y U R S T p q r x y z f m t L J : ZFSet.{u}}

variable (H : Tall M.carrier Ω π)
include H

open CaptureTraces CaptureFrame PartitionForcing CaptureLists
open Capture.Trace (Alphabet Budget Large)

variable {N : Set ZFSet.{u}} [TransitiveModel N] {c : ℕ → ℕ}

/-- A property holding on a member of a level filter can be forced of the
node selected by the generic, by one recognized condition. -/
theorem realize (A : CaptureGuides.Family M.carrier S B Ω π Capture.Trace.inhabited D)
    (ha : α ∈ Ω) {P : ZFSet.{u} → Prop} (h : Large (apply D α) P) :
    ∃ p ∈ H.poset.P, Marks Ω D p ∧ ∀ G, IsGeneric H.poset G → p ∈ G →
      ∃ k ∈ ZFSet.omega, cone Ω π α k ∈ G ∧ P k := by
  obtain ⟨Y, hy, hf⟩ := h
  obtain ⟨k, hk, hk'⟩ := (A.ultra _ ha).witness _ hy
  have hs := (A.ultra _ ha).nat hy
  have hp := generated H.levels ha (trans (A.value ha) hy) hk hk'
  refine ⟨_, hp, ⟨_, ha, _, hy, fun l hl ↦ mem_above.mpr ⟨ha, hs hl, fun _ h ↦ h,
    by rwa [H.levels.refl _ ha _ (hs hl)]⟩⟩, ?_⟩
  intro G hg hg'
  obtain ⟨n, hn, hh⟩ := generic_cone H.levels hg ha
  obtain ⟨q, hq, hx, hy⟩ := hg.directed hh hg'
  obtain ⟨β, _, l, _, he', hf'⟩ := (compatible H.levels (hg.subset hh) hp).mp
    ⟨_, hg.subset hq, hx, hy⟩
  have hm := (mem_above.mp hf').2.2.2
  rw [(mem_cone.mp he').2.2.2] at hm
  exact ⟨_, hn, hh, hf n hm⟩

/-- A list covering all departures at any index. After replacing the
list by one omitting only finitely many relevant pairs, the condition
can still be chosen separately for each tuple and index. -/
theorem words (A : Panel M.carrier Ω π S (tests M.carrier X S) U)
    (he : Names H.poset X m J E) (hn : N ⊆ M.carrier)
    (hb : Base M.carrier X S) (hs : Sections M.carrier X) (hm : m ∈ ZFSet.omega)
    (hl : AllLists N M.carrier Ω S (tests M.carrier X S) U)
    (hw : Budget N c) (ha : Alphabet N Y J) :
    ∃ L, Slim M.carrier Y c L ∧ ∀ η ∈ Ω, ∀ t ∈ tuples M.carrier X m,
      ∀ D, ((L ∩ J) \ D).toSet.Finite →
      ∃ p ∈ H.poset.P, Marks Ω (guideAt Ω U η) p ∧
        ∀ G, IsGeneric H.poset G → p ∈ G → ∀ a ∈ J, a ∉ D → Happens (apply E a) G t →
          H.Value (guideAt Ω U η) (apply E a) t := by
  have hj := hn ha.mem
  have ht := tuples_mem _ hb.mem_X _ (trans omega_mem hm)
  obtain ⟨i, hi, hii⟩ := CaptureStart.alphabet_countable ha
  obtain ⟨α, hα, hr⟩ := H.common_borel hb.mem_X hm hj
    ⟨i, hn hi, hii⟩ he.mem he.borel
  have hr' := H.reports hb.mem_X hm he hα hr
  obtain ⟨L, hL, hh⟩ := A.lists H.levels hα hr' hn hb hs hm hl hw ha
  refine ⟨_, hL, ?_⟩
  intro η hη t ht' D hd
  have h' := A.family η hη
  have hc := (hh _ hη).replace (h'.ultra α hα) ht hj hr'.defn hd
  obtain ⟨p, hp, hm, hv⟩ := H.realize h' hα (hc _ ht')
  refine ⟨_, hp, hm, ?_⟩
  intro G hg hp' a ha' hn' he'
  obtain ⟨k, hk, hkg, hh⟩ := hv _ hg hp'
  have hr := (hr _ ha' _ hk _ hg hkg _ ht').mp he'
  exact H.value_of_large h' (trans ht ht') (he.borel _ ha').toCode hα
    ((hh _ ha' hr).resolve_left hn')

end Tall


end TopologyByExample.Forcing.CaptureBranch
