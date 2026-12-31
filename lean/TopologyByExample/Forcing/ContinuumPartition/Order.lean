/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.Cichon.Renumber.Countable
public import TopologyByExample.Forcing.Cohen.Poset
public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.Poset.Inclusion

/-!
# The pseudo-product of Cohen orders

A condition assigns finite partial binary functions on a countable set of coordinates.
An extension may introduce new coordinates freely and lengthen the functions at
finitely many old coordinates. In a pure extension every old value is unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenPseudoProduct

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ p q r i w : ZFSet.{u}}

/-- A single coordinate carries a finite partial binary function. -/
def words (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  finPartialFunsIn M omega (zfNat 2)

theorem words_mem : words M ∈ M :=
  finPartialFunsIn_mem omega_mem zfNat_two_mem

theorem words_countable : IsCountableIn M (words M) :=
  hasInjectionIn_finPartialFunsIn omega_mem zfNat_two_mem omega_mem isCardinalIn_omega
    subset_rfl isCountableIn_omega
    (hasInjectionIn_of_subset zfNat_two_mem (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)))

/-- The order on conditions, with stronger conditions on the left. -/
def Extends (M : Set ZFSet.{u}) [TransitiveModel M] (κ p q : ZFSet.{u}) : Prop :=
  dom q ⊆ dom p ∧ (∀ i ∈ dom q, apply q i ⊆ apply p i) ∧
    ∃ s ∈ finSubsetsIn M κ, ∀ i ∈ dom q, i ∉ s → apply p i = apply q i

theorem extends_definable (hk : κ ∈ M) : Definable2 M (Extends M κ) := by
  unfold Extends
  have hs := finSubsetsIn_mem hk
  zfdef

theorem Extends.trans (hk : κ ∈ M) (h : Extends M κ p q) (g : Extends M κ q r) :
    Extends M κ p r := by
  obtain ⟨s, hs, h₁⟩ := h.2.2
  obtain ⟨t, ht, h₂⟩ := g.2.2
  refine ⟨fun _ hi ↦ h.1 (g.1 hi), fun i hi _ hw ↦ h.2.1 i (g.1 hi) (g.2.1 i hi hw),
    s ∪ t, union_mem_finSubsetsIn hk hs ht, fun i hi ho ↦ ?_⟩
  exact (h₁ i (g.1 hi) fun h ↦ ho (mem_union.mpr (.inl h))).trans
    (h₂ i hi fun h ↦ ho (mem_union.mpr (.inr h)))

/-- The pseudo-product of the Cohen orders, indexed by the members of κ. -/
def poset (hk : κ ∈ M) : ForcingPoset M :=
  .ofRelation (cntPartialFunsIn_mem hk words_mem)
    (empty_mem_cntPartialFunsIn hk words_mem) (extends_definable hk)
    (fun _ _ ↦ ⟨subset_rfl, fun _ _ ↦ subset_rfl,
      ∅, empty_mem_finSubsetsIn hk, fun _ _ _ ↦ rfl⟩)
    (fun _ _ _ _ _ _ ↦ Extends.trans hk)
    (fun _ _ ↦ by
      unfold Extends
      rw [dom_empty]
      exact ⟨empty_subset _, fun _ h ↦ (notMem_empty _ h).elim,
        ∅, empty_mem_finSubsetsIn hk, fun _ h ↦ (notMem_empty _ h).elim⟩)

variable {hk : κ ∈ M}

theorem mem_poset (hk : κ ∈ M) :
    p ∈ (poset hk).P ↔
      p ∈ M ∧ p ⊆ prod κ (words M) ∧ IsFunction p ∧ IsCountableIn M (dom p) :=
  mem_cntPartialFunsIn hk words_mem

theorem le_poset (hk : κ ∈ M) :
    (poset hk).Le p q ↔ p ∈ (poset hk).P ∧ q ∈ (poset hk).P ∧ Extends M κ p q :=
  ForcingPoset.mem_relation

theorem func (hp : p ∈ (poset hk).P) : IsFunction p := ((mem_poset hk).mp hp).2.2.1

theorem cnt (hp : p ∈ (poset hk).P) : IsCountableIn M (dom p) :=
  ((mem_poset hk).mp hp).2.2.2

theorem dom_sub (hp : p ∈ (poset hk).P) : dom p ⊆ κ :=
  fun _ h ↦ (pair_mem_prod.mp (((mem_poset hk).mp hp).2.1
    (pair_apply_mem (func hp) h))).1

theorem value (hp : p ∈ (poset hk).P) (hi : i ∈ dom p) : apply p i ∈ words M :=
  (pair_mem_prod.mp (((mem_poset hk).mp hp).2.1 (pair_apply_mem (func hp) hi))).2

theorem value_eq (hp : p ∈ (poset hk).P) (hs : q ⊆ p) (hq : IsFunction q)
    (hi : i ∈ dom q) : apply p i = apply q i :=
  apply_eq_of_mem (func hp) (hs (pair_apply_mem hq hi))

theorem le_of_pure (hp : p ∈ (poset hk).P) (hq : q ∈ (poset hk).P) (h : q ⊆ p) :
    (poset hk).Le p q :=
  (le_poset hk).mpr ⟨hp, hq, finSeqs_subset_dom_of_subset h,
    fun _ hi ↦ (value_eq hp h (func hq) hi).symm.subset,
    ∅, empty_mem_finSubsetsIn hk, fun _ hi _ ↦ value_eq hp h (func hq) hi⟩

end TopologyByExample.Forcing.CohenPseudoProduct
