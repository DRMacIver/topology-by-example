/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Lists.Prune

/-!
# Parametrized localization at a single fan

One slalom covers all discrepancies between actual letters and
the pure answers for every tuple and every starting stem. Each
tuple and stem admits a single condition forcing this at all
coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureLists

open TransitiveModel CaptureVertices CaptureTraces CaptureFrame
open PartitionForcing CaptureEvents
open Capture.Trace (Alphabet Budget Numbering Large)
open Filter (atTop)

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : CTM.{u}}
  {X Y H S A B U J K L E T m n p q r z t x y a b i j k l s u v : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {c w d : ℕ → ℕ}

variable {P : ForcingPoset V.carrier} {F : CaptureFan.System V.carrier} {G : Set ZFSet.{u}}

/-- Uniform pure localization of all discrepancies. -/
theorem Names.pure (h : Names F.poset X m H E) (hmv : M ⊆ V.carrier)
    (hb : Base V.carrier X S) (hs : Sections V.carrier X) (hm : m ∈ ZFSet.omega)
    (hc : TraceCCC V.carrier X) (hl : CaptureRank.Limits F X m)
    (hf : ∀ s ∈ finSeqs ZFSet.omega, Capture.Trace.Lists M V.carrier S
      (tests V.carrier X S) (F.fan s))
    (hw : Budget M c) (ha : Alphabet M Y H) :
    ∃ L, Slim V.carrier Y c L ∧ ∀ s ∈ finSeqs ZFSet.omega, ∀ t ∈ tuples V.carrier X m,
      ∃ p ∈ F.poset.P, F.Stem p s ∧ ∀ G, IsGeneric F.poset G → p ∈ G →
        ∀ j ∈ ZFSet.omega, ∀ y, ZFSet.pair j y ∈ H →
          Happens (apply E (ZFSet.pair j y)) G t → ZFSet.pair j y ∈ L ∨
            CaptureRank.Value F (At (apply E (ZFSet.pair j y))) s t := by
  obtain ⟨L, hL, hd⟩ := h.select hmv hb hs hm hc hl hf hw ha
  refine ⟨L, hL, fun s hs t ht ↦ ?_⟩
  obtain ⟨p, hp, hps, hh⟩ := h.prune hmv ha hb.mem_X hm ht hs hL.mem hd
  refine ⟨p, hp, hps, fun G hG hpg j hj y hy he ↦ ?_⟩
  obtain ⟨q, -, hl, hq⟩ := (h.borel _ hy).toCode.meet hG.toIsFilter hpg he
  exact hh _ hl _ hj _ hy hq

end TopologyByExample.Forcing.CaptureLists
