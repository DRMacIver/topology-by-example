/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.WideGroups.Quotient
public import TopologyByExample.OpenProblems.Resolved.WideGroups.Approximation

/-!
# Sequence representatives of cyclic generators

An element of finite order modulo constants has a representative killed
by that same order at every index. For a direct family of cyclic generators,
no combination of such representatives equals a nonzero constant almost
everywhere. The same remains true after shifting each representative by
any proposed limit killed by its order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.WideGroups

open Submodule

variable {G : Type} [AddCommGroup G] {p : Ultrafilter ℕ}

local notation "π" => cls (G := G)

theorem representative (x : Reduced p G) :
    ∃ s : ℕ → G, π p s = x ∧ ∀ n, addOrderOf x • s n = 0 := by
  classical
  obtain ⟨u, hu⟩ := (show Surjective (π p) from (constants p G).mkQ_surjective) x
  let m := addOrderOf x
  have h : π p (m • u) = 0 := by rw [map_nsmul, hu, addOrderOf_nsmul_eq_zero]
  obtain ⟨a, ha⟩ := class_zero.mp h
  obtain ⟨k, hk⟩ := ha.exists
  let s (n) := if (m • u) n = a then u n - u k else 0
  refine ⟨s, ?_, fun n ↦ ?_⟩
  · rw [← hu, ← sub_eq_zero, ← map_sub]
    apply class_zero.mpr
    refine ⟨-u k, ?_⟩
    filter_upwards [ha] with n hn
    simp [s, show m • u n = a from hn]
  · unfold s
    split
    · rename_i hn
      change m • (u n - u k) = 0
      rw [smul_sub, show m • u n = a from hn, show m • u k = a from hk, sub_self]
    exact smul_zero _

theorem Direct.individual {S : Set G} (h : Direct S) (u : S →₀ ℤ)
    (he : (∑ i ∈ u.support, u i • i.val) = 0) :
    ∀ i ∈ u.support, u i • i.val = 0 := by
  classical
  intro i hi
  apply h.independent _ i.property
  rw [← Finset.sum_erase_add _ _ hi] at he
  rw [eq_neg_of_add_eq_zero_right he]
  refine neg_mem (sum_mem fun j hj ↦ smul_mem _ _ (subset_span ?_))
  exact ⟨j.property, fun hh ↦ (Finset.mem_erase.mp hj).1
    (Subtype.ext (mem_singleton_iff.mp hh))⟩

theorem escapes_of_lifts {S : Set (Reduced p G)} (h : Direct S)
    (y : S → ℕ → G) (he : ∀ i, π p (y i) = i.val) (hk : ∀ i, addOrderOf i.val • y i = 0) :
    Escapes p (span ℤ (range y)).toAddSubgroup := by
  intro t ht g hg
  have hz : π p t = 0 := class_zero.mpr ⟨g, hg⟩
  obtain ⟨u, rfl⟩ := Finsupp.mem_span_range_iff_exists_finsupp.mp
    (show t ∈ span ℤ (range y) from ht)
  change π p (∑ i ∈ u.support, u i • y i) = 0 at hz
  simp only [map_sum, map_smul, he] at hz
  have hu : (∑ i ∈ u.support, u i • y i) = 0 := by
    refine Finset.sum_eq_zero fun i hi ↦ ?_
    obtain ⟨c, hc⟩ := addOrderOf_dvd_iff_zsmul_eq_zero.mpr (h.individual u hz i hi)
    rw [hc, mul_comm, mul_smul, natCast_zsmul, hk, smul_zero]
  obtain ⟨n, hn⟩ := hg.exists
  exact hn.symm.trans (congrFun hu n)

theorem escapes_shift {S : Set (Reduced p G)} (h : Direct S)
    (s : S → ℕ → G) (he : ∀ i, π p (s i) = i.val)
    (hk : ∀ i n, addOrderOf i.val • s i n = 0)
    (e : S → G) (hd : ∀ i, addOrderOf i.val • e i = 0) :
    Escapes p (span ℤ (range (fun (i : S) n ↦ s i n - e i))).toAddSubgroup := by
  refine escapes_of_lifts h _ (fun i ↦ ?_) (fun i ↦ ?_)
  · have hz : π p (fun _ ↦ e i) = 0 := class_zero.mpr ⟨_, .of_forall fun _ ↦ rfl⟩
    rw [show (fun n ↦ s i n - e i) = s i - (fun _ ↦ e i) from rfl, map_sub, he, hz, sub_zero]
  funext n
  change addOrderOf i.val • (s i n - e i) = 0
  rw [smul_sub, hk, hd, sub_zero]

end TopologyByExample.OpenProblems.Resolved.WideGroups
