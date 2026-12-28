/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.RootModels
public import Mathlib.Topology.Sequences

/-!
# Approximating a point from a fixed component

The Fréchet–Urysohn property gives a sequence in the component. A subsequence
of its path packets converges coordinatewise and its evaluations give
the potential differences from the root. This supplies the correction
for each point in the closure of a selected component.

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

variable [FrechetUrysohnSpace X] {R : Set X} {r x : X}

theorem model_limit (hr : r ∈ R) {S : Set X} (hs : S ⊆ d.part r) (hx : x ∈ closure S) :
    ∃ (w : ℕ → X) (A : Full), (∀ n, w n ∈ S) ∧
      PointLimit (p.path ∘ w) A ∧ p.Model R (d.root r) x A := by
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hx
  obtain ⟨A, s, hmono, he⟩ := exists_pointLimit (p.path ∘ u)
  let w := u ∘ s
  have hw (n) : w n ∈ S := hu _
  have hA : A ∈ p.traces R :=
    ⟨w, fun n ↦ mem_iUnion₂.mpr ⟨r, hr, hs (hw n)⟩, he⟩
  refine ⟨w, A, hw, he, p.thin hA, p.path ∘ w, he, fun g ↦ ?_⟩
  have hw' : Tendsto w atTop (𝓝 x) := ht.comp hmono.tendsto_atTop
  have hc : Continuous (fun y ↦ p.v y g) := (continuous_apply g).comp p.cont
  have hv : ∀ᶠ n in atTop, p.v (w n) g = p.v x g :=
    (hc.continuousAt.tendsto.comp hw') ((isOpen_discrete ({p.v x g} : Set Scalar)).mem_nhds rfl)
  filter_upwards [hv] with n hn
  rw [comp_apply, reply_path, ← d.root_eq (hs (hw n)), Pi.add_apply, hn, Pi.add_apply]

theorem joins_closure (hr : r ∈ R) (hx : x ∈ closure (d.part r)) :
    p.Joins R (d.root r) x := by
  obtain ⟨_, _, _, _, h⟩ := p.model_limit hr Subset.rfl hx
  exact ⟨_, h⟩

theorem joins_same_closure (hr : r ∈ R) (hx : x ∈ closure (d.part r))
    {y : X} (hy : y ∈ closure (d.part r)) : p.Joins R x y :=
  (p.joins_closure hr hx).symm.trans (p.joins_closure hr hy)

theorem joins_single (hd : Dense (d.part r)) (x y : X) :
    p.Joins {r} x y := p.joins_same_closure rfl (hd x) (hd y)

end Potentials

end Network

end TopologyByExample.ConnectedCuts.Boolean
