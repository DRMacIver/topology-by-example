/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HSpaceLocalCap
import all TopologyByExample.Theorems.SingularHomologySubdivision
import Mathlib.Tactic.TypeStar

/-!
# Splitting small cycles by chart membership

Split a cycle into chains carried by intersections of a fixed number
of charts. Any simplex in the boundary of one piece also occurs
in the boundary of another, so is carried by one additional chart.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf.Split

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

open Set

variable {X : Type u} [TopologicalSpace X]

/-- Each simplex occurring in the chain lies in the given set. -/
def Within (U : Set X) (x : V (SX X)) : Prop :=
  ∀ i ∈ x.support, range i.2 ⊆ U

/-- A chain pushed forward along inclusion is supported in the subset. -/
theorem within_image (U : Set X) (x : V (SX U)) :
    Within U ((singMap (baseMap U)).app x) := by
  classical
  have he : x = ∑ a ∈ x.support, x a • e a := by
    simp only [e, Finsupp.smul_single, smul_eq_mul, mul_one]
    rw [← Finsupp.sum, Finsupp.sum_single]
  intro i hi
  rw [he, map_sum] at hi
  obtain ⟨⟨n, t⟩, _, hit⟩ := mem_support_finset_sum hi
  rw [map_smul, singMap_e] at hit
  have h := Finsupp.support_smul hit
  rw [e, Finsupp.support_single _ one_ne_zero, Finset.mem_singleton] at h
  subst i
  rintro _ ⟨y, rfl⟩
  exact (t y).property

/-- Boundaries of supported chains remain supported there. -/
theorem Within.boundary {U : Set X} {x : V (SX X)} (h : Within U x) :
    Within U ((sing X).d x) := by
  rw [← restrictChain_right U x h, (singMap (baseMap U)).d]
  exact within_image _ _

variable {m k : ℕ} (A : Fin m → Set X)

/-- A set of exactly k chart indices. -/
abbrev Packet (m k : ℕ) := {S : Finset (Fin m) // S.card = k}

/-- Common part of a finite family of charts. -/
def overlap (S : Finset (Fin m)) : Set X := {x | ∀ i ∈ S, x ∈ A i}

/-- Every simplex in the support lies in at least k charts. -/
def Layer (k : ℕ) (x : V (SX X)) : Prop :=
  ∀ i ∈ x.support, ∃ S : Finset (Fin m), k ≤ S.card ∧ range i.2 ⊆ overlap A S

variable {A}

theorem Layer.sum {ι : Type*} [Fintype ι] {x : ι → V (SX X)}
    (h : ∀ i, Layer A k (x i)) : Layer A k (∑ i, x i) := by
  intro p hp
  obtain ⟨i, _, hi⟩ := mem_support_finset_sum hp
  exact h i p hi

/-- It suffices to preserve support in each subset to preserve every layer. -/
theorem Layer.map {x : V (SX X)} (h : Layer A k x) (f : Module.End 𝕜 (V (SX X)))
    (hf : ∀ U y, Within U y → Within U (f y)) : Layer A k (f x) := by
  have he : x = ∑ a ∈ x.support, x a • e a := by
    simp only [e, Finsupp.smul_single, smul_eq_mul, mul_one]
    rw [← Finsupp.sum, Finsupp.sum_single]
  intro i hi
  rw [he, map_sum] at hi
  obtain ⟨j, hj, hij⟩ := mem_support_finset_sum hi
  obtain ⟨S, hs, hd⟩ := h j hj
  refine ⟨S, hs, hf _ _ ?_ i hij⟩
  intro a ha
  have h' := Finsupp.support_smul ha
  rw [e, Finsupp.support_single _ one_ne_zero, Finset.mem_singleton] at h'
  exact h' ▸ hd

private theorem Layer.partition {x : V (SX X)} (h : Layer A k x) :
    ∃ c : Packet m k → V (SX X), (∑ S, c S) = x ∧ ∀ S, Within (overlap A S.val) (c S) := by
  classical
  have hs (i : x.support) : ∃ S : Packet m k, range i.val.2 ⊆ overlap A S.val := by
    obtain ⟨S, hk, hr⟩ := h i.val i.property
    obtain ⟨T, ht, htk⟩ := Finset.exists_subset_card_eq hk
    exact ⟨⟨T, htk⟩, fun y hy j hj ↦ hr hy j (ht hj)⟩
  choose g hg using hs
  let a (i : x.support) := x i.val • e i.val
  refine ⟨fun S ↦ ∑ i ∈ x.support.attach with g i = S, a i, ?_, ?_⟩
  · rw [Finset.sum_fiberwise x.support.attach g a]
    unfold a
    rw [Finset.sum_attach x.support (fun i ↦ x i • e i)]
    simp only [e, Finsupp.smul_single, smul_eq_mul, mul_one]
    rw [← Finsupp.sum, Finsupp.sum_single]
  intro S i hi
  obtain ⟨j, hj, hij⟩ := mem_support_finset_sum hi
  have h' := Finsupp.support_smul (show i ∈ (x j.val • e j.val).support from hij)
  rw [e, Finsupp.support_single _ one_ne_zero, Finset.mem_singleton] at h'
  rw [h', ← (Finset.mem_filter.mp hj).2]
  exact hg j

private theorem boundary_other {ι : Type*} [Fintype ι] {c : ι → V (SX X)}
    (hd : (sing X).d (∑ i, c i) = 0) (i : ι) (t : SX X)
    (ht : t ∈ ((sing X).d (c i)).support) :
    ∃ j, j ≠ i ∧ t ∈ ((sing X).d (c j)).support := by
  classical
  by_contra! h
  rw [map_sum] at hd
  have he := DFunLike.congr_fun hd t
  rw [Finsupp.coe_finsetSum, Finset.sum_apply,
    Finset.sum_eq_single i (fun j _ hj ↦ Finsupp.notMem_support_iff.mp (h j hj))
      (fun hi ↦ (hi (Finset.mem_univ _)).elim)] at he
  exact Finsupp.mem_support_iff.mp ht he

/-- Each piece has boundary in the next layer. -/
theorem Layer.decompose {x : V (SX X)} (h : Layer A k x) (hd : (sing X).d x = 0) :
    ∃ c : Packet m k → V (SX X), (∑ S, c S) = x ∧
      (∀ S, Within (overlap A S.val) (c S)) ∧ ∀ S, Layer A (k + 1) ((sing X).d (c S)) := by
  obtain ⟨c, hc, hw⟩ := h.partition
  refine ⟨c, hc, hw, fun S i hi ↦ ?_⟩
  obtain ⟨T, hne, ht⟩ := boundary_other (c := c) (by rw [hc,hd]) S i hi
  have hlt : S.val ⊂ S.val ∪ T.val := by
    refine ⟨Finset.subset_union_left, fun h ↦ hne (Subtype.ext ?_)⟩
    exact Finset.eq_of_subset_of_card_le (Finset.subset_union_right.trans h)
      (S.property.trans T.property.symm).le
  refine ⟨S.val ∪ T.val, S.property.ge.trans_lt (Finset.card_lt_card hlt), ?_⟩
  intro y hy j hj
  rcases Finset.mem_union.mp hj with hs | ht'
  · exact (hw S).boundary i hi hy j hs
  exact (hw T).boundary i ht hy j ht'

end TopologyByExample.CWComplexes.Hopf.Split
