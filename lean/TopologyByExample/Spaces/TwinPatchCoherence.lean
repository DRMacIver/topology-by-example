/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchForest

/-!
# Coherence along finite descents

A common block isolates one child locally in the patch. This both
pins down a point with given code and identifies its neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches.Forest

open Set PiNat

variable (T : Forest)

theorem central {x y : Point} (hy : y ∈ T.patch x) (he : y.1 = x.1) : y = x := by
  cases hy with
  | refl => rfl
  | step h n hn =>
    rw [he] at hn
    exact ((T.valid h).avoid _ hn).elim

theorem injective (x : Point) : InjOn Prod.fst (T.patch x) := by
  intro y hy z hz e
  change T.Reaches x y at hy
  induction hy with
  | refl => exact (T.central hz e.symm).symm
  | @step x y q h n hn _ ih =>
    have hj : z.1 ∈ q.block (x.2, n) := e ▸ hn
    exact ih ((T.restriction h hj).mp hz) e

theorem apart (a : Code) : Disjoint (T.patch (a, false)) (T.patch (a, true)) := by
  refine disjoint_left.mpr fun y hy hz ↦ ?_
  cases h : T.branch a with
  | none =>
    rw [T.singleton (x := (a, false)) h] at hy
    have he : y = (a, false) := hy
    rw [he] at hz
    exact Bool.false_ne_true (congrArg Prod.snd (T.central hz rfl))
  | some q =>
    rw [T.decompose (x := (a, false)) h] at hy
    rw [T.decompose (x := (a, true)) h] at hz
    rcases hy with rfl | hy
    · rcases hz with he | hz
      · exact Bool.false_ne_true (congrArg Prod.snd he)
      obtain ⟨n, -, hn⟩ := mem_iUnion.mp hz
      exact (T.valid h).avoid _ hn
    obtain ⟨n, -, hn⟩ := mem_iUnion.mp hy
    rcases hz with rfl | hz
    · exact (T.valid h).avoid _ hn
    obtain ⟨m, -, hm⟩ := mem_iUnion.mp hz
    exact Bool.false_ne_true (congrArg Prod.fst (Branch.unique hn hm))

theorem agree (x : Point) (y : Point) (hy : y ∈ T.patch x) :
    Agrees (T.patch x) (T.patch y) y := by
  change T.Reaches x y at hy
  induction hy with
  | refl => exact ⟨0, fun _ _ ↦ Iff.rfl⟩
  | @step x y q h n hn _ ih =>
    obtain ⟨l, hl⟩ := ih
    obtain ⟨k, hk⟩ := cyl_mem ((q.clopen _).2.mem_nhds hn)
    exact ⟨max k l, fun z hz ↦ (T.restriction h (hk (cylinder_anti _ (le_max_left _ _) hz))).trans
      (hl z (cylinder_anti _ (le_max_right _ _) hz))⟩

end TopologyByExample.TwinPatches.Forest
