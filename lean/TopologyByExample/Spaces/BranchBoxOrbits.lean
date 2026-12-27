/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchBoxBlanks
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# A nonopen orbit for infinitely many tests

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.BranchBox

variable {A : Set Branch}

/-- If the tail answers yes to a given test at every position, one
neighbourhood allows only the data to vary. -/
theorem fixed_tail (b : A) (M : ℕ) :
    let w := chooseWord b M (fun _ ↦ True)
    range (pack A w) ∈ 𝓝 (pack A w 0) := by
  intro w
  refine Space.basis.mpr ⟨M, {b}, finite_singleton _, fun y h ↦ ⟨data y, ?_⟩⟩
  refine UniformFun.toFun.injective (funext fun n ↦ ?_)
  have hl : n = (y.coord n).level := (h n).1
  have hw : w n = (y.coord n).text := by
    by_cases hn : n < M
    · exact congrArg Letter.text (Space.freeze h n hn)
    have ht := (tests_chooseWord b M (fun _ ↦ True) n).mpr ⟨le_of_not_gt hn, trivial⟩
    have he : (y.coord n).text = word b (y.coord n).level :=
      ((h n).2.2 b (mem_singleton _)).mp ht
    exact (show w n = word b n from ht).trans ((congrArg (word b) hl).trans he.symm)
  change Letter.mk n (w n) (y.coord n).datum = y.coord n
  exact congrArg₂ (fun m v ↦ Letter.mk m v (y.coord n).datum) hl hw

theorem not_open_orbits (h : A.Infinite) : ¬OpenOrbitsSpace (Space A) := by
  intro ho
  let x := pack A blank 0
  obtain ⟨b, M, hb⟩ := free_test h ((ho.out x).mem_nhds ⟨Homeomorph.refl _, rfl⟩)
  obtain ⟨e, he⟩ := hb (fun _ ↦ True)
  let w := chooseWord b M (fun _ ↦ True)
  have hn : range (pack A w) ∈ 𝓝 (e x) := by rw [he]; exact fixed_tail b M
  refine no_image h (e.symm.continuous.comp (continuous_pack A w))
    (mem_of_superset (e.continuous.continuousAt.preimage_mem_nhds hn) ?_)
  rintro y ⟨t, ht⟩
  exact ⟨t, (congrArg e.symm ht).trans (e.symm_apply_apply _)⟩

end TopologyByExample.BranchBox
