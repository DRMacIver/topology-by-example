/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Poles
public import TopologyByExample.Theorems.HalfLineBridges.Density
public import TopologyByExample.Theorems.HalfLineBridges.Trace
public import TopologyByExample.Theorems.SeparationMore
import Mathlib.Tactic.Linarith

/-!
# Regular open sets at the first pole

Every neighbourhood of the omitted point of the first strip covers
both half blocks of all but finitely many leaves. Its closure also
contains their junctions and is a neighbourhood of every non-leaf.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bands

open Circles

variable {X : Type} (T : Layout X) [Countable T.leaf]

theorem joint_closure {U : Set (Space T)} {i : T.leaf}
    (hu : ∀ t : ℝ, -2 ≤ t → blocks T (block (i, true) t) ∈ U) (j : T.leaf) :
    bridges T (block (i, j) 0) ∈ closure U := by
  refine mem_closure_iff.mpr fun W ho hw ↦ ?_
  have hc := (open_bridges T).continuous.comp (block_embedding (i, j)).continuous
  have hv : (bridges T ∘ block (i, j)) ⁻¹' W ∈ 𝓝[<] (0 : ℝ) :=
    nhdsWithin_le_nhds (hc.continuousAt.preimage_mem_nhds (ho.mem_nhds hw))
  obtain ⟨t, ht, ht'⟩ := Filter.nonempty_of_mem
    (inter_mem (Ioo_mem_nhdsLT (neg_one_lt_zero (R := ℝ))) hv)
  refine ⟨_, ht', ?_⟩
  change south (block (i, j) (orient false t)) ∈ U
  rw [overlap _ _ ht]
  exact hu _ (switch_small j ht).1.le

variable [TopologicalSpace X] [T1Space X]

theorem closure_at_first (h : Realizes T) {x : X} (hx : x ∉ T.leaf)
    (U : Set (Space T)) (hu : U ∈ 𝓝 (p T)) : closure U ∈ 𝓝 (embed T x) := by
  obtain ⟨N, hn⟩ := late (open_blocks T).continuous hu
  let E := (fun e : T.leaf × Bool ↦ e.1.val) '' {e | number e < N}
  have he : E.Finite := (few N).image _
  have hxe : x ∉ E := by
    rintro ⟨e, -, rfl⟩
    exact hx e.1.property
  have hm := region_nhds T h (he.isClosed.isOpen_compl.mem_nhds hxe)
  refine mem_of_superset (interior_mem_nhds.mpr hm)
    (((dense_remainder T h).open_subset_closure_inter isOpen_interior).trans
      (closure_minimal ?_ isClosed_closure))
  rintro y ⟨hy, hy'⟩
  obtain ⟨z, hz, hz'⟩ := interior_subset hy
  change y ∈ cell T.leaf z at hz'
  rcases hz' with heq | ⟨i, rfl, b, hb⟩
  · exact (hy' ⟨z, Eq.symm heq⟩).elim
  have hl : ∀ c : Bool, N ≤ number (i, c) :=
    fun c ↦ le_of_not_gt fun hg ↦ hz ⟨(i, c), hg, rfl⟩
  rcases hb with ⟨t, ht, rfl⟩ | ⟨-, j, rfl⟩
  · exact subset_closure (hn _ (hl b) t (by linarith [ht.1]))
  exact joint_closure T (hn _ (hl true)) j

theorem not_semi_hausdorff (h : Realizes T) {x : X} (hx : x ∉ T.leaf) :
    ¬SemiHausdorffSpace (Space T) :=
  SemiHausdorffSpace.obstruction (closure_at_first T h hx) (p_ne T x)

end Bands

end TopologyByExample.HalfLineBridges
