/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.FanOrder.Prune

/-!
# The generic branch of an ultrafilter Laver tree

The stems of the conditions in the generic filter form an increasing family of initial
segments of a real. Any definable condition on the values of this real which holds on a
large set of successors at every node is eventually true.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFan

open TransitiveModel
open CreatureQSet (snoc_mem_model)

variable {V G : Set ZFSet.{u}} [TransitiveModel V] {F : System V} {s t T n k : ZFSet.{u}}

/-- The union of the stems in the generic filter. -/
def branch (G : Set ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ T ∈ G, ∃ s ∈ T, IsLaverStem T s ∧ z ∈ s)
    (ZFSet.prod ZFSet.omega ZFSet.omega)

namespace System

/-- Trees contain nodes extending the stem with arbitrarily large lengths. -/
theorem Stem.long (hs : F.Stem T s) (hT : T ∈ F.poset.P) (hn : n ∈ ZFSet.omega) :
    ∃ t ∈ T, s ⊆ t ∧ n ∈ dom t := by
  have hseq := (F.mem_poset.mp hT).1.2.1
  have h := hs.laver hseq
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  suffices ∀ m : ℕ, ∃ t ∈ T, s ⊆ t ∧ zfNat m ⊆ dom t by
    obtain ⟨t, ht, hst, hdom⟩ := this (n + 1)
    exact ⟨t, ht, hst, hdom (ZFSet.mem_insert _ _)⟩
  intro m
  induction m with
  | zero => exact ⟨s, hs.1, fun _ h ↦ h, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  | succ m ih =>
    obtain ⟨t, ht, hst, hdom⟩ := ih
    obtain ⟨k, hk, -, htk⟩ := h.2.2 t ht hst _ ZFSet.omega_zero
    refine ⟨_, htk, fun _ h ↦ subset_snoc t k (hst h), ?_⟩
    obtain ⟨d, hd⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega (hseq ht))
    rw [dom_snoc (hseq ht) hk, hd]
    rw [hd] at hdom
    exact zfNat_subset_iff.mpr (Nat.succ_le_succ (zfNat_subset_iff.mp hdom))

/-- A generic filter has stems of unbounded length. -/
theorem long_stem (hG : IsGeneric F.poset G) (hn : n ∈ ZFSet.omega) :
    ∃ T ∈ G, ∃ s, F.Stem T s ∧ n ∈ dom s := by
  let D := ZFSet.sep (fun T ↦ ∃ s ∈ T, F.Stem T s ∧ n ∈ dom s) F.poset.P
  have hnv := trans (omega_mem (M := V)) hn
  have hd : D ∈ V := sep_mem_of_definable (by zfdef [F.definable_stem]) F.poset.P_mem
  have h : F.poset.IsDense D := by
    intro T hT
    obtain ⟨s, hs⟩ := (F.mem_poset.mp hT).2
    obtain ⟨t, ht, hst, hnt⟩ := hs.long hT hn
    obtain ⟨hle, hct⟩ := hs.cone hT ht hst
    exact ⟨_, ZFSet.mem_sep.mpr ⟨(F.le_iff.mp hle).1, t, hct.1, hct, hnt⟩, hle⟩
  obtain ⟨T, hTG, hTD⟩ := hG.meets_dense _ hd h
  obtain ⟨-, s, -, hs, hns⟩ := ZFSet.mem_sep.mp hTD
  exact ⟨_, hTG, _, hs, hns⟩

