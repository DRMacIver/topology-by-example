/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.ParityColor
public import Mathlib.Data.Set.Card

/-!
# A continuous nonzero cut on at most two selected edges

Suppose a finite selection of graph components has dense union and all
infinite-subspace tests have continuous potentials. In a Fréchet–Urysohn
space a constant zero-cut kernel forces a nonzero continuous cut of size
at most two, supported entirely in the selected components. When just
one component is dense the kernel hypothesis is unnecessary.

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

variable [TopologicalSpace X] {R : Set X}

/-- A nonzero cut on at most two selected edges. -/
def SmallCut (d : Network X I) (R : Set X) : Prop :=
  ∃ g : X → Scalar, Continuous g ∧ d.Agrees g ∧ d.cuts g ≠ 0 ∧
    (support (d.cuts g)).encard ≤ 2 ∧ support (d.cuts g) ⊆ d.p ⁻¹' d.selected R

variable [FrechetUrysohnSpace X]

theorem Potentials.Colors.small_cut {p : d.Potentials}
    {w : Probe (p.traces R) (d.labels R)} {g : X → Scalar}
    (h : p.Colors R w g) (hf : R.Finite) (hd : Dense (d.selected R)) :
    d.SmallCut R := by
  have hs : MapsTo d.tag (support (d.cuts g)) (w.weight.support : Set V) := by
    intro i hi
    exact Finsupp.mem_support_iff.mpr ((h.cuts i).symm.trans_ne hi)
  refine ⟨g, h.continuous hf hd, h.agrees, ?_, ?_, ?_⟩
  · intro he
    obtain ⟨a, ha⟩ := Finsupp.support_nonempty_iff.mpr w.nonzero
    obtain ⟨i, _, rfl⟩ := w.subset (Finsupp.mem_support_iff.mp ha)
    exact Finsupp.mem_support_iff.mp ha ((h.cuts i).symm.trans (congrFun he i))
  · refine (encard_le_encard_of_injOn hs d.inj.injOn).trans ?_
    rw [encard_coe_eq_coe_finsetCard]
    exact_mod_cast w.small
  · intro i hi
    obtain ⟨j, hj, he⟩ := w.subset (Finsupp.mem_support_iff.mp (hs hi))
    exact d.inj he ▸ hj

variable [Infinite I]

theorem Potentials.small_cut (p : d.Potentials) (hf : R.Finite) (hd : Dense (d.selected R))
    (h : ∀ x y, p.Joins R x y) : d.SmallCut R := by
  obtain ⟨w⟩ := exists_probe (P := p.traces R) (fun _ h ↦ p.trace_selected h)
    (p.labels_nonempty hf hd)
  obtain ⟨i⟩ := (inferInstance : Nonempty I)
  obtain ⟨g, hg⟩ := exists_color w h (d.p i)
  exact hg.small_cut hf hd

/-- Finite selection of dense union, allowing arbitrarily many foreign edges. -/
theorem Carries.selected_cut (h : d.Carries) (hk : d.Kernel)
    (hf : R.Finite) (hd : Dense (d.selected R)) : d.SmallCut R := by
  obtain ⟨p⟩ := h.potentials
  exact p.small_cut hf hd (p.joins_all hf hd hk)

/-- A single dense component requires no hypothesis on the kernel. -/
theorem Carries.dense_component_cut (h : d.Carries) {r : X} (hd : Dense (d.part r)) :
    d.SmallCut {r} := by
  obtain ⟨p⟩ := h.potentials
  exact p.small_cut (finite_singleton _) (by simpa [selected] using hd) (p.joins_single hd)

end Network

end TopologyByExample.ConnectedCuts.Boolean
