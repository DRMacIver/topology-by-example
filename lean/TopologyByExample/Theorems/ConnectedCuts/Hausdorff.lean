/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Gates
public import TopologyByExample.Theorems.ConnectedCuts.Propagation
import Mathlib.Topology.Metrizable.Basic

/-!
# Hausdorffness of the quotient

First prescribe the two labels on every pair of the finitely many
initial rows. Their closed labeled subsets have disjoint open
neighborhoods. Propagation then gives open neighborhoods of the two
classes in the full quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts.Fan

variable {x y z : Source} {N n : ℕ} {W U V : Set Source}

private def initial (N : ℕ) (x : Source) (W : Set Source) : Set Source :=
  {x} ∪ ⋃ i : Fin N, row i.val ∩ W

private theorem initial_closed (h : Gate W) (N : ℕ) (x : Source) : IsClosed (initial N x W) :=
  isClosed_singleton.union (isClosed_iUnion_of_finite fun _ ↦ (h.closed _).1)

private theorem initial_subset (h : x ∈ W) (N : ℕ) : initial N x W ⊆ W :=
  union_subset (singleton_subset_iff.mpr h) (iUnion_subset fun _ ↦ inter_subset_right)

private theorem agrees_initial (h : Gate W) (hu : initial N x W ⊆ U)
    (hv : initial N y Wᶜ ⊆ V) (hd : Disjoint U V) : Agrees N (U ∩ early N) := by
  intro n hn i
  have hm {z : Source} (hz : z ∈ row n) (he : z.1 ≤ N) : z ∈ U ∩ early N ↔ z ∈ W := by
    constructor
    · intro hzu
      by_contra hzw
      exact Set.disjoint_left.mp hd hzu.1 (hv (.inr
        (mem_iUnion.mpr ⟨⟨n, hn⟩, hz, hzw⟩)))
    · exact fun hzw ↦ ⟨hu (.inr (mem_iUnion.mpr ⟨⟨n, hn⟩, hz, hzw⟩)), he⟩
  rw [hm (pair_subset_row n i (old_mem_pair n i)) ((old_first n i).trans hn.le),
    hm (pair_subset_row n i (young_mem_pair n i)) hn]
  exact h.agree _ _

private theorem saturate {S : Set Source}
    (h : ∀ n i, old n i ∈ S ↔ young n i ∈ S) : project ⁻¹' (project '' S) = S := by
  refine subset_antisymm ?_ (subset_preimage_image _ _)
  rintro x ⟨y, hy, he⟩
  rcases project_eq.mp he with rfl | ⟨n, i, hy', hx⟩
  · exact hy
  simp only [pair, mem_insert_iff, mem_singleton_iff] at hy' hx
  rcases hy' with rfl | rfl <;> rcases hx with rfl | rfl
  · exact hy
  · exact (h n i).mp hy
  · exact (h n i).mpr hy
  · exact hy

theorem project_result_open (ho : IsOpen U) (hs : U ⊆ early N) (ha : Agrees N U) :
    IsOpen (project '' result N U) := by
  rw [← quotient_map.isOpen_preimage, saturate (result_agrees hs ha)]
  exact result_open N ho

instance : T2Space Space where
  t2 := by
    intro a b hab
    obtain ⟨x, rfl⟩ := quotient_map.surjective a
    obtain ⟨y, rfl⟩ := quotient_map.surjective b
    obtain ⟨W, hW, hx, hy⟩ := exists_gate hab
    let N := max x.1 y.1
    have hd : Disjoint (initial N x W) (initial N y Wᶜ) :=
      disjoint_compl_right.mono (initial_subset hx N) (initial_subset hy N)
    obtain ⟨U, V, hu, hv, hxU, hyV, huv⟩ := normal_separation
      (initial_closed hW N x) (initial_closed hW.compl N y) hd
    have ha := agrees_initial hW hxU hyV huv
    have hb := agrees_initial hW.compl hyV (by rw [compl_compl]; exact hxU) huv.symm
    refine ⟨_, _, project_result_open (hu.inter (early_open N)) inter_subset_right ha,
      project_result_open (hv.inter (early_open N)) inter_subset_right hb,
      ⟨x, subset_result _ _ ⟨hxU (.inl rfl), show x.1 ≤ N from le_max_left _ _⟩, rfl⟩,
      ⟨y, subset_result _ _ ⟨hyV (.inl rfl), show y.1 ≤ N from le_max_right _ _⟩, rfl⟩, ?_⟩
    have hd' := result_disjoint (N := N) (U := U ∩ early N) (V := V ∩ early N)
      inter_subset_right inter_subset_right (huv.mono inter_subset_left inter_subset_left)
    apply Set.disjoint_left.mpr
    rintro _ ⟨p, hp, rfl⟩ hq
    have hs : p ∈ project ⁻¹' (project '' result N (V ∩ early N)) := hq
    rw [saturate (result_agrees inter_subset_right hb)] at hs
    exact Set.disjoint_left.mp hd' hp hs

end TopologyByExample.ConnectedCuts.Fan
