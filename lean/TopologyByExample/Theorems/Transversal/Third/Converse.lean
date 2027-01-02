/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Third.Supports
public import TopologyByExample.Theorems.AlphaTimingTests.Dual
public import TopologyByExample.Theorems.Transversal.Tests
import TopologyByExample.Theorems.AlphaTimingTests.Third
import TopologyByExample.Theorems.AlphaTimingTests.Subunions
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Spaces.LeafBundle013

/-!
# Recovering the P-point from the full dichotomy

Test the dichotomy on rows projecting injectively onto an increasing
sequence of small sets. Every thinning admits a full transversal.
Cofinite capture on infinitely many rows then gives a common upper bound
modulo finite sets in the dual ideal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha.Transversal.Third

open TopologyByExample.Alpha.Matrix SetTheory Triple Timing Timing.Ultra PowerMatrices TreePiWeights

variable {m : Data} {p q : Ultrafilter ℕ}

/-- A sequence in the infinite-hit ideal can be realized by disjoint
converging graphs over its members, provided they are infinite. -/
theorem graphs {B H T : Set (Set ℕ)} (h : Built m p B H T) {W : ℕ → Set ℕ}
    (hw : ∀ n, W n ∈ H) (hi : ∀ n, (W n).Infinite) :
    ∃ s : ℕ → Set D, Rows (corner m) s ∧ Pairwise (Disjoint on s) ∧
      (∀ n, used (s n) = W n) ∧ ∀ n, InjOn Prod.fst (s n) := by
  classical
  have ht (n) : W n ∈ rowIdeal .infinite (corner m) row := by
    rw [h.infinite]
    exact hw n
  choose A ha ht using ht
  let C (n i : ℕ) := if i ∈ W n then row i ∩ A n else row i
  have hc (n i) : (C n i).Infinite := by
    unfold C
    split
    · exact ht n i ‹_›
    exact row_infinite _
  obtain ⟨u, hu, he⟩ := choose_distinct _ fun k : ℕ ↦ hc (Nat.unpair k).1 (Nat.unpair k).2
  let v (n i) := u (Nat.pair n i)
  have hv {n i k j} (he : v n i = v k j) : n = k ∧ i = j :=
    Prod.mk.inj (Nat.pairEquiv.injective (hu he))
  have hm (n i) (hi : i ∈ W n) : (v n i).1 = i ∧ v n i ∈ A n := by
    have he' : v n i ∈ row i ∩ A n := by
      simpa only [v, C, Nat.unpair_pair, ite_eq_left hi] using he (Nat.pair n i)
    exact he'
  refine ⟨fun n ↦ v n '' W n, fun n ↦ ⟨to_countable _,
    (hi n).image (fun _ _ _ _ he ↦ (hv he).2), (ha n).subset ?_⟩, ?_, ?_, ?_⟩
  · rintro _ ⟨i, hi, rfl⟩
    exact (hm n i hi).2
  · intro n k hne
    apply disjoint_left.mpr
    rintro _ ⟨i, -, rfl⟩ ⟨j, -, he⟩
    exact hne (hv he).1.symm
  · intro n
    refine Subset.antisymm ?_ fun i hi ↦ ⟨_, mem_image_of_mem _ hi, (hm n i hi).1⟩
    rintro _ ⟨_, ⟨i, hi, rfl⟩, rfl⟩
    exact (hm n i hi).1.symm ▸ hi
  rintro n _ ⟨i, hi, rfl⟩ _ ⟨j, hj, rfl⟩ he
  exact congrArg (v n) ((hm n i hi).1.symm.trans (he.trans (hm n j hj).1))

/-- Any infinite thinning of these graphs still has infinite
projections, so a single small set of columns suffices for all hits. -/
theorem hasFull_of_injective (h : Built m p (dual q) (dual q) (dual q))
    {s : ℕ → Set D} (hs : Rows (corner m) s) (hi : ∀ n, InjOn Prod.fst (s n)) :
    HasFull (corner m) s := by
  intro t ht hin
  have hr : Rows (corner m) t := fun n ↦
    ⟨to_countable _, hin n, (hs n).2.2.subset (ht n)⟩
  obtain ⟨L, hl, he⟩ := meet_all q (fun n ↦ used (t n))
  apply rowIdeal.infinite_subset
  refine (h.merge.row_iff hr (by simp)).mpr ⟨_, columns h hl, fun n _ ↦ ?_⟩
  let S : Set D := t n
  change (S ∩ Prod.fst ⁻¹' L).Infinite
  apply Set.Infinite.of_image Prod.fst
  rw [image_inter_preimage]
  exact he n ((hin n).image ((hi n).mono (ht n)))

/-- For equal bounds dual to an ultrafilter, the full dichotomy
forces that ultrafilter to be a P-point. -/
theorem pPoint_of_fullAt (h : Built m p (dual q) (dual q) (dual q))
    (hf : FullAt (corner m)) : IsPPointUltrafilter q := by
  have hq := free_of_law (h.nested.hit.law fun he ↦
    (show univ ∈ dual q from he.symm ▸ mem_univ _) Filter.univ_mem)
  apply (pPoint_iff hq).mpr
  intro I hi
  obtain ⟨B, -, hb, hB⟩ := tall q _ infinite_univ
  let W (n) := B ∪ ⋃ i ∈ Iic n, (I i)ᶜ
  have hw (n) : W n ∈ dual q := by
    intro he
    rcases Ultrafilter.union_mem_iff.mp he with he | he
    · exact hB he
    obtain ⟨i, -, he⟩ := (Ultrafilter.finite_biUnion_mem_iff (finite_Iic n)).mp he
    exact Ultrafilter.compl_mem_iff_notMem.mp he (hi i)
  obtain ⟨s, hs, hd, he, hj⟩ := graphs h hw fun _ ↦ hb.mono subset_union_left
  obtain ⟨A, ha, hA⟩ := hf s hs hd (hasFull_of_injective h hs hj)
  refine ⟨(used A)ᶜ, Ultrafilter.compl_mem_iff_notMem.mpr (h.allowed ha).hit, fun i ↦ ?_⟩
  obtain ⟨n, hn, hle⟩ := (show {n | (s n \ A).Finite}.Infinite from hA).exists_gt i
  refine (hn.image Prod.fst).subset fun k hk ↦ ?_
  have hk' : k ∈ W n := .inr (mem_iUnion₂.mpr ⟨i, hle.le, hk.2⟩)
  obtain ⟨z, hz, rfl⟩ := (he n).symm.subset hk'
  exact ⟨z, ⟨hz, fun h ↦ hk.1 (mem_image_of_mem _ h)⟩, rfl⟩

end TopologyByExample.Alpha.Transversal.Third
