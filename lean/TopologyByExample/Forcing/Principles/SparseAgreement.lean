/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Certificates.Sentence
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Principles.Coding
public import TopologyByExample.Theorems.BorelAgreement
import TopologyByExample.Forcing.Principles.Sentences

/-!
# Sparse agreement

Every separated family of at most `ℵ₁` functions bounded by the identity can be reindexed so that
each function agrees infinitely often with at most countably many members of the family.

* `SparseAgreementIn`: the principle in a transitive model. Both the bound on the size of the family
  and the countability of the set of exceptions are witnessed by injections in the model.
* `SparseAgreementIn.exists_sentence`: one closed sentence expresses it in every transitive model.
* `SparseAgreementIn.univ_iff`: in the universe it is the principle `SparseAgreement` for families
  indexed by `ω₁`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

/-- A family of at most ℵ₁ functions bounded by the identity with pairwise
separation on entire coordinate classes admits a reindexing after which
every function agrees infinitely often with at most countably many of them. -/
@[expose] def SparseAgreementIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ X ∈ M, X ⊆ omegaFunsIn M → HasInjectionIn M X (aleph1In M) →
    (∀ x ∈ X, ∀ i ∈ ZFSet.omega, apply x i ⊆ i) →
    (∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ k ∈ ZFSet.omega, ∀ t ∈ X, ∀ u ∈ X,
      apply t k = apply x k → apply u k = apply y k →
      ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i) →
    ∃ f ∈ omegaFunsIn M, ∀ g ∈ omegaFunsIn M, ∃ C ∈ M,
      HasInjectionIn M C ZFSet.omega ∧ ∀ x ∈ X, x ∉ C → ∃ N ∈ ZFSet.omega,
        ∀ n ∈ ZFSet.omega, N ⊆ n → apply x (apply f n) ≠ apply g n

namespace SparseAgreementIn

/-- A single closed sentence expresses sparse agreement in every transitive model. -/
theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ SparseAgreementIn M) :=
  HasSentence.of_uniform (by unfold SparseAgreementIn; uform_auto)

/-! ### The meaning in the universe -/

open Set Filter Function Cardinal SelectionPrinciples

/-- The universe as a transitive model. -/
abbrev U := (Set.univ : Set ZFSet.{0})

/-- The countable ordinals as a type. -/
abbrev I := (Ordinal.omega 1 : Ordinal.{0}).ToType

/-- The set-theoretic function with the values of `a : ℕ → ℕ`. -/
@[expose] noncomputable def code (a : ℕ → ℕ) : ZFSet.{0} :=
  UniverseCode.nat.graph UniverseCode.nat a

theorem code_mem (a : ℕ → ℕ) : code a ∈ omegaFunsIn U :=
  mem_omegaFunsIn.mpr ⟨mem_univ _, UniverseCode.nat.isFunc_graph _ a⟩

theorem apply_code (a : ℕ → ℕ) (n : ℕ) : apply (code a) (zfNat n) = zfNat (a n) :=
  UniverseCode.nat.apply_graph UniverseCode.nat a n

theorem code_injective : Injective code := (UniverseCode.nat.maps UniverseCode.nat).inj

theorem exists_code {f : ZFSet.{0}} (hf : f ∈ omegaFunsIn U) : ∃ a : ℕ → ℕ, code a = f :=
  ((UniverseCode.nat.maps UniverseCode.nat).mem_iff f).mp hf

theorem bounded_iff {a : ℕ → ℕ} :
    (∀ i ∈ ZFSet.omega, apply (code a) i ⊆ i) ↔ ∀ i, a i ≤ i := by
  constructor
  · intro h i
    simpa only [apply_code, zfNat_subset_iff] using h _ (zfNat_mem_omega i)
  · intro h i hi
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
    rw [apply_code, zfNat_subset_iff]
    exact h n

private theorem eventually_nat_iff {P : ZFSet.{0} → Prop} :
    (∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ⊆ n → P n) ↔
      ∀ᶠ n : ℕ in atTop, P (zfNat n) := by
  rw [eventually_atTop]
  constructor
  · rintro ⟨N, hN, h⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hN
    exact ⟨k, fun n hn ↦ h _ (zfNat_mem_omega n) (zfNat_subset_iff.mpr hn)⟩
  · rintro ⟨k, hk⟩
    refine ⟨_, zfNat_mem_omega k, fun n hn ↦ ?_⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
    exact fun hi ↦ hk i (zfNat_subset_iff.mp hi)

