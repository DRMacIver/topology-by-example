/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4624.Grid
public import Mathlib.SetTheory.Cardinal.Aleph

/-!
# The countable game on a sum of cubes

Each inning handles one dimension and one grid phase. The chosen open boxes depend
only on the current cover.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Function Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4624

open QagtPartQ1

/-- The topological sum of the finite-dimensional cubes. -/
abbrev Space := Σ n : ℕ, Cube n

private def Legal (U F : Set (Set Space)) : Prop :=
  (∀ V ∈ F, IsOpen V ∧ ∃ W ∈ U, V ⊆ W) ∧ F.PairwiseDisjoint id

private theorem play (n k : ℕ) (U : Set (Set Space)) (hu : U ∈ openCoversSizeLe 2 Space) :
    ∃ F, Legal U F ∧ ∀ x : Cube n, Avoids k x → Sigma.mk n x ∈ ⋃₀ F := by
  let inc : Cube n → Space := Sigma.mk n
  let B := (fun W => inc ⁻¹' W) '' U
  have hopen : ∀ V ∈ B, IsOpen V := by
    rintro _ ⟨W, hW, rfl⟩
    exact (hu.1 W hW).preimage continuous_sigmaMk
  have hcover : ⋃₀ B = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨W, hW, hx⟩ := mem_sUnion.mp (hu.2.1.ge (mem_univ (inc x)))
    exact mem_sUnion.mpr ⟨_, ⟨W, hW, rfl⟩, hx⟩
  obtain ⟨F, hF, hd, hs⟩ := grid_refinement k B hopen hcover
  refine ⟨(fun V => inc '' V) '' F, ⟨?_, ?_⟩, ?_⟩
  · rintro _ ⟨V, hV, rfl⟩
    obtain ⟨ho, _, ⟨W, hW, rfl⟩, hsub⟩ := hF V hV
    exact ⟨isOpenMap_sigmaMk V ho, W, hW, image_subset_iff.mpr hsub⟩
  · rintro _ ⟨V, hV, rfl⟩ _ ⟨W, hW, rfl⟩ hn
    exact (hd hV hW fun h => hn (h ▸ rfl)).image sigma_mk_injective.injOn
      (subset_univ _) (subset_univ _)
  · intro x hx
    obtain ⟨V, hV, hm⟩ := mem_sUnion.mp (hs x hx)
    exact mem_sUnion.mpr ⟨_, ⟨V, hV, rfl⟩, x, hm, rfl⟩

/-- TWO wins the length-ω selective-screenability game on the sum of all finite cubes. -/
theorem wins : TwoWinsSelectiveGame ω (openCoversSizeLe 2 Space) := by
  classical
  let e : (ω : Ordinal.{0}).ToType ≃ ℕ × ℕ := Classical.choice (Cardinal.eq.mp (by
    simp [Cardinal.mk_toType]))
  let S (i : (ω : Ordinal.{0}).ToType) (U : Set (Set Space)) :=
    if h : U ∈ openCoversSizeLe 2 Space then (play (e i).1 (e i).2 U h).choose else ∅
  have hs i U (h : U ∈ openCoversSizeLe 2 Space) : Legal U (S i U) ∧
      ∀ x : Cube (e i).1, Avoids (e i).2 x → Sigma.mk _ x ∈ ⋃₀ S i U := by
    simpa only [S, dite_eq_left h] using (play (e i).1 (e i).2 U h).choose_spec
  refine ⟨fun i history => S i (history ⟨i, le_rfl⟩), fun A hA =>
    ⟨fun i => (hs i (A i) (hA i)).1, eq_univ_of_forall ?_⟩⟩
  rintro ⟨n, x⟩
  obtain ⟨k, hk⟩ := exists_avoids x
  obtain ⟨i, hi⟩ := e.surjective (n, k)
  apply mem_iUnion.mpr
  refine ⟨i, ?_⟩
  have h := (hs i (A i) (hA i)).2
  rw [hi] at h
  exact h x hk

end TopologyByExample.OpenProblems.Solutions.TbeOp4624