/-- A value of the branch is witnessed by a stem. -/
theorem pair_mem_branch (hG : IsGeneric F.poset G) :
    ZFSet.pair n k ∈ branch G ↔ ∃ T ∈ G, ∃ s, F.Stem T s ∧ ZFSet.pair n k ∈ s := by
  constructor
  · intro h
    obtain ⟨-, T, hT, s, -, hs, hk⟩ := ZFSet.mem_sep.mp h
    obtain ⟨hseq, t, ht⟩ := F.mem_poset.mp (hG.subset hT)
    obtain rfl := hs.unique hseq.2.1 (ht.laver hseq.2.1)
    exact ⟨_, hT, _, ht, hk⟩
  · rintro ⟨T, hT, s, hs, hk⟩
    have hseq := (F.mem_poset.mp (hG.subset hT)).1.2.1
    have hs' := hseq hs.1
    obtain ⟨hn, hk'⟩ := ZFSet.pair_mem_prod.mp ((finSeqs_isFunc_dom hs').1 hk)
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨isOrdinal_omega.isTransitive _ (finSeqs_dom_mem_omega hs') hn, hk'⟩,
      _, hT, _, hs.1, hs.laver hseq, hk⟩

/-- The branch is a function on the natural numbers. -/
theorem isFunc_branch (hG : IsGeneric F.poset G) :
    ZFSet.IsFunc ZFSet.omega ZFSet.omega (branch G) := by
  refine ⟨ZFSet.sep_subset, fun n hn ↦ ?_⟩
  obtain ⟨T, hT, s, hs, hns⟩ := long_stem hG hn
  have hseq := (F.mem_poset.mp (hG.subset hT)).1.2.1 hs.1
  have hval := pair_apply_mem (finSeqs_isFunction hseq) hns
  refine ⟨_, (pair_mem_branch hG).mpr ⟨_, hT, _, hs, hval⟩, fun k hk ↦ ?_⟩
  obtain ⟨S, hS, t, ht, htk⟩ := (pair_mem_branch hG).mp hk
  obtain ⟨U, hU, hUS, hUT⟩ := hG.directed hS hT
  obtain ⟨hu, u, hus⟩ := F.mem_poset.mp (hG.subset hU)
  exact (finSeqs_isFunction (hu.2.1 hus.1)).2 _ _ _ (hus.mono hUS ht htk) (hus.mono hUT hs hval)

/-- A definable condition on the real which holds at each node on a large set of
successors holds eventually on the generic branch. -/
theorem eventually (hG : IsGeneric F.poset G) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : Definable2 V R)
    (h : ∀ t ∈ finSeqs ZFSet.omega.{u}, ∃ A ∈ F.fan t, ∀ k ∈ A, R (dom t) k) :
    ∃ m ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, m ⊆ n → R n (apply (branch G) n) := by
  let D := ZFSet.sep (fun T ↦ ∃ s ∈ T, F.Stem T s ∧
    ∀ t ∈ T, s ⊆ t → ∀ k ∈ ZFSet.omega.{u}, snoc t k ∈ T → R (dom t) k) F.poset.P
  have hdv : D ∈ V := sep_mem_of_definable
    (by zfdef [F.definable_stem, hd, definable_snoc, snoc_mem_model]) F.poset.P_mem
  have hdense : F.poset.IsDense D := by
    intro T hT
    obtain ⟨ht, s, hs⟩ := F.mem_poset.mp hT
    have hd' : Definable2 V (fun t k ↦ R (dom t) k) := by zfdef [hd]
    obtain ⟨S, hle, hS, hr⟩ := hs.prune hT hd' fun t htt _ ↦ by
      obtain ⟨A, ha, he⟩ := h t (ht.2.1 htt)
      exact ⟨_, ha, fun k hk _ ↦ he k hk⟩
    exact ⟨_, ZFSet.mem_sep.mpr ⟨(F.le_iff.mp hle).1, s, hS.1, hS, hr⟩, hle⟩
  obtain ⟨T, hTG, hTD⟩ := hG.meets_dense _ hdv hdense
  obtain ⟨hT, s, _, hs, hr⟩ := ZFSet.mem_sep.mp hTD
  refine ⟨_, finSeqs_dom_mem_omega ((F.mem_poset.mp hT).1.2.1 hs.1), fun n hn hsn ↦ ?_⟩
  have hb := isFunc_branch hG
  obtain ⟨S, hS, t, ht, htk⟩ := (pair_mem_branch hG).mp
    (pair_apply_mem (isFunction_of_isFunc hb) ((dom_eq_of_isFunc hb).symm ▸ hn))
  obtain ⟨U, hU, hUT, hUS⟩ := hG.directed hTG hS
  obtain ⟨u, hu⟩ := (F.mem_poset.mp (hG.subset hU)).2
  refine hs.induct hT (P := fun v ↦ ∀ k, ZFSet.pair n k ∈ v → R n k)
    ?_ ?_ ((F.le_iff.mp hUT).2.2 hu.1) (hu.mono hUT hs) _ (hu.mono hUS ht htk)
  · exact fun k hk ↦ (ZFSet.mem_irrefl n (hsn (mem_dom.mpr ⟨k, hk⟩))).elim
  · intro v hv hsv ih l hl hvl k hk
    rcases mem_snoc.mp hk with he | h
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact hr v hv hsv _ hl hvl
    exact ih _ h

/-- The real belongs to the extension. -/
theorem branch_mem {M : CTM.{u}} {F : System M.carrier} (hG : IsGeneric F.poset G) :
    branch G ∈ omegaFunsIn (M.extend _ hG).carrier := by
  refine mem_omegaFunsIn.mpr ⟨?_, isFunc_branch hG⟩
  have hgs : genericSet F.poset G ∈ (M.extend _ hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  have he : branch G = ZFSet.sep
      (fun z ↦ ∃ T ∈ genericSet F.poset G, ∃ s ∈ T, IsLaverStem T s ∧ z ∈ s)
        (ZFSet.prod ZFSet.omega ZFSet.omega) := by
    ext z
    simp only [branch, ZFSet.mem_sep, mem_genericSet hG.subset]
  rw [he]
  have hd : Definable2 (M.extend _ hG).carrier IsLaverStem := by
    unfold IsLaverStem
    zfdef [definable_snoc, snoc_mem_model]
  exact sep_mem_of_definable (by zfdef [hd])
    (prod_mem omega_mem omega_mem)

end System

end TopologyByExample.Forcing.CaptureFan
