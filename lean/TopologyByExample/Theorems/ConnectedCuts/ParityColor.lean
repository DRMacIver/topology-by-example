/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.RootKernel
public import TopologyByExample.Theorems.ConnectedCuts.ParityProbe

/-!
# Constructing a binary potential from the parity test

When all differences admit controlled representations, assign to each
point the parity of a witness for its difference from a fixed origin.
Two ways of evaluating a difference give the same answer: their sum is
a thin null limit, annihilated by the chosen parity test.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Filter Topology
open scoped Pointwise

variable {X I : Type*}

namespace Network

variable {d : Network X I}
variable [TopologicalSpace X]

namespace Potentials

variable (p : d.Potentials)

variable (R : Set X)

/-- Pairing with the test recovers every difference of the coloring. -/
def Colors (w : Probe (p.traces R) (d.labels R)) (g : X → Scalar) : Prop :=
  ∀ x y A, p.Model R x y A → g x + g y = pairing A w.weight

variable {R p}

theorem exists_color (w : Probe (p.traces R) (d.labels R))
    (h : ∀ x y, p.Joins R x y) (b : X) : ∃ g, p.Colors R w g := by
  choose B hb using h b
  refine ⟨fun x ↦ pairing (B x) w.weight, fun x y A ha ↦ ?_⟩
  have hz := ((hb x).symm.trans (hb y)).trans ha.symm
  have hu := hz.2
  rw [ZModModule.add_self] at hu
  have he := w.vanish _ hz.1 hu.null
  rw [pairing_add, pairing_add] at he
  exact add_right_cancel (he.trans (ZModModule.add_self _).symm)

variable {w : Probe (p.traces R) (d.labels R)} {g : X → Scalar}

theorem Colors.agrees (h : p.Colors R w g) : d.Agrees g := by
  intro x y hxy
  have he := h x y 0 (Model.equal (p.agree x y hxy))
  have hz : pairing 0 w.weight = 0 := Finsupp.linearCombination_zero_apply _ _
  exact add_right_cancel ((he.trans hz).trans (ZModModule.add_self _).symm)

theorem Colors.cuts (h : p.Colors R w g) (i : I) : d.cuts g i = w.weight (d.tag i) :=
  (h _ _ _ (p.model_edge R i)).trans (pairing_packet_single _ _)

theorem Colors.path (h : p.Colors R w g) {r x : X} (hx : x ∈ d.part r) :
    g (d.root r) + g x = pairing (p.path x) w.weight := by
  rw [d.root_eq hx]
  exact h _ _ _ (p.model_root R x)

variable [FrechetUrysohnSpace X]

theorem Colors.closure (h : p.Colors R w g) (U : Set Scalar) :
    ∀ r ∈ R, closure (d.part r ∩ g ⁻¹' U) ⊆ g ⁻¹' U := by
  intro r hr x hx
  obtain ⟨u, A, hu, he, hm⟩ := p.model_limit hr inter_subset_left hx
  obtain ⟨n, hn⟩ := (he.pairing_eventually w.weight).exists
  have hy : g (u n) = g x :=
    add_left_cancel (((h.path (r := r) (hu n).1).trans hn).trans (h _ _ A hm).symm)
  change g x ∈ U
  rw [← hy]
  exact (hu n).2

theorem Colors.continuous (h : p.Colors R w g) (hf : R.Finite)
    (hd : Dense (d.selected R)) : Continuous g := by
  apply continuous_iff_isClosed.mpr
  intro U _
  exact closed_of_selected hf hd (h.closure U) (h.closure Uᶜ)

end Potentials

end Network

end TopologyByExample.ConnectedCuts.Boolean
