/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs.Finite
public import TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs.Construct
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
import TopologyByExample.Theorems.SparseTwin007

/-!
# Nonseparable and meagre biconnected groups

Use a single connected graph in the product of the biconnected group
with the product of continuum many lines, assigning values only in
the dense subspace of finitely supported points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs

open TopologicalSpace
open Cardinal hiding univ

open FrontierMined

theorem enough_sample {X : Type} [TopologicalSpace X] [SeparableSpace X] :
    ∃ D : Set X, Dense D ∧ 2 ^ #D ≤ 𝔠 := by
  obtain ⟨D,hd,hd'⟩ := exists_countable_dense X
  exact ⟨D,hd',power_le_power_left
    (by norm_num : (2 : Cardinal.{0}) ≠ 0) (mk_le_aleph0_iff.mpr hd.to_subtype)⟩

private theorem exists_group :
    ∃ (X : Type) (_ : TopologicalSpace X), AdmitsTopologicalGroupStructure X ∧
      BiconnectedSpace X ∧ ¬ SeparableSpace X ∧ ¬ BaireSpace X := by
  let I := ℕ → Bool
  let Z := I → ℝ
  have : Uncountable I := by
    rw [← aleph0_lt_mk_iff]
    unfold I
    rw [mk_arrow,lift_id,lift_id,mk_bool,mk_nat]
    exact aleph0_lt_continuum
  have : SeparableSpace Z := Solutions.CompactAbelian.separableSpace_pi_of_injective
    (fun i : I ↦ i) injective_id
  obtain ⟨D,hd,hb⟩ := enough_sample (X := G × Z)
  let ρ := ((small I).restrictScalars ℚ).subtype
  have he : range ρ = (small I : Set Z) := by
    ext x
    exact ⟨fun ⟨v,he⟩ ↦ he ▸ v.property,fun h ↦ ⟨⟨x,h⟩,rfl⟩⟩
  have hr : DenseRange ρ := by
    rw [DenseRange,he]
    exact small_dense
  have hc : IsPreconnected (range ρ) := by
    rw [he]
    exact (small I).convex.isPreconnected
  obtain ⟨f,hf,hg,hf'⟩ := build D hd hb ρ hr hc
  have hs (x : G × Z) (hx : x ∈ f.graph) : {i | x.2 i ≠ 0}.Finite := by
    have h : x.2 ∈ range ρ := (f.mem_graph_iff _ |>.mp hx).symm ▸ hf' x.1
    rw [he] at h
    exact h
  exact ⟨f.graph,inferInstance,PolishSpaces.admitsTopologicalGroupStructure_of_addGroup,
    hg,not_separable hf hs,not_baire hf hs⟩

/-- A nonseparable biconnected topological group. -/
theorem op7239 : Curated100Frontier7239 := by
  obtain ⟨X,t,hg,hb,hs,_⟩ := exists_group
  exact ⟨X,t,hg,hb,hs⟩

/-- A biconnected topological group failing the Baire property. -/
theorem op7347 : Curated100Frontier7347 := by
  obtain ⟨X,t,hg,hb,_,hm⟩ := exists_group
  exact ⟨X,t,hg,hb,hm⟩

end TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs
