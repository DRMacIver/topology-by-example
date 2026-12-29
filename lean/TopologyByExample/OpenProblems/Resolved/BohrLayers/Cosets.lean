/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLayers.Basic
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Countability of disjoint finite-index cosets

In a finite family, pass to the quotient by the intersection of the
subgroups. Cosets of a common index n take up exactly a fraction 1/n
apiece in this quotient. Grouping by n yields countability.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLayers

open BohrRank (multiplesOf)

open Cardinal hiding univ

variable {D I : Type} [AddCommGroup D]

theorem coset_bound [Fintype I] (L : I → AddSubgroup D) (x : I → D)
    (hl : ∀ i, (L i).FiniteIndex) (n : ℕ) (hn : ∀ i, (L i).index = n)
    (hd : ∀ i j, ∀ u ∈ L i, ∀ v ∈ L j, x i + u = x j + v → i = j) :
    Fintype.card I ≤ n := by
  classical
  let M := ⨅ i, L i
  have : M.FiniteIndex := AddSubgroup.finiteIndex_iInf hl
  let π := QuotientAddGroup.mk' M
  let A (i) := L i ⧸ M.addSubgroupOf (L i)
  let q (i) := QuotientAddGroup.mk' (M.addSubgroupOf (L i))
  have hs (i) : Surjective (q i) := QuotientAddGroup.mk'_surjective _
  let u (i) : A i → L i := surjInv (hs i)
  have hu (i) : RightInverse (u i) (q i) := rightInverse_surjInv _
  let e (a : Σ i, A i) := π (x a.1 + u a.1 a.2)
  have hi : Injective e := by
    rintro ⟨i, a⟩ ⟨j, b⟩ he
    change π (x i + u i a) = π (x j + u j b) at he
    have hm : (x i + u i a) - (x j + u j b) ∈ M := by
      apply (QuotientAddGroup.eq_zero_iff _).mp
      exact (map_sub π _ _).trans (sub_eq_zero.mpr he)
    have hij := hd i j _ (u i a).property _
      ((L j).add_mem (u j b).property (AddSubgroup.mem_iInf.mp hm j)) (by abel)
    subst j
    have hab : (u i a - u i b) ∈ M.addSubgroupOf (L i) := by
      change (u i a).val - (u i b).val ∈ M
      simpa only [add_sub_add_left_eq_sub] using hm
    have he' : q i (u i a) = q i (u i b) := by
      rw [← sub_eq_zero, ← map_sub]
      exact (QuotientAddGroup.eq_zero_iff _).mpr hab
    rw [hu, hu] at he'
    rw [he']
  have hcard (i : I) : Nat.card (A i) * n = M.index := by
    rw [← hn i]
    exact AddSubgroup.relIndex_mul_index (show M ≤ L i from iInf_le L i)
  have hsum : Nat.card (Σ i, A i) * n = Fintype.card I * M.index := by
    rw [Nat.card_sigma, Finset.sum_mul]
    simp [hcard]
  have hle : Nat.card (Σ i, A i) ≤ M.index := Nat.card_le_card_of_injective e hi
  apply Nat.le_of_mul_le_mul_right _ (show 0 < M.index from AddSubgroup.index_pos)
  rw [← hsum, mul_comm n]
  exact Nat.mul_le_mul_right n hle

theorem count_cosets (L : I → AddSubgroup D) (x : I → D)
    (hl : ∀ i, (L i).FiniteIndex)
    (hd : ∀ i j, ∀ u ∈ L i, ∀ v ∈ L j, x i + u = x j + v → i = j) : Countable I := by
  let f (i : I) := (L i).index
  have hf (n : ℕ) : Finite (f ⁻¹' {n}) := by
    by_contra! h
    let a := Infinite.natEmbedding (f ⁻¹' {n})
    let t (j : Fin (n + 1)) := (a j.val).val
    have hi : Injective t := Subtype.val_injective.comp (a.injective.comp Fin.val_injective)
    have hle := coset_bound (L ∘ t) (x ∘ t) (fun j ↦ hl _) n (fun j ↦ (a j.val).property)
      (fun _ _ _ hu _ hv he ↦ hi (hd _ _ _ hu _ hv he))
    simp at hle
  apply mk_le_aleph0_iff.mp
  refine (mk_le_mk_mul_of_mk_preimage_le (c := ℵ₀) f (fun n ↦ mk_le_aleph0)).trans ?_
  rw [mk_nat, mul_eq_self le_rfl]

end TopologyByExample.OpenProblems.Resolved.BohrLayers
