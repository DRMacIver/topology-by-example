/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchSelection
public import Mathlib.Data.Nat.Pairing

/-!
# Countable exceptional sets of codes

At one fixed label, every open cover by countably many sets has
only countably many exceptional codes where none of the sets
contains a product neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches.System

open Set Topology TopologicalSpace Filter

variable {Y : Type} [TopologicalSpace Y] [FirstCountableTopology Y] [Nontrivial Y]
  {M : System Y}

/-- A full block at the prescribed label is tested by closing
the projection of the part over each of its neighbourhoods. -/
def limits (M : System Y) (F : Set M.Space) (y : Y) : Set Code :=
  ⋂ n, closure (M.code '' (F ∩ M.label ⁻¹' base y n))

theorem Rich.missing (h : M.Rich) {F : Set M.Space} (hf : IsClosed F) {y : Y}
    (hy : ∀ x ∈ F, M.label x ≠ y) : (M.limits F y).Countable := by
  by_contra hu
  obtain ⟨u, a, hp, _, ht⟩ := h.selection (A := fun n ↦ F ∩ M.label ⁻¹' base y n)
    (y := y) (fun _ _ he ↦ he.2) hu
  exact hy _ (hf.mem_of_tendsto ht (Eventually.of_forall fun n ↦ (hp n).1)) rfl

theorem Rich.exceptions (h : M.Rich) {F : ℕ → Set M.Space} (hf : ∀ n, IsClosed (F n))
    (he : ⋂ n, F n = ∅) (y : Y) : (⋂ n, M.limits (F n) y).Countable := by
  by_contra hn
  let A (n : ℕ) := F n.unpair.1 ∩ M.label ⁻¹' base y n
  have hu : ¬(⋂ n, closure (M.code '' A n)).Countable := by
    intro h'
    refine hn (h'.mono (subset_iInter fun n ↦ ?_))
    exact (iInter_subset _ n.unpair.1).trans (iInter_subset _ n)
  obtain ⟨u, a, hp, _, ht⟩ := h.selection (A := A) (y := y) (fun _ _ e ↦ e.2) hu
  have hm : M.point (a, y) ∈ ⋂ n, F n := by
    apply mem_iInter.mpr
    intro n
    have hn' : Tendsto (Nat.pair n) atTop atTop :=
      tendsto_atTop_mono (fun i ↦ Nat.right_le_pair n i) tendsto_id
    apply (hf n).mem_of_tendsto (ht.comp hn')
    exact Eventually.of_forall fun i ↦ by
      simpa only [Function.comp_apply, Nat.unpair_pair] using (hp (Nat.pair n i)).1
  exact notMem_empty _ (he ▸ hm)

theorem Rich.exception_pairs [Countable Y] (h : M.Rich) {F : ℕ → Set M.Space}
    (hf : ∀ n, IsClosed (F n)) (he : ⋂ n, F n = ∅) :
    {x : Point Y | x.1 ∈ ⋂ n, M.limits (F n) x.2}.Countable := by
  refine (countable_iUnion fun y ↦ (h.exceptions hf he y).image
    (fun a ↦ (a, y))).mono ?_
  intro x hx
  exact mem_iUnion.mpr ⟨x.2, x.1, hx, rfl⟩

end TopologyByExample.FibrePatches.System
