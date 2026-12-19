/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Le

/-!
# The intersection of Miller trees along a fusion sequence

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {s t n m : ZFSet.{u}}

/-- Every finite graph of naturals lies inside some finite square. -/
theorem exists_millerBounded (ht : t ∈ finSeqs ZFSet.omega) :
    ∃ n ∈ ZFSet.omega, MillerBounded n t := by
  obtain ⟨d, hd⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega ht)
  induction d generalizing t with
  | zero =>
    refine ⟨_, ZFSet.omega_zero, fun x hx ↦ ?_⟩
    obtain ⟨i, k, rfl⟩ := (finSeqs_isFunction ht).1 _ hx
    exact (ZFSet.notMem_empty i (hd ▸ mem_dom.mpr ⟨k, hx⟩ : i ∈ zfNat 0)).elim
  | succ d ih =>
    have hm : zfNat d ∈ dom t := hd.symm ▸ ZFSet.mem_insert _ _
    have hs := (isOrdinal_omega.mem (finSeqs_dom_mem_omega ht)).isTransitive _ hm
    obtain ⟨b, hb, h⟩ := ih (restrict_mem_finSeqs ht hs (zfNat_mem_omega d))
      (dom_restrict_of_subset hs)
    have hk := finSeqs_apply_mem_omega ht hm
    let k := apply t (zfNat d)
    have hN := union_mem_of_isOrdinal isOrdinal_omega hb
      (union_mem_of_isOrdinal isOrdinal_omega (finSeqs_dom_mem_omega ht) (ZFSet.omega_succ hk))
    refine ⟨_, hN, fun x hx ↦ ?_⟩
    have he : snoc (restrict t (zfNat d)) k = t := by
      rw [show k = apply t (zfNat d) from rfl, ← restrict_succ_eq_snoc ht hm,
        ← show dom t = insert (zfNat d) (zfNat d) from hd, finSeqs_restrict_self ht]
    have hx' : x ∈ snoc (restrict t (zfNat d)) k := he.symm ▸ hx
    rcases mem_snoc.mp hx' with rfl | h'
    · rw [dom_restrict_of_subset hs]
      exact ⟨_, ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl hm))), _,
        ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _)))), rfl⟩
    obtain ⟨i, hi, j, hj, rfl⟩ := h _ h'
    exact ⟨_, ZFSet.mem_union.mpr (.inl hi), _, ZFSet.mem_union.mpr (.inl hj), rfl⟩

/-- Intersection over the sequence of trees, restricted to the full tree. -/
def millerLimit (s : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∀ T ∈ ran s, t ∈ T) (finSeqs ZFSet.omega)

theorem millerLimit_mem (hs : s ∈ M) : millerLimit s ∈ M := by
  refine sep_mem_of_definable ?_ (finSeqs_mem_of_mem omega_mem)
  exact DefinablePred.ball_const trans (ran_mem hs) (DefinablePred.mem nonempty 1 0)

/-- A sequence of Miller trees descending in the fusion orders. -/
def MillerChain (M : Set ZFSet.{u}) [TransitiveModel M] (s : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc ZFSet.omega (millerP M) s ∧
    ∀ n ∈ ZFSet.omega, MillerLeAt M n (apply s (insert n n)) (apply s n)

namespace MillerChain

theorem tree (h : MillerChain M s) (hn : n ∈ ZFSet.omega) : IsMillerTree M (apply s n) :=
  mem_millerP.mp (apply_mem_codomain h.1 hn)

theorem limit_subset (h : MillerChain M s) (hn : n ∈ ZFSet.omega) :
    millerLimit s ⊆ apply s n :=
  fun _ ht ↦ (ZFSet.mem_sep.mp ht).2 _ (mem_ran.mpr ⟨n,
    pair_apply_mem (isFunction_of_isFunc h.1) ((dom_eq_of_isFunc h.1).symm ▸ hn)⟩)

theorem mem_limit (h : MillerChain M s) (ht : ∀ n ∈ ZFSet.omega, t ∈ apply s n) :
    t ∈ millerLimit s := by
  refine ZFSet.mem_sep.mpr ⟨(h.tree ZFSet.omega_zero).2.1 (ht _ ZFSet.omega_zero), ?_⟩
  intro T hT
  obtain ⟨i, hi⟩ := mem_ran.mp hT
  rw [← apply_eq_of_mem (isFunction_of_isFunc h.1) hi]
  exact ht i (ZFSet.pair_mem_prod.mp (h.1.1 hi)).1

theorem step (h : MillerChain M s) (hn : n ∈ ZFSet.omega) (hm : m ∈ ZFSet.omega)
    (hnm : n ⊆ m) : MillerLeAt M n (apply s m) (apply s n) := by
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hm
  clear hm
  induction j, zfNat_subset_iff.mp hnm using Nat.le_induction with
  | base => exact .refl (h.tree hn)
  | succ j hij ih =>
    exact ((h.2 _ (zfNat_mem_omega j)).mono (zfNat_subset_iff.mpr hij)).trans
      (ih (zfNat_subset_iff.mpr hij))

end MillerChain

end TopologyByExample.Forcing
