/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Theorems.BoundedLocalization.RemainderSlaloms
import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.Principles.SparseAgreement

/-!
# Bounded localisation in transitive models

Bounded localisation by `ℵ₁` slaloms, stated inside a transitive model with a slalom given by its
graph. A single closed sentence expresses it in every transitive model, and its interpretation in
the universe is the principle for functions on the natural numbers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

universe u

namespace TopologyByExample.Forcing

/-- Bounded localisation by `ℵ₁` slaloms in a transitive model. The slaloms are relations `T` whose
sections at `n` have at most `w n` elements. -/
@[expose] public def BoundedLocalizationIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ w ∈ omegaFunsIn M, ∀ r ∈ omegaFunsIn M, ∃ F ∈ M, HasInjectionIn M F (aleph1In M) ∧
    (∀ T ∈ F, ∀ n ∈ ZFSet.omega, ∀ a ∈ M, a ⊆ ZFSet.omega → (∀ k ∈ a, ZFSet.pair n k ∈ T) →
      HasInjectionIn M a (apply w n)) ∧
    ∀ g ∈ omegaFunsIn M, (∀ n ∈ ZFSet.omega, apply g n ⊆ apply r n) →
      ∃ T ∈ F, ∀ n ∈ ZFSet.omega, ZFSet.pair n (apply g n) ∈ T

namespace BoundedLocalizationIn

/-- A single closed sentence expresses bounded localisation in every transitive model. -/
public theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ BoundedLocalizationIn M) :=
  HasSentence.of_uniform (by unfold BoundedLocalizationIn; uform_auto)

/-! ### The interpretation in the universe -/

section Bridge

open Set Cardinal SparseAgreementIn PartitionForcing

/-- A finite set of natural numbers has at most `n` elements if and only if the corresponding set of
von Neumann naturals injects into `n`. -/
public theorem size_le_iff {s : Finset ℕ} {n : ℕ} :
    s.card ≤ n ↔ HasInjectionIn (univ : Set ZFSet.{0})
      (ZFSet.sep (fun k ↦ ∃ m ∈ s, k = zfNat m) ZFSet.omega) (zfNat n) := by
  rw [hasInjectionIn_iff_size (mem_univ _) (mem_univ _) (size_zfNat _ ▸ ENat.natCast_ne_top _),
    size_zfNat, size]
  have : {x | x ∈ ZFSet.sep (fun k ↦ ∃ m ∈ s, k = zfNat m) ZFSet.omega} =
      zfNat.{0} '' (s : Set ℕ) := by
    ext x
    simp only [Set.mem_ofPred_eq, ZFSet.mem_sep, Set.mem_image, Finset.mem_coe]
    constructor
    · rintro ⟨-, m, hm, rfl⟩
      exact ⟨m, hm, rfl⟩
    · rintro ⟨m, hm, rfl⟩
      exact ⟨zfNat_mem_omega m, m, hm, rfl⟩
  rw [this, zfNat_injective.injOn.encard_image, Set.encard_coe_eq_coe_finsetCard, Nat.cast_le]

