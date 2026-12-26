/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Terms

/-!
# Transferring the chain condition by reflection of compatibility

The maps used here need only reflect compatibility. No order
preservation is required.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

open CapturePatterns

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {P Q Z : ForcingPoset V} {R : ZFSet.{u} → ZFSet.{u} → Prop}
variable {p q z w : ZFSet.{u}}

/-- A definable relation total on the source order and reflecting compatibility. -/
structure ReflectsCompat (P Q : ForcingPoset V) (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  graph : Definable2 V R
  total : ∀ p ∈ P.P, ∃ q ∈ Q.P, R p q
  reflect : ∀ ⦃p p' q q'⦄, p ∈ P.P → p' ∈ P.P → R p q → R p' q' →
    Q.Compat q q' → P.Compat p p'

/-- Compatibility in the product implies compatibility in each factor. -/
theorem of_prod_compat (h : (prodPoset P Q).Compat (ZFSet.pair p z) (ZFSet.pair q w)) :
    P.Compat p q ∧ Q.Compat z w := by
  obtain ⟨x, hx, hx₁, hx₂⟩ := h
  obtain ⟨s, hs, t, ht, rfl⟩ := ZFSet.mem_prod.mp hx
  obtain ⟨hs₁, ht₁⟩ := prodPoset_le_iff.mp hx₁
  obtain ⟨hs₂, ht₂⟩ := prodPoset_le_iff.mp hx₂
  exact ⟨⟨s, hs, hs₁, hs₂⟩, t, ht, ht₁, ht₂⟩

namespace ReflectsCompat

/-- Transfer the chain condition by choosing one image of each element of an antichain. -/
theorem ccc (h : ReflectsCompat P Q R) (hc : HasCCC V Q) : HasCCC V P := by
  intro A hA ha
  obtain ⟨f, hfm, hf, hR⟩ := exists_selector_of_definable hA Q.P_mem h.graph
    (fun p hp ↦ h.total p (ha.1 hp))
  have hfr := ran_mem hfm
  have hff := isFunction_of_isFunc hf
  have hr : IsCountableIn V (ran f) := by
    refine hc _ hfr ⟨?_, ?_⟩
    · intro y hy
      obtain ⟨x, hx⟩ := mem_ran.mp hy
      exact (ZFSet.pair_mem_prod.mp (hf.1 hx)).2
    intro y hy y' hy' hne hyy
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    obtain ⟨x', hx'⟩ := mem_ran.mp hy'
    have h₁ := (ZFSet.pair_mem_prod.mp (hf.1 hx)).1
    have h₂ := (ZFSet.pair_mem_prod.mp (hf.1 hx')).1
    have hxx : x ≠ x' := fun he ↦ hne (hff.2 _ _ _ hx (he.symm ▸ hx'))
    exact ha.2 x h₁ x' h₂ hxx (h.reflect (ha.1 h₁) (ha.1 h₂)
      (apply_eq_of_mem hff hx ▸ hR x h₁) (apply_eq_of_mem hff hx' ▸ hR x' h₂) hyy)
  refine SouslinPair.countable_of_relation hA hfr hr (R := fun p q ↦ ZFSet.pair p q ∈ f)
    (by zfdef) ?_ ?_
  · intro p hp
    have hpf := pair_apply_mem hff (show p ∈ dom f by rw [dom_eq_of_isFunc hf]; exact hp)
    exact ⟨_, mem_ran.mpr ⟨_, hpf⟩, hpf⟩
  intro p hp p' hp' q _ h₁ h₂
  have hq := (ZFSet.pair_mem_prod.mp (hf.1 h₁)).2
  by_contra hn
  exact ha.2 p hp p' hp' hn (h.reflect (ha.1 hp) (ha.1 hp')
    (apply_eq_of_mem hff h₁ ▸ hR p hp) (apply_eq_of_mem hff h₂ ▸ hR p' hp')
    ⟨q, hq, Q.le_refl _ hq, Q.le_refl _ hq⟩)

/-- Reflection persists on taking the product with any third forcing. -/
theorem prod (h : ReflectsCompat P Q R) (Z : ForcingPoset V) :
    ReflectsCompat (prodPoset P Z) (prodPoset Q Z)
      (fun x y ↦ ∃ p ∈ P.P, ∃ q ∈ Q.P, ∃ z ∈ Z.P,
        x = ZFSet.pair p z ∧ y = ZFSet.pair q z ∧ R p q) := by
  refine ⟨?_, ?_, ?_⟩
  · have hP := P.P_mem
    have hQ := Q.P_mem
    have hZ := Z.P_mem
    zfdef [h.graph]
  · intro x hx
    obtain ⟨p, hp, z, hz, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨q, hq, hr⟩ := h.total _ hp
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hq, hz⟩, p, hp, q, hq, z, hz, rfl, rfl, hr⟩
  rintro _ _ _ _ _ _ ⟨p, hp, q, -, z, -, rfl, rfl, hr⟩
    ⟨p', hp', q', -, z', -, rfl, rfl, hr'⟩ hc
  obtain ⟨hc₁, hc₂⟩ := of_prod_compat hc
  exact prod_compat (h.reflect hp hp' hr hr' hc₁) hc₂

/-- Each factor reflects compatibility from a product by adjoining a fixed top condition. -/
theorem left (P Q : ForcingPoset V) :
    ReflectsCompat P (prodPoset P Q) (fun p x ↦ x = ZFSet.pair p Q.one) := by
  have ho := Q.one_mem
  refine ⟨by zfdef, fun _ hp ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨hp, Q.one_mem_P⟩, rfl⟩, ?_⟩
  rintro _ _ _ _ _ _ rfl rfl hc
  exact (of_prod_compat hc).1

end ReflectsCompat

end TopologyByExample.Forcing.CaptureIteration
