/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.BoundingScale

/-!
# Scales of length `𝔟` as used by Dow

A `DowScale ι` is a family `g : ι → ℕ → ℕ` of nondecreasing functions, indexed by a
well-ordered type, which is nondecreasing in the eventual-domination order, unbounded, and such
that every family indexed by a proper initial segment of `ι` has an eventual bound. These are
exactly the properties of the scale `{g_α : α < 𝔟}` used in A. Dow, `π`-weight and the
Fréchet–Urysohn property, Topology Appl. 174 (2014) 56–61, Section 2. The bounding scale of the
library provides one in ZFC (`boundingDowScale`).

We derive: countable sets of indices are bounded (the cofinality of `ι` is uncountable),
countable sequences of indices have least upper bounds, cofinal subfamilies are unbounded, and
an unbounded family beats any function on an infinite set along an injective sequence of
arguments.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1292

open TopologyByExample.CardinalCharacteristics

/-- A scale of the kind used by Dow: nondecreasing functions, eventually nondecreasing in the
index, unbounded, with eventually bounded initial segments. -/
structure DowScale (ι : Type*) [LinearOrder ι] where
  /-- The functions of the scale. -/
  g : ι → ℕ → ℕ
  mono : ∀ α, Monotone (g α)
  le : ∀ α β, α ≤ β → g α ≤ᶠ[atTop] g β
  unbounded : IsUnbounded (range g)
  small : ∀ (α : ι) (f : ι → ℕ → ℕ), ∃ F : ℕ → ℕ, ∀ β < α, f β ≤ᶠ[atTop] F

namespace DowScale

variable {ι : Type*} [LinearOrder ι] (D : DowScale ι)

/-- A cofinal subfamily of a scale is unbounded. -/
theorem unbounded_of_cofinal {Γ : Set ι} (hΓ : ∀ β, ∃ α ∈ Γ, β ≤ α) :
    IsUnbounded (D.g '' Γ) := by
  rintro ⟨h, hh⟩
  apply D.unbounded
  refine ⟨h, ?_⟩
  rintro f ⟨β, rfl⟩
  obtain ⟨α, hα, hβα⟩ := hΓ β
  exact (D.le β α hβα).trans (hh _ (mem_image_of_mem _ hα))

/-- Every countable set of indices has an upper bound. -/
theorem exists_upper_bound (D : DowScale ι) {C : Set ι} (hC : C.Countable) :
    ∃ β, ∀ α ∈ C, α ≤ β := by
  by_contra! h
  obtain ⟨b, hb⟩ := isEventuallyBounded_of_countable (hC.image D.g)
  exact D.unbounded_of_cofinal (Γ := C) (fun β ↦ (h β).imp fun α hα ↦ ⟨hα.1, hα.2.le⟩)
    ⟨b, hb⟩

/-- Every sequence of indices has a least upper bound. -/
theorem exists_lub (D : DowScale ι) [WellFoundedLT ι] (a : ℕ → ι) :
    ∃ μ, (∀ ℓ, a ℓ ≤ μ) ∧ ∀ β < μ, ∃ ℓ, β < a ℓ := by
  obtain ⟨β, hβ⟩ := D.exists_upper_bound (countable_range a)
  have hS : {μ | ∀ ℓ, a ℓ ≤ μ}.Nonempty := ⟨β, fun ℓ ↦ hβ _ (mem_range_self ℓ)⟩
  refine ⟨wellFounded_lt.min _ hS, wellFounded_lt.min_mem _ hS, fun γ hγ ↦ ?_⟩
  by_contra! h
  exact wellFounded_lt.not_lt_min _ (x := γ) h hγ

/-- An unbounded scale beats any function `H` infinitely often on an infinite set `L`, along an
injective sequence `k` of arguments. -/
theorem exists_infinite_le (L : Set ℕ) (hL : L.Infinite) {k : ℕ → ℕ}
    (hk : Function.Injective k) (H : ℕ → ℕ) :
    ∃ α, {n | n ∈ L ∧ H n ≤ D.g α (k n)}.Infinite := by
  by_contra! h
  have hK : (k '' L).Infinite := hL.image hk.injOn
  have hex : ∀ m, ∃ n ∈ L, m < k n := fun m ↦ by
    obtain ⟨b, ⟨n, hn, rfl⟩, hb⟩ := hK.exists_gt m
    exact ⟨n, hn, hb⟩
  choose nm hnmL hnm using hex
  apply D.unbounded
  refine ⟨fun m ↦ H (nm m), ?_⟩
  rintro f ⟨α, rfl⟩
  obtain ⟨B, hB⟩ := ((h α).image k).bddAbove
  refine eventually_atTop.2 ⟨B, fun m hm ↦ ?_⟩
  have hnot : nm m ∉ {n | n ∈ L ∧ H n ≤ D.g α (k n)} := fun hmem ↦ by
    have := hB (mem_image_of_mem k hmem)
    have := hnm m
    omega
  have hlt : D.g α (k (nm m)) < H (nm m) := by
    by_contra! hle
    exact hnot ⟨hnmL m, hle⟩
  exact ((D.mono α (hnm m).le).trans hlt.le)

end DowScale

/-- The library's bounding scale indexed by the initial ordinal of `𝔟`. -/
theorem exists_boundingDowScale : Nonempty (DowScale BoundingIndex) := by
  obtain ⟨f, hm, hi, hu⟩ := exists_bounding_scale
  refine ⟨⟨f, fun α ↦ (hm α).monotone, fun α β hαβ ↦ ?_, hu, fun α F ↦ ?_⟩⟩
  · rcases hαβ.eq_or_lt with rfl | h
    · exact Eventually.of_forall fun _ ↦ le_rfl
    · exact (hi α β h).mono fun _ h ↦ h.le
  · obtain ⟨b, hb⟩ := isEventuallyBounded_of_cardinal_lt
      (mk_range_le.trans_lt (cardinal_initial_boundingIndex α) :
        #(range (fun β : Iio α ↦ F β.val)) < boundingNumber)
    exact ⟨b, fun β hβ ↦ hb _ ⟨⟨β, hβ⟩, rfl⟩⟩

/-- A Dow scale on the initial ordinal of `𝔟`, chosen once and for all. -/
noncomputable def boundingDowScale : DowScale BoundingIndex :=
  Classical.choice exists_boundingDowScale

/-- The initial ordinal of `𝔟` is nonempty. -/
instance : Nonempty BoundingIndex := by
  rw [← Cardinal.mk_ne_zero_iff, cardinal_boundingIndex]
  exact (aleph0_pos.trans aleph0_lt_boundingNumber).ne'

end TopologyByExample.OpenProblems.Solutions.TbeOp1292
