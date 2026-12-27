/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.MartinAxiom.Centred
public import TopologyByExample.Forcing.Poset.Inclusion

/-!
# The posets of an increasing tower of length `ω₁`

Let `A` be a sequence of length `ω₁` of infinite sets of natural numbers which increases strictly
modulo finite sets, and let `C` be a set of countable ordinals. Nyikos, Soukup and Veličković
consider the basic sets `(A α \ A ξ) \ k` for the triples `(ξ, α, k)` such that `ξ < α` and no
member of `C` lies in `(ξ, α]`. The conditions of the poset `nsvPoset M A C` are the pairs of finite
sets of such triples for which each basic set of the first set of triples is disjoint from each
basic set of the second one. Stronger conditions are those with larger coordinates.

* `ExistsNSVTowerIn M`: for some tower the poset has the countable chain condition for each club.
* `nsvPoset_compat_iff`: when two conditions are compatible.
* `nsvPoset_hasCCC_of_subset`: the chain condition for a set gives it for all larger sets.
* `nsvPoset_isSigmaCentredIn_of_separating_seq`: the poset is `σ`-centred if there is a sequence of
  sets of natural numbers such that each condition is separated by one of its members.

This file was written by Gemini (Google's AI model) and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- An increasing `ω₁`-tower `A : ω₁^M → 𝒫^M(ω)` inside `M`: each `A(α)` is an infinite subset
of `ω`, and for `α < β < ω₁^M`, `A(α) \ A(β)` is finite (`AlmostSubset (A α) (A β)`) while
`A(β) \ A(α)` is infinite (`¬ AlmostSubset (A β) (A α)`). -/
def IsIncOmega1TowerIn (M : Set ZFSet.{u}) [TransitiveModel M] (A : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) A ∧
  (∀ α ∈ aleph1In M, IsInfiniteSubOmega (apply A α)) ∧
  (∀ α ∈ aleph1In M, ∀ β ∈ aleph1In M, α ∈ β →
    AlmostSubset (apply A α) (apply A β) ∧ ¬ AlmostSubset (apply A β) (apply A α))

/-- An increasing `ω₁`-tower remains one in a larger model with the same `ω₁`. -/
theorem IsIncOmega1TowerIn.mono {N : Set ZFSet.{u}} [TransitiveModel N]
    (hMN : M ⊆ N) (h1 : aleph1In N = aleph1In M) {A : ZFSet.{u}} (h : IsIncOmega1TowerIn M A) :
    IsIncOmega1TowerIn N A := by
  refine ⟨⟨fun z hz ↦ ?_, fun α hα ↦ h.1.2 α (h1 ▸ hα)⟩, fun α hα ↦ h.2.1 α (h1 ▸ hα),
    fun α hα β hβ ↦ h.2.2 α (h1 ▸ hα) β (h1 ▸ hβ)⟩
  obtain ⟨α, hα, a, ha, rfl⟩ := ZFSet.mem_prod.mp (h.1.1 hz)
  obtain ⟨ha, has⟩ := (mem_powersetIn (M := M) omega_mem).mp ha
  exact ZFSet.pair_mem_prod.mpr ⟨h1.symm ▸ hα, (mem_powersetIn omega_mem).mpr ⟨hMN ha, has⟩⟩

/-- The basic set `(A(α) \ A(ξ)) \ k` of a triple `(ξ, α, k)`. -/
def nsvBasicSet (A ξ α k : ZFSet.{u}) : ZFSet.{u} :=
  (apply A α \ apply A ξ) \ k

theorem nsvBasicSet_mem_iff {A ξ α k n : ZFSet.{u}} :
    n ∈ nsvBasicSet A ξ α k ↔ n ∈ apply A α ∧ n ∉ apply A ξ ∧ n ∉ k := by
  simp only [nsvBasicSet, ZFSet.mem_sdiff, and_assoc]

/-- The number `n` belongs to the basic set of the triple `t`. -/
def NSVBasicHit (A t n : ZFSet.{u}) : Prop :=
  ∃ ξ α k, t = ZFSet.pair (ZFSet.pair ξ α) k ∧ n ∈ nsvBasicSet A ξ α k

/-- The components of a pair in a transitive model belong to the model. -/
theorem TransitiveModel.mem_of_pair_mem {a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ M) :
    a ∈ M ∧ b ∈ M :=
  have h' := trans h (ZFSet.mem_pair.mpr (.inr rfl))
  ⟨trans h' (ZFSet.mem_pair.mpr (.inl rfl)), trans h' (ZFSet.mem_pair.mpr (.inr rfl))⟩

theorem NSVBasicHit.mem_model {A t n : ZFSet.{u}} (h : NSVBasicHit A t n) (hA : A ∈ M)
    (ht : t ∈ M) : n ∈ M := by
  obtain ⟨ξ, α, k, rfl, hn⟩ := h
  exact trans (apply_mem hA (mem_of_pair_mem (mem_of_pair_mem ht).1).2)
    (nsvBasicSet_mem_iff.mp hn).1

theorem definable_nsvBasicHit {A : ZFSet.{u}} (hA : A ∈ M) : Definable2 M (NSVBasicHit A) := by
  have h : Definable2 M fun t n ↦ ∃ ξ ∈ M, ∃ α ∈ M, ∃ k ∈ M, t = ZFSet.pair (ZFSet.pair ξ α) k ∧
      n ∈ apply A α ∧ n ∉ apply A ξ ∧ n ∉ k := by zfdef
  refine h.of_iff fun ρ hρ ↦ ?_
  simp only [NSVBasicHit, nsvBasicSet_mem_iff]
  refine ⟨fun ⟨ξ, _, α, _, k, _, h⟩ ↦ ⟨ξ, α, k, h⟩, fun ⟨ξ, α, k, h⟩ ↦ ?_⟩
  obtain ⟨hξα, hk⟩ := mem_of_pair_mem (h.1 ▸ hρ 0)
  exact ⟨ξ, (mem_of_pair_mem hξα).1, α, (mem_of_pair_mem hξα).2, k, hk, h⟩

/-- The set of triples `((ξ, α), k) ∈ (ω₁^M × ω₁^M) × ω` with `ξ < α` such that no member of `C`
belongs to `(ξ, α]`. -/
def nsvTriplesIn (M : Set ZFSet.{u}) [TransitiveModel M] (C : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t => ∃ ξ ∈ aleph1In M, ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega,
      t = ZFSet.pair (ZFSet.pair ξ α) k ∧ ξ ∈ α ∧
      ∀ β ∈ C, ¬ (ξ ∈ β ∧ (β ∈ α ∨ β = α)))
    (ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) ZFSet.omega)

