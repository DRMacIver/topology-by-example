/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedLocalization.Internal
public import TopologyByExample.Forcing.Definability.Uniform
public import TopologyByExample.Theorems.BoundedLocalization.OneBound
import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.Principles.SparseAgreement

/-!
# Localisation below one bound in transitive models

Localisation below one bound, stated inside a transitive model with a slalom given by its graph.
The double exponential is the size of an iterated power set. A single closed sentence expresses the
principle in every transitive model, and its interpretation in the universe is the principle for
functions on the natural numbers. Extensions with the same reals and the same `ω₁` preserve it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- For each `k`, the power set of the power set of `k × w n` injects into `b n` for almost all
`n`. -/
@[expose] public def OutgrowsIn (M : Set ZFSet.{u}) [TransitiveModel M] (w b : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ⊆ n →
    HasInjectionIn M (powersetIn M (powersetIn M (ZFSet.prod k (apply w n)))) (apply b n)

/-- Localisation below one bound in a transitive model. The slaloms are relations `T` whose sections
at `n` have at most `w n` elements. -/
@[expose] public def OneBoundLocalizationIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ w ∈ omegaFunsIn M, ∃ b ∈ omegaFunsIn M, OutgrowsIn M w b ∧
    ∃ F ∈ M, HasInjectionIn M F (aleph1In M) ∧
      (∀ T ∈ F, ∀ n ∈ ZFSet.omega, ∀ a ∈ M, a ⊆ ZFSet.omega → (∀ k ∈ a, ZFSet.pair n k ∈ T) →
        HasInjectionIn M a (apply w n)) ∧
      ∀ g ∈ omegaFunsIn M, (∀ n ∈ ZFSet.omega, apply g n ⊆ apply b n) →
        ∃ T ∈ F, ∀ n ∈ ZFSet.omega, ZFSet.pair n (apply g n) ∈ T

/-! ### Sizes of finite sets -/

section Size

open PartitionForcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem size_powersetIn_of_finite {A : ZFSet.{u}} {n : ℕ} (hA : A ∈ M)
    (hn : size A = n) : size (powersetIn M A) = (2 ^ n : ℕ) := by
  have hfin : {x | x ∈ A}.Finite := Set.finite_of_encard_eq_coe hn
  have hi : Function.Injective fun y : ZFSet.{u} ↦ {x | x ∈ y} :=
    fun _ _ he ↦ ZFSet.ext (Set.ext_iff.mp he)
  have h : (fun y : ZFSet.{u} ↦ {x | x ∈ y}) '' {y | y ∈ powersetIn M A} = 𝒫 {x | x ∈ A} := by
    ext s
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact ((mem_powersetIn hA).mp hy).2
    · intro hs
      obtain ⟨y, hy, h⟩ := finite_mem (V := M) (hfin.subset hs) fun x hx ↦ trans hA (hs hx)
      exact ⟨y, (mem_powersetIn hA).mpr ⟨hy, fun x hx ↦ hs ((h x).mp hx)⟩, Set.ext h⟩
  rw [size, ← hi.encard_image, h, ← hfin.powerset.cast_ncard_eq, Set.ncard_powerset _ hfin]
  rw [size, ← hfin.cast_ncard_eq] at hn
  rw [Nat.cast_inj.mp hn]

/-- The iterated power set of a product injects into a natural number if and only if the double
exponential is at most that number. -/
public theorem hasInjectionIn_powersetIn_powersetIn {k a b : ℕ} :
    HasInjectionIn M (powersetIn M (powersetIn M (ZFSet.prod (zfNat k) (zfNat a)))) (zfNat b) ↔
      2 ^ 2 ^ (k * a) ≤ b := by
  have hN (n : ℕ) : zfNat.{u} n ∈ M := trans omega_mem (zfNat_mem_omega n)
  have hP := prod_mem (hN k) (hN a)
  rw [hasInjectionIn_iff_size (powersetIn_mem (powersetIn_mem hP)) (hN b)
    (size_zfNat b ▸ ENat.natCast_ne_top b), size_powersetIn_of_finite (powersetIn_mem hP)
      (size_powersetIn_of_finite hP (n := k * a) (by
        rw [size_prod, size_zfNat, size_zfNat, Nat.cast_mul])), size_zfNat, Nat.cast_le]

end Size

namespace OneBoundLocalizationIn

/-- The model definition is uniform in the ambient universe. -/
public theorem uniform : TreePoset.Uniform.{u} fun M _ _ ↦ OneBoundLocalizationIn M := by
  unfold OneBoundLocalizationIn OutgrowsIn
  uform_auto

/-- A single closed sentence expresses localisation below one bound in every transitive model. -/
public theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ OneBoundLocalizationIn M) :=
  HasSentence.of_uniform uniform

/-! ### The interpretation in the universe -/

section Bridge

open Set Cardinal SparseAgreementIn PartitionForcing BoundedLocalizationIn Filter

private theorem outgrowsIn_code {w b : ℕ → ℕ} :
    OutgrowsIn (univ : Set ZFSet.{0}) (code w) (code b) ↔
      ∀ k, ∀ᶠ n in atTop, 2 ^ 2 ^ (k * w n) ≤ b n := by
  constructor
  · intro h k
    obtain ⟨m, hm, h⟩ := h _ (zfNat_mem_omega k)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    filter_upwards [eventually_ge_atTop m] with n hn
    have := h _ (zfNat_mem_omega n) (zfNat_subset_iff.mpr hn)
    rwa [apply_code, apply_code, hasInjectionIn_powersetIn_powersetIn] at this
  · intro h k hk
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨m, hm⟩ := eventually_atTop.mp (h k)
    refine ⟨_, zfNat_mem_omega m, fun n hn hmn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rw [apply_code, apply_code, hasInjectionIn_powersetIn_powersetIn]
    exact hm n (zfNat_subset_iff.mp hmn)

private theorem to_ambient (h : OneBoundLocalizationIn (univ : Set ZFSet.{0})) :
    SetTheory.OneBoundLocalization := by
  classical
  obtain ⟨W, hW, B, hB, ho, F, -, hF, hn, hc⟩ := h
  obtain ⟨w, rfl⟩ := exists_code hW
  obtain ⟨b, rfl⟩ := exists_code hB
  refine ⟨w, b, outgrowsIn_code.mp ho, ?_⟩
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

private theorem of_ambient (h : SetTheory.OneBoundLocalization) :
    OneBoundLocalizationIn (univ : Set ZFSet.{0}) := by
  classical
  obtain ⟨w, b, ho, S, hS, hc⟩ := h
  refine ⟨_, code_mem w, _, code_mem b, outgrowsIn_code.mpr ho, ?_⟩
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

/-- The interpretation of localisation below one bound in the universe is the principle for
functions on the natural numbers. -/
public theorem univ_iff :
    OneBoundLocalizationIn (univ : Set ZFSet.{0}) ↔ SetTheory.OneBoundLocalization :=
  ⟨to_ambient, of_ambient⟩

end Bridge

end OneBoundLocalizationIn

end TopologyByExample.Forcing
