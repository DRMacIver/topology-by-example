/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MayerVietorisSplitting
public import TopologyByExample.Theorems.SparseTwin030

/-!
# Free homology with at most one generator per degree

Record the finite set of positive degrees containing a generator, over
any coefficient ring. For a path connected space this also determines
the group in degree zero and yields an Euler characteristic formula.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Filter Module

namespace TopologyByExample

universe u

/-- Positive singular homology is free on one generator in precisely the
listed degrees, and zero elsewhere. -/
structure RankOneHomology (R : Type) [CommRing R] (X : Type u) [TopologicalSpace X]
    (s : Finset ℕ) : Prop where
  /-- Only positive degrees are listed. -/
  positive : 0 ∉ s
  /-- The group in each listed degree. -/
  generator : ∀ n ∈ s, Nonempty (SingularHomology R X n ≃ₗ[R] R)
  /-- Vanishing outside the list in positive degrees. -/
  vanish : ∀ n : ℕ, 0 < n → n ∉ s → Subsingleton (SingularHomology R X n)

namespace RankOneHomology

open CWManifolds CWComplexes

variable {R : Type} [CommRing R] {X Y Z : Type u}
  [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z] {s t : Finset ℕ}

/-- A positive dimensional sphere has one positive generator. -/
theorem sphere (R : Type) [CommRing R] {d : ℕ} (hd : 0 < d) :
    RankOneHomology R (EuclSphere d) {d} := by
  refine ⟨by simp [hd.ne], ?_, ?_⟩
  · intro n hn
    obtain rfl := Finset.mem_singleton.mp hn
    exact ⟨singularHomologyEuclSphereTopEquiv R n hd⟩
  · intro n hn h
    exact singularHomology_euclSphere_subsingleton R d hd n hn.ne'
      (mt Finset.mem_singleton.mpr h)

/-- The empty list records a contractible space. -/
theorem contractible (R : Type) [CommRing R] (X : Type u) [TopologicalSpace X]
    [ContractibleSpace X] : RankOneHomology R X ∅ :=
  ⟨Finset.notMem_empty _, by simp, fun _ hn _ ↦ contractible_singularHomology_subsingleton R hn⟩

/-- Transport the list along a homotopy equivalence. -/
theorem of_homotopyEquiv (e : ContinuousMap.HomotopyEquiv Y X) (h : RankOneHomology R X s) :
    RankOneHomology R Y s := by
  refine ⟨h.positive, fun n hn ↦ ?_, fun n hn ha ↦ ?_⟩
  · exact ⟨(homotopyEquivSingularHomologyEquiv R e n).trans (h.generator n hn).some⟩
  · have := h.vanish n hn ha
    exact (homotopyEquivSingularHomologyEquiv R e n).injective.subsingleton

theorem generator_sum (h : RankOneHomology R X s) (g : RankOneHomology R Y t)
    (hst : Disjoint s t) {n : ℕ} (hn : n ∈ s ∪ t) :
    Nonempty ((SingularHomology R X n × SingularHomology R Y n) ≃ₗ[R] R) := by
  rcases Finset.mem_union.mp hn with hx | hy
  · have hp : 0 < n := Nat.pos_of_ne_zero fun he ↦ h.positive (he ▸ hx)
    have := g.vanish n hp (Finset.disjoint_left.mp hst hx)
    let : Unique (SingularHomology R Y n) := uniqueOfSubsingleton 0
    exact ⟨LinearEquiv.prodUnique.trans (h.generator n hx).some⟩
  · have hp : 0 < n := Nat.pos_of_ne_zero fun he ↦ g.positive (he ▸ hy)
    have := h.vanish n hp (Finset.disjoint_right.mp hst hy)
    let : Unique (SingularHomology R X n) := uniqueOfSubsingleton 0
    exact ⟨LinearEquiv.uniqueProd.trans (g.generator n hy).some⟩

theorem vanish_sum (h : RankOneHomology R X s) (g : RankOneHomology R Y t)
    {n : ℕ} (hn : 0 < n) (ha : n ∉ s ∪ t) :
    Subsingleton (SingularHomology R X n × SingularHomology R Y n) := by
  have := g.vanish n hn fun hy ↦ ha (Finset.mem_union_right _ hy)
  have := h.vanish n hn fun hx ↦ ha (Finset.mem_union_left _ hx)
  infer_instance

