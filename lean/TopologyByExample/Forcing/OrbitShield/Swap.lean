/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitShield.CCC
public import TopologyByExample.Forcing.Boolean.Lift
import TopologyByExample.Forcing.Preservation.GroundSubset
import TopologyByExample.Forcing.Cardinals.CountableCovers
import TopologyByExample.Forcing.Definability.Choice

/-!
# Products with ground orders after adding a Cohen real

The ground order need only satisfy the countable chain condition in the ground
model. At each step in the compatibility proof, the family thinned on a finite
set of bits is still uncountable there. We can therefore arrange compatibility
in the second factor when choosing a pair from this family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitShield

open TransitiveModel

variable {M : CTM.{u}} {G : Set ZFSet.{u}}

private theorem compatible_pair {T : ForcingPoset M.carrier} (ht : HasCCC M.carrier T)
    {f J : ZFSet.{u}} (hf : f ∈ M.carrier) (hJ : J ∈ M.carrier)
    (hm : ∀ a ∈ J, apply f a ∈ T.P) (hu : ¬ IsCountableIn M.carrier J) :
    ∃ a ∈ J, ∃ b ∈ J, a ≠ b ∧ T.Compat (apply f a) (apply f b) := by
  by_contra! hn
  let D := ZFSet.sep (fun t ↦ ∃ a ∈ J, apply f a = t) T.P
  have hD : D ∈ M.carrier := sep_mem_of_definable (by zfdef) T.P_mem
  have hc : IsCountableIn M.carrier D := by
    refine ht D hD ⟨fun _ h ↦ (ZFSet.mem_sep.mp h).1, fun t h₁ s h₂ hne ↦ ?_⟩
    obtain ⟨a, ha, rfl⟩ := (ZFSet.mem_sep.mp h₁).2
    obtain ⟨b, hb, rfl⟩ := (ZFSet.mem_sep.mp h₂).2
    exact hn a ha b hb fun h ↦ hne (congrArg (apply f) h)
  refine hu (isCountableIn_of_injective hJ hD hc (R := fun t a ↦ apply f a = t)
    (by zfdef) (fun a ha ↦ ⟨_, ZFSet.mem_sep.mpr ⟨hm a ha, a, ha, rfl⟩, rfl⟩)
    fun t ht a ha b hb h₁ h₂ ↦ ?_)
  by_contra hne
  apply hn a ha b hb hne
  rw [h₁, h₂]
  exact .refl (ZFSet.mem_sep.mp ht).1

/-- A shielded order has ccc product with every ground ccc order. -/
theorem Shield.prod_ccc
    (hG : IsGeneric (cohenPoset M.carrier (zfNat 1) (trans omega_mem (zfNat_mem_omega 1))) G)
    {P : ForcingPoset (M.extend _ hG).carrier} (h : Shield M.carrier (cohenReal1 M hG) P)
    {T : ForcingPoset M.carrier} (ht : HasCCC M.carrier T) :
    HasCCC (M.extend _ hG).carrier
      (prodPoset P (T.lift (subset_genericExtension _ hG.one_mem))) := by
  obtain ⟨X, Y, n, h⟩ := h
  intro A hA ha
  by_contra hu
  have hT := T.P_mem
  obtain ⟨I, hI, hs, hi⟩ := exists_ground_subset_of_countable M cohenPoset_one_isCountableIn
    hG hA (prod_mem h.domain hT) ha.1 hu
  obtain ⟨e, he, hfe, h₁⟩ := exists_selector_of_definable hI h.domain
    (P := fun a p ↦ ∃ t ∈ T.P, a = ZFSet.pair p t) (by zfdef) fun _ h ↦
      ZFSet.mem_prod.mp (ha.1 (hs h))
  obtain ⟨f, hf, hff, h₂⟩ := exists_selector_of_definable hI hT
    (P := fun a t ↦ a = ZFSet.pair (apply e a) t) (by zfdef) h₁
  have hr : Definable2 M.carrier fun a b ↦ T.Compat (apply f a) (apply f b) := by
    have hl := T.le_mem
    unfold ForcingPoset.Compat ForcingPoset.Le
    zfdef
  obtain ⟨a, hₐ, b, hᵦ, hne, hc, hc'⟩ := h.exists_compatible hG hI hi he hfe hr
    fun _ hJ hs ↦ compatible_pair ht hf hJ fun _ h ↦ apply_mem_codomain hff (hs h)
  apply ha.2 a (hs hₐ) b (hs hᵦ) hne
  rw [h₂ a hₐ, h₂ b hᵦ]
  exact (prodPoset_compat_iff (apply_mem_codomain hfe hₐ) (apply_mem_codomain hff hₐ)
    (apply_mem_codomain hfe hᵦ) (apply_mem_codomain hff hᵦ)).mpr ⟨hc', hc⟩

end TopologyByExample.Forcing.OrbitShield
