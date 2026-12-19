/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.BorelIn
public import TopologyByExample.Theorems.BorelSequences
import all TopologyByExample.Forcing.Bridge.AgreementInBridge

/-!
# The nested-sequence criterion in the ambient universe

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.Forcing.BorelIn

open SparseAgreementIn Set Filter Function Cardinal SelectionPrinciples

private theorem nested_iff {X : ZFSet.{0}} {x : I → ℕ → ℕ}
    (he : ∀ z, z ∈ X ↔ ∃ α, code (x α) = z) :
    (∀ a ∈ X, ∀ b ∈ X, ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, i ⊆ j →
      apply a j = apply b j → apply a i = apply b i) ↔
    (∀ α β, ∀ i j : ℕ, i ≤ j → x α j = x β j → x α i = x β i) := by
  constructor
  · intro hn α β i j hij h
    have ha := (he _).mpr ⟨α, rfl⟩
    have hb := (he _).mpr ⟨β, rfl⟩
    exact same_iff.mp (hn _ ha _ hb _ (zfNat_mem_omega i) _ (zfNat_mem_omega j)
      (zfNat_subset_iff.mpr hij) (same_iff.mpr h))
  · intro hn a ha b hb i hi j hj hij h
    obtain ⟨α, rfl⟩ := (he _).mp ha
    obtain ⟨β, rfl⟩ := (he _).mp hb
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp hj
    exact same_iff.mpr (hn α β k l (zfNat_subset_iff.mp hij) (same_iff.mp h))

private theorem hits_iff {a f g h : ℕ → ℕ} :
    (∀ N ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, N ⊆ n ∧
      (apply (code a) (apply (code f) n) = apply (code g) n ∨
       apply (code a) (apply (code f) n) = apply (code h) n)) ↔
      ∃ᶠ n in atTop, a (f n) = g n ∨ a (f n) = h n := by
  rw [frequently_atTop]
  constructor
  · intro H k
    obtain ⟨n, hn, hk, he⟩ := H _ (zfNat_mem_omega k)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨i, zfNat_subset_iff.mp hk, by
      simpa only [apply_code, zfNat_injective.eq_iff] using he⟩
  · intro H N hN
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hN
    obtain ⟨i, hk, he⟩ := H k
    exact ⟨_, zfNat_mem_omega i, zfNat_subset_iff.mpr hk, by
      simpa only [apply_code, zfNat_injective.eq_iff] using he⟩

private theorem predictors_iff {X : ZFSet.{0}} {x : I → ℕ → ℕ}
    (he : ∀ z, z ∈ X ↔ ∃ α, code (x α) = z) :
    (∀ f ∈ omegaFunsIn U, ∃ g ∈ omegaFunsIn U, ∃ h ∈ omegaFunsIn U, ∀ a ∈ X,
      ∀ N ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, N ⊆ n ∧
        (apply a (apply f n) = apply g n ∨ apply a (apply f n) = apply h n)) ↔
    (∀ f : ℕ → ℕ, ∃ g h : ℕ → ℕ, ∀ α, ∃ᶠ n in atTop,
      x α (f n) = g n ∨ x α (f n) = h n) := by
  constructor
  · intro H f
    obtain ⟨g, hg, h, hh, ha⟩ := H _ (code_mem f)
    obtain ⟨g', rfl⟩ := exists_code hg
    obtain ⟨h', rfl⟩ := exists_code hh
    exact ⟨g', h', fun α => hits_iff.mp (ha _ ((he _).mpr ⟨α, rfl⟩))⟩
  · intro H f hf
    obtain ⟨f', rfl⟩ := exists_code hf
    obtain ⟨g, h, ha⟩ := H f'
    refine ⟨_, code_mem g, _, code_mem h, fun a hax => ?_⟩
    obtain ⟨α, rfl⟩ := (he _).mp hax
    exact hits_iff.mpr (ha α)

private theorem internal_to_sequences (H : BorelIn U) : BorelSequences := by
  intro x hb hn hh hi
  let X := ZFSet.range (code ∘ x)
  have he (z : ZFSet.{0}) : z ∈ X ↔ ∃ α, code (x α) = z := ZFSet.mem_range
  have hx : X ⊆ omegaFunsIn U := by
    intro z hz
    obtain ⟨α, rfl⟩ := (he z).mp hz
    exact code_mem _
  have hc : HasInjectionIn U X (aleph1In U) := by
    rw [hasInjectionIn_univ_iff, card_aleph1In_univ]
    refine (card_range_le (code ∘ x)).trans ?_
    rw [mk_toType, Ordinal.card_omega]
  have hsmall (z) (hz : z ∈ X) : ∀ i ∈ ZFSet.omega, apply z i ⊆ i := by
    obtain ⟨α, rfl⟩ := (he z).mp hz
    exact bounded_iff.mpr (hb α)
  have hcount := H X (mem_univ _) hx hc hsmall ((nested_iff he).mpr hn)
    ((predictors_iff he).mpr hh)
  have hC : (X : Set ZFSet.{0}).Countable := countable_coe_iff.mp (countable_iff.mp hcount)
  have hI : (Set.univ : Set I).Countable :=
    (hC.preimage (code_injective.comp hi)).mono fun α _ => (he _).mpr ⟨α, rfl⟩
  have : Countable I := countable_univ_iff.mp hI
  have hle : #I ≤ ℵ₀ := mk_le_aleph0
  rw [I, mk_toType, Ordinal.card_omega] at hle
  exact aleph0_lt_aleph_one.not_ge hle

private theorem sequences_to_internal (H : BorelSequences) : BorelIn U := by
  intro X _ hx hc hb hn hh
  apply countable_iff.mpr
  by_contra hnc
  obtain ⟨e⟩ := enumerate hc hnc
  choose x he using fun α : I => exists_code (hx (e α).property)
  have hr (z : ZFSet.{0}) : z ∈ X ↔ ∃ α, code (x α) = z := by
    simp only [he]
    exact ⟨fun hz => ⟨e.symm ⟨z, hz⟩, by simp⟩, fun ⟨α, h⟩ => h ▸ (e α).property⟩
  have hsmall (α : I) : ∀ i, x α i ≤ i :=
    bounded_iff.mp (hb _ ((hr _).mpr ⟨α, rfl⟩))
  refine H x hsmall ((nested_iff hr).mp hn) ((predictors_iff hr).mp hh) ?_
  intro α β h
  exact e.injective (Subtype.ext
    ((he α).symm.trans ((congrArg SparseAgreementIn.code h).trans (he β))))

/-- The interpretation in the ambient universe agrees with the criterion on
ω₁-indexed families of nested sequences of natural numbers. -/
public theorem univ_iff :
    BorelIn (Set.univ : Set ZFSet.{0}) ↔ BorelSequences :=
  ⟨internal_to_sequences, sequences_to_internal⟩

end TopologyByExample.Forcing.BorelIn
