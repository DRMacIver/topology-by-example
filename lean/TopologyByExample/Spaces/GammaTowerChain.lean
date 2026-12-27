/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FranklinRajagopalanInitial

/-!
# Increasing families on the first uncountable ordinal

The complements form the decreasing chains used in the initial part of
a tower space. Hitting is the additional maximality requirement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers

open Set Cardinal Ordinal Order FranklinRajagopalan

/-- The increasing sets describing a γℕ-space. -/
structure Chain where
  /-- The compact initial segments have these traces on the integers. -/
  part : OmegaOne → Set ℕ
  /-- The traces are infinite. -/
  infinite : ∀ i, (part i).Infinite
  /-- Inclusion holds modulo finite sets. -/
  mono : ∀ ⦃i j⦄, i ≤ j → part i ⊆* part j
  /-- Every later trace adds infinitely many integers. -/
  strict : ∀ ⦃i j⦄, i < j → (part j \ part i).Infinite

namespace Chain

variable (C : Chain)

/-- Every infinite set of integers meets a trace infinitely often. -/
def Hits : Prop := ∀ S : Set ℕ, S.Infinite → ∃ i, (S ∩ C.part i).Infinite

/-- The exact shift used for the initial Franklin–Rajagopalan space. -/
def Realises (T : Index → Set ℕ) : Prop :=
  IsTower T ∧ ∀ i, (T (succ (initialIndex i)))ᶜ = C.part i

/-- Whether a least-length tower has this prescribed initial chain. -/
def Realisable : Prop := ∃ T : Index → Set ℕ, C.Realises T

theorem infinite_compl (i : OmegaOne) : (C.part i)ᶜ.Infinite :=
  fun h ↦ C.strict (lt_succ i) (h.subset fun _ hn ↦ hn.2)

theorem least_of_hits (h : C.Hits) : 𝔱 = ℵ₁ := by
  have ht : IsTower (fun i ↦ (C.part i)ᶜ) := {
    infinite := C.infinite_compl
    almostSubset_of_le i j hij := by
      rw [almostSubset_iff, compl_sdiff_compl]
      exact C.mono hij
    infinite_sdiff_of_lt i j hij := by
      rw [compl_sdiff_compl]
      exact C.strict hij
    exists_not_almostSubset S hs := by
      obtain ⟨i, hi⟩ := h S hs
      exact ⟨i, by simpa only [not_almostSubset_iff, sdiff_eq, compl_compl] using hi⟩ }
  have hu : #OmegaOne = ℵ₁ := by
    rw [OmegaOne, mk_toType, Ordinal.card_omega]
  exact le_antisymm ((towerNumber_le_mk ht).trans_eq hu) aleph_one_le_towerNumber

theorem hits_of_realises {T : Index → Set ℕ} (h : C.Realises T) (ht : 𝔱 = ℵ₁) :
    C.Hits := by
  intro S hs
  obtain ⟨j, hj⟩ := h.1.exists_infinite_inter_compl hs
  obtain ⟨i, rfl⟩ := exists_initialIndex_eq
    ((towerOrd_lt_towerLength j).trans_eq (towerNumber_eq_aleph_one_iff_towerLength_eq.mp ht))
  refine ⟨i, ?_⟩
  rw [← h.2]
  have hd := h.1.compl_almostSubset_compl (le_succ (initialIndex i))
  exact AlmostSubset.infinite (s := S ∩ (T (initialIndex i))ᶜ)
    (hd.subset fun _ hx ↦ ⟨hx.1.2, fun h' ↦ hx.2 ⟨hx.1.1, h'⟩⟩) hj

end Chain

/-- The chain cut out by the fixed tower. -/
def canonical : Chain where
  part i := cotower (initialIndex i)
  infinite i := infinite_cotower (initialIndex i)
  mono _ _ h := cotower_almostSubset (initialIndex_strictMono.monotone h)
  strict _ _ h := infinite_cotower_sdiff (initialIndex_strictMono h)

theorem canonical_realises : canonical.Realises tower := ⟨isTower_tower, fun _ ↦ rfl⟩

theorem canonical_hits : canonical.Hits ↔ 𝔱 = ℵ₁ :=
  ⟨canonical.least_of_hits, canonical.hits_of_realises canonical_realises⟩

end TopologyByExample.GammaTowers