private theorem avoid_iff {a f g : ℕ → ℕ} :
    (∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ⊆ n →
      apply (code a) (apply (code f) n) ≠ apply (code g) n) ↔
        ¬∃ᶠ n in atTop, a (f n) = g n := by
  rw [eventually_nat_iff, not_frequently]
  simp only [apply_code, ne_eq, zfNat_injective.eq_iff]

theorem countable_iff {C : ZFSet.{0}} :
    HasInjectionIn U C ZFSet.omega ↔ Countable C := by
  rw [hasInjectionIn_univ_iff, card_omega, ← Cardinal.mk_le_aleph0_iff, ZFSet.cardinalMk_coe_sort]
  simp

theorem card_range_le {α : Type} (f : α → ZFSet.{0}) :
    ZFSet.card (ZFSet.range f) ≤ #α := by
  simpa using ZFSet.lift_card_range_le (f := f)

theorem same_iff {a b : ℕ → ℕ} {k : ℕ} :
    apply (code a) (zfNat k) = apply (code b) (zfNat k) ↔ a k = b k := by
  rw [apply_code, apply_code, zfNat_injective.eq_iff]

private theorem separation_iff {X : ZFSet.{0}} {x : I → ℕ → ℕ}
    (he : ∀ z, z ∈ X ↔ ∃ α, code (x α) = z) (hi : Injective (code ∘ x)) :
    (∀ a ∈ X, ∀ b ∈ X, a ≠ b → ∃ k ∈ ZFSet.omega, ∀ t ∈ X, ∀ u ∈ X,
      apply t k = apply a k → apply u k = apply b k →
      ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i) ↔
    (∀ α β, α ≠ β → ∃ k : ℕ, ∀ γ δ, x γ k = x α k → x δ k = x β k →
      ∀ i ≥ k, x γ i ≠ x δ i) := by
  have hm (α : I) : code (x α) ∈ X := (he _).mpr ⟨α, rfl⟩
  constructor
  · intro h α β hne
    obtain ⟨k, hk, h'⟩ := h _ (hm α) _ (hm β) (hi.ne hne)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
    refine ⟨n, fun γ δ hγ hδ i hn heq ↦ ?_⟩
    exact h' _ (hm γ) _ (hm δ) (same_iff.mpr hγ) (same_iff.mpr hδ)
      _ (zfNat_mem_omega i) (zfNat_subset_iff.mpr hn) (same_iff.mpr heq)
  intro h a ha b hb hne
  obtain ⟨α, rfl⟩ := (he _).mp ha
  obtain ⟨β, rfl⟩ := (he _).mp hb
  obtain ⟨k, hk⟩ := h α β (fun h ↦ hne (h ▸ rfl))
  refine ⟨_, zfNat_mem_omega k, fun t ht u hu ↦ ?_⟩
  obtain ⟨γ, rfl⟩ := (he _).mp ht
  obtain ⟨δ, rfl⟩ := (he _).mp hu
  intro hγ hδ i hi'
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi'
  exact fun hn e ↦ hk γ δ (same_iff.mp hγ) (same_iff.mp hδ)
    n (zfNat_subset_iff.mp hn) (same_iff.mp e)

