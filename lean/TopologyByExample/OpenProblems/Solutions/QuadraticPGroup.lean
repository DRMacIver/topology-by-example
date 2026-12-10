/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.RecentProgress3Part2
import Mathlib.Data.Finsupp.Encodable
import Mathlib.Data.Finsupp.Basic
import Mathlib.Algebra.BigOperators.Finsupp.Basic

/-!
# A regular Lindelöf P-space semitopological group with discontinuous doubling

This answers the semitopological case of Open Problem 4.4.4 in
Arhangel'skii and Tkachenko, *Topological Groups and Related Structures* (2008), p. 254.

Let `V` be the direct sum of real-indexed copies of the integers, and put `G = V × ℤ`.
Label each point `(v,z)` by the integer `z + ∑ i, (v i)²`. A basic neighborhood fixes the
label and the values of the vector on any specified countable set of coordinates.
The resulting clopen neighborhoods separate points and are closed under countable
intersections at each point. For Lindelöfness, refine an open cover by choosing one such
neighborhood at each point. Enlarge a countable coordinate set in countably many stages
until it contains all the chosen coordinates of points supported on it. Restricting a
vector to this set and correcting the integer to keep its label places it in one of a
countable family of covering neighborhoods.

Translation by a fixed vector changes labels by an affine function of the coordinates in
its finite support, so each translation is continuous. Every neighborhood of zero contains
a point with vector equal to one in one fresh coordinate and integer component minus one.
Doubling this point changes its label from zero to two. Thus multiplication fails to be
jointly continuous. The paratopological case is treated separately in `TbeOp1125`.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

noncomputable section
open Topology TopologicalSpace Set Filter Function

namespace TopologyByExample.OpenProblems.Solutions.QuadraticPGroup

private abbrev V := ℝ →₀ ℤ
private abbrev G := V × ℤ

private def sq (v : V) : ℤ := v.sum fun _ n => n ^ 2
private def label (x : G) := x.2 + sq x.1