theorem mem_nsvTriplesIn {C t : ZFSet.{u}} :
    t ∈ nsvTriplesIn M C ↔
      ∃ ξ ∈ aleph1In M, ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega,
        t = ZFSet.pair (ZFSet.pair ξ α) k ∧ ξ ∈ α ∧
        ∀ β ∈ C, ¬ (ξ ∈ β ∧ (β ∈ α ∨ β = α)) := by
  refine ZFSet.mem_sep.trans ⟨And.right, fun h ↦ ⟨?_, h⟩⟩
  obtain ⟨ξ, hξ, α, hα, k, hk, rfl, -⟩ := h
  exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hα⟩, hk⟩

theorem nsvTriplesIn_mem {C : ZFSet.{u}} (hCM : C ∈ M) : nsvTriplesIn M C ∈ M :=
  sep_mem_of_definable (by zfdef) (prod_mem (prod_mem aleph1In_mem aleph1In_mem) omega_mem)

theorem nsvTriplesIn_anti {C₀ C : ZFSet.{u}} (hSub : C₀ ⊆ C) :
    nsvTriplesIn M C ⊆ nsvTriplesIn M C₀ := fun t ht => by
  obtain ⟨ξ, hξ, α, hα, k, hk, rfl, hξα, hDisj⟩ := mem_nsvTriplesIn.mp ht
  exact mem_nsvTriplesIn.mpr ⟨ξ, hξ, α, hα, k, hk, rfl, hξα, fun β hβ => hDisj β (hSub hβ)⟩

/-- Each basic set of a triple in `F₀` is disjoint from each basic set of a triple in `F₁`. -/
def NSVDisjoint (A F₀ F₁ : ZFSet.{u}) : Prop :=
  ∀ t₀ ∈ F₀, ∀ t₁ ∈ F₁,
    ∀ ξ₀ α₀ k₀, t₀ = ZFSet.pair (ZFSet.pair ξ₀ α₀) k₀ →
    ∀ ξ₁ α₁ k₁, t₁ = ZFSet.pair (ZFSet.pair ξ₁ α₁) k₁ →
    ∀ n, n ∈ nsvBasicSet A ξ₀ α₀ k₀ → n ∉ nsvBasicSet A ξ₁ α₁ k₁

