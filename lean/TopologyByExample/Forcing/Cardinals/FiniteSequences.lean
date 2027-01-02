/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Finite
public import TopologyByExample.Forcing.Cardinals.Powerset
public import TopologyByExample.Forcing.Cardinals.Unions
public import TopologyByExample.Forcing.Satisfaction.Basic
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The number of finite sequences

The set of finite sequences of elements of a set `A` belongs to every transitive model which
contains `A`. The finite sequences from an infinite cardinal `μ` inject into `μ` in the model.

This file was written by Gemini (Google's AI model), Claude (Anthropic's AI model) and
Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

section

variable {M : Set ZFSet.{u}} [TransitiveZF M]

/-- A function on a natural number with values in `A ∈ M` belongs to `M`. -/
theorem mem_of_isFunc_zfNat {A s : ZFSet.{u}} (hA : A ∈ M) {n : ℕ}
    (hs : ZFSet.IsFunc (zfNat n) A s) : s ∈ M := by
  obtain ⟨b, hb, -, h⟩ := exists_isFiniteIn_of_finite (M := M) (K := {z | z ∈ s})
    (((finite_zfNat n).image fun x ↦ ZFSet.pair x (apply s x)).subset fun z hz ↦ by
      obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp (hs.1 hz)
      exact ⟨x, hx, congrArg _ (apply_eq_of_mem (isFunction_of_isFunc hs) hz)⟩) fun z hz ↦ by
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hs.1 hz)
      exact pair_mem (trans (trans omega_mem (zfNat_mem_omega n)) hx) (trans hA hy)
  exact (ZFSet.ext h : b = s) ▸ hb

/-- `finSeqs A ∈ M` for any `A ∈ M` in any `[TransitiveZF M]`. -/
theorem finSeqs_mem_of_mem {A : ZFSet.{u}} (hAM : A ∈ M) : finSeqs A ∈ M := by
  have hP := prod_mem (omega_mem (M := M)) hAM
  refine (ZFSet.ext fun s ↦ ?_ : ZFSet.sep (fun s ↦ ∃ n ∈ ZFSet.omega, ZFSet.IsFunc n A s)
    (powersetIn M (ZFSet.prod ZFSet.omega A)) = finSeqs A) ▸
      sep_mem_of_definable (by zfdef) (powersetIn_mem hP)
  rw [ZFSet.mem_sep, mem_powersetIn hP, mem_finSeqs]
  refine ⟨And.right, fun h ↦ ⟨?_, h⟩⟩
  obtain ⟨n, hn, hs⟩ := h
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  refine ⟨mem_of_isFunc_zfNat hAM hs, fun z hz ↦ ?_⟩
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hs.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hn hx, hy⟩

