/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Predictions
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.Universe.Properties
import TopologyByExample.Forcing.BorelConjecture.Criteria
import TopologyByExample.Forcing.CohenSymmetry.Sequence

/-!
# Keeping a candidate counterexample to Borel's conjecture

The same nested family can be used at every cut of an iteration preserving the first
uncountable ordinal. It suffices that, for each speed in the final model, a branch
capturing the family at that speed has appeared somewhere in the iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

/-- An uncountable nested family of size at most the first uncountable cardinal. -/
structure Candidate (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) : Prop where
  /-- The family belongs to the model. -/
  mem : X ∈ V
  /-- Its members are reals. -/
  reals : X ⊆ omegaFunsIn V
  /-- The family has cardinality at most `ℵ₁`. -/
  small : HasInjectionIn V X (aleph1In V)
  /-- The family is uncountable. -/
  large : ¬ IsCountableIn V X
  /-- The entries are bounded by their indices. -/
  bounded : ∀ x ∈ X, ∀ i ∈ ZFSet.omega, apply x i ⊆ i
  /-- Equality at a coordinate implies equality earlier. -/
  nested : ∀ x ∈ X, ∀ y ∈ X, ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, i ⊆ j →
    apply x j = apply y j → apply x i = apply y i

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {X : ZFSet.{u}}

/-- A recoding on the vertices whose every value is determined by a finite prefix. -/
structure Recoding (V : Set ZFSet.{u}) [TransitiveModel V] (X C : ZFSet.{u}) : Prop where
  /-- The recoding belongs to the model. -/
  mem : C ∈ V
  /-- Each vertex gives one real. -/
  func : ZFSet.IsFunc X (omegaFunsIn V) C
  /-- The range is an uncountable nested family. -/
  candidate : Candidate V (ran C)
  /-- Each value is determined by a finite amount of the input. -/
  agrees : ∀ x ∈ X, ∀ i ∈ ZFSet.omega, ∃ s ∈ finSeqs ZFSet.omega, s ⊆ x ∧
    ∀ y ∈ X, s ⊆ y → apply (apply C x) i = apply (apply C y) i