theorem nsvDisjoint_iff {A F₀ F₁ : ZFSet.{u}} : NSVDisjoint A F₀ F₁ ↔
    ∀ t₀ ∈ F₀, ∀ t₁ ∈ F₁, ∀ n, NSVBasicHit A t₀ n → ¬ NSVBasicHit A t₁ n :=
  ⟨fun h t₀ h₀ t₁ h₁ n ⟨ξ₀, α₀, k₀, e₀, hn₀⟩ ⟨ξ₁, α₁, k₁, e₁, hn₁⟩ ↦
      h t₀ h₀ t₁ h₁ ξ₀ α₀ k₀ e₀ ξ₁ α₁ k₁ e₁ n hn₀ hn₁,
    fun h t₀ h₀ t₁ h₁ ξ₀ α₀ k₀ e₀ ξ₁ α₁ k₁ e₁ n hn₀ hn₁ ↦
      h t₀ h₀ t₁ h₁ n ⟨ξ₀, α₀, k₀, e₀, hn₀⟩ ⟨ξ₁, α₁, k₁, e₁, hn₁⟩⟩

theorem definable_nsvDisjoint {A : ZFSet.{u}} (hA : A ∈ M) : Definable2 M (NSVDisjoint A) := by
  have hh := definable_nsvBasicHit hA
  have h : Definable2 M fun F₀ F₁ ↦ ∀ t₀ ∈ F₀, ∀ t₁ ∈ F₁, ∀ n ∈ M,
      NSVBasicHit A t₀ n → ¬ NSVBasicHit A t₁ n := by zfdef [hh]
  exact h.of_iff fun ρ hρ ↦ (nsvDisjoint_iff.trans <| forall₂_congr fun t₀ h₀ ↦
    forall₂_congr fun t₁ _ ↦ ⟨fun h n _ ↦ h n,
      fun h n hn ↦ h n (hn.mem_model hA (trans (hρ 0) h₀)) hn⟩).symm

/-- The set of conditions of `nsvPoset M A C`. -/
def nsvPosetP (M : Set ZFSet.{u}) [TransitiveModel M] (A C : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p =>
      ∃ F₀ ∈ finSubsetsIn M (nsvTriplesIn M C),
      ∃ F₁ ∈ finSubsetsIn M (nsvTriplesIn M C),
        p = ZFSet.pair F₀ F₁ ∧ NSVDisjoint A F₀ F₁)
    (ZFSet.prod (finSubsetsIn M (nsvTriplesIn M C)) (finSubsetsIn M (nsvTriplesIn M C)))

theorem nsvPosetP_mem {A C : ZFSet.{u}} (hAM : A ∈ M) (hCM : C ∈ M) :
    nsvPosetP M A C ∈ M := by
  have hF := finSubsetsIn_mem (nsvTriplesIn_mem hCM)
  have hd := definable_nsvDisjoint hAM
  exact sep_mem_of_definable (by zfdef [hd]) (prod_mem hF hF)

theorem mem_nsvPosetP {A C p : ZFSet.{u}} : p ∈ nsvPosetP M A C ↔
    ∃ F₀ ∈ finSubsetsIn M (nsvTriplesIn M C), ∃ F₁ ∈ finSubsetsIn M (nsvTriplesIn M C),
      p = ZFSet.pair F₀ F₁ ∧ NSVDisjoint A F₀ F₁ := by
  refine ZFSet.mem_sep.trans ⟨And.right, fun h ↦ ⟨?_, h⟩⟩
  obtain ⟨F₀, h₀, F₁, h₁, rfl, -⟩ := h
  exact ZFSet.pair_mem_prod.mpr ⟨h₀, h₁⟩

/-- A pair is a condition if its coordinates are finite sets of triples with disjoint basic sets. -/
theorem pair_mem_nsvPosetP {A C F₀ F₁ : ZFSet.{u}} (hCM : C ∈ M) :
    ZFSet.pair F₀ F₁ ∈ nsvPosetP M A C ↔
      (F₀ ∈ M ∧ F₀ ⊆ nsvTriplesIn M C ∧ IsFiniteIn M F₀) ∧
      (F₁ ∈ M ∧ F₁ ⊆ nsvTriplesIn M C ∧ IsFiniteIn M F₁) ∧ NSVDisjoint A F₀ F₁ := by
  simp only [← mem_finSubsetsIn (nsvTriplesIn_mem hCM), mem_nsvPosetP]
  refine ⟨fun ⟨_, h₀, _, h₁, e, h⟩ ↦ ?_, fun ⟨h₀, h₁, h⟩ ↦ ⟨_, h₀, _, h₁, rfl, h⟩⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
  exact ⟨h₀, h₁, h⟩

