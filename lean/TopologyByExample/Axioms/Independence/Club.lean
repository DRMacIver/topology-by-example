/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Forcing.Ambient.Order
public import TopologyByExample.Forcing.Combinatorics.Axioms

/-!
# Clubs and stationary sets: the forcing library against Mathlib

The forcing library defines closed unbounded and stationary subsets of `ω₁` relative to a
transitive model (`IsClubIn`, `IsStationaryIn`), directly in terms of von Neumann ordinals. The
diamond and club-guessing principles used elsewhere are stated on the type
`OrdinalCombinatorics.OmegaOne` with Mathlib's `IsClub` (closed under suprema of nonempty
directed subsets, and cofinal) and `IsStationary` (meeting every club).

This file proves that, in the ambient universe `Set.univ : Set ZFSet.{0}`, the two notions agree
along the correspondence `setEquivSubset` between subsets of `OmegaOne` and `ZFSet` subsets of the
von Neumann `ω₁`. The library's closure clause (every nonzero `α < ω₁` below which `C` is cofinal
belongs to `C`) is closure under directed suprema in a linear order
(`dirSupClosed_iff_forall_isCofinal_Iio`).

## Main results

* `omegaOneOrd`: the ordinal whose `ToType` is `OrdinalCombinatorics.OmegaOne`, and
  `aleph1In_univ_eq_omegaOneOrd`: `ω₁` computed in the universe is its von Neumann ordinal.
* `isClubIn_univ_iff`: `IsClubIn Set.univ` agrees with `IsClub`.
* `isStationaryIn_univ_iff`: `IsStationaryIn Set.univ` agrees with `IsStationary`.
* `isStationaryIn_univ_sep_iff`: the same for a subset of `ω₁` given by separation.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

namespace TopologyByExample.Forcing

open OrdinalCombinatorics

/-- The ordinal `ω₁`, written so that its `ToType` is `OrdinalCombinatorics.OmegaOne` up to
unfolding of abbreviations. -/
abbrev omegaOneOrd : Ordinal.{0} := Ordinal.omega (((0 : ℕ) : Ordinal.{0}) + 1)

/-- `OrdinalCombinatorics.OmegaOne`, the type on which diamond and club-guessing-star are stated,
is `omegaOneOrd.ToType` by definition. (It is a different constant from `TopologyByExample.OmegaOne`
of `TopologyByExample.Spaces.OmegaOne`, which is not used here.) -/
theorem omegaOne_eq_toType_omegaOneOrd : OmegaOne = omegaOneOrd.ToType :=
  rfl

/-- `ω₁` computed in the universe `ZFSet.{0}` is the von Neumann ordinal of `omegaOneOrd`. -/
theorem aleph1In_univ_eq_omegaOneOrd :
    aleph1In (Set.univ : Set ZFSet.{0}) = omegaOneOrd.toZFSet := by
  rw [aleph1In_univ, omegaOneOrd, Nat.cast_zero, zero_add]

/-! ### Clubs -/

