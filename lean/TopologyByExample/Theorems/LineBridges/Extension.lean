/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Rigid
public import TopologyByExample.Theorems.LineBridges.Remainder

/-!
# Rigid strongly connected extensions

A Hausdorff space with a dense sequence of distinct points admitting
real charts embeds as an open dense subspace. All new points have
real charts too.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

/-- A countable dense sequence of distinct chart centres gives a
rigid strongly connected extension by a countable closed discrete set. -/
theorem extension {Y : Type} [TopologicalSpace Y] [T2Space Y]
    (a : ℕ → ℝ → Y) (ha : ∀ n, IsOpenEmbedding (a n))
    (hi : Injective fun n ↦ a n 0) (hd : DenseRange fun n ↦ a n 0) :
    ∃ (X : Type) (_ : TopologicalSpace X) (f : Y → X), IsOpenEmbedding f ∧ DenseRange f ∧
      (range f)ᶜ.Countable ∧ IsDiscrete (range f)ᶜ ∧ LocallyHausdorffSpace X ∧
      RigidSpace X ∧ StronglyConnectedSpace X ∧
      (∀ x ∉ range f, LocalModels.At x ℝ) ∧
      (SecondCountableTopology Y → SecondCountableTopology X) := by
  let D : Rows Y Unit := {
    chart b := a b.2
    opened b := ha b.2
    distinct := fun _ _ he ↦ Prod.ext (Subsingleton.elim _ _) (hi he) }
  have h : D.DenseRow () := hd
  refine ⟨D.Space, inferInstance, D.base, D.open_base, D.dense, ?_, ?_,
    D.locally_hausdorff, D.rigid h, D.strongly_connected h, ?_, fun _ ↦ D.second_countable⟩
  · rw [D.remainder]
    exact countable_range _
  · rw [D.remainder]
    exact D.discrete
  intro x hx
  obtain ⟨b, rfl⟩ := D.remainder.subset (show x ∈ (range D.base)ᶜ from hx)
  exact D.chart_at b

end TopologyByExample.LineBridges