theorem nsvPosetP_anti {A C C₀ : ZFSet.{u}} (hC : C ∈ M) (hC₀ : C₀ ∈ M) (h : C₀ ⊆ C) :
    nsvPosetP M A C ⊆ nsvPosetP M A C₀ := fun p hp ↦ by
  obtain ⟨F₀, -, F₁, -, rfl, -⟩ := mem_nsvPosetP.mp hp
  obtain ⟨⟨h1, h2, h3⟩, ⟨h4, h5, h6⟩, h7⟩ := (pair_mem_nsvPosetP hC).mp hp
  exact (pair_mem_nsvPosetP hC₀).mpr ⟨⟨h1, h2.trans (nsvTriplesIn_anti h), h3⟩,
    ⟨h4, h5.trans (nsvTriplesIn_anti h), h6⟩, h7⟩

/-- The set of conditions is the same in two transitive models with the same `ω₁`. -/
theorem nsvPosetP_eq_of_aleph1_eq {N : Set ZFSet.{u}} [TransitiveModel N]
    (hSub : M ⊆ N) (h1Eq : aleph1In N = aleph1In M) {A C : ZFSet.{u}} (hCM : C ∈ M) :
    nsvPosetP N A C = nsvPosetP M A C := by
  have hTrEq : nsvTriplesIn N C = nsvTriplesIn M C := by
    ext t; simp only [mem_nsvTriplesIn, h1Eq]
  unfold nsvPosetP
  rw [hTrEq, finSubsetsIn_eq_of_subset hSub (nsvTriplesIn_mem hCM)]

/-- The coordinatewise union of two conditions is a condition if the basic sets of opposite sides
are disjoint. -/
theorem nsvPosetP_union {A C F₀ F₁ G₀ G₁ : ZFSet.{u}} (hC : C ∈ M)
    (hp : ZFSet.pair F₀ F₁ ∈ nsvPosetP M A C) (hq : ZFSet.pair G₀ G₁ ∈ nsvPosetP M A C)
    (hFG : NSVDisjoint A F₀ G₁) (hGF : NSVDisjoint A G₀ F₁) :
    ZFSet.pair (F₀ ∪ G₀) (F₁ ∪ G₁) ∈ nsvPosetP M A C := by
  obtain ⟨⟨h1, h2, h3⟩, ⟨h4, h5, h6⟩, h7⟩ := (pair_mem_nsvPosetP hC).mp hp
  obtain ⟨⟨k1, k2, k3⟩, ⟨k4, k5, k6⟩, k7⟩ := (pair_mem_nsvPosetP hC).mp hq
  refine (pair_mem_nsvPosetP hC).mpr
    ⟨⟨union_mem h1 k1, fun t ht ↦ (ZFSet.mem_union.mp ht).elim (@h2 t) (@k2 t),
      isFiniteIn_union h1 k1 h3 k3⟩,
    ⟨union_mem h4 k4, fun t ht ↦ (ZFSet.mem_union.mp ht).elim (@h5 t) (@k5 t),
      isFiniteIn_union h4 k4 h6 k6⟩, fun t₀ ht₀ t₁ ht₁ ↦ ?_⟩
  rcases ZFSet.mem_union.mp ht₀ with h0 | h0 <;> rcases ZFSet.mem_union.mp ht₁ with h1 | h1
  · exact h7 t₀ h0 t₁ h1
  · exact hFG t₀ h0 t₁ h1
  · exact hGF t₀ h0 t₁ h1
  · exact k7 t₀ h0 t₁ h1

