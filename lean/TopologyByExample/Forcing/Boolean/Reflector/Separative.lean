/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Reflector.Localization

/-!
# An intrinsic test for the local posets

For separative targets the usual order and comparison by regular opens
give the same density test. Local objects are precisely the separative
posets in which every positive regular open of the ground model has a
unique generating condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open ZFSet

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q R S : ForcingPoset M}

/-- Failure of comparison is witnessed by an incompatible refinement. -/
def Separative (P : ForcingPoset M) : Prop :=
  ∀ p ∈ P.P, ∀ q ∈ P.P, ¬ P.Le p q → ∃ r ∈ P.P, P.Le r p ∧ ¬ P.Compat r q

theorem separative_iff (P : ForcingPoset M) :
    P.Separative ↔ ∀ p ∈ P.P, ∀ q ∈ P.P, p ∈ P.basicOpen q → P.Le p q := by
  constructor
  · intro h p hp q hq he
    by_contra hn
    obtain ⟨r, hr, hrp, hnr⟩ := h p hp q hq hn
    obtain ⟨s, hs, hc⟩ := (mem_hull.mp he).2 r hr hrp
    exact hnr ((mem_singleton.mp hs) ▸ hc)
  · intro h p hp q hq he
    by_contra! hn
    exact he (h p hp q hq (mem_hull.mpr ⟨hp, fun r hr hrp =>
      ⟨q, mem_singleton.mpr rfl, hn r hr hrp⟩⟩))

theorem separative_of_unit (h : P.booleanEmbedding.IsIso) : P.Separative := by
  apply (separative_iff P).mpr
  intro p hp q hq he
  apply h.orderBijection.reflect p hp q hq
  rw [booleanEmbedding_apply hp, booleanEmbedding_apply hq]
  exact (basicOpen_le_iff hp (basicOpen_mem hq)).mpr he

theorem booleanPoset_separative (P : ForcingPoset M) : P.booleanPoset.Separative :=
  separative_of_unit P.booleanEmbedding_isIso

/-- For separative targets density of the image can be tested in the Boolean completion. -/
theorem Separative.dense_iff (h : Q.Separative) (i : CompleteEmbedding P Q) :
    i.Dense ↔ i.RegularDense := by
  refine ⟨CompleteEmbedding.Dense.regularDense, fun hi q hq => ?_⟩
  obtain ⟨p, hp, he⟩ := hi q hq
  have hm := i.apply_mem_P hp
  exact ⟨p, hp, (separative_iff Q).mp h _ hm _ hq (he (mem_basicOpen hm))⟩

/-- Intrinsic characterization of the local ground posets. Uniqueness
excludes distinct but equivalent conditions in a preorder. -/
theorem local_iff_principal (P : ForcingPoset M) :
    CompleteEmbedding.Local P ↔ P.Separative ∧
      ∀ s ∈ P.positive, ∃! p, p ∈ P.P ∧ P.basicOpen p = s := by
  rw [CompleteEmbedding.local_iff]
  constructor
  · intro h
    refine ⟨separative_of_unit h, fun s hs => ?_⟩
    obtain ⟨p, hp, rfl⟩ := h.orderBijection.surjective s hs
    refine ⟨p, ⟨hp, (booleanEmbedding_apply hp).symm⟩, ?_⟩
    rintro q ⟨hq, he⟩
    exact h.orderBijection.injective q hq p hp ((booleanEmbedding_apply hq).trans he)
  · rintro ⟨hr, hu⟩
    apply CompleteEmbedding.OrderBijection.isIso
    constructor
    · intro p hp q hq he
      rw [booleanEmbedding_apply hp, booleanEmbedding_apply hq] at he
      exact (separative_iff P).mp hr p hp q hq ((basicOpen_le_iff hp (basicOpen_mem hq)).mp he)
    · intro p hp q hq he
      rw [booleanEmbedding_apply hp, booleanEmbedding_apply hq] at he
      exact (hu _ (basicOpen_mem hq)).unique ⟨hp, he⟩ ⟨hq, rfl⟩
    · intro s hs
      obtain ⟨p, ⟨hp, he⟩, _⟩ := hu s hs
      exact ⟨p, hp, (booleanEmbedding_apply hp).trans he⟩

end TopologyByExample.Forcing.ForcingPoset
