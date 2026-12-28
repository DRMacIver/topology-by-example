/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchBoxUniformity

/-!
# Simultaneous tests give a clopen basis on the uniform power

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.BranchBox

namespace Space

variable {A : Set Branch} {x y z : Space A} {N : ℕ} {F : Set A}

/-- The letter in position n. -/
def coord (x : Space A) (n : ℕ) : Letter A := UniformFun.toFun x n

/-- Require the same bound and the same tests in every position. -/
def agree (N : ℕ) (F : Set A) (x y : Space A) :=
  ∀ n, Letter.agrees N F (x.coord n) (y.coord n)

theorem agree.refl (N : ℕ) (F : Set A) (x : Space A) : agree N F x x :=
  fun _ ↦ Letter.agrees.refl _ _ _

theorem agree.symm (h : agree N F x y) : agree N F y x := fun n ↦ (h n).symm

theorem agree.trans (h : agree N F x y) (g : agree N F y z) : agree N F x z :=
  fun n ↦ (h n).trans (g n)

theorem agree.mono {M : ℕ} {G : Set A} (h : agree N F x y) (hn : M ≤ N)
    (hf : G ⊆ F) : agree M G x y :=
  fun n ↦ (h n).mono hn hf

/-- Every neighbourhood contains a simultaneous equivalence class. -/
theorem basis {W : Set (Space A)} :
    W ∈ 𝓝 x ↔ ∃ N F, F.Finite ∧ ∀ y, agree N F x y → y ∈ W := by
  rw [(UniformFun.hasBasis_nhds ℕ (Letter A) x).mem_iff]
  constructor
  · rintro ⟨V, hv, hs⟩
    obtain ⟨N, F, hf, he⟩ := Letter.mem_iff.mp hv
    exact ⟨N, F, hf, fun y hy ↦ hs fun n ↦ he (hy n)⟩
  rintro ⟨N, F, hf, hs⟩
  exact ⟨_, Letter.basic N hf, fun y hy ↦ hs y hy⟩

/-- Basic sets are unions of equivalence classes, as are their complements. -/
theorem clopen (x : Space A) (N : ℕ) (hf : F.Finite) :
    IsClopen {y | agree N F x y} := by
  constructor
  · rw [← isOpen_compl_iff]
    exact isOpen_iff_mem_nhds.mpr fun y hy ↦ basis.mpr
      ⟨N, F, hf, fun z hz h ↦ hy (agree.trans h hz.symm)⟩
  exact isOpen_iff_mem_nhds.mpr fun y hy ↦ basis.mpr
    ⟨N, F, hf, fun z hz ↦ agree.trans hy hz⟩

/-- Projection to any one letter is continuous. -/
theorem continuous_coord (n : ℕ) : Continuous (fun x : Space A ↦ x.coord n) :=
  (UniformFun.uniformContinuous_eval (Letter A) n).continuous

/-- Agreement up to the level of a letter keeps the entire letter fixed. -/
theorem freeze (h : agree N F x y) (n : ℕ) (hn : (x.coord n).level < N) :
    x.coord n = y.coord n :=
  (h n).2.1 hn

end Space

end TopologyByExample.BranchBox