/-- The poset of Nyikos, Soukup and Veličković for `A` and `C` inside `M`. Its conditions are the
pairs `(F₀, F₁)` of finite sets of triples for `C` with disjoint basic sets, and `(F₀, F₁)` is
stronger than `(G₀, G₁)` if `G₀ ⊆ F₀` and `G₁ ⊆ F₁`. -/
def nsvPoset (M : Set ZFSet.{u}) [TransitiveModel M]
    (A C : ZFSet.{u}) (hAM : A ∈ M) (hCM : C ∈ M) : ForcingPoset M :=
  .ofRelation (A := nsvPosetP M A C) (o := ZFSet.pair ∅ ∅)
    (R := fun p q ↦ ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ G₀ G₁, q = ZFSet.pair G₀ G₁ ∧
      G₀ ⊆ F₀ ∧ G₁ ⊆ F₁)
    (nsvPosetP_mem hAM hCM)
    ((pair_mem_nsvPosetP hCM).mpr
      ⟨⟨empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩,
        ⟨empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩,
        fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩)
    (by
      have h : Definable2 M fun p q ↦ ∃ F₀ ∈ M, ∃ F₁ ∈ M, p = ZFSet.pair F₀ F₁ ∧
          ∃ G₀ ∈ M, ∃ G₁ ∈ M, q = ZFSet.pair G₀ G₁ ∧ G₀ ⊆ F₀ ∧ G₁ ⊆ F₁ := by zfdef
      refine h.of_iff fun ρ hρ ↦ ⟨fun ⟨F₀, _, F₁, _, hF, G₀, _, G₁, _, hG⟩ ↦
        ⟨F₀, F₁, hF, G₀, G₁, hG⟩, fun ⟨F₀, F₁, hF, G₀, G₁, hG⟩ ↦ ?_⟩
      have h₀ := mem_of_pair_mem (hF ▸ hρ 0)
      have h₁ := mem_of_pair_mem (hG.1 ▸ hρ 1)
      exact ⟨F₀, h₀.1, F₁, h₀.2, hF, G₀, h₁.1, G₁, h₁.2, hG⟩)
    (fun p hp ↦ by
      obtain ⟨F₀, -, F₁, -, rfl, -⟩ := mem_nsvPosetP.mp hp
      exact ⟨F₀, F₁, rfl, F₀, F₁, rfl, subset_rfl, subset_rfl⟩)
    (by
      rintro p q r - - - ⟨F₀, F₁, rfl, G₀, G₁, rfl, h₀, h₁⟩ ⟨G₀', G₁', e, H₀, H₁, rfl, k₀, k₁⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
      exact ⟨F₀, F₁, rfl, H₀, H₁, rfl, k₀.trans h₀, k₁.trans h₁⟩)
    (fun p hp ↦ by
      obtain ⟨F₀, -, F₁, -, rfl, -⟩ := mem_nsvPosetP.mp hp
      exact ⟨F₀, F₁, rfl, ∅, ∅, rfl, ZFSet.empty_subset _, ZFSet.empty_subset _⟩)

theorem mem_nsvPoset_P {A C p : ZFSet.{u}} (hAM : A ∈ M) (hCM : C ∈ M) :
    p ∈ (nsvPoset M A C hAM hCM).P ↔
      ∃ F₀ ∈ finSubsetsIn M (nsvTriplesIn M C),
      ∃ F₁ ∈ finSubsetsIn M (nsvTriplesIn M C),
        p = ZFSet.pair F₀ F₁ ∧ NSVDisjoint A F₀ F₁ :=
  mem_nsvPosetP

theorem nsvPoset_le_iff {A C F₀ F₁ G₀ G₁ : ZFSet.{u}} (hAM : A ∈ M) (hCM : C ∈ M)
    (hp : ZFSet.pair F₀ F₁ ∈ (nsvPoset M A C hAM hCM).P)
    (hq : ZFSet.pair G₀ G₁ ∈ (nsvPoset M A C hAM hCM).P) :
    (nsvPoset M A C hAM hCM).Le (ZFSet.pair F₀ F₁) (ZFSet.pair G₀ G₁) ↔
      G₀ ⊆ F₀ ∧ G₁ ⊆ F₁ := by
  refine ForcingPoset.mem_relation.trans ⟨?_, fun h ↦ ⟨hp, hq, F₀, F₁, rfl, G₀, G₁, rfl, h⟩⟩
  rintro ⟨-, -, F₀', F₁', hF, G₀', G₁', hG, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hF
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hG
  exact h

