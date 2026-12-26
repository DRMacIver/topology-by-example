/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.RepresentativeMaps
public import TopologyByExample.Forcing.Capture.Signs.Small.Probe

/-!
# Transferring signed series through a guide

A chart supplies one substitution for all the series. It preserves
the degree and mass bounds and every finite column bound. Evaluation
at the prescribed signs commutes with the transfer whenever the row
covers the variable lists and the relevant residual table.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Germ Program CaptureGuides Levels Filter Walsh

namespace Station

variable {α β U W f g x y z t a b u v j i l δ Z Y e : ZFSet.{u}}
  {F : ZFSet.{u} → ℕ → ℕ → Series ℕ} {d : ℕ} {C : ℝ}
  (p : Station V S X B)


namespace Chart

open Language

variable {p} (h : p.Chart v f b u F)
include h


open Topology

theorem transfer (ht : t ∈ S) (hw : ∀ n, ∀ᶠ i in p.filter, Weight (F t i n) d C)
    {L : ℝ} (hl : ∀ s : Finset ℕ, ∀ᶠ i in p.filter, ∀ m, ∑ n ∈ s, |F t i n m| ≤ L) :
    ∃ g : Probe ℕ, g.tests = projected p.ultra F (replace F b u) t ∧
      g.degree = d ∧ g.cost = C ∧ g.budget = L :=
  Probe.transfer (F := F t) (h.separated ht).separates (fun n ↦ h.projects ht (hw n)) hw hl

theorem evaluates (ht : t ∈ S) (hc : p.Clear W) (hv : Basis S B W v)
    (hg : p.Good δ W Z) (ha : p.Available δ f) (ha' : p.Available δ v)
    {n : ℕ} (hw : ∀ᶠ i in p.filter, Weight (F t i n) d C) (he : p.Known δ e)
    (hr : ∀ i, series e (joinArg t i) = residual p.ultra F (replace F b u) t i n) :
    Tendsto (fun i ↦ value (F t i n) (signs Z v t)) p.filter
      (𝓝 (value (projected p.ultra F (replace F b u) t n) (signs Z u t))) := by
  have hs := h.separated ht
  exact (h.projects ht hw).commutes hs.separates (h.tight ht hc (hv.pool ht) hw) hw
    (hs.agrees (h.signs_agree ht hg (hv.pool ht) ha) _)
    (p.vanishes hg hv ht ha' he hr)

/-- Evaluation bounds valid on a filter set are valid after transfer. -/
theorem upper (ht : t ∈ S) (hc : p.Clear W) (hv : Basis S B W v)
    (hg : p.Good δ W Z) (ha : p.Available δ f) (ha' : p.Available δ v)
    {n : ℕ} (hw : ∀ᶠ i in p.filter, Weight (F t i n) d C) (he : p.Known δ e)
    (hr : ∀ i, series e (joinArg t i) = residual p.ultra F (replace F b u) t i n)
    {L : ℝ} (hl : ∀ᶠ i in p.filter, value (F t i n) (signs Z v t) ≤ L) :
    value (projected p.ultra F (replace F b u) t n) (signs Z u t) ≤ L :=
  le_of_tendsto (h.evaluates ht hc hv hg ha ha' hw he hr) hl

end Chart

end Station

end TopologyByExample.Forcing.CaptureSmall
