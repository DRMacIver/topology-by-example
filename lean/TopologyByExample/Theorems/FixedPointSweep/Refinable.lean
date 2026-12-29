/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Subdivide

/-!
# A refinable supply of grids of prescribed mesh

Starting from any upper bound on the mesh, the family of admissible
grids is nonempty and closed under arbitrarily fine subdivision on
each intermediate skeleton.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

namespace Tiling

variable {m : ℕ} {P : Tiling m} {A B C : Panel m} {x : V m}

variable {δ ε : ℝ} {F : Cuts} (ha : ∀ A ∈ P.faces, F.Aligned A) (k : ℕ)

theorem fine_subdivide (hp : P.Fine δ) : (P.subdivide F k ha).Fine δ := by
  intro A hA x hx y hy
  rcases hA with h | ⟨_, B, hb, _, hs⟩
  · exact hp A h.1 x hx y hy
  · exact hp B hb x (hs hx) y (hs hy)

theorem refines (hf : F.Fine m ε) : (P.subdivide F k ha).grid.Refines P.grid k ε := by
  refine ⟨?_, ?_, ?_⟩
  · intro j hj
    ext D
    constructor
    · rintro ⟨A, hA, hd, rfl⟩
      rcases hA with h | h
      · exact ⟨A, h.1, hd, rfl⟩
      · exact False.elim (hj.not_ge (hd.ge.trans h.dim))
    · rintro ⟨A, hA, hd, rfl⟩
      exact ⟨A, Or.inl ⟨hA, hj.trans_eq hd.symm⟩, hd, rfl⟩
  · rintro _ ⟨A, hA, hd, rfl⟩
    rcases hA with h | ⟨_, B, hb, hB, hs⟩
    · exact False.elim (h.2.ne hd.symm)
    · have he : B.dim = k := hB.antisymm (hd.ge.trans (Panel.dim_mono hs))
      exact ⟨B.region, ⟨B, hb, he, rfl⟩, hs⟩
  · rintro _ ⟨A, hA, hd, rfl⟩
    rcases hA with h | h
    · exact False.elim (h.2.ne hd.symm)
    · exact hf A h.1 h.bound

/-- Grids admitting a rectangular decomposition of the prescribed mesh. -/
def grids (m : ℕ) (δ : ℝ) := {G : Grid m | ∃ P : Tiling m, P.Fine δ ∧ P.grid = G}

theorem refinable (m : ℕ) (δ : ℝ) : Grid.Refinable (grids m δ) := by
  rintro _ ⟨P, hp, rfl⟩ k _ _ ε hε
  obtain ⟨F, ha, hf⟩ := Cuts.fine_aligned P hε
  exact ⟨_, ⟨_, fine_subdivide ha k hp, rfl⟩, refines ha k hf⟩

theorem uniform (m : ℕ) (hδ : 0 < δ) : ∃ F : Cuts, (F.tiling m).Fine δ := by
  obtain ⟨F, _, hf⟩ := Cuts.fine_with ∅ finite_empty m hδ
  exact ⟨F, fun A ha ↦ hf A ha.1 ha.2⟩

theorem grids_nonempty (m : ℕ) (hδ : 0 < δ) : (grids m δ).Nonempty := by
  obtain ⟨F, hf⟩ := uniform m hδ
  exact ⟨_, _, hf, rfl⟩

end Tiling

end TopologyByExample.FixedPointIndex.Sweep