private theorem to_ambient' (h : BoundedLocalizationIn (univ : Set ZFSet.{0})) :
    SetTheory.BoundedLocalization := by
  classical
  obtain ⟨W, hW, h⟩ := h
  obtain ⟨w, rfl⟩ := exists_code hW
  refine ⟨w, fun b ↦ ?_⟩
  obtain ⟨F, -, hF, hn, hc⟩ := h _ (code_mem b)
  have hne : Nonempty F := by
    obtain ⟨T, hT, -⟩ := hc _ (code_mem fun _ ↦ 0) fun n hn ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      rw [apply_code, apply_code, zfNat_subset_iff]
      exact Nat.zero_le _
    exact ⟨⟨T, hT⟩⟩
  obtain ⟨T, hT⟩ : ∃ T : OmegaOne → F, Function.Surjective T := by
    have hle : #F ≤ #(aleph1In (univ : Set ZFSet.{0})) := by
      rw [ZFSet.cardinalMk_coe_sort, ZFSet.cardinalMk_coe_sort]
      exact Cardinal.lift_le.mpr (hasInjectionIn_univ_iff.mp hF)
    obtain ⟨i⟩ := Cardinal.le_def _ _ |>.mp hle
    let j : F ↪ OmegaOne := i.trans aleph1InUnivOrderIso.symm.toEquiv.toEmbedding
    exact ⟨Function.invFun j, Function.invFun_surjective j.injective⟩
  -- The sections of the slaloms are finite.
  have hsub (ξ : OmegaOne) (n : ℕ) (s : Finset ℕ)
      (hs : ∀ k ∈ s, ZFSet.pair (zfNat n) (zfNat k) ∈ (T ξ).val) : s.card ≤ w n := by
    rw [size_le_iff, ← apply_code]
    refine hn _ (T ξ).property _ (zfNat_mem_omega n) _ (mem_univ _) ZFSet.sep_subset fun k hk ↦ ?_
    obtain ⟨-, m, hm, rfl⟩ := ZFSet.mem_sep.mp hk
    exact hs m hm
  have hfin (ξ : OmegaOne) (n : ℕ) :
      {k | ZFSet.pair (zfNat n) (zfNat k) ∈ (T ξ).val}.Finite := by
    by_contra hi
    obtain ⟨s, hs, hsc⟩ := Set.Infinite.exists_subset_card_eq hi (w n + 1)
    have := hsub ξ n s fun k hk ↦ hs hk
    omega
  refine ⟨fun ξ n ↦ (hfin ξ n).toFinset, fun ξ n ↦ hsub ξ n _ fun k hk ↦ ?_, fun g hg ↦ ?_⟩
  · exact (hfin ξ n).mem_toFinset.mp hk
  · obtain ⟨S, hS, hgS⟩ := hc _ (code_mem g) fun n hn ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      rw [apply_code, apply_code, zfNat_subset_iff]
      exact hg n
    obtain ⟨ξ, hξ⟩ := hT ⟨S, hS⟩
    refine ⟨ξ, fun n ↦ (hfin ξ n).mem_toFinset.mpr ?_⟩
    have := hgS _ (zfNat_mem_omega n)
    rw [apply_code] at this
    rw [mem_ofPred_eq, hξ]
    exact this

private theorem of_ambient' (h : SetTheory.BoundedLocalization) :
    BoundedLocalizationIn (univ : Set ZFSet.{0}) := by
  classical
  obtain ⟨w, h⟩ := h
  refine ⟨_, code_mem w, fun r hr ↦ ?_⟩
  obtain ⟨b, rfl⟩ := exists_code hr
  obtain ⟨S, hS, hc⟩ := h b
  let T (ξ : OmegaOne) : ZFSet.{0} := ZFSet.sep
    (fun z ↦ ∃ n, ∃ k ∈ S ξ n, z = ZFSet.pair (zfNat n) (zfNat k))
    (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hTi (ξ n k) : ZFSet.pair (zfNat n) (zfNat k) ∈ T ξ ↔ k ∈ S ξ n := by
    refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_omega n, zfNat_mem_omega k⟩, n, k, h, rfl⟩⟩
    rintro ⟨-, m, l, hl, he⟩
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp he
    rwa [zfNat_injective h₁, zfNat_injective h₂]
  refine ⟨ZFSet.range T, mem_univ _, ?_, ?_, fun g hg hgb ↦ ?_⟩
  · rw [hasInjectionIn_univ_iff, card_aleph1In_univ]
    exact (card_range_le T).trans OrdinalCardinalities.omegaOne.le
  · intro R hR n hn a _ ha hak
    obtain ⟨ξ, rfl⟩ := ZFSet.mem_range.mp hR
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rw [apply_code]
    have := size_le_iff.mp (hS ξ n)
    rw [hasInjectionIn_univ_iff] at this ⊢
    refine le_trans (ZFSet.card_mono fun k hk ↦ ?_) this
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (ha hk)
    exact ZFSet.mem_sep.mpr ⟨ha hk, m, (hTi ξ n m).mp (hak _ hk), rfl⟩
  · obtain ⟨g, rfl⟩ := exists_code hg
    obtain ⟨ξ, hξ⟩ := hc g fun n ↦ by
      simpa only [apply_code, zfNat_subset_iff] using hgb _ (zfNat_mem_omega n)
    refine ⟨T ξ, ZFSet.mem_range.mpr ⟨ξ, rfl⟩, fun n hn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rw [apply_code]
    exact (hTi ξ n _).mpr (hξ n)

/-- The interpretation of bounded localisation in the universe is the principle for functions on
the natural numbers. -/
public theorem univ_iff :
    BoundedLocalizationIn (univ : Set ZFSet.{0}) ↔ SetTheory.BoundedLocalization :=
  ⟨to_ambient', of_ambient'⟩

end Bridge

end BoundedLocalizationIn

end TopologyByExample.Forcing
