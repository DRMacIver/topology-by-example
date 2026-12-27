/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductBoxes
public import Mathlib.Data.Set.Card

/-!
# Closed finite-support bounds in the ambient product

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

variable {I : Type} {X : I → Type} {b : ∀ i, X i}

/-- The support bound, imposed in the full product. -/
def bound (b : ∀ i, X i) (n : ℕ) : Set (∀ i, X i) :=
  {x | {i | x i ≠ b i}.encard ≤ n}

theorem bound_subset (n : ℕ) : bound b n ⊆ locus b :=
  fun _ h ↦ finite_of_encard_le_coe h

theorem mem_bound (x : Space b) : x.val ∈ bound b (supp x).ncard :=
  (supp_finite x).encard_eq_coe.le

theorem closed_bound [∀ i, TopologicalSpace (X i)] [∀ i, T1Space (X i)] (n : ℕ) :
    IsClosed (bound b n) := by
  apply isOpen_compl_iff.mp
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  have hn : n < {i | x i ≠ b i}.encard := not_le.mp hx
  obtain ⟨S, hs, he⟩ := exists_subset_encard_eq
    (show ↑(n + 1 : ℕ) ≤ {i | x i ≠ b i}.encard from ENat.add_one_le_iff (by simp) |>.mpr hn)
  have hf := finite_of_encard_eq_coe he
  have hh : ∀ᶠ y in 𝓝 x, ∀ i ∈ S, y i ≠ b i := by
    refine (eventually_all_finite hf).mpr fun i hi ↦ ?_
    exact (continuous_apply i).continuousAt.preimage_mem_nhds
      (isClosed_singleton.isOpen_compl.mem_nhds (hs hi))
  refine hh.mono fun y hy hm ↦ ?_
  have hle : (n + 1 : ℕ) ≤ n := Nat.cast_le.mp
    ((he.ge.trans (encard_le_encard (show S ⊆ {i | y i ≠ b i} from fun _ h ↦ hy _ h))).trans hm)
  exact Nat.not_succ_le_self n hle

open Classical in
/-- Replace a finite set of coordinates. -/
def replaceAt (x : Space b) (F : Set I) (hf : F.Finite) (v : ∀ i, X i) : Space b :=
  ⟨fun i ↦ if i ∈ F then v i else x.val i, (hf.union (supp_finite x)).subset fun i hi ↦ by
    by_cases he : i ∈ F
    · exact Or.inl he
    exact Or.inr fun hn ↦ hi ((ite_eq_right he).trans hn)⟩

theorem replaceAt_in (x : Space b) {F : Set I} (hf : F.Finite) (v : ∀ i, X i)
    {i : I} (hi : i ∈ F) : (replaceAt x F hf v).val i = v i := ite_eq_left hi

theorem replaceAt_out (x : Space b) {F : Set I} (hf : F.Finite) (v : ∀ i, X i)
    {i : I} (hi : i ∉ F) : (replaceAt x F hf v).val i = x.val i := ite_eq_right hi

theorem coord_surjective (i : I) : Function.Surjective (fun x : Space b ↦ x.val i) := by
  classical
  intro t
  let v := Function.update b i t
  exact ⟨fill b (finite_singleton i) (fun j ↦ v j),
    (fill_in (finite_singleton i) _ (mem_singleton i)).trans (Function.update_self ..)⟩

end TopologyByExample.WeakProduct
