/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.AgreementThinHit
public import Mathlib.Order.Filter.Finite
public import Mathlib.Order.Filter.AtTopBot.Basic

/-!
# Bounding the number of frequent hits

On a diagonal subsequence, all sufficiently long initial segments of
a finite family of frequently hitting branches can be witnessed by hits
at one coordinate. The hereditary separation hypothesis turns these
simultaneous witnesses into different entries on the list.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.AgreementThin

open TransitiveModel CohenSymmetry Filter

variable {M : Set ZFSet.{u}} [TransitiveModel M] {X A T : ZFSet.{u}}

/-- Frequent hits along `T` by individual members of `X`. -/
def frequent (X A T : ZFSet.{u}) : Set ZFSet.{u} :=
  {x | x ∈ X ∧ ∃ᶠ i : ℕ in atTop, zfNat i ∈ T ∧ apply x (zfNat i) ∈ apply A (zfNat i)}

omit [TransitiveModel M] in
private theorem common_precision
    (hsep : ∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ k ∈ ZFSet.omega, ∀ t ∈ X, ∀ u ∈ X,
      apply t k = apply x k → apply u k = apply y k →
      ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i)
    {D : Set ZFSet.{u}} (hD : D.Finite) (hd : ∀ x ∈ D, x ∈ X) :
    ∃ n : ℕ, ∀ x ∈ D, ∀ y ∈ D, x ≠ y → ∀ t ∈ X, ∀ u ∈ X,
      (∀ k ∈ zfNat n, apply t k = apply x k) → (∀ k ∈ zfNat n, apply u k = apply y k) →
      ∀ i : ℕ, n ≤ i → apply t (zfNat i) ≠ apply u (zfNat i) := by
  refine Eventually.exists (f := atTop) ((eventually_all_finite hD).mpr fun x hx ↦
    (eventually_all_finite hD).mpr fun y hy ↦ ?_)
  by_cases he : x = y
  · exact Eventually.of_forall fun _ h ↦ (h he).elim
  obtain ⟨k, hk, h⟩ := hsep x (hd x hx) y (hd y hy) he
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  exact (eventually_gt_atTop k).mono fun n hkn _ t ht u hu htx huy i hni ↦
    h t ht u hu (htx _ (zfNat_mem_iff.mpr hkn)) (huy _ (zfNat_mem_iff.mpr hkn))
      _ (zfNat_mem_omega i) (zfNat_subset_iff.mpr (hkn.le.trans hni))

/-- Any finite group of frequent hitters along a diagonal subsequence
injects into the common width of the lists. -/
theorem width {b : ZFSet.{u}} (hsub : X ⊆ omegaFunsIn M)
    (hsep : ∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ k ∈ ZFSet.omega, ∀ t ∈ X, ∀ u ∈ X,
      apply t k = apply x k → apply u k = apply y k →
      ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i)
    (hi : IsInfiniteSubOmega T)
    (hdiag : ∀ n : ℕ, ∃ N : ℕ, ∀ i ≥ N, zfNat i ∈ T → ∀ j ≥ N, zfNat j ∈ T →
      Same X A (zfNat n) (zfNat i) (zfNat j))
    (hw : ∀ m ∈ T, HasInjectionIn M (apply A m) b)
    {D : Set ZFSet.{u}} (hD : D.Finite) (hd : D ⊆ frequent X A T) :
    ∃ f : ZFSet.{u} → ZFSet.{u}, Set.MapsTo f D {i | i ∈ b} ∧ Set.InjOn f D := by
  obtain ⟨n, hn⟩ := common_precision hsep hD fun _ h ↦ (hd h).1
  obtain ⟨N, hN⟩ := hdiag n
  obtain ⟨m, hm, hj⟩ := hi.2 _ (zfNat_mem_omega (max n N))
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp (hi.1 hm)
  have hnj := (le_max_left n N).trans (zfNat_mem_iff.mp hj).le
  have hNj := (le_max_right n N).trans (zfNat_mem_iff.mp hj).le
  have hex : ∀ x ∈ D, ∃ t ∈ X, (∀ k ∈ zfNat n, apply t k = apply x k) ∧
      apply t (zfNat j) ∈ apply A (zfNat j) := by
    intro x hx
    have hxX := (hd hx).1
    obtain ⟨i, hi, hit, he⟩ := frequently_atTop.mp (hd hx).2 N
    apply (hit_iff hsub hxX (zfNat_mem_omega j) (zfNat_mem_omega n)).mp
    apply (hN i hi hit j hNj hm x hxX).mp
    exact (hit_iff hsub hxX (zfNat_mem_omega i) (zfNat_mem_omega n)).mpr
      ⟨x, hxX, fun _ _ ↦ rfl, he⟩
  choose! t ht he hl using hex
  obtain ⟨g, -, hg, hg'⟩ := hw _ hm
  exact ⟨fun x ↦ apply g (apply (t x) (zfNat j)), fun x hx ↦ apply_mem_codomain hg (hl x hx),
    fun x hx y hy h ↦ by
      by_contra hne
      change apply g (apply (t x) (zfNat j)) = apply g (apply (t y) (zfNat j)) at h
      apply hn x hx y hy hne _ (ht x hx) _ (ht y hy) (he x hx) (he y hy) _ hnj
      exact hg' _ (hl x hx) _ (hl y hy) _ (apply_mem_codomain hg (hl y hy))
        (h ▸ graph hg (hl x hx)) (graph hg (hl y hy))⟩

end TopologyByExample.Forcing.AgreementThin