/-- In a direct sum with disjoint lists of degrees the two lists combine
by union. -/
theorem of_sum (h : RankOneHomology R X s) (g : RankOneHomology R Y t) (hst : Disjoint s t)
    (e : ∀ n, 0 < n → Nonempty ((SingularHomology R X n × SingularHomology R Y n) ≃ₗ[R]
      SingularHomology R Z n)) : RankOneHomology R Z (s ∪ t) := by
  refine ⟨by simp [h.positive, g.positive], fun n hn ↦ ?_, fun n hn ha ↦ ?_⟩
  · have hp : 0 < n := Nat.pos_of_ne_zero fun he ↦ by
      subst n
      simp [h.positive, g.positive] at hn
    exact ⟨(e n hp).some.symm.trans (h.generator_sum g hst hn).some⟩
  · have := h.vanish_sum g hn ha
    exact (e n hn).some.surjective.subsingleton

variable [PathConnectedSpace X]

/-- Add the generator from the path component in degree zero. -/
theorem full (h : RankOneHomology R X s) (n : ℕ) :
    (n ∈ insert 0 s → Nonempty (SingularHomology R X n ≃ₗ[R] R)) ∧
    (n ∉ insert 0 s → Subsingleton (SingularHomology R X n)) := by
  cases n with
  | zero => exact ⟨fun _ ↦ ⟨pathConnectedSingularHomologyZeroEquiv R⟩, by simp⟩
  | succ n =>
    rw [Finset.mem_insert, or_iff_right n.succ_ne_zero]
    exact ⟨h.generator _, h.vanish _ n.succ_pos⟩

/-- The integral version rules out torsion in every degree. -/
theorem torsionFree (h : RankOneHomology ℤ X s) : TorsionFreeHomologySpace X := by
  refine ⟨fun n ↦ ?_⟩
  by_cases hn : n ∈ insert 0 s
  · exact torsionFree_of_linearEquiv_int ((h.full n).1 hn).some
  · exact torsionFree_of_subsingleton ((h.full n).2 hn)

variable {K : Type} [Field K]

/-- The Betti numbers over a field are the indicator of the list with zero added. -/
theorem rank (h : RankOneHomology K X s) (n : ℕ) :
    finrank K (SingularHomology K X n) = if n ∈ insert 0 s then 1 else 0 := by
  split
  · exact ((h.full n).1 ‹_›).some.finrank_eq.trans (Module.finrank_self K)
  · have := (h.full n).2 ‹_›
    exact Module.finrank_zero_of_subsingleton

theorem rank_le (h : RankOneHomology K X s) (n : ℕ) : finrank K (SingularHomology K X n) ≤ 1 := by
  rw [h.rank]
  split <;> decide

/-- The Euler characteristic is the signed count of the listed degrees
together with degree zero. -/
theorem euler (h : RankOneHomology K X s) :
    HasEulerOver K X (∑ n ∈ insert 0 s, (-1 : ℤ) ^ n) := by
  let L := insert 0 s
  have hb (i) (hi : i ∈ L) : i ≤ L.sup id := Finset.le_sup (f := id) hi
  refine ⟨fun n ↦ ?_, ?_, ?_⟩
  · by_cases hn : n ∈ L
    · exact Module.Finite.equiv ((h.full n).1 hn).some.symm
    · have := (h.full n).2 hn
      exact module_finite_of_subsingleton K _
  · filter_upwards [eventually_gt_atTop (L.sup id)] with n hn
    exact (h.full n).2 fun h ↦ hn.not_ge (hb n h)
  · filter_upwards [eventually_ge_atTop (L.sup id)] with n hn
    have hs : L ⊆ Finset.range (n + 1) := fun i hi ↦
      Finset.mem_range.mpr (Nat.lt_succ_of_le ((hb i hi).trans hn))
    rw [partialEuler, ← Finset.sum_subset hs (f := fun k ↦
      (-1 : ℤ) ^ k * (finrank K (SingularHomology K X k) : ℤ))
      (fun i _ hi ↦ by simp [h.rank, show i ∉ insert 0 s from hi])]
    exact Finset.sum_congr rfl fun i hi ↦ by simp [h.rank, show i ∈ insert 0 s from hi]

end RankOneHomology

end TopologyByExample