end

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- For an infinite cardinal `μ ∈ M` the finite sequences from `μ` inject into `μ` in `M`. -/
theorem hasInjectionIn_finSeqs_card {μ : ZFSet.{u}} (hμM : μ ∈ M) (hμCard : IsCardinalIn M μ)
    (hWμ : ZFSet.omega.{u} ⊆ μ) (hFM : finSeqs μ ∈ M) : HasInjectionIn M (finSeqs μ) μ := by
  have hn (n : ℕ) : HasInjectionIn M (funsIn M (zfNat n) μ) μ := by
    induction n with
    | zero =>
      refine hasInjectionIn_trans (funsIn_mem (empty_mem M) hμM) (singleton_mem (empty_mem M)) hμM
        (hasInjectionIn_of_subset (funsIn_mem (empty_mem M) hμM) fun f hf ↦ ?_)
        (hasInjectionIn_of_subset (singleton_mem (empty_mem M)) fun x hx ↦
          ZFSet.mem_singleton.mp hx ▸ hWμ ZFSet.omega_zero)
      refine ZFSet.mem_singleton.mpr ((ZFSet.eq_empty _).mpr fun z hz ↦ ?_)
      obtain ⟨x, hx, -⟩ := ZFSet.mem_prod.mp (((mem_funsIn (empty_mem M) hμM).mp hf).2.1 hz)
      exact ZFSet.notMem_empty x hx
    | succ n ih =>
      have h := trans (M := M) omega_mem (zfNat_mem_omega n)
      exact hasInjectionIn_trans (funsIn_mem (insert_mem h h) hμM)
        (prod_mem (funsIn_mem h hμM) hμM) hμM (hasInjectionIn_funsIn_insert h h hμM)
        (hasInjectionIn_prod_of_bounds hμM hμCard hWμ (funsIn_mem h hμM) hμM ih
          (hasInjectionIn_refl hμM))
  refine hasInjectionIn_of_cover (R := fun n s ↦ ZFSet.IsFunc n μ s) hμM hμCard hWμ hFM omega_mem
    (hasInjectionIn_of_subset omega_mem hWμ) (by zfdef) (fun s hs ↦ mem_finSeqs.mp hs)
    fun n hn' ↦ ?_
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn'
  have h := sep_mem_of_definable (P := fun s ↦ ZFSet.IsFunc (zfNat n) μ s) (by zfdef) hFM
  exact hasInjectionIn_trans h (funsIn_mem (trans omega_mem hn') hμM) hμM
    (hasInjectionIn_of_subset h fun s hs ↦ (mem_funsIn (trans omega_mem hn') hμM).mpr
      ⟨trans h hs, (ZFSet.mem_sep.mp hs).2⟩) (hn n)

/-- An injection `B ↪ κ` in `M` induces an injection `finSeqs B ↪ finSeqs κ` in `M`. -/
theorem hasInjectionIn_finSeqs_map {B κ : ZFSet.{u}} (hBM : B ∈ M) (hκM : κ ∈ M)
    (hBInj : HasInjectionIn M B κ) : HasInjectionIn M (finSeqs B) (finSeqs κ) := by
  obtain ⟨f, hf, hfi⟩ := hBInj
  refine hasInjectionIn_of_selector (P := fun s t ↦ dom t = dom s ∧
    ∀ x ∈ dom s, apply t x = apply f (apply s x)) (finSeqs_mem_of_mem hBM) (finSeqs_mem_of_mem hκM)
    (by zfdef) (fun s hs ↦ ?_) fun s hs s' hs' t _ h h' ↦ ?_
  · obtain ⟨n, hn, hsn⟩ := mem_finSeqs.mp hs
    have hsM := trans (finSeqs_mem_of_mem hBM) hs
    obtain ⟨t, -, htn, ht⟩ := exists_selector_of_definable (P := fun x y ↦ y = apply f (apply s x))
      (trans omega_mem hn) hκM (by zfdef) fun x hx ↦
        ⟨_, apply_mem_codomain hfi.1 (apply_mem_codomain hsn hx), rfl⟩
    exact ⟨t, mem_finSeqs.mpr ⟨n, hn, htn⟩,
      (dom_eq_of_isFunc htn).trans (dom_eq_of_isFunc hsn).symm,
      fun x hx ↦ ht x (dom_eq_of_isFunc hsn ▸ hx)⟩
  · obtain ⟨n, -, hsn⟩ := mem_finSeqs.mp hs
    obtain ⟨n', -, hsn'⟩ := mem_finSeqs.mp hs'
    obtain rfl : n = n' := by
      rw [← dom_eq_of_isFunc hsn, ← h.1, h'.1, dom_eq_of_isFunc hsn']
    exact isFunc_ext hsn hsn' fun x hx ↦ hfi.apply_inj (apply_mem_codomain hsn hx)
      (apply_mem_codomain hsn' hx) ((h.2 x ((dom_eq_of_isFunc hsn).symm ▸ hx)).symm.trans
        (h'.2 x ((dom_eq_of_isFunc hsn').symm ▸ hx)))

/-- Every finite sequence over a countable alphabet is a finite graph. -/
theorem isCountableIn_finSeqs {N : Set ZFSet.{u}} [TransitiveZF N] {A : ZFSet.{u}}
    (hA : A ∈ N) (hc : IsCountableIn N A) : IsCountableIn N (finSeqs A) := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hp := prod_mem hw hA
  refine isCountableIn_of_subset (finSeqs_mem_of_mem hA) (finSubsetsIn_mem hp) ?_
    (isCountableIn_finSubsetsIn hp (isCountableIn_prod hw hA isCountableIn_omega hc))
  intro f hf
  obtain ⟨n, hn, h⟩ := mem_finSeqs.mp hf
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  refine mem_finSubsetsIn_of_finite hp (((finite_zfNat k).image
    fun i ↦ ZFSet.pair i (apply f i)).subset ?_) ?_
  · intro p hp
    obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp (h.1 hp)
    exact ⟨x, hx, congrArg _ (apply_eq_of_mem (isFunction_of_isFunc h) hp)⟩
  · intro p hp
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (h.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hn hx, hy⟩

/-- The set of finite sequences of natural numbers is countable in the model. -/
theorem isCountableIn_finSeqs_omega {M : Set ZFSet.{u}} [TransitiveZF M] :
    IsCountableIn M (finSeqs ZFSet.omega) :=
  isCountableIn_finSeqs omega_mem isCountableIn_omega

end TopologyByExample.Forcing
