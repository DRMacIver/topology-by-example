/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch13SuslinNSV

/-!
# Martin's axiom for restricted posets of a tower

For an increasing tower `A` of length `ω₁` and a club `C`, the poset `nsvPoset A C` consists of
pairs of finite sets of triples. For sets `S₀` and `S₁` of triples we consider the conditions whose
first coordinate uses only triples of `S₀` and whose second coordinate uses only triples of `S₁`.
The principle of this file asks for a tower whose posets are `σ`-centred and satisfy Martin's axiom
for `ℵ₁` dense sets for all such restrictions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.OrdinalCombinatorics

variable {A : TopologyByExample.OmegaOne → Set ℕ} {C : Set TopologyByExample.OmegaOne}

/-- The conditions of `nsvPoset A C` whose first coordinate uses only triples of `S₀` and whose
second coordinate uses only triples of `S₁`. -/
def nsvRestricted (A : TopologyByExample.OmegaOne → Set ℕ) (C : Set TopologyByExample.OmegaOne)
    (S₀ S₁ : Set (nsvTriples C)) : Set (nsvPoset A C) :=
  {p | (∀ t ∈ p.val.1, t ∈ S₀) ∧ ∀ t ∈ p.val.2, t ∈ S₁}

/-- Martin's axiom for `ℵ₁` dense sets for all restrictions of `nsvPoset A C`. -/
def MartinForRestrictedNSV (A : TopologyByExample.OmegaOne → Set ℕ)
    (C : Set TopologyByExample.OmegaOne) : Prop :=
  ∀ (S₀ S₁ : Set (nsvTriples C)) (D : Set (Set (nsvRestricted A C S₀ S₁))),
    (∀ d ∈ D, IsCofinal d) → #D ≤ ℵ₁ → ∃ G, SetTheory.IsGenericFilter D G

/-- There is an increasing tower of length `ω₁` such that, for each club `C`, the poset of the tower
and `C` is `σ`-centred and all its restrictions satisfy Martin's axiom for `ℵ₁` dense sets. -/
def ExistsMartinNSVTower : Prop :=
  ∃ A : TopologyByExample.OmegaOne → Set ℕ, IsIncreasingOmega1Tower A ∧
    ∀ C : Set TopologyByExample.OmegaOne, IsClub C →
      SetTheory.IsSigmaCentred (nsvPoset A C) ∧ MartinForRestrictedNSV A C

/-- Such a tower is a `σ`-centred NSV tower. -/
theorem ExistsMartinNSVTower.existsSigmaCentredNSVTower (h : ExistsMartinNSVTower) :
    ExistsSigmaCentredNSVTower :=
  let ⟨A, hA, h⟩ := h
  ⟨A, hA, fun C hC ↦ (h C hC).1⟩

/-- Martin's axiom for `ℵ₁` dense sets may be stated for families of dense sets with indices in
`ω₁`. -/
theorem martinForRestrictedNSV_iff : MartinForRestrictedNSV A C ↔
    ∀ (S₀ S₁ : Set (nsvTriples C))
      (D : TopologyByExample.OmegaOne → Set (nsvRestricted A C S₀ S₁)),
      (∀ ξ, IsCofinal (D ξ)) → ∃ G, SetTheory.IsPosetFilter G ∧ ∀ ξ, (G ∩ D ξ).Nonempty := by
  have ho : #TopologyByExample.OmegaOne = ℵ₁ := by
    simp [TopologyByExample.OmegaOne]
  refine forall₂_congr fun S₀ S₁ ↦ ⟨fun h D hD ↦ ?_, fun h D hD hc ↦ ?_⟩
  · obtain ⟨G, hG, hm⟩ := h (range D) (by rintro _ ⟨ξ, rfl⟩; exact hD ξ) (mk_range_le.trans ho.le)
    exact ⟨G, hG, fun ξ ↦ hm _ ⟨ξ, rfl⟩⟩
  · obtain ⟨e⟩ := (Cardinal.le_def _ _).mp (hc.trans ho.ge)
    obtain ⟨G, hG, hm⟩ := h (Function.extend e Subtype.val fun _ ↦ Set.univ) fun ξ ↦ by
      by_cases hξ : ∃ d, e d = ξ
      · obtain ⟨d, rfl⟩ := hξ
        rw [e.injective.extend_apply]
        exact hD _ d.property
      · rw [Function.extend_apply' _ _ _ hξ]
        exact fun p ↦ ⟨p, mem_univ p, le_rfl⟩
    refine ⟨G, hG, fun d hd ↦ ?_⟩
    simpa only [e.injective.extend_apply] using hm (e ⟨d, hd⟩)

end TopologyByExample.OrdinalCombinatorics
