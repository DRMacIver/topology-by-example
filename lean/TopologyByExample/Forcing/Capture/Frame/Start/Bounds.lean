/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Samples
public import TopologyByExample.Forcing.Capture.Frame.Start.Fibres
public import TopologyByExample.Forcing.Capture.Frame.Start.Numbers

/-!
# Changing the model supplying the bounds

The widths and the numerical bounds are the same in two models when
the larger adds no reals. A new alphabet of arbitrary letters can thus
be handled with an old alphabet of numbers. This applies even when
the Borel maps are taken in a further extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStart

open TransitiveModel CaptureVertices CaptureTraces
open PartitionForcing
open Capture.Trace (Budget Alphabet)

variable {V W N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] [TransitiveModel N]
  {X β : ZFSet.{u}} {b : ℕ → ℕ}

namespace FixedCounts

variable (h : FixedCounts V W)
include h

/-- Every numerical width of the larger model belongs to the smaller model. -/
theorem width (hb : Width W b β) : Width V b β :=
  ⟨h.func omega_mem isCountableIn_omega omega_mem hb.mem hb.func, hb.func, hb.val⟩

/-- A budget in the larger model is also a budget in the smaller model. -/
theorem budget (hb : Budget W b) : Budget V b := by
  obtain ⟨β, hβ⟩ := hb.code
  exact ⟨⟨_, h.width hβ⟩, hb.grows, hb.one, hb.wide⟩

/-- The model supplying the alphabet may be enlarged without changing
the localization assertion, provided there are no new countable subsets. -/
theorem promote (hwn : W ⊆ N) (hx : X ∈ N) (hl : Localizes V N X) :
    Localizes W N X := by
  intro m hm w hw Y H ha F hf
  obtain ⟨b, ⟨⟨β, hb⟩, hsmall⟩, hsize⟩ := ha.bound
  have hy := hwn ha.values
  have hh := hwn ha.mem
  have hb' := hb.mono hwn
  have ha' : Alphabet N Y H := ⟨hy, hh, ha.sub, _, ⟨⟨_, hb'⟩, hsmall⟩, hsize⟩
  have hbound : CreatureQSet.Bound V b := ⟨⟨_, h.width hb⟩, hsmall⟩
  obtain ⟨D, hd, hd'⟩ := Capture.Trace.box hbound
  obtain ⟨R, hr⟩ := Capture.Trace.numbering hy hh ha.sub hb' hsize
  obtain ⟨E, he, he'⟩ := number_words hx hm ha' hf hr hd'
  obtain ⟨L, hL, hL'⟩ := hl _ hm _ (h.budget hw) _ _ hd _ he
  obtain ⟨S, hs, hs'⟩ := hr.pull hy hL
  refine ⟨_, hs, fun t ht ↦ (hL' t ht).mono fun n hn ↦ ?_⟩
  have hj := zfNat_mem_omega.{u} n
  exact hs' _ hj _ (apply_mem_codomain (hf.value hy ht) hj) _
    (apply_mem_codomain (he.value omega_mem ht) hj) (he' _ ht _ hj) hn

/-- Full localization in the larger model, including for all its alphabets. -/
theorem localizes_self (hx : X ∈ V) (hl : Localizes V V X) : Localizes W W X :=
  h.promote (Set.Subset.refl _) (h.sub hx) (h.localizes hx hl)

end FixedCounts

end TopologyByExample.Forcing.CaptureStart
