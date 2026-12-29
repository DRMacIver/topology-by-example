/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfilePairCube
import Mathlib.Tactic

/-!
# Compact subsets consist of finitely many words

An infinite compact set would give products of two of its elements
with disjoint finite supports. A single sparse pattern distinguishes
all these products from one. Singleton patterns then exclude every
other possible cluster point.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.SparsePairing


open scoped Pointwise

private theorem outside {K : Set G} (h : K.Infinite) (F : Finset Index) :
    ∃ s, word s ∈ K * K ∧ s.Nonempty ∧ Disjoint s F := by
  let f (x : G) (i : F) := i.val ∈ reprOf x
  obtain ⟨x,hx,y,hy,hxy,he⟩ := h.exists_ne_map_eq_of_mapsTo
    (show MapsTo f K univ from mapsTo_univ _ _) (finite_univ)
  let s := xor (reprOf x) (reprOf y)
  have hw : word s = x * y := by rw [show s = _ from rfl,← wordMul,reprSpec,reprSpec]
  refine ⟨s,hw.symm ▸ Set.mul_mem_mul hx hy,?_,?_⟩
  · by_contra! hn
    rw [hn,wordProd,Finset.prod_empty] at hw
    exact hxy (mul_left_cancel ((bool x).trans hw))
  rw [Finset.disjoint_left]
  intro i hi hi'
  have e : i ∈ reprOf x ↔ i ∈ reprOf y := iff_of_eq (congrFun he ⟨i,hi'⟩)
  simp [s,xor,e] at hi

private theorem value {s : Finset Index} {a i : Index} (ha : a ∈ s)
    (hn : row i a = -1) (hp : ∀ j ∈ s, j ≠ a → row i j = 1) :
    (word s).val i = -1 := by
  rw [wordAt, Finset.prod_eq_single_of_mem _ ha (fun j hj hj' =>
    (symm j i).trans (hp j hj hj')),symm,hn]

private theorem atCluster {s : ℕ → Finset Index} {x : G}
    (h : MapClusterPt x atTop (fun n => word (s n))) {i : Index} {z : Circle}
    (hz : ∀ᶠ n in atTop, (word (s n)).val i = z) : x.val i = z := by
  by_contra hn
  have hf : ∃ᶠ n in atTop, (word (s n)).val i ≠ z :=
    h.frequently ((coordinate i).continuousAt.eventually (isOpen_ne.mem_nhds hn))
  exact hf (hz.mono fun _ ha => not_not.mpr ha)

private theorem disjointCluster {s : ℕ → Finset Index}
    (hd : Pairwise (fun n m => Disjoint (s n) (s m))) {x : G}
    (h : MapClusterPt x atTop (fun n => word (s n))) : x = 1 := by
  let D := ⋃ n, (s n : Set Index)
  have hc : D.Countable := countable_iUnion fun n => (s n).finite_toSet.countable
  obtain ⟨u,rfl⟩ := words x
  by_cases hu : u.Nonempty
  · obtain ⟨a,ha⟩ := hu
    obtain ⟨i,hi⟩ := rich (hc.union u.finite_toSet.countable)
      (sparseFinite (finite_singleton a))
    have h₁ := value ha ((hi a (.inr ha)).1 (mem_singleton _))
      (fun j hj h => (hi j (.inr hj)).2 h)
    have he : ∀ᶠ n in atTop, a ∉ s n := by
      by_cases hn : ∃ n, a ∈ s n
      · obtain ⟨n,hn⟩ := hn
        filter_upwards [eventually_gt_atTop n] with m hm
        exact Finset.disjoint_left.mp (hd hm.ne) hn
      exact Eventually.of_forall (not_exists.mp hn)
    have h₂ : (word u).val i = 1 := by
      apply atCluster h
      filter_upwards [he] with n hn
      rw [wordAt]
      refine Finset.prod_eq_one fun j hj => (symm j i).trans
        ((hi j (.inl (mem_iUnion.mpr ⟨n,hj⟩))).2 ?_)
      rintro (rfl : j = a)
      exact hn hj
    exact (minusNe (h₁.symm.trans h₂)).elim
  rw [Finset.not_nonempty_iff_eq_empty.mp hu,wordProd,Finset.prod_empty]

/-- Every compact subset of the group of finite words is finite. -/
public theorem compactFinite {K : Set G} (hk : IsCompact K) : K.Finite := by
  by_contra h
  obtain ⟨s,t,hs,hd,ht,ht'⟩ := select (fun s => word s ∈ K * K) (outside h)
  have hk' : ∀ᶠ x in map (fun n => word (s n)) atTop, x ∈ K * K :=
    eventually_map.mpr (Eventually.of_forall hs)
  obtain ⟨x,_,hx⟩ := (hk.mul hk).exists_clusterPt_of_frequently hk'.frequently
  obtain rfl := disjointCluster hd hx
  obtain ⟨i,hi⟩ := rich (countable_iUnion fun n => (s n).finite_toSet.countable) ht'
  apply minusNe
  symm
  change (1 : G).val i = -1
  refine atCluster hx (Eventually.of_forall fun n => ?_)
  apply value (ht n) ((hi _ (mem_iUnion.mpr ⟨n,ht n⟩)).1 (mem_range_self n))
  intro j hj hj'
  apply (hi _ (mem_iUnion.mpr ⟨n,hj⟩)).2
  rintro ⟨m,rfl⟩
  by_cases hmn : m = n
  · exact hj' (congrArg t hmn)
  exact Finset.disjoint_left.mp (hd hmn) (ht m) hj

end TopologyByExample.OpenProblems.Resolved.SparsePairing