private theorem cofinal_iff {C : Set OmegaOne} :
    (∀ α ∈ omegaOneOrd.toZFSet, ∃ β ∈ (setEquivSubset omegaOneOrd C : ZFSet.{0}), α ∈ β) ↔
      IsCofinal C := by
  constructor
  · intro h a
    obtain ⟨β, hβ, hαβ⟩ := h _ (toZFSetOrderIso omegaOneOrd a).property
    obtain ⟨b, hb, rfl⟩ := mem_setEquivSubset.1 hβ
    exact ⟨b, hb, (toZFSetOrderIso_mem_iff.1 hαβ).le⟩
  · intro h α hα
    obtain ⟨a, rfl⟩ := exists_toZFSetOrderIso_eq hα
    obtain ⟨a', ha'⟩ := exists_gt a
    obtain ⟨b, hb, hab⟩ := h a'
    exact ⟨_, toZFSetOrderIso_mem_setEquivSubset_iff.2 hb,
      toZFSetOrderIso_mem_iff.2 (ha'.trans_le hab)⟩

private theorem closed_iff {C : Set OmegaOne} :
    (∀ α ∈ omegaOneOrd.toZFSet, α ≠ ∅ →
        (∀ β ∈ α, ∃ γ ∈ (setEquivSubset omegaOneOrd C : ZFSet.{0}), β ∈ γ ∧ γ ∈ α) →
          α ∈ (setEquivSubset omegaOneOrd C : ZFSet.{0})) ↔
      ∀ a, (∃ b, b < a) → (∀ b < a, ∃ c ∈ C, b < c ∧ c < a) → a ∈ C := by
  constructor
  · intro h a ⟨b₀, hb₀⟩ hcof
    refine toZFSetOrderIso_mem_setEquivSubset_iff.1 (h _ (toZFSetOrderIso omegaOneOrd a).property
      (fun he => (toZFSetOrderIso_eq_empty_iff.1 he).not_lt hb₀) fun β hβ => ?_)
    obtain ⟨b, hb, rfl⟩ := mem_toZFSetOrderIso_iff.1 hβ
    obtain ⟨c, hc, hbc, hca⟩ := hcof b hb
    exact ⟨_, toZFSetOrderIso_mem_setEquivSubset_iff.2 hc, toZFSetOrderIso_mem_iff.2 hbc,
      toZFSetOrderIso_mem_iff.2 hca⟩
  · intro h α hα hne hcof
    obtain ⟨a, rfl⟩ := exists_toZFSetOrderIso_eq hα
    refine toZFSetOrderIso_mem_setEquivSubset_iff.2 (h a ?_ fun b hb => ?_)
    · by_contra hmin
      exact hne (toZFSetOrderIso_eq_empty_iff.2
        (isMin_iff_forall_not_lt.2 fun b hb => hmin ⟨b, hb⟩))
    · obtain ⟨γ, hγ, hbγ, hγa⟩ := hcof _ (toZFSetOrderIso_mem_iff.2 hb)
      obtain ⟨c, hc, rfl⟩ := mem_setEquivSubset.1 hγ
      exact ⟨c, hc, toZFSetOrderIso_mem_iff.1 hbγ, toZFSetOrderIso_mem_iff.1 hγa⟩

/-- A subset of `OmegaOne` is a club in Mathlib's sense iff the corresponding subset of the von
Neumann `ω₁` is a club in the sense of the forcing library, computed in the universe. -/
theorem isClubIn_univ_iff {C : Set OmegaOne} :
    IsClubIn (Set.univ : Set ZFSet.{0}) (setEquivSubset omegaOneOrd C : ZFSet.{0}) ↔
      IsClub C := by
  rw [IsClubIn, IsClubInAt, aleph1In_univ_eq_omegaOneOrd,
    and_iff_right (setEquivSubset omegaOneOrd C).property,
    isClub_iff, dirSupClosed_iff_forall_isCofinal_Iio, cofinal_iff, closed_iff, and_comm]

/-- A `ZFSet` is a club of the universe iff it is a subset of the von Neumann `ω₁` whose
corresponding subset of `OmegaOne` is a club. -/
theorem isClubIn_univ_iff_exists {C : ZFSet.{0}} :
    IsClubIn (Set.univ : Set ZFSet.{0}) C ↔
      ∃ h : C ⊆ omegaOneOrd.toZFSet, IsClub ((setEquivSubset omegaOneOrd).symm ⟨C, h⟩) := by
  constructor
  · intro hC
    have h : C ⊆ omegaOneOrd.toZFSet := aleph1In_univ_eq_omegaOneOrd ▸ hC.1
    refine ⟨h, isClubIn_univ_iff.1 ?_⟩
    rwa [coe_setEquivSubset_symm]
  · rintro ⟨h, hC⟩
    have := isClubIn_univ_iff.2 hC
    rwa [coe_setEquivSubset_symm] at this

/-! ### Stationary sets -/

/-- A subset of `OmegaOne` is stationary in Mathlib's sense iff the corresponding subset of the
von Neumann `ω₁` is stationary in the sense of the forcing library, computed in the universe. -/
theorem isStationaryIn_univ_iff {S : Set OmegaOne} :
    IsStationaryIn (Set.univ : Set ZFSet.{0}) (setEquivSubset omegaOneOrd S : ZFSet.{0}) ↔
      IsStationary S := by
  rw [IsStationaryIn, IsStationaryInAt, and_iff_right
    (by rw [aleph1In_univ_eq_omegaOneOrd]; exact (setEquivSubset omegaOneOrd S).property)]
  constructor
  · intro h D hD
    obtain ⟨α, hαS, hαD⟩ := h _ (Set.mem_univ _) (isClubIn_univ_iff.2 hD)
    obtain ⟨a, ha, rfl⟩ := mem_setEquivSubset.1 hαS
    exact ⟨a, ha, toZFSetOrderIso_mem_setEquivSubset_iff.1 hαD⟩
  · intro h C _ hC
    obtain ⟨hsub, hD⟩ := isClubIn_univ_iff_exists.1 hC
    obtain ⟨a, haS, haD⟩ := h hD
    exact ⟨_, toZFSetOrderIso_mem_setEquivSubset_iff.2 haS, mem_setEquivSubset_symm.1 haD⟩

/-- A subset of the universe's `ω₁` given by separation is stationary in the universe iff the
corresponding subset of `OmegaOne` is stationary. -/
theorem isStationaryIn_univ_sep_iff (P : ZFSet.{0} → Prop) :
    IsStationaryIn (Set.univ : Set ZFSet.{0}) (ZFSet.sep P (aleph1In (Set.univ : Set ZFSet.{0}))) ↔
      IsStationary {a : OmegaOne | P (toZFSetOrderIso omegaOneOrd a)} := by
  rw [aleph1In_univ_eq_omegaOneOrd, sep_toZFSet_eq_setEquivSubset, isStationaryIn_univ_iff]

end TopologyByExample.Forcing
