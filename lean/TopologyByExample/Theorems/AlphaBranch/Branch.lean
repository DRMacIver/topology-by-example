/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Boundary
public import TopologyByExample.Theorems.AlphaRigidity.Intervals
public import TopologyByExample.Spaces.PsiBranchMap
public import TopologyByExample.Theorems.Consolidated.TbeOp0149
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Choosing rows of nodes on a λ′-set of branches

Concentrate each row near one point of Cantor space. The λ′ property
provides countably many closed sets covering all the other labels while
omitting these countably many points. Thin each row to miss the first
few closed sets, and discard finitely many further nodes on the first
few exceptional branches. The union meets every row infinitely but
every labelled branch finitely.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Branch

open Ellentuck PsiPartitions Orthogonal OpenProblems.Solutions.TbeOp0149

variable {T : Set Bits}

/-- Each infinite family of nodes has a point whose every neighbourhood
contains infinitely many whole cylinders from the family. An integer
which codes no node represents an empty cylinder. -/
theorem concentrate {S : Set ℕ} (h : S.Infinite) :
    ∃ y : Bits, ∀ U : Set Bits, IsOpen U → y ∈ U →
      {p ∈ S | ∀ x : Bits, p ∈ range (prefixCode x) → x ∈ U}.Infinite := by
  let b := h.natEmbedding _
  obtain ⟨y, φ, hφ, ht⟩ := SeqCompactSpace.tendsto_subseq
    (fun n ↦ (FullTree.repr (b n).val).1)
  let a (n : ℕ) := (b (φ n)).val
  have ha : Injective a := Subtype.val_injective.comp (b.injective.comp hφ.injective)
  refine ⟨y, fun U ho hy ↦ ?_⟩
  obtain ⟨_, ⟨z, k, rfl⟩, hk, hs⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool)).exists_subset_of_mem_open hy ho
  have hf := (finite_Iio k).biUnion (fun i _ ↦ PrefixIntervals.finite_codes i)
  have he : ∀ᶠ n in atTop, a n ∉ ⋃ i ∈ Iio k, PrefixIntervals.codes i := by
    rw [← Nat.cofinite_eq_atTop]
    exact (hf.preimage ha.injOn).subset fun _ h' ↦ not_not.mp h'
  have hv := ht.eventually ((PiNat.isOpen_cylinder (fun _ ↦ Bool) z k).mem_nhds hk)
  obtain ⟨N, hN⟩ := eventually_atTop.mp (he.and hv)
  apply ((Ici_infinite N).image ha.injOn).mono
  rintro _ ⟨n, hn, rfl⟩
  refine ⟨(b (φ n)).property, ?_⟩
  rintro x ⟨m, hm⟩
  have hmk : k ≤ m := le_of_not_gt fun h' ↦ (hN n hn).1
    (mem_iUnion₂.mpr ⟨m, h', x, hm⟩)
  have hz : (FullTree.repr (a n)).1 ∈ PiNat.cylinder z k := (hN n hn).2
  have hrep := FullTree.repr_code x m
  rw [hm] at hrep
  exact hs (PiNat.mem_cylinder_iff.mpr fun i hi ↦
    (prefixCode_agree (hm.trans hrep.symm) (hi.trans_le hmk)).trans
      (PiNat.mem_cylinder_iff.mp hz i hi))

/-- For λ′-labels the sets meeting every labelled path finitely
admit simultaneous infinite intersections. -/
theorem amalgamate (hl : LambdaPrime T) {s : ℕ → Set ℕ} (hi : ∀ n, (s n).Infinite)
    (ha : ∀ n, Avoids (range (branches T).trace) (s n)) :
    ∃ B ⊆ ⋃ n, s n, Avoids (range (branches T).trace) B ∧ ∀ n, (s n ∩ B).Infinite := by
  classical
  choose y hy using fun n ↦ concentrate (hi n)
  obtain ⟨K, hk, hd, hc⟩ := hl (range y) (countable_range y)
  let V (n) := (⋃ j ∈ Iic n, K j)ᶜ
  have ho (n) : IsOpen (V n) :=
    ((finite_Iic n).isClosed_biUnion fun j _ ↦ hk j).isOpen_compl
  have hv (n) : y n ∈ V n := fun h ↦ by
    obtain ⟨j, -, hj⟩ := mem_iUnion₂.mp h
    exact disjoint_left.mp (hd j) hj (mem_range_self n)
  let R (n) := {p ∈ s n | ∀ x : Bits, p ∈ range (prefixCode x) → x ∈ V n}
  let Q (j) := if y j ∈ T then range (prefixCode (y j)) else ∅
  have hq (n j) : (s n ∩ Q j).Finite := by
    by_cases hj : y j ∈ T
    · simp only [Q, ite_eq_left hj]
      exact ha n _ (mem_range_self (⟨y j, hj⟩ : T))
    simp only [Q, ite_eq_right hj, inter_empty]
    exact finite_empty
  let A (n) := R n \ ⋃ j ∈ Iic n, Q j
  let B := ⋃ n, A n
  have hsub (n) : A n ⊆ s n := fun _ h ↦ h.1.1
  refine ⟨B, iUnion_mono hsub, ?_, fun n ↦ ?_⟩
  · rintro _ ⟨x, rfl⟩
    have miss : ∃ j, ∀ n ≥ j, Disjoint (A n) ((branches T).trace x) := by
      by_cases h : x.val ∈ range y
      · obtain ⟨j, hj⟩ := h
        refine ⟨j, fun n hn ↦ disjoint_left.mpr fun p hp h' ↦ hp.2 ?_⟩
        exact mem_iUnion₂.mpr ⟨j, hn, by simp only [Q, hj, x.property, ite_true]; exact h'⟩
      obtain ⟨j, hj⟩ := hc x.val x.property h
      exact ⟨j, fun n hn ↦ disjoint_left.mpr fun p hp h' ↦
        hp.1.2 x.val h' (mem_iUnion₂.mpr ⟨j, hn, hj⟩)⟩
    obtain ⟨j, hj⟩ := miss
    refine ((finite_Iio j).biUnion fun n _ ↦ ha n _ (mem_range_self x)).subset fun p hp ↦ ?_
    obtain ⟨n, hn⟩ := mem_iUnion.mp hp.1
    exact mem_iUnion₂.mpr ⟨n, lt_of_not_ge fun h ↦ disjoint_left.mp (hj n h) hn hp.2,
      hsub n hn, hp.2⟩
  have hfin := (finite_Iic n).biUnion fun j _ ↦ hq n j
  apply ((show (R n).Infinite from hy n (V n) (ho n) (hv n)).sdiff hfin).mono
  intro p hp
  refine ⟨hp.1.1, mem_iUnion.mpr ⟨n, hp.1, fun h ↦ hp.2 ?_⟩⟩
  obtain ⟨j, hj, h'⟩ := mem_iUnion₂.mp h
  exact mem_iUnion₂.mpr ⟨j, hj, hp.1.1, h'⟩

/-- A λ′-set of branches gives α₂ on its compactified Ψ-space. -/
theorem two_of_lambdaPrime (hl : LambdaPrime T) :
    Space .two (branches T).compactum := by
  let A := range (branches T).trace
  apply (Psi.space_iff_selects (branches T).almostDisjoint (converges_iff A)).mpr
  intro s hs _
  obtain ⟨B, hb, hB, h⟩ := amalgamate hl (s := s) (fun n ↦ (hs n).2.1)
    (fun n ↦ (converges_iff _ _).mp (hs n).2.2)
  exact ⟨B, hb, to_countable _, (h 0).mono inter_subset_right, (converges_iff _ _).mpr hB, h⟩

end TopologyByExample.Alpha.Branch