private theorem expand (u v : V) :
    sq (u + v) = sq u + sq v + 2 * (∑ i ∈ u.support, u i * v i) := by
  classical
  let t := u.support ∪ v.support
  have ht : (u + v).support ⊆ t := Finsupp.support_add
  have hdot : (∑ i ∈ u.support, u i * v i) = ∑ i ∈ t, u i * v i :=
    Finset.sum_subset Finset.subset_union_left (fun i _ hi => by
      simp [Finsupp.notMem_support_iff.mp hi])
  rw [hdot]
  unfold sq
  rw [(u + v).sum_of_support_subset ht _ (by simp),
    u.sum_of_support_subset (s := t) Finset.subset_union_left _ (by simp),
    v.sum_of_support_subset (s := t) Finset.subset_union_right _ (by simp)]
  simp only [Finset.mul_sum, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  simp only [Finsupp.add_apply]
  ring

private def B (x : G) (S : Set ℝ) : Set G :=
  {y | label y = label x ∧ ∀ i ∈ S, y.1 i = x.1 i}

private theorem refl (x : G) (S : Set ℝ) : x ∈ B x S := ⟨rfl, fun _ _ => rfl⟩

private theorem anti {S T : Set ℝ} {x : G} (h : S ⊆ T) : B x T ⊆ B x S :=
  fun _ hy => ⟨hy.1, fun i hi => hy.2 i (h hi)⟩

private theorem trans {x y z : G} {S : Set ℝ} (hy : y ∈ B x S) (hz : z ∈ B y S) :
    z ∈ B x S := ⟨hz.1.trans hy.1, fun i hi => (hz.2 i hi).trans (hy.2 i hi)⟩

@[instance_reducible] private def topG : TopologicalSpace G where
  IsOpen U := ∀ x ∈ U, ∃ S : Set ℝ, S.Countable ∧ B x S ⊆ U
  isOpen_univ _ _ := ⟨∅, countable_empty, subset_univ _⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨s, hs, h₁⟩ := hU x hx.1
    obtain ⟨t, ht, h₂⟩ := hV x hx.2
    exact ⟨s ∪ t, hs.union ht, subset_inter (fun y hy => h₁ (anti subset_union_left hy))
      (fun y hy => h₂ (anti subset_union_right hy))⟩
  isOpen_sUnion U hU x hx := by
    obtain ⟨u, hu, hx⟩ := hx
    obtain ⟨s, hs, h⟩ := hU u hu x hx
    exact ⟨s, hs, h.trans (subset_sUnion_of_mem hu)⟩

section
private local instance : TopologicalSpace G := topG

private theorem openB {x : G} {s : Set ℝ} (hs : s.Countable) : IsOpen (B x s) :=
  fun _ hy => ⟨s, hs, fun _ hz => trans hy hz⟩

private theorem nb (x : G) {u : Set G} : u ∈ 𝓝 x ↔ ∃ s : Set ℝ, s.Countable ∧ B x s ⊆ u := by
  constructor
  · intro hu
    obtain ⟨v, hvu, hvo, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨s, hs, h⟩ := hvo x hx
    exact ⟨s, hs, h.trans hvu⟩
  · rintro ⟨s, hs, h⟩
    exact mem_of_superset ((openB hs).mem_nhds (refl _ _)) h

private theorem closedB {x : G} {s : Set ℝ} (hs : s.Countable) : IsClosed (B x s) := by
  apply isOpen_compl_iff.mp
  intro y hy
  refine ⟨s, hs, fun z hz hzx => hy ?_⟩
  exact ⟨hz.1.symm.trans hzx.1, fun i hi => (hz.2 i hi).symm.trans (hzx.2 i hi)⟩

private theorem sep : T3Space G := by
  let : RegularSpace G := RegularSpace.of_exists_mem_nhds_isClosed_subset fun x u hu => by
    obtain ⟨s, hs, h⟩ := (nb x).mp hu
    exact ⟨B x s, (openB hs).mem_nhds (refl _ _), closedB hs, h⟩
  let : T1Space G := ⟨fun x => by
    apply isOpen_compl_iff.mp
    intro y hy
    let s := (↑x.1.support : Set ℝ) ∪ ↑y.1.support
    refine ⟨s, x.1.support.finite_toSet.countable.union y.1.support.finite_toSet.countable,
      fun z hz he => hy ?_⟩
    obtain rfl := mem_singleton_iff.mp he
    have hv : y.1 = z.1 := by
      ext i
      by_cases hi : i ∈ s
      · exact (hz.2 i hi).symm
      · have h₁ : i ∉ z.1.support := fun hh => hi (Or.inl hh)
        have h₂ : i ∉ y.1.support := fun hh => hi (Or.inr hh)
        exact (Finsupp.notMem_support_iff.mp h₂).trans (Finsupp.notMem_support_iff.mp h₁).symm
    exact Prod.ext hv (by have h := hz.1; unfold label at h; rw [hv] at h; omega)⟩
  exact ⟨⟩

private theorem pspace : IsPSpace G := by
  intro u hu x hx
  choose s hs hsub using fun n => hu n x (mem_iInter.mp hx n)
  refine ⟨⋃ n, s n, countable_iUnion hs, fun y hy => mem_iInter.mpr fun n => ?_⟩
  exact hsub n (anti (subset_iUnion s n) hy)

private def inside (s : Set ℝ) : Set G := {x | ↑x.1.support ⊆ s}

private theorem count_inside {s : Set ℝ} (hs : s.Countable) : (inside s).Countable := by
  classical
  let := hs.to_subtype
  let g (p : (s →₀ ℤ) × ℤ) : G := (Finsupp.extendDomain p.1, p.2)
  apply (countable_range g).mono
  intro x hx
  exact ⟨(x.1.subtypeDomain (· ∈ s), x.2),
    Prod.ext (Finsupp.extendDomain_subtypeDomain _ hx) rfl⟩

private theorem lindelof : LindelofSpace G := by
  classical
  constructor
  apply isLindelof_iff_countable_subcover.mpr
  intro ι U hopen hcover
  choose idx hidx using fun x : G => mem_iUnion.mp (hcover (mem_univ x))
  choose s hs hsub using fun x : G => hopen (idx x) x (hidx x)
  let next (S : Set ℝ) : Set ℝ := S ∪ ⋃ x ∈ inside S, s x
  let L : ℕ → Set ℝ := Nat.rec ∅ fun _ T => next T
  have hc (n : ℕ) : (L n).Countable := by
    induction n with
    | zero => exact countable_empty
    | succ n ih => exact ih.union ((count_inside ih).biUnion fun x _ => hs x)
  have hm : Monotone L := monotone_nat_of_le_succ fun _ => subset_union_left
  let C := ⋃ n, L n
  have fin (t : Finset ℝ) (ht : (t : Set ℝ) ⊆ C) : ∃ n, (t : Set ℝ) ⊆ L n := by
    induction t using Finset.induction_on with
    | empty => exact ⟨0, by simp⟩
    | insert a t _ ih =>
      obtain ⟨i, hi⟩ := mem_iUnion.mp (ht (Finset.mem_insert_self a t))
      obtain ⟨j, hj⟩ := ih (fun _ hy => ht (Finset.mem_insert_of_mem hy))
      exact ⟨max i j, fun y hy => by
        rcases Finset.mem_insert.mp hy with rfl | hy
        · exact hm (le_max_left ..) hi
        · exact hm (le_max_right ..) (hj hy)⟩
  refine ⟨idx '' inside C, (count_inside (countable_iUnion hc)).image _, ?_⟩
  intro x _
  let v := x.1.filter (· ∈ C)
  let y : G := (v, label x - sq v)
  have hy : y ∈ inside C := by
    intro i hi
    have hh := Finsupp.mem_support_iff.mp hi
    by_contra hn
    simp [y, v, hn] at hh
  obtain ⟨n, hn⟩ := fin (y.1.support) hy
  have hSC : s y ⊆ C := (show s y ⊆ L (n + 1) from
    (subset_biUnion_of_mem hn).trans subset_union_right).trans (subset_iUnion L (n + 1))
  refine mem_iUnion₂.mpr ⟨_, mem_image_of_mem idx hy, hsub y ⟨by simp [y, label], ?_⟩⟩
  intro i hi
  simp [y, v, hSC hi]

private theorem leftCont (a : G) : Continuous (fun x : G => a + x) := by
  apply continuous_def.mpr
  intro U hU x hx
  obtain ⟨s, hs, hsub⟩ := hU (a + x) hx
  refine ⟨s ∪ ↑a.1.support, hs.union a.1.support.finite_toSet.countable,
    fun y hy => hsub ⟨?_, ?_⟩⟩
  · have he : (∑ i ∈ a.1.support, a.1 i * y.1 i) = ∑ i ∈ a.1.support, a.1 i * x.1 i :=
      Finset.sum_congr rfl fun i hi => by rw [hy.2 i (Or.inr hi)]
    have hl := hy.1
    change y.2 + sq y.1 = x.2 + sq x.1 at hl
    change a.2 + y.2 + sq (a.1 + y.1) = a.2 + x.2 + sq (a.1 + x.1)
    rw [expand, expand, he]
    omega
  · intro i hi
    change a.1 i + y.1 i = a.1 i + x.1 i
    rw [hy.2 i (Or.inl hi)]

private theorem no_double : ¬ Continuous (fun x : G => x + x) := by
  classical
  intro h
  have hpre := (openB (x := (0 : G)) countable_empty).preimage h
  obtain ⟨s, hs, hsub⟩ := hpre 0 (by simpa using refl (0 : G) ∅)
  obtain ⟨i, hi⟩ : sᶜ.Nonempty := by
    apply nonempty_compl.mpr
    rintro rfl
    exact not_countable_univ (α := ℝ) hs
  let e : G := (Finsupp.single i 1, -1)
  have he : e ∈ B 0 s := by
    refine ⟨?_, fun j hj => ?_⟩
    · simp [e, label, sq, Finsupp.sum_single_index]
    · have hji : j ≠ i := fun h => hi (h ▸ hj)
      simp [e, hji.symm]
  have bad := (hsub he).1
  have hadd : Finsupp.single i (1 : ℤ) + Finsupp.single i 1 = Finsupp.single i 2 := by
    rw [← Finsupp.single_add]
    rfl
  change (-1 + -1 : ℤ) + sq (Finsupp.single i 1 + Finsupp.single i 1) = label 0 at bad
  norm_num [hadd, label, sq, Finsupp.sum_single_index] at bad

/-- The semitopological case of Open Problem 4.4.4 has a negative answer. -/
theorem not_regular_lindelof_p_semi_is_group :
    ¬ ArhangelskiiTkachenkoGroups1.At444RegularLindelofPSemiIsGroup := by
  intro h
  let : TopologicalSpace (Multiplicative G) := topG
  have hsemi : IsSemitopologicalGroup (Multiplicative G) := by
    refine ⟨fun a => leftCont a, fun a => ?_⟩
    change Continuous (fun x : G => x + Multiplicative.toAdd a)
    simpa only [add_comm (Multiplicative.toAdd a)] using leftCont (Multiplicative.toAdd a)
  let : T3Space (Multiplicative G) := sep
  let : IsTopologicalGroup (Multiplicative G) :=
    h _ hsemi inferInstance inferInstance lindelof pspace
  exact no_double (continuous_id.mul (M := Multiplicative G) continuous_id)

/-- The same group disproves the Hausdorff version in Tkachenko's later survey. -/
theorem not_hausdorff_lindelof_p_semi_is_group :
    ¬ RecentProgress3Part2.TkachenkoHausdorffLindelofPSpaceSemitopIsTopGroup := by
  intro h
  apply not_regular_lindelof_p_semi_is_group
  intro K _ _ hsemi hreg ht hl hp
  let : T3Space K := ⟨⟩
  exact h K hsemi inferInstance hl hp

end
end TopologyByExample.OpenProblems.Solutions.QuadraticPGroup