private theorem to_ambient (h : SparseAgreementIn U) : SparseAgreement := by
  intro x hb hd
  let X := ZFSet.range (code ∘ x)
  have he (z : ZFSet.{0}) : z ∈ X ↔ ∃ α, code (x α) = z := ZFSet.mem_range
  have hi : Injective (code ∘ x) := by
    intro α β hαβ
    by_contra hne
    obtain ⟨k, hk⟩ := hd α β hne
    exact hk α β rfl rfl k le_rfl (congrFun (code_injective hαβ) k)
  have hx : X ⊆ omegaFunsIn U := by
    intro z hz
    obtain ⟨α, rfl⟩ := (he z).mp hz
    exact code_mem _
  have hc : HasInjectionIn U X (aleph1In U) := by
    rw [hasInjectionIn_univ_iff, card_aleph1In_univ]
    refine (card_range_le (code ∘ x)).trans ?_
    rw [mk_toType, Ordinal.card_omega]
  have hsmall : ∀ z ∈ X, ∀ i ∈ ZFSet.omega, apply z i ⊆ i := by
    intro z hz
    obtain ⟨α, rfl⟩ := (he z).mp hz
    exact bounded_iff.mpr (hb α)
  obtain ⟨F, hF, hs⟩ := h X (mem_univ _) hx hc hsmall ((separation_iff he hi).mpr hd)
  obtain ⟨f, rfl⟩ := exists_code hF
  refine ⟨f, fun g ↦ ?_⟩
  obtain ⟨C, _, hC, ha⟩ := hs _ (code_mem g)
  have hc' : (C : Set ZFSet.{0}).Countable := countable_coe_iff.mp (countable_iff.mp hC)
  refine (hc'.preimage hi).mono fun α hα ↦ ?_
  by_contra hn
  exact avoid_iff.mp (ha _ ((he _).mpr ⟨α, rfl⟩) hn) hα

theorem enumerate {X : ZFSet.{0}} (hi : HasInjectionIn U X (aleph1In U))
    (hn : ¬ Countable X) : Nonempty (I ≃ X) := by
  have hlt : ℵ₀ < ZFSet.card X := by
    apply lt_of_not_ge
    intro h
    apply hn
    rw [← countable_iff, hasInjectionIn_univ_iff, card_omega]
    exact h
  have hcard : ZFSet.card (aleph1In U) = ZFSet.card X := by
    refine le_antisymm ?_ (hasInjectionIn_univ_iff.mp hi)
    rw [card_aleph1In_univ]
    exact aleph_one_le_iff.mpr hlt
  have he : #(aleph1In U) = #X := by
    rw [ZFSet.cardinalMk_coe_sort, ZFSet.cardinalMk_coe_sort, hcard]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  exact ⟨aleph1InUnivOrderIso.toEquiv.trans e⟩

private theorem of_ambient (h : SparseAgreement) : SparseAgreementIn U := by
  intro X _ hx hc hb hd
  by_cases hn : Countable X
  · exact ⟨_, code_mem (fun _ ↦ 0), fun _ _ ↦ ⟨X, mem_univ _, countable_iff.mpr hn,
      fun _ hm he ↦ (he hm).elim⟩⟩
  obtain ⟨e⟩ := enumerate hc hn
  choose x he using fun α : I ↦ exists_code (hx (e α).property)
  have hr (z : ZFSet.{0}) : z ∈ X ↔ ∃ α, code (x α) = z := by
    simp only [he]
    exact ⟨fun hz ↦ ⟨e.symm ⟨z, hz⟩, by simp⟩, fun ⟨α, hα⟩ ↦ hα ▸ (e α).property⟩
  have hi : Injective (code ∘ x) := by
    intro α β h'
    exact e.injective (Subtype.ext ((he α).symm.trans (h'.trans (he β))))
  have hs (α : I) : ∀ i, x α i ≤ i :=
    bounded_iff.mp (hb _ ((hr _).mpr ⟨α, rfl⟩))
  obtain ⟨f, hf⟩ := h x hs ((separation_iff hr hi).mp hd)
  refine ⟨_, code_mem f, fun G hG ↦ ?_⟩
  obtain ⟨g, rfl⟩ := exists_code hG
  let A := {α | ∃ᶠ n in atTop, x α (f n) = g n}
  have : Countable A := (hf g).to_subtype
  let C := ZFSet.range (fun α : A ↦ code (x α.val))
  have hC : HasInjectionIn U C ZFSet.omega := by
    rw [hasInjectionIn_univ_iff, card_omega]
    exact (card_range_le _).trans mk_le_aleph0
  refine ⟨C, mem_univ _, hC, fun z hz hne ↦ ?_⟩
  obtain ⟨α, rfl⟩ := (hr _).mp hz
  exact avoid_iff.mpr fun hα ↦ hne (ZFSet.mem_range.mpr ⟨⟨α, hα⟩, rfl⟩)

/-- The interpretation in the ambient universe agrees with the
ω₁-indexed sparse agreement principle for sequences of naturals. -/
theorem univ_iff :
    SparseAgreementIn (Set.univ : Set ZFSet.{0}) ↔ SparseAgreement :=
  ⟨to_ambient, of_ambient⟩

end SparseAgreementIn

end TopologyByExample.Forcing
