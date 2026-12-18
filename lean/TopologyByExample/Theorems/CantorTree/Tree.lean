/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorTree.TreeRequests

/-!
# Countable bundle families for the metric biconnected construction

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample.MetricZFC
open MillerPlane Conj5Carrier

attribute [local instance] cc td pe ne

open Growth

/-- A countable family of compact bundles with all finite pin extensions, built
simultaneously with the independent core. -/
theorem exists_tree : ∃ D : Core, Nonempty (Tree D) := by
  classical
  obtain ⟨R, hr⟩ := exists_root
  let s : Stage R := ⟨core, {R}, finite_singleton _, by simp, by
    rintro A (rfl : A = R) B (rfl : B = A)
    exact Or.inl rfl⟩
  obtain ⟨f, hf, hm, hs⟩ := schedule s requests countable_requests dense_requests
  let N := ⋃ n, (f n).nodes
  have mem (B : Bundle) {n} (h : B ∈ (f n).nodes) : B.plane ∈ Bundle.plane '' N :=
    ⟨B, mem_iUnion.mpr ⟨n,h⟩, rfl⟩
  have pp (n) : pins (f n).core ⊆ pins (limitCore hm) :=
    pins_mono (subset_iUnion (fun i ↦ (f i).core.points) n)
  have hw {B : Bundle} (h : B ∈ N) {U : Set cantorSet} (ho : IsOpen U) (hn : U.Nonempty) :
      ∃ m, Window B U (f m) := by
    obtain ⟨n, hb⟩ := mem_iUnion.mp h
    obtain ⟨x, hx⟩ := hn
    obtain ⟨W, hW, _, hw⟩ := (isBasis_countableBasis cantorSet).exists_subset_of_mem_open hx ho
    obtain ⟨m, ⟨A, ha, E, he, has, hes, V, hv, hvn, hvw, hq⟩, z, hz, hzy⟩ :=
      hs n (Window B W) (Or.inl ⟨(⟨B,hb⟩, ⟨W,hW⟩), rfl⟩)
    exact ⟨m, ⟨A, ha, E, he, has, hes, V, hv, hvn, hvw.trans hw, hq⟩, z, hw hz, hzy⟩
  refine ⟨limitCore hm, ⟨⟨R.plane, R.compact, hr, Bundle.plane '' N,
    (countable_iUnion fun n ↦ (f n).fin.countable).image _, mem R (n := 0) ?_,
    ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩⟩
  · rw [hf]
    exact mem_singleton _
  · rintro _ ⟨B,hB,rfl⟩
    obtain ⟨n,h⟩ := mem_iUnion.mp hB
    exact (f n).sub _ h
  · rintro _ ⟨B,-,rfl⟩
    exact B.compact
  · rintro _ ⟨B,-,rfl⟩ _ ⟨p,rfl⟩
    exact B.band p
  · rintro _ ⟨B,-,rfl⟩ x
    exact ⟨_, (B.mem).mpr ⟨Classical.arbitrary _, rfl⟩⟩
  · rintro _ ⟨B,-,rfl⟩ p hp -
    exact B.thick p hp
  · rintro _ ⟨B,hb,rfl⟩
    apply dense_iff_inter_open.mpr
    intro U ho hn
    obtain ⟨m, -, x, hx, y, hy, hp⟩ := hw hb ho hn
    exact ⟨x,hx,y,hy,pp m hp⟩
  · rintro _ ⟨B,hb,rfl⟩ _ ⟨A,ha,rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hb
    obtain ⟨m, hm'⟩ := mem_iUnion.mp ha
    rcases (f (max n m)).ok B ((hm (le_max_left n m)).2 hn)
      A ((hm (le_max_right n m)).2 hm') with rfl | h | h | h
    · exact Or.inl Subset.rfl
    · exact Or.inl h.1
    · exact Or.inr (Or.inl h.1)
    exact Or.inr (Or.inr (h.trans (pp _)))
  · rintro _ ⟨B,hB,rfl⟩ F H hF hH hd ε hε
    obtain ⟨n, hn⟩ := mem_iUnion.mp hB
    obtain ⟨m, hm'⟩ := pins_stage hm (F.finite_toSet.union H.finite_toSet)
      (union_subset (hF.trans inter_subset_right) hH)
    let k := max n m
    have hk := hm'.trans (pins_mono (hm (le_max_right n m)).1)
    have hf' : (↑F : Set (ℝ × ℝ)) ⊆ pins (f k).core := subset_union_left.trans hk
    have hh' : (↑H : Set (ℝ × ℝ)) ⊆ pins (f k).core := subset_union_right.trans hk
    obtain ⟨j,hj⟩ := exists_nat_one_div_lt hε
    obtain ⟨i, hi⟩ := hs k (fun t ↦ ↑F ⊆ B.plane →
      Disjoint (↑F : Set (ℝ × ℝ)) ↑H → Fork t.nodes B ↑F ↑H (1 / ((j : ℝ) + 1)))
      (Or.inr ⟨(⟨B,(hm (le_max_left n m)).2 hn⟩,
        ⟨_, F.finite_toSet, hf'⟩, ⟨_, H.finite_toSet, hh'⟩, j), rfl⟩)
    obtain ⟨A, ha, E, he, hab, heb, hfe, hh, hat, het, hav⟩ :=
      hi (hF.trans inter_subset_left) (Finset.disjoint_coe.mpr hd)
    exact ⟨_, mem A ha, _, mem E he, hab, heb, hfe, hh,
      fun x y z hy hz ↦ (hat x y z hy hz).trans hj.le,
      fun x y z hy hz ↦ (het x y z hy hz).trans hj.le, hav.trans (hf'.trans (pp k))⟩
  · rintro _ ⟨B,hb,rfl⟩ U ho hn
    obtain ⟨m, ⟨A,ha,E,he,hab,heb,h⟩, -⟩ := hw hb ho hn
    exact ⟨_, mem A ha, _, mem E he, hab, heb, h⟩

end TopologyByExample.MetricZFC