theorem nsvPoset_union_le {A C F₀ F₁ G₀ G₁ : ZFSet.{u}} (hAM : A ∈ M) (hCM : C ∈ M)
    (hp : ZFSet.pair F₀ F₁ ∈ (nsvPoset M A C hAM hCM).P)
    (hq : ZFSet.pair G₀ G₁ ∈ (nsvPoset M A C hAM hCM).P)
    (hr : ZFSet.pair (F₀ ∪ G₀) (F₁ ∪ G₁) ∈ (nsvPoset M A C hAM hCM).P) :
    (nsvPoset M A C hAM hCM).Le (ZFSet.pair (F₀ ∪ G₀) (F₁ ∪ G₁)) (ZFSet.pair F₀ F₁) ∧
      (nsvPoset M A C hAM hCM).Le (ZFSet.pair (F₀ ∪ G₀) (F₁ ∪ G₁)) (ZFSet.pair G₀ G₁) :=
  ⟨(nsvPoset_le_iff hAM hCM hr hp).mpr ⟨fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
      fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩,
    (nsvPoset_le_iff hAM hCM hr hq).mpr ⟨fun _ h ↦ ZFSet.mem_union.mpr (.inr h),
      fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩

theorem nsvPoset_compat_iff {A C F₀ F₁ G₀ G₁ : ZFSet.{u}} (hAM : A ∈ M) (hCM : C ∈ M)
    (hp : ZFSet.pair F₀ F₁ ∈ (nsvPoset M A C hAM hCM).P)
    (hq : ZFSet.pair G₀ G₁ ∈ (nsvPoset M A C hAM hCM).P) :
    (nsvPoset M A C hAM hCM).Compat (ZFSet.pair F₀ F₁) (ZFSet.pair G₀ G₁) ↔
      NSVDisjoint A F₀ G₁ ∧ NSVDisjoint A G₀ F₁ := by
  constructor
  · rintro ⟨r, hrP, hrp, hrq⟩
    obtain ⟨H₀, -, H₁, -, rfl, h⟩ := (mem_nsvPoset_P hAM hCM).mp hrP
    obtain ⟨hF₀, hF₁⟩ := (nsvPoset_le_iff hAM hCM hrP hp).mp hrp
    obtain ⟨hG₀, hG₁⟩ := (nsvPoset_le_iff hAM hCM hrP hq).mp hrq
    exact ⟨fun t₀ ht₀ t₁ ht₁ ↦ h t₀ (hF₀ ht₀) t₁ (hG₁ ht₁),
      fun t₀ ht₀ t₁ ht₁ ↦ h t₀ (hG₀ ht₀) t₁ (hF₁ ht₁)⟩
  · rintro ⟨hFG, hGF⟩
    have hr := nsvPosetP_union hCM hp hq hFG hGF
    exact ⟨_, hr, nsvPoset_union_le hAM hCM hp hq hr⟩

/-- If `C₀ ⊆ C` and the poset of `A` and `C₀` has the countable chain condition, then so has the
poset of `A` and `C`. -/
theorem nsvPoset_hasCCC_of_subset {A C₀ C : ZFSet.{u}} (hAM : A ∈ M) (hC₀M : C₀ ∈ M) (hCM : C ∈ M)
    (hSub : C₀ ⊆ C) (hCCC₀ : HasCCC M (nsvPoset M A C₀ hAM hC₀M)) :
    HasCCC M (nsvPoset M A C hAM hCM) := by
  intro U hUM hAnti
  have hP : (nsvPoset M A C hAM hCM).P ⊆ (nsvPoset M A C₀ hAM hC₀M).P :=
    nsvPosetP_anti hCM hC₀M hSub
  refine hCCC₀ U hUM ⟨fun p hp => hP (hAnti.1 hp), fun p hp q hq hne hComp => ?_⟩
  obtain ⟨F₀, _, F₁, _, rfl, _⟩ := (mem_nsvPoset_P hAM hCM).mp (hAnti.1 hp)
  obtain ⟨G₀, _, G₁, _, rfl, _⟩ := (mem_nsvPoset_P hAM hCM).mp (hAnti.1 hq)
  exact hAnti.2 _ hp _ hq hne ((nsvPoset_compat_iff hAM hCM (hAnti.1 hp) (hAnti.1 hq)).mpr
    ((nsvPoset_compat_iff hAM hC₀M (hP (hAnti.1 hp)) (hP (hAnti.1 hq))).mp hComp))

