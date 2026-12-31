/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Internal
public import TopologyByExample.Forcing.FanGuides.Instance
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Growth functions for an arbitrary cost

For a word of length n take the largest c ≤ n for which every indicated value of
a majorant is below n. The relevant part of the word is its first c letters, so
the same c works at every extension. Each fixed c works once that initial
segment has been chosen and we extend beyond the resulting finite bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PartitionPromise

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A H R R' s t c n γ : ZFSet.{u}}

/-- Each word carries the largest allowed rate. -/
@[expose] def Maximal (H R s c : ZFSet.{u}) : Prop :=
  Delay H R s (dom s) c ∧ ∀ i ∈ ZFSet.omega, Delay H R s (dom s) i → i ⊆ c

private theorem exists_maximal (H R : ZFSet.{u}) (hs : s ∈ finSeqs A) :
    ∃ c ∈ ZFSet.omega, Maximal H R s c := by
  classical
  obtain ⟨m, hm⟩ := mem_omega_iff.mp (dom_seq hs)
  let P (k : ℕ) := Delay H R s (dom s) (zfNat k)
  have h0 : P 0 := ⟨ZFSet.empty_subset _, fun i hi ↦ (ZFSet.notMem_empty i hi).elim⟩
  refine ⟨_, zfNat_mem_omega (Nat.findGreatest P m), Nat.findGreatest_spec (Nat.zero_le _) h0,
    fun i hi hd ↦ ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hi
  exact zfNat_subset_iff.mpr (Nat.le_findGreatest (zfNat_subset_iff.mp (hm ▸ hd.1)) hd)

/-- The maximal rates are the values of a single function in the model. -/
theorem exists_rates (hA : A ∈ V) (hH : H ∈ V) (hR : R ∈ V) :
    ∃ γ ∈ V, ZFSet.IsFunc (finSeqs A) ZFSet.omega γ ∧
      ∀ t ∈ finSeqs A, Maximal H R t (apply γ t) :=
  exists_selector_of_definable (finSeqs_mem_of_mem hA) omega_mem (P := Maximal H R)
    (by unfold Maximal Delay; zfdef) fun _ ht ↦ exists_maximal H R ht

/-- Once a letter has been used its majorant does not change on extension. -/
theorem Delay.extend (hs : s ∈ finSeqs A) (ht : t ∈ finSeqs A)
    (hst : s ⊆ t) (h : Delay H R s (dom s) c) : Delay H R t (dom t) c := by
  have hm : dom s ⊆ dom t := fun i hi ↦ by
    obtain ⟨y, hy⟩ := mem_dom.mp hi
    exact mem_dom.mpr ⟨y, hst hy⟩
  refine ⟨fun i hi ↦ hm (h.1 hi), fun i hi k hk ↦ ?_⟩
  rw [apply_eq_of_mem (seq_isFunction ht) (hst (pair_apply_mem (seq_isFunction hs) (h.1 hi)))]
  exact hm (h.2 i hi k hk)

/-- A pointwise smaller cost still obeys the same delays. -/
theorem Delay.weaken (h : Delay H R' s n c) (hc : c ∈ ZFSet.omega)
    (hle : ∀ i ∈ ZFSet.omega, apply R i ⊆ apply R' i) : Delay H R s n c :=
  ⟨h.1, fun i hi k hk ↦ h.2 i hi k (hle c hc hk)⟩

/-- Every fixed rate can be reached by extending the word. -/
theorem exists_delay (hf : ZFSet.IsFunc A (omegaFunsIn V) H) (hr : R ∈ omegaFunsIn V)
    (hne : ∃ a, a ∈ A) (hs : s ∈ finSeqs A) (j : ℕ) :
    ∃ t ∈ finSeqs A, s ⊆ t ∧ Delay H R t (dom t) (zfNat j) := by
  obtain ⟨w, hw, hsw, hj⟩ := exists_seq_long hne hs j
  let e := apply R (zfNat j)
  have he : e ∈ ZFSet.omega :=
    apply_mem_codomain (mem_omegaFunsIn.mp hr).2 (zfNat_mem_omega _)
  have he' : {k | k ∈ e}.Finite := by
    obtain ⟨l, hl⟩ := mem_omega_iff.mp he
    rw [hl]
    exact finite_zfNat _
  let F (i k : ZFSet.{u}) := apply (apply H (apply w i)) k
  have hfin := (finite_zfNat.{u} j).image2 F he'
  obtain ⟨m, hm⟩ := (hfin.preimage zfNat_injective.injOn).bddAbove
  obtain ⟨t, ht, hwt, hm'⟩ := exists_seq_long hne hw (m + 1)
  have hw' : dom w ⊆ dom t := fun i hi ↦ by
    obtain ⟨y, hy⟩ := mem_dom.mp hi
    exact mem_dom.mpr ⟨y, hwt hy⟩
  refine ⟨t, ht, fun _ h ↦ hwt (hsw h), fun _ hi ↦ hw' (hj hi), fun i hi k hk ↦ ?_⟩
  have hwf := seq_isFunction hw
  rw [apply_eq_of_mem (seq_isFunction ht) (hwt (pair_apply_mem hwf (hj hi)))]
  obtain ⟨l, _, hfl⟩ := mem_finSeqs.mp hw
  have ha := apply_mem_codomain hfl ((dom_eq_of_isFunc hfl) ▸ hj hi)
  have hx : F i k ∈ ZFSet.omega :=
    apply_mem_codomain (mem_omegaFunsIn.mp (apply_mem_codomain hf ha)).2
      (isOrdinal_omega.isTransitive _ he hk)
  obtain ⟨d, hd⟩ := mem_omega_iff.mp hx
  have hdm : d ≤ m := hm (show zfNat d ∈ Set.image2 F {a | a ∈ zfNat j} {k | k ∈ e}
    from ⟨i, hi, k, hk, hd⟩)
  apply hm'
  change F i k ∈ zfNat (m + 1)
  rw [hd, zfNat_mem_iff]
  exact Nat.lt_succ_of_le hdm

/-- Maximal rates are monotone under extension. -/
theorem rate_mono (hf : ZFSet.IsFunc (finSeqs A) ZFSet.omega γ)
    (hm : ∀ w ∈ finSeqs A, Maximal H R w (apply γ w))
    (hs : s ∈ finSeqs A) (ht : t ∈ finSeqs A) (hst : s ⊆ t) :
    apply γ s ⊆ apply γ t :=
  (hm t ht).2 _ (apply_mem_codomain hf hs) ((hm s hs).1.extend hs ht hst)

end TopologyByExample.Forcing.FanIteration
