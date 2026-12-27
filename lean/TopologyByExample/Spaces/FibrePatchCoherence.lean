/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchForest

/-!
# Coherence of the recursive labelled patches

A short extension of the current prefix isolates one attached
block at every noncentral point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches.Forest

open Set PiNat TopologicalSpace
open TwinPatches (cyl_mem)

variable {Y : Type} [TopologicalSpace Y] [FirstCountableTopology Y] (T : Forest Y)

theorem central {x y : Point Y} (hy : y ∈ T.patch x) (he : y.1 = x.1) : y = x := by
  cases h : T.branch x with
  | none => rw [T.singleton h] at hy; exact hy
  | some q =>
    rw [T.decompose h] at hy
    rcases hy with rfl | hy
    · rfl
    obtain ⟨n, _, hn⟩ := mem_iUnion.mp hy
    exact ((T.valid h).avoid n (he ▸ show y.1 ∈ q.zone n from hn.1)).elim

theorem injective (x : Point Y) : InjOn Prod.fst (T.patch x) := by
  induction x using T.wf.induction with
  | h x ih =>
    intro y hy z hz e
    change y.1 = z.1 at e
    cases h : T.branch x with
    | none => rw [T.singleton h] at hy hz; exact (show y = x from hy).trans (Eq.symm hz)
    | some q =>
      rw [T.decompose h] at hy
      rcases hy with rfl | hy
      · exact (T.central hz e.symm).symm
      obtain ⟨n, hp, hn⟩ := mem_iUnion.mp hy
      have hj : z.1 ∈ q.block x n (T.patch (q.child n)) :=
        e ▸ show y.1 ∈ q.block x n (T.patch (q.child n)) from hn
      exact ih _ ⟨q, h, n, rfl⟩ hp ((T.restriction h hj).mp hz) e

theorem agree (x : Point Y) (y : Point Y) (hy : y ∈ T.patch x) :
    Agrees (T.patch x) (T.patch y) y := by
  induction x using T.wf.induction with
  | h x ih =>
    by_cases e : y = x
    · subst x; exact ⟨0, fun _ _ ↦ Iff.rfl⟩
    cases h : T.branch x with
    | none => rw [T.singleton h] at hy; exact (e hy).elim
    | some q =>
      rw [T.decompose h] at hy
      obtain ⟨n, hp, hn⟩ := mem_iUnion.mp (hy.resolve_left e)
      obtain ⟨l, hl⟩ := ih _ ⟨q, h, n, rfl⟩ hp
      obtain ⟨k, hk⟩ := cyl_mem ((q.clopen_block x n (T.patch (q.child n))).2.mem_nhds
        (show y.1 ∈ _ from hn))
      exact ⟨max k l, fun z hz ↦ (T.restriction h (hk (cylinder_anti _ (le_max_left _ _) hz))).trans
        (hl z (cylinder_anti _ (le_max_right _ _) hz))⟩

end TopologyByExample.FibrePatches.Forest