/-- Suppose that for each condition `(F₀, F₁)` some member of the sequence `XSeq` contains the basic
sets of all triples in `F₀` and is disjoint from the basic sets of all triples in `F₁`. Then the
poset is `σ`-centred: for two conditions which are separated by the same set, the coordinatewise
union is a condition which is separated by this set. -/
theorem nsvPoset_isSigmaCentredIn_of_separating_seq {A C XSeq : ZFSet.{u}}
    (hAM : A ∈ M) (hCM : C ∈ M) (hXM : XSeq ∈ M)
    (hSep : ∀ F₀ F₁, ZFSet.pair F₀ F₁ ∈ (nsvPoset M A C hAM hCM).P →
      ∃ n ∈ ZFSet.omega,
        (∀ t ∈ F₀, ∀ ξ α k, t = ZFSet.pair (ZFSet.pair ξ α) k →
          ∀ m ∈ nsvBasicSet A ξ α k, m ∈ apply XSeq n) ∧
        (∀ t ∈ F₁, ∀ ξ α k, t = ZFSet.pair (ZFSet.pair ξ α) k →
          ∀ m ∈ nsvBasicSet A ξ α k, m ∉ apply XSeq n)) :
    IsSigmaCentredIn M (nsvPoset M A C hAM hCM) := by
  have hh := definable_nsvBasicHit hAM
  refine isSigmaCentredIn_of_directed_stems omega_mem (hasInjectionIn_refl omega_mem)
    (R := fun n p ↦ ∃ F₀ ∈ M, ∃ F₁ ∈ M, p = ZFSet.pair F₀ F₁ ∧
      (∀ t ∈ F₀, ∀ m ∈ M, NSVBasicHit A t m → m ∈ apply XSeq n) ∧
      ∀ t ∈ F₁, ∀ m ∈ M, NSVBasicHit A t m → m ∉ apply XSeq n) (by zfdef [hh]) ?_ ?_
  · intro p hp
    obtain ⟨F₀, -, F₁, -, rfl, -⟩ := mem_nsvPosetP.mp hp
    obtain ⟨n, hn, h₀, h₁⟩ := hSep F₀ F₁ hp
    have h := mem_of_pair_mem (trans (nsvPosetP_mem hAM hCM) hp)
    exact ⟨n, hn, F₀, h.1, F₁, h.2, rfl,
      fun t ht m _ ⟨ξ, α, k, e, hm⟩ ↦ h₀ t ht ξ α k e m hm,
      fun t ht m _ ⟨ξ, α, k, e, hm⟩ ↦ h₁ t ht ξ α k e m hm⟩
  · rintro n hn _ hp _ hq ⟨F₀, hF₀, F₁, hF₁, rfl, h₀, h₁⟩ ⟨G₀, hG₀, G₁, hG₁, rfl, k₀, k₁⟩
    have hd {H K : ZFSet.{u}} (hH : H ∈ M) (h : ∀ t ∈ H, ∀ m ∈ M, NSVBasicHit A t m →
        m ∈ apply XSeq n) (k : ∀ t ∈ K, ∀ m ∈ M, NSVBasicHit A t m → m ∉ apply XSeq n) :
        NSVDisjoint A H K := nsvDisjoint_iff.mpr fun t ht s hs m hm hm' ↦
      have hmM := hm.mem_model hAM (trans hH ht)
      k s hs m hmM hm' (h t ht m hmM hm)
    have hr := nsvPosetP_union hCM hp hq (hd hF₀ h₀ k₁) (hd hG₀ k₀ h₁)
    exact ⟨_, hr, ⟨_, union_mem hF₀ hG₀, _, union_mem hF₁ hG₁, rfl,
      fun t ht ↦ (ZFSet.mem_union.mp ht).elim (h₀ t) (k₀ t),
      fun t ht ↦ (ZFSet.mem_union.mp ht).elim (h₁ t) (k₁ t)⟩,
      nsvPoset_union_le hAM hCM hp hq hr⟩

/-- In `M` there is an increasing tower `A` of length `ω₁` such that for every club `C ⊆ ω₁^M` in
`M` the poset `nsvPoset M A C` satisfies the countable chain condition in `M`. -/
def ExistsNSVTowerIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ (A : ZFSet.{u}) (hAM : A ∈ M), IsIncOmega1TowerIn M A ∧
    ∀ (C : ZFSet.{u}) (hCM : C ∈ M), IsClubIn M C →
      HasCCC M (nsvPoset M A C hAM hCM)

end TopologyByExample.Forcing