private theorem stall_agree {E : (ℕ → ℕ) → ℕ → ℕ} (hE : BorelIn.Numbers E)
    {a b x y : ℕ → ℕ} (hx : BorelIn.IsStall E a x) (hy : BorelIn.IsStall E b y)
    (i : ℕ) (he : ∀ j < i, a j = b j) : x i = y i := by
  have ha (k) : BorelIn.Adm E a i k ↔ BorelIn.Adm E b i k := by
    constructor
    · intro h l hl
      rw [← hE.eq_of_le he (hl.trans (hE.adm_le h))]
      exact h l hl
    · intro h l hl
      rw [hE.eq_of_le he (hl.trans (hE.adm_le h))]
      exact h l hl
  rcases hx i with ⟨k, hk, hm, h⟩ | ⟨hk, h⟩ <;>
    rcases hy i with ⟨l, hl, hn, h'⟩ | ⟨hl, h'⟩
  · obtain rfl := le_antisymm (hn k ((ha k).mp hk)) (hm l ((ha l).mpr hl))
    rw [h, h', hE.eq_of_le he (hE.adm_le hk)]
  · exact (hl k ((ha k).mp hk)).elim
  · exact (hk l ((ha l).mpr hl)).elim
  · exact h.trans h'.symm

/-- Recode any family of `ℵ₁` reals as a candidate by a continuous map. -/
theorem exists_recoding (hX : X ∈ V) (hs : X ⊆ omegaFunsIn V)
    (hc : HasInjectionIn V X (aleph1In V)) (hu : ¬ IsCountableIn V X) :
    ∃ C, Recoding V X C := by
  obtain ⟨E, hE, C, hC, hf, he, hr, hrs, hrc, hru, hb, hn⟩ :=
    BorelIn.exists_nested_family hX hs hc hu
  refine ⟨C, hC, hf, ⟨hr, hrs, hrc, hru, ?_, hn⟩, ?_⟩
  · intro x hx i hi
    obtain ⟨a, rfl, -⟩ := BorelIn.exists_code_in (hrs hx)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
    rw [BorelIn.apply_code]
    exact zfNat_subset_iff.mpr (hb a hx n)
  intro a ha i hi
  have haf := (mem_omegaFunsIn.mp (hs ha)).2
  have hr' := isFunc_restrict_of_subset haf (isOrdinal_omega.isTransitive _ hi)
  refine ⟨_, mem_finSeqs.mpr ⟨i, hi, hr'⟩, fun _ h ↦ (mem_restrict.mp h).1, fun b hb hs' ↦ ?_⟩
  have hbf := (mem_omegaFunsIn.mp (hs hb)).2
  have key {a} (ha : a ∈ X) : ZFSet.pair a (apply C a) ∈ C :=
    pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ ha)
  obtain ⟨a, rfl, -⟩ := BorelIn.exists_code_in (hs ha)
  obtain ⟨b, rfl, -⟩ := BorelIn.exists_code_in (hs hb)
  obtain ⟨x, hx, -⟩ := BorelIn.exists_code_in (apply_mem_codomain hf ha)
  obtain ⟨y, hy, -⟩ := BorelIn.exists_code_in (apply_mem_codomain hf hb)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
  rw [hx, hy, BorelIn.apply_code, BorelIn.apply_code]
  apply congrArg zfNat
  refine stall_agree hE (he _ _ (hx ▸ key ha)) (he _ _ (hy ▸ key hb)) _ (fun j hj ↦ ?_)
  have h := pair_apply_mem (isFunction_of_isFunc haf)
    ((dom_eq_of_isFunc haf).symm ▸ zfNat_mem_omega j)
  have h' := apply_eq_of_mem (isFunction_of_isFunc hbf)
    (hs' (pair_mem_restrict.mpr ⟨h, zfNat_mem_iff.mpr hj⟩))
  rw [BorelIn.apply_code, BorelIn.apply_code] at h'
  exact zfNat_injective h'.symm

/-- The candidate persists between models with the same first uncountable ordinal. -/
theorem Candidate.mono (h : Candidate V X) (hVW : V ⊆ W) (he : aleph1In W = aleph1In V) :
    Candidate W X := by
  obtain ⟨p, hp, hpi⟩ := h.small
  refine ⟨hVW h.mem, fun x hx ↦ ?_, ⟨p, hVW hp, he.symm ▸ hpi⟩, ?_, h.bounded, h.nested⟩
  · obtain ⟨hx', hf⟩ := mem_omegaFunsIn.mp (h.reals hx)
    exact mem_omegaFunsIn.mpr ⟨hVW hx', hf⟩
  · obtain ⟨j, hj, hji⟩ := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn h.mem omega_mem h.large
    change IsInjection (aleph1In V) X j at hji
    exact fun hc ↦ not_isCountableIn_aleph1In (M := W) (isCountableIn_of_hasInjectionIn
      aleph1In_mem (hVW h.mem) ⟨j, hVW hj, he.symm ▸ hji⟩ hc)

/-- The finite-prefix property still holds in an extension. -/
theorem Recoding.mono {C : ZFSet.{u}} (h : Recoding V X C) (hVW : V ⊆ W)
    (he : aleph1In W = aleph1In V) : Recoding W X C := by
  refine ⟨hVW h.mem, ⟨?_, h.func.2⟩, h.candidate.mono hVW he, h.agrees⟩
  intro z hz
  obtain ⟨a, ha, b, _, rfl⟩ := ZFSet.mem_prod.mp (h.func.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨ha, (h.candidate.mono hVW he).reals
    (mem_ran.mpr ⟨a, hz⟩)⟩

/-- A predictor at every speed refutes Borel's conjecture. -/
theorem Candidate.not_borelIn (h : Candidate V X)
    (hp : ∀ f ∈ omegaFunsIn V, ∃ g ∈ omegaFunsIn V, Predicts f X g) : ¬ BorelIn V := by
  intro hB
  refine h.large (hB X h.mem h.reals h.small h.bounded h.nested fun f hf ↦ ?_)
  obtain ⟨g, hg, hpred⟩ := hp f hf
  refine ⟨g, hg, g, hg, fun x hx k hk ↦ ?_⟩
  obtain ⟨i, hi, hki, he⟩ := hpred x hx k hk
  exact ⟨i, hi, hki, .inl he⟩

/-- It is enough to capture each speed with some choice of coding of the finite blocks. -/
theorem Candidate.not_borelIn_of_captures (h : Candidate V X)
    (hc : ∀ f ∈ omegaFunsIn V, ∃ e ∈ V, IsInjection (finSeqs ZFSet.omega) ZFSet.omega e ∧
      ∃ b ∈ omegaFunsIn V, Captures e f X b) : ¬ BorelIn V := by
  refine h.not_borelIn fun f hf ↦ ?_
  obtain ⟨_, he, hi, _, hb, hc⟩ := hc f hf
  exact hc.predicts he hi hb (mem_omegaFunsIn.mp hf).2 h.reals

end TopologyByExample.Forcing.Capture
