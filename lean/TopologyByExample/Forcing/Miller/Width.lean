/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Le
public import Mathlib.Logic.Equiv.Fin.Basic

/-!
# Counting protected splits in a Miller tree

A graph inside n × n has at most n entries, each less than n.
Allowing an extra symbol for a missing entry gives (n+1)^n possible
prefixes. Each protects one split with at most n reserved children.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- One colour for the split and one per threshold, for each possible prefix. -/
def millerWidth (n : ℕ) : ℕ := (n + 1) ^ (n + 1)

private theorem millerPrefixes (n d : ℕ) :
    ∃ g : Fin ((n + 1) ^ d) → ZFSet.{u}, ∀ t ∈ finSeqs ZFSet.omega,
      MillerBounded (zfNat n) t → dom t ⊆ zfNat d → ∃ i, g i = t := by
  induction d with
  | zero =>
    refine ⟨fun _ ↦ ∅, fun t ht _ hd ↦ ⟨0, ZFSet.ext fun x ↦ ?_⟩⟩
    refine ⟨fun h ↦ (ZFSet.notMem_empty _ h).elim, fun h ↦ ?_⟩
    obtain ⟨i, k, rfl⟩ := (finSeqs_isFunction ht).1 x h
    exact (ZFSet.notMem_empty _ (hd (mem_dom.mpr ⟨k, h⟩))).elim
  | succ d ih =>
    obtain ⟨g, hg⟩ := ih
    let h (i : Fin ((n + 1) ^ d)) : Fin (n + 1) → ZFSet.{u} :=
      Fin.cases (g i) fun j ↦ snoc (g i) (zfNat j.val)
    rw [pow_succ]
    let e : Fin ((n + 1) ^ d) × Fin (n + 1) ≃ Fin ((n + 1) ^ d * (n + 1)) := finProdFinEquiv
    refine ⟨fun i ↦ h (e.symm i).1 (e.symm i).2, fun t ht hb hd ↦ ?_⟩
    obtain ⟨a, ha⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega ht)
    rw [ha, zfNat_subset_iff] at hd
    rcases Nat.eq_or_lt_of_le hd with he | hl
    · rw [he] at ha
      have hm : zfNat d ∈ dom t := ha.symm ▸ ZFSet.mem_insert _ _
      have hs := (isOrdinal_omega.mem (finSeqs_dom_mem_omega ht)).isTransitive _ hm
      have hx := restrict_mem_finSeqs ht hs (zfNat_mem_omega d)
      obtain ⟨i, hi⟩ := hg _ hx (hb.subset (fun _ h ↦ (mem_restrict.mp h).1))
        (by rw [dom_restrict_of_subset hs])
      have ht' : snoc (g i) (apply t (zfNat d)) = t := by
        rw [hi, ← restrict_succ_eq_snoc ht hm,
          ← show dom t = insert (zfNat d) (zfNat d) from ha, finSeqs_restrict_self ht]
      have hk : apply t (zfNat d) ∈ zfNat n :=
        MillerBounded.snoc_index (ht'.symm ▸ hb : MillerBounded _ (snoc (g i) _))
      obtain ⟨j, hj⟩ := mem_omega_iff.mp (finSeqs_apply_mem_omega ht hm)
      rw [hj] at hk ht'
      refine ⟨e (i, Fin.succ (⟨j, zfNat_mem_iff.mp hk⟩ : Fin n)), ?_⟩
      simp only [e.symm_apply_apply]
      exact ht'
    obtain ⟨i, hi⟩ := hg t ht hb (by rw [ha, zfNat_subset_iff]; exact Nat.le_of_lt_succ hl)
    exact ⟨e (i, 0), by simp only [e.symm_apply_apply]; exact hi⟩

/-- A finite list of bounded size covering exactly the protected splits. -/
theorem miller_protected_nodes {T : ZFSet.{u}} (hT : IsMillerTree M T) (n : ℕ) :
    ∃ f : Fin ((n + 1) ^ n) → ZFSet.{u}, ∀ u,
      (∃ i, f i = u) ↔ MillerProtected (zfNat n) T u := by
  obtain ⟨g, hg⟩ := millerPrefixes.{u} n n
  have hp (i) : ∃ u, MillerProtected (zfNat n) T u ∧
      (g i ∈ T → MillerBounded (zfNat n) (g i) → MillerFirstSplit T (g i) u) := by
    by_cases h : g i ∈ T ∧ MillerBounded (zfNat n) (g i)
    · obtain ⟨u, hu⟩ := hT.firstSplit h.1
      exact ⟨u, ⟨_, h.1, h.2, hu⟩, fun _ _ ↦ hu⟩
    obtain ⟨u, hu⟩ := hT.firstSplit hT.2.2.1
    exact ⟨u, ⟨_, hT.2.2.1, fun x hx ↦ (ZFSet.notMem_empty x hx).elim, hu⟩,
      fun h1 h2 ↦ (h ⟨h1, h2⟩).elim⟩
  choose f hf hf' using hp
  refine ⟨f, fun u ↦ ⟨fun ⟨i, hi⟩ ↦ hi ▸ hf i, ?_⟩⟩
  rintro ⟨t, ht, hb, hu⟩
  obtain ⟨i, rfl⟩ := hg _ (hT.2.1 ht) hb hb.dom_subset
  exact ⟨i, (hf' i ht hb).unique hT hu⟩

end TopologyByExample.Forcing
