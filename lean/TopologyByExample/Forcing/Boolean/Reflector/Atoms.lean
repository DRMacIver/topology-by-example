/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Injection
public import TopologyByExample.Forcing.Names.Valuation
import TopologyByExample.Forcing.Boolean.Minimality

/-!
# Forcing to choose a ground atom

Given a set of alternatives in the ground, take those alternatives
as atoms and add one top condition. Every generic filter is a ground
set. The case of an empty set of alternatives gives the one-point
forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open ZFSet

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q R S : ForcingPoset M}

open TransitiveModel

variable {A p q : ZFSet.{u}}

theorem atomicChoice_rel :
    pair p q ∈ idFunc (insert A A) ∪ prod (insert A A) {A} ↔
      p ∈ insert A A ∧ (p = q ∨ q = A) := by
  rw [mem_union, pair_mem_idFunc, pair_mem_prod, mem_singleton, and_or_left]

/-- The forcing with one top and a ground set of alternatives below it. -/
def atomicChoice (h : A ∈ M) : ForcingPoset M where
  P := insert A A
  one := A
  le := idFunc (insert A A) ∪ prod (insert A A) {A}
  P_mem := insert_mem h h
  one_mem := h
  one_mem_P := mem_insert _ _
  le_mem := union_mem (idFunc_mem (insert_mem h h))
    (prod_mem (insert_mem h h) (singleton_mem h))
  le_subset := by
    intro x hx
    rcases mem_union.mp hx with he | he
    · exact ZFSet.sep_subset he
    obtain ⟨p, hp, q, hq, rfl⟩ := mem_prod.mp he
    obtain rfl := mem_singleton.mp hq
    exact pair_mem_prod.mpr ⟨hp, mem_insert _ _⟩
  le_refl := fun p hp => atomicChoice_rel.mpr ⟨hp, Or.inl rfl⟩
  le_trans := by
    intro p q r hpq hqr
    obtain ⟨hp, h⟩ := atomicChoice_rel.mp hpq
    refine atomicChoice_rel.mpr ⟨hp, ?_⟩
    rcases (atomicChoice_rel.mp hqr).2 with rfl | hr
    · exact h
    · exact Or.inr hr
  le_one := fun p hp => atomicChoice_rel.mpr ⟨hp, Or.inr rfl⟩

variable (h : A ∈ M)

theorem atomicChoice_le :
    (atomicChoice h).Le p q ↔ p ∈ insert A A ∧ (p = q ∨ q = A) := atomicChoice_rel

theorem atomicChoice_of_le (hq : q ∈ A) (he : (atomicChoice h).Le p q) : p = q :=
  ((atomicChoice_le h).mp he).2.resolve_right fun he => ZFSet.mem_irrefl _ (he ▸ hq)

theorem atomicChoice_incompat (hp : p ∈ A) (hq : q ∈ A) (hne : p ≠ q) :
    (atomicChoice h).Incompat p q := by
  rintro ⟨r, _, hrp, hrq⟩
  exact hne ((atomicChoice_of_le h hp hrp).symm.trans (atomicChoice_of_le h hq hrq))

theorem atomicChoice_genericSet {G : Set ZFSet.{u}} (hg : IsGeneric (atomicChoice h) G) :
    genericSet (atomicChoice h) G ∈ M := by
  by_cases he : ∃ p ∈ G, p ∈ A
  · obtain ⟨p, hp, ha⟩ := he
    have heq : genericSet (atomicChoice h) G = insert A {p} := by
      ext q
      rw [mem_genericSet hg.subset, mem_insert_iff, mem_singleton]
      constructor
      · intro hq
        obtain ⟨r, _, hrp, hrq⟩ := hg.directed hp hq
        obtain rfl := atomicChoice_of_le h ha hrp
        exact ((atomicChoice_le h).mp hrq).2.imp_left Eq.symm |>.symm
      · rintro (rfl | rfl)
        · exact hg.one_mem
        · exact hp
    rw [heq]
    exact insert_mem h (singleton_mem (trans h ha))
  · have heq : genericSet (atomicChoice h) G = {A} := by
      ext q
      rw [mem_genericSet hg.subset, mem_singleton]
      exact ⟨fun hq => (mem_insert_iff.mp (hg.subset hq)).resolve_right fun ha =>
        he ⟨q, hq, ha⟩, fun hq => hq.symm ▸ hg.one_mem⟩
    rw [heq]
    exact singleton_mem h

/-- Every choice yields the same extension, namely the ground. -/
theorem atomicChoice_extension {G : Set ZFSet.{u}} (hg : IsGeneric (atomicChoice h) G) :
    genericExtension M (atomicChoice h).P G = M :=
  Set.Subset.antisymm
    (genericExtension_subset_of_mem (atomicChoice h) hg.subset (Set.Subset.refl M)
      (atomicChoice_genericSet h hg))
    (subset_genericExtension _ hg.one_mem)

end TopologyByExample.Forcing.ForcingPoset
