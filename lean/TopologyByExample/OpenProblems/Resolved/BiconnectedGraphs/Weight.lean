/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs.Coding

/-!
# A biconnected group of weight above continuum

At a point of the dense graph, each basic neighborhood controls
only finitely many real coordinates. Every coordinate must be
controlled by some such neighborhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs

open TopologicalSpace
open Cardinal hiding univ


open FrontierMined

private theorem index_le {I X : Type} [TopologicalSpace X] [Nonempty X]
    {A : Set (X × (I → ℝ))} (ha : Dense A) (hw : WeightAtMostContinuum A) :
    #I ≤ 𝔠 := by
  obtain ⟨B,hb,hc⟩ := hw.out
  let x : A := ha.nonempty.to_subtype.some
  let F (U : B) := {i : I | x ∈ U.val ∧ ∀ p ∈ U.val, p.val.2 i < x.val.2 i + 1}
  have hf (U : B) : #(F U) ≤ ℵ₀ := by
    rw [mk_le_aleph0_iff,countable_coe_iff]
    by_cases hx : x ∈ U.val
    · obtain ⟨J,hj⟩ := outside ha (hb.isOpen U.property) ⟨x,hx⟩
      refine J.finite_toSet.countable.mono ?_
      intro i hi
      by_contra hn
      obtain ⟨p,hp,he⟩ := hj i hn (x.val.2 i + 1)
      exact he.not_ge (hi.2 p hp).le
    exact countable_empty.mono fun _ hi ↦ (hx hi.1).elim
  have hs : univ ⊆ ⋃ U, F U := by
    intro i _
    have h : IsOpen {p : A | p.val.2 i < x.val.2 i + 1} :=
      isOpen_lt ((continuous_apply i).comp (continuous_snd.comp continuous_subtypeVal))
        continuous_const
    obtain ⟨U,hu,hx,hU⟩ :=
      hb.exists_subset_of_mem_open (a := x) (lt_add_one (x.val.2 i)) h
    exact mem_iUnion.mpr ⟨⟨U,hu⟩,hx,fun _ hp ↦ hU hp⟩
  obtain ⟨U,hu,-,-⟩ := hb.exists_subset_of_mem_open (mem_univ x) isOpen_univ
  have : Nonempty B := ⟨⟨U,hu⟩⟩
  rw [← mk_univ]
  exact (mk_le_mk_of_subset hs).trans ((mk_iUnion_le F).trans
    ((mul_le_mul' hc (ciSup_le hf)).trans_eq continuum_mul_aleph0))

/-- A biconnected topological group of weight greater than continuum. -/
theorem op7341 : Curated100Frontier7341 := by
  obtain ⟨f,ha,hb⟩ := large_graph
  exact ⟨f.graph,inferInstance,PolishSpaces.admitsTopologicalGroupStructure_of_addGroup,
    hb,fun hw ↦ large_index.not_ge (index_le ha hw)⟩

end TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs
