/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Select
public import TopologyByExample.Forcing.Capture.Frame.Traces.Countable
public import TopologyByExample.Forcing.Capture.Localize.Read.Names
public import TopologyByExample.Forcing.Capture.Localize.Words.PositiveBelow
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Simultaneous localization for wide guides

For every positive Borel set in an extension we can choose a positive
part and a single old list working on that part. Apply the trace chain
condition in the extension to cover all tuples. Only the ordinary
iteration needs to satisfy the forcing chain condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWords.Strong

open TransitiveModel CaptureTraces CaptureEvents CaptureLists CaptureProjection
open CaptureIteration CaptureIteration.Plan PartitionForcing
open Capture.Trace (Alphabet Budget)

variable {M : CTM.{u}} {C : Plan M.carrier true} {X Y H F A j f m : ZFSet.{u}}
  {I : C.Iter f ∅} {J : C.Iter f j} {c : ℕ → ℕ} {G : Set ZFSet.{u}}
  (h : Strong I J X) (B : LocalizationHypotheses J ∅ X)
  (hx : X ∈ M.carrier) (hl : Localizes M.carrier M.carrier X)
  (hs : Descends J X) (hg : IsGeneric J.poset G)

include h B hx hl hs

/-- Each positive Borel set of parameters has a positive subset on which
a single ground list captures the given word. -/
theorem positive_list (hm : m ∈ ZFSet.omega) (hc : Budget M.carrier c)
    (ha : Alphabet M.carrier Y H) (hf : Words (M.extend _ hg).carrier X m Y H F)
    (hb : A ∈ borel (M.extend _ hg).carrier X m) (hpos : Positive (M.extend _ hg).carrier X m A) :
    ∃ L, Slim M.carrier Y c L ∧ Positive (M.extend _ hg).carrier X m
      (ZFSet.sep (fun t ↦ t ∈ A ∧ EventuallyIn (apply F t) L)
        (tuples (M.extend _ hg).carrier X m)) := by
  have hcc := B.sound.ccc J
  obtain ⟨E, he, he'⟩ := CaptureRead.names hcc hg hx hm ha hf
  obtain ⟨D, hd, rfl⟩ := borel_name hcc hg hx hm hb
  obtain ⟨γ, hγ⟩ := hc.code
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  let R L q t := At D q t ∧ Captures J Y H E t L q
  let S L := ZFSet.sep (fun t ↦ t ∈ eval (tuples M.carrier X m) D G ∧
    EventuallyIn (apply F t) L) (tuples (M.extend _ hg).carrier X m)
  have hd' : Definable3 M.carrier R := by
    have hD := hd.mem
    unfold R
    zfdef [def_at, def_captures J ha.values ha.mem he.mem]
  have hchoose p (hp : p ∈ J.poset.P)
      (hn : ¬ CaptureRank.Thin M.carrier X m (PossibleBelow J.poset (At D) p)) :
      ∃ L ∈ slaloms M.carrier Y c,
        ¬ CaptureRank.Thin M.carrier X m (PossibleBelow J.poset (R L) p) := by
    obtain ⟨L, hL, hL'⟩ := h.positive_below B hx hl hs hm hc ha he hd hp hn
    exact ⟨_, (mem_slaloms ha.values).mpr hL, hL'⟩
  have htruth : ∀ L ∈ slaloms M.carrier Y c, ∀ q ∈ G, ∀ t ∈ tuples M.carrier X m,
      R L q t → t ∈ S L := by
    rintro L _ q hq t ht ⟨hD, hcap⟩
    have ht' : t ∈ tuples (M.extend _ hg).carrier X m := by rwa [tuples_ext hv hx hm]
    refine ZFSet.mem_sep.mpr ⟨ht', ZFSet.mem_sep.mpr ⟨ht, q, hq, hD⟩,
      (hcap.truth ha he hg hq).mono fun n hn ↦ ?_⟩
    have hletter := pair_apply_mem_of_isFunc (hf.value (hv ha.values) ht') (zfNat_mem_omega n)
    have hallowed := hf.allowed _ ht' hletter
    exact hn _ hallowed ((he' _ hallowed _ ht).mpr hletter)
  obtain ⟨L, hL, hL'⟩ := hd.toCode.positive_choice hcc hg hx hm (slaloms_mem ha.values hγ)
    hpos hd' (fun _ _ _ _ hle h ↦ ⟨hd.down hle h.1, h.2.below hle⟩) hchoose (S := S) htruth
  exact ⟨_, (mem_slaloms ha.values).mp hL, hL'⟩

/-- One ground list captures the word at all tuples in the extension. -/
theorem ground_list (ht : TraceCCC (M.extend _ hg).carrier X)
    (hm : m ∈ ZFSet.omega) (hc : Budget M.carrier c) (ha : Alphabet M.carrier Y H)
    (hf : Words (M.extend _ hg).carrier X m Y H F) :
    ∃ L, Slim M.carrier Y c L ∧ Tracks (tuples (M.extend _ hg).carrier X m) F L := by
  obtain ⟨r, hr, hrc⟩ := hc.root
  exact ht.ground_list (B.sound.ccc J) hg hx ha hr hrc
    (fun _ hm _ hf _ hb ↦ h.positive_list B hx hl hs hg hm hr ha hf hb) hm hf

/-- Simultaneous localization for all Borel words on all finite powers. -/
theorem localizes (ht : TraceCCC (M.extend _ hg).carrier X) :
    Localizes M.carrier (M.extend _ hg).carrier X := by
  intro m hm c hc Y H ha F hf
  obtain ⟨L, hL, h⟩ := h.ground_list B hx hl hs hg ht hm hc ha hf
  exact ⟨L, ⟨subset_genericExtension _ hg.one_mem hL.mem, hL.sub, hL.bound⟩, h⟩

end TopologyByExample.Forcing.CaptureWords.Strong
