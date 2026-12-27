/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionPetals
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames

/-!
# The neighbourhood game in a Σ-product

An embedding into a Σ-product of first-countable spaces supplies
a winning neighbourhood strategy. Each past reply puts only countably
many new coordinates on the list of tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SigmaGroup

open OrdinalFunction

/-- The neighbourhood player can force convergence in every subspace. -/
theorem wSpace {X : Type} [TopologicalSpace X] (h : SigmaEmbedding X) : WSpace X := by
  classical
  obtain ⟨I, Y, t, a, e, hfirst, he, hc⟩ := h
  constructor
  intro p
  by_cases hn : Nonempty I
  · choose B hb using fun i ↦ (𝓝 (e p i)).exists_antitone_basis
    have hl (x : X) : ∃ f : ℕ → I, ∀ i, e x i ≠ e p i → ∃ n, f n = i := by
      let k := hn.some
      obtain ⟨f, hf⟩ := (((hc x).union (hc p)).insert k).exists_eq_range
        (insert_nonempty _ _)
      refine ⟨f, fun i hi ↦ show i ∈ range f from ?_⟩
      rw [← hf]
      refine mem_insert_of_mem _ (or_iff_not_imp_left.mpr fun hx hp ↦ ?_)
      exact hi ((not_not.mp hx).trans hp.symm)
    choose f hf using hl
    let R (n : ℕ) (s : Fin n → X) :=
      ⋂ j : Fin n, ⋂ k : Fin n,
        let i := f (s j) k
        {x | e x i ∈ B i n}
    refine ⟨R, ?_, ?_⟩
    · intro n s
      exact iInter_mem.mpr fun j ↦ iInter_mem.mpr fun k ↦
        ((continuous_apply _).comp he.continuous).continuousAt.preimage_mem_nhds
          ((hb (f (s j) k)).mem n)
    intro s hs
    apply he.tendsto_nhds_iff.mpr
    apply tendsto_pi_nhds.mpr
    intro i
    by_cases h : ∀ n, e (s n) i = e p i
    · exact tendsto_const_nhds.congr fun n ↦ (h n).symm
    obtain ⟨j, hj⟩ := not_forall.mp h
    obtain ⟨k, hk⟩ := hf _ _ hj
    intro V hv
    obtain ⟨r, hr⟩ := (hb i).mem_iff.mp hv
    apply mem_atTop_sets.mpr
    refine ⟨j + k + r + 1, fun n hn' ↦ hr ((hb i).antitone (show r ≤ n by omega) ?_)⟩
    have hcheck := mem_iInter₂.mp (hs n) (⟨j, by omega⟩ : Fin n) (⟨k, by omega⟩ : Fin n)
    change e (s n) (f (s j) k) ∈ B (f (s j) k) n at hcheck
    rw [hk] at hcheck
    exact hcheck
  refine ⟨fun _ _ ↦ univ, fun _ _ ↦ univ_mem, ?_⟩
  intro s _
  exact he.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr fun i ↦ (hn ⟨i⟩).elim)

end TopologyByExample.SigmaGroup
