/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.PlaneChains

import Mathlib.Data.Finset.Max

/-!
# Restricting an open chain to a connected subset

The links meeting a connected subset form a consecutive block. Cutting the
chain between consecutive indices in this block shows that the corresponding
overlap meets the subset. Restricting the block therefore preserves the chain,
and preserves both its mesh bound and its closure separation.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

open TopologyByExample.PseudoArcChains Set

/-- Trimming an open chain cover to a connected subset preserves the strict mesh bound and the
disjointness of closures of nonadjacent links. -/
theorem subchain {X : Type*} [MetricSpace X] {K : Set X} (hk : IsConnected K) {ε : ℝ}
    (C : OpenChain X) (hcov : (univ : Set X) ⊆ C.support)
    (ht : ∀ i j, (closure (C.link i) ∩ closure (C.link j)).Nonempty →
      i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1) (hm : C.HasMesh ε) :
    ∃ D : OpenChain K, (univ : Set K) ⊆ D.support ∧
      (∀ i j, (closure (D.link i) ∩ closure (D.link j)).Nonempty →
        i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1) ∧ D.HasMesh ε := by
  classical
  have hcover (x : X) : ∃ i, x ∈ C.link i := mem_iUnion.mp (hcov (mem_univ x))
  let I := Finset.univ.filter fun i : Fin C.length => (K ∩ C.link i).Nonempty
  have hmeet (i : Fin C.length) : i ∈ I ↔ (K ∩ C.link i).Nonempty := by simp [I]
  have hI : I.Nonempty := by
    obtain ⟨x, hx⟩ := hk.1
    obtain ⟨i, hi⟩ := hcover x
    exact ⟨i, (hmeet i).mpr ⟨x, hx, hi⟩⟩
  let a := I.min' hI
  let b := I.max' hI
  have ha : a ∈ I := I.min'_mem hI
  have hb : b ∈ I := I.max'_mem hI
  have hab : a.val ≤ b.val := I.min'_le b hb
  have hbridge (i j : Fin C.length) (hai : a.val ≤ i.val) (hjb : j.val ≤ b.val)
      (hij : j.val = i.val + 1) : (K ∩ (C.link i ∩ C.link j)).Nonempty := by
    let U := ⋃ (s : Fin C.length), ⋃ (_ : s.val ≤ i.val), C.link s
    let V := ⋃ (s : Fin C.length), ⋃ (_ : i.val < s.val), C.link s
    have hU : IsOpen U := isOpen_iUnion fun s => isOpen_iUnion fun _ => C.isOpen_link s
    have hV : IsOpen V := isOpen_iUnion fun s => isOpen_iUnion fun _ => C.isOpen_link s
    have hUV : K ⊆ U ∪ V := by
      intro x _
      obtain ⟨s, hs⟩ := hcover x
      exact (le_or_gt s.val i.val).imp
        (fun h => mem_iUnion₂.mpr ⟨s, h, hs⟩) (fun h => mem_iUnion₂.mpr ⟨s, h, hs⟩)
    have hKU : (K ∩ U).Nonempty := by
      obtain ⟨x, hx, hxa⟩ := (hmeet a).mp ha
      exact ⟨x, hx, mem_iUnion₂.mpr ⟨a, hai, hxa⟩⟩
    have hKV : (K ∩ V).Nonempty := by
      obtain ⟨x, hx, hxb⟩ := (hmeet b).mp hb
      exact ⟨x, hx, mem_iUnion₂.mpr ⟨b, by omega, hxb⟩⟩
    obtain ⟨x, hxK, hxU, hxV⟩ := hk.2 U V hU hV hUV hKU hKV
    obtain ⟨s, hsi, hxs⟩ := mem_iUnion₂.mp hxU
    obtain ⟨t, hit, hxt⟩ := mem_iUnion₂.mp hxV
    obtain ⟨_, hts⟩ := (C.inter_nonempty s t).mp ⟨x, hxs, hxt⟩
    have hsi' : s = i := Fin.ext (by omega)
    have htj : t = j := Fin.ext (by omega)
    exact ⟨x, hxK, hsi' ▸ hxs, htj ▸ hxt⟩
  let n := b.val + 1 - a.val
  have hn : 0 < n := by dsimp [n]; omega
  have hindex (i : Fin n) : a.val + i.val ≤ b.val := by
    have hi := i.isLt
    dsimp [n] at hi
    omega
  let index (i : Fin n) : Fin C.length := ⟨a.val + i.val, (hindex i).trans_lt b.isLt⟩
  let link (i : Fin n) : Set K := Subtype.val ⁻¹' C.link (index i)
  have hadj (i j : Fin n) (hij : j.val = i.val + 1) : (link i ∩ link j).Nonempty := by
    obtain ⟨x, hxK, hxi, hxj⟩ := hbridge (index i) (index j) (by dsimp [index]; omega)
      (hindex j) (by dsimp [index]; omega)
    exact ⟨⟨x, hxK⟩, hxi, hxj⟩
  have hlink_nonempty (i : Fin n) : (link i).Nonempty := by
    by_cases hi : i.val = 0
    · obtain ⟨x, hxK, hx⟩ := (hmeet a).mp ha
      have hia : index i = a := Fin.ext (by simp [index, hi])
      exact ⟨⟨x, hxK⟩, show x ∈ C.link (index i) by rwa [hia]⟩
    · let j : Fin n := ⟨i.val - 1, by have := i.isLt; omega⟩
      exact (hadj j i (by dsimp [j]; omega)).mono inter_subset_right
  have hclosure (i j : Fin n) (h : (closure (link i) ∩ closure (link j)).Nonempty) :
      i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1 := by
    obtain ⟨x, hxi, hxj⟩ := h
    obtain ⟨hij, hji⟩ := ht (index i) (index j) ⟨x.val,
      continuous_subtypeVal.closure_preimage_subset _ hxi,
      continuous_subtypeVal.closure_preimage_subset _ hxj⟩
    dsimp [index] at hij hji
    exact ⟨by omega, by omega⟩
  let D : OpenChain K :=
    { length := n
      length_pos := hn
      link := link
      isOpen_link := fun i => (C.isOpen_link (index i)).preimage continuous_subtypeVal
      inter_nonempty := by
        intro i j
        refine ⟨fun h => hclosure i j (h.mono
          (inter_subset_inter subset_closure subset_closure)), ?_⟩
        rintro ⟨hij, hji⟩
        rcases lt_trichotomy i.val j.val with h | h | h
        · exact hadj i j (by omega)
        · obtain rfl := Fin.ext h
          simpa only [inter_self] using hlink_nonempty i
        · simpa only [inter_comm] using hadj j i (by omega) }
  refine ⟨D, ?_, hclosure, fun i x hx y hy => hm (index i) x.val hx y.val hy⟩
  intro x _
  obtain ⟨i, hi⟩ := hcover x.val
  have hiI := (hmeet i).mpr ⟨x.val, x.property, hi⟩
  have hmin : a.val ≤ i.val := I.min'_le i hiI
  have hmax : i.val ≤ b.val := I.le_max' i hiI
  let j : Fin n := ⟨i.val - a.val, by dsimp [n]; omega⟩
  have hj : index j = i := Fin.ext (by dsimp [index, j]; omega)
  exact mem_iUnion.mpr ⟨j, show x.val ∈ C.link (index j) by rwa [hj]⟩

end TopologyByExample.OpenProblems.Solutions.PseudoArcExtension
