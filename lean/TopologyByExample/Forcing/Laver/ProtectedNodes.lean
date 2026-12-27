/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.AxiomA
public import TopologyByExample.Forcing.Laver.Fusion
public import TopologyByExample.Forcing.Laver.InitialSuccessors
public import TopologyByExample.Forcing.Laver.Trees
public import TopologyByExample.Forcing.Sequence.Append
import Mathlib.Logic.Equiv.Fin.Basic

/-!
# A finite bound for the nodes protected at a Laver fusion step

At each step the enumeration may stay at its present node or take one of the
first n successors. After n steps all protected nodes and the stem are listed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

/-- Number of slots used to localize a finite name while preserving level n. -/
@[expose] def laverWidth (n : ℕ) := (n + 1) ^ n

variable {M : Set ZFSet.{u}} {T s : ZFSet.{u}}

private theorem laver_nodes_aux (hT : IsLaverTree M T) (hs : IsLaverStem T s) (n d : ℕ) :
    ∃ f : Fin ((n + 1) ^ d) → ZFSet.{u},
      (∀ i, f i ∈ T ∧ s ⊆ f i) ∧ (∃ i, f i = s) ∧
      ∀ t ∈ KeepNodes T s (zfNat n), dom t ⊆ zfNat d → ∃ i, f i = t := by
  induction d with
  | zero =>
    refine ⟨fun _ ↦ s, fun _ ↦ ⟨hs.1, fun _ hx ↦ hx⟩, ⟨0, rfl⟩, fun t ht hd ↦ ⟨0, ?_⟩⟩
    obtain ⟨htT, hst, -⟩ := ZFSet.mem_sep.mp ht
    refine finSeqs_eq_of_subset_dom_eq (hT.2.1 hs.1) (hT.2.1 htT) hst ?_
    exact ZFSet.ext fun _ ↦ ⟨fun h ↦ finSeqs_subset_dom_of_subset hst h,
      fun h ↦ (ZFSet.notMem_empty _ (hd h)).elim⟩
  | succ d ih =>
    obtain ⟨f, hf, hfs, hcov⟩ := ih
    choose g _ hg using fun i ↦ exists_isInitialSuccs hs (hf i).1 (hf i).2 n
    let h (i : Fin ((n + 1) ^ d)) : Fin (n + 1) → ZFSet.{u} :=
      Fin.cases (f i) fun j ↦ snoc (f i) (apply (g i) (zfNat j.val))
    rw [pow_succ]
    let e : Fin ((n + 1) ^ d) × Fin (n + 1) ≃ Fin ((n + 1) ^ d * (n + 1)) :=
      finProdFinEquiv
    let u (a) := h (e.symm a).1 (e.symm a).2
    have hu (i j) : u (e (i, j)) = h i j := by simp only [u, Equiv.symm_apply_apply]
    have hprev (i) : u (e (i, 0)) = f i := hu i 0
    refine ⟨u, fun a ↦ ?_, ?_, fun t ht hd ↦ ?_⟩
    · obtain ⟨⟨i, j⟩, rfl⟩ := e.surjective a
      rw [hu]
      refine Fin.cases (hf i) (fun j ↦ ?_) j
      have hj : zfNat.{u} j.val ∈ zfNat n := zfNat_mem_iff.mpr j.isLt
      have hk := apply_mem_codomain (hg i).1 hj
      have hmem := pair_apply_mem (isFunction_of_isFunc (hg i).1)
        ((dom_eq_of_isFunc (hg i).1).symm ▸ hj)
      exact ⟨(hg i).2.1 _ hj _ hk hmem, fun _ hx ↦ subset_snoc _ _ ((hf i).2 hx)⟩
    · obtain ⟨i, hi⟩ := hfs
      exact ⟨_, (hprev i).trans hi⟩
    by_cases he : s = t
    · obtain ⟨i, hi⟩ := hfs
      exact ⟨_, (hprev i).trans (hi.trans he)⟩
    obtain ⟨htT, hst, -, hstep⟩ := ZFSet.mem_sep.mp ht
    have ht' := hT.2.1 htT
    obtain ⟨m, hm⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega ht')
    have hle : m ≤ d + 1 := zfNat_subset_iff.mp (hm ▸ hd)
    rcases Nat.eq_or_lt_of_le hle with rfl | hlt
    · have hdt : zfNat.{u} d ∈ dom t := hm.symm ▸ zfNat_mem_iff.mpr (Nat.lt_succ_self d)
      have hds := (exists_snoc_subset_of_ssubset (hT.2.1 hs.1) ht' hst he).1
      have hsub : dom s ⊆ zfNat d := by
        obtain ⟨a, ha⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega (hT.2.1 hs.1))
        rw [ha, hm, zfNat_mem_iff] at hds
        rw [ha, zfNat_subset_iff]
        exact Nat.le_of_lt_succ hds
      have htr : zfNat.{u} d ⊆ dom t := by rw [hm, zfNat_subset_iff]; exact Nat.le_succ _
      let r := restrict t (zfNat d)
      have hsr : s ⊆ r := by
        intro p hp
        obtain ⟨a, b, rfl⟩ := (finSeqs_isFunction (hT.2.1 hs.1)).1 p hp
        exact pair_mem_restrict.mpr ⟨hst hp, hsub (mem_dom.mpr ⟨b, hp⟩)⟩
      have hr := KeepNodes.prefix_mem hT (zfNat_mem_omega n) ht
        (restrict_mem_finSeqs ht' htr (zfNat_mem_omega _)) hsr ZFSet.sep_subset
      obtain ⟨i, hi⟩ := hcov r hr (fun _ hx ↦ dom_restrict_of_subset htr ▸ hx)
      obtain ⟨g', -, hg', j, hj, hpair⟩ := hstep _ hdt hsub
      obtain ⟨l, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hj)
      have hgi : g' = g i := by
        apply IsInitialSuccs.unique (zfNat_mem_omega n) _ (hg i)
        rw [hi]
        exact hg'
      subst g'
      refine ⟨e (i, (⟨l, zfNat_mem_iff.mp hj⟩ : Fin n).succ), ?_⟩
      rw [hu]
      change snoc (f i) (apply (g i) (zfNat l)) = t
      rw [hi, apply_eq_of_mem (isFunction_of_isFunc (hg i).1) hpair,
        show r = restrict t (zfNat d) from rfl, ← restrict_succ_eq_snoc ht' hdt]
      change restrict t (zfNat (d + 1)) = t
      rw [← hm, finSeqs_restrict_self ht']
    obtain ⟨i, hi⟩ := hcov t ht (hm.symm ▸ zfNat_subset_iff.mpr (Nat.le_of_lt_succ hlt))
    exact ⟨_, (hprev i).trans hi⟩

/-- A bounded enumeration of the stem and all nodes protected at level n.
It is nonempty even when the stem itself is longer than n. -/
theorem laver_nodes (hT : IsLaverTree M T) (hs : IsLaverStem T s) (n : ℕ) :
    ∃ f : Fin (laverWidth n) → ZFSet.{u},
      ∀ t, (∃ i, f i = t) ↔ t = s ∨ t ∈ KeepNodes T s (zfNat n) := by
  classical
  unfold laverWidth
  obtain ⟨f, -, ⟨j, hj⟩, hc⟩ := laver_nodes_aux hT hs n n
  let K := KeepNodes T s (zfNat n)
  refine ⟨fun i ↦ if f i ∈ K then f i else s, fun t ↦ ⟨?_, ?_⟩⟩
  · rintro ⟨i, rfl⟩
    dsimp only
    split
    · exact .inr ‹f i ∈ K›
    exact .inl rfl
  rintro (rfl | ht)
  · exact ⟨j, by simp only [hj, ite_self]⟩
  have hd : dom t ∈ insert (zfNat n) (zfNat n) := (ZFSet.mem_sep.mp ht).2.2.1
  obtain ⟨m, hm⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega
    (hT.2.1 (KeepNodes.subset T s _ ht)))
  have hle : m < n + 1 := zfNat_mem_iff.mp (hm ▸ hd)
  obtain ⟨i, hi⟩ := hc t ht (hm.symm ▸ zfNat_subset_iff.mpr (Nat.le_of_lt_succ hle))
  exact ⟨i, by simp only [hi, ite_eq_left (show t ∈ K from ht)]⟩

end TopologyByExample.Forcing
