/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# `[0, ω₁)` with upper-set topology and an extra point

The space `TopologyByExample.OmegaOneUpperPlusPoint`.

Add a point `p` to `[0, ω₁)` and call a set open when its ordinal part is an upper set (a final
segment), nonempty if the set contains `p`. Countably many countable ordinals are bounded, so a
countable intersection of open sets is open: the space is a P-space. Every open set is compact (a
member of a cover containing the least ordinal of the set covers its ordinal part), so it is way
below itself and the space is core-compact. Along a path the preimage of `p` is closed, and it is
open because the ordinal values on a convergent sequence are bounded and so stay away from a
neighbourhood of `p`; so no path joins `p` to an ordinal, while every neighbourhood of `p`
contains ordinals. Hence the space is not locally path-connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The ordinals below `ω₁` together with one extra point `none`. -/
def OmegaOneUpperPlusPoint : Type := Option OmegaOne

namespace OmegaOneUpperPlusPoint

/-- The extra point. -/
def extraPoint : OmegaOneUpperPlusPoint := none

/-- The ordinal `a` as a point of the space. -/
def ofOrdinal (a : OmegaOne) : OmegaOneUpperPlusPoint := some a

/-- The ordinal part of a set. -/
def ordinalPart (U : Set OmegaOneUpperPlusPoint) : Set OmegaOne := ofOrdinal ⁻¹' U

/-- A set is open when its ordinal part is an upper set, nonempty if the set
contains `extraPoint`. -/
instance : TopologicalSpace OmegaOneUpperPlusPoint where
  IsOpen U := IsUpperSet (ordinalPart U) ∧ (extraPoint ∈ U → (ordinalPart U).Nonempty)
  isOpen_univ := ⟨isUpperSet_univ, fun _ => ⟨⊥, mem_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun h => ?_⟩
    obtain ⟨a, ha⟩ := hU.2 h.1
    obtain ⟨b, hb⟩ := hV.2 h.2
    exact ⟨max a b, hU.1 (le_max_left a b) ha, hV.1 (le_max_right a b) hb⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun h => ?_⟩
    · intro a b hab ha
      obtain ⟨U, hU, haU⟩ := mem_sUnion.1 ha
      exact mem_sUnion.2 ⟨U, hU, (hS U hU).1 hab haU⟩
    · obtain ⟨U, hU, hpU⟩ := mem_sUnion.1 h
      obtain ⟨a, ha⟩ := (hS U hU).2 hpU
      exact ⟨a, mem_sUnion.2 ⟨U, hU, ha⟩⟩

/-- The open sets of the space. -/
theorem isOpen_iff (U : Set OmegaOneUpperPlusPoint) :
    IsOpen U ↔ IsUpperSet (ordinalPart U) ∧ (extraPoint ∈ U → (ordinalPart U).Nonempty) := Iff.rfl

/-- The space is a P-space. -/
instance : PSpace OmegaOneUpperPlusPoint := by
  refine ⟨fun s ⟨T, hT, hTc, hsT⟩ => ?_⟩
  subst hsT
  refine ⟨fun a b hab ha => mem_sInter.2 fun U hU => (hT U hU).1 hab (mem_sInter.1 ha U hU),
    fun hp => ?_⟩
  have h : ∀ U : T, ∃ a, a ∈ ordinalPart U := fun U =>
    (hT U U.property).2 (mem_sInter.1 hp U U.property)
  choose f hf using h
  have : Countable T := hTc.to_subtype
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range f)
  exact ⟨b, mem_sInter.2 fun U hU => (hT U hU).1 (hb ⟨⟨U, hU⟩, rfl⟩) (hf ⟨U, hU⟩)⟩

/-- Every open cover of a set has a finite subcover. -/
theorem finite_subcover {U : Set OmegaOneUpperPlusPoint} (𝒰 : Set (Set OmegaOneUpperPlusPoint))
    (h𝒰 : ∀ W ∈ 𝒰, IsOpen W) (hcov : U ⊆ ⋃₀ 𝒰) : ∃ ℱ ⊆ 𝒰, ℱ.Finite ∧ U ⊆ ⋃₀ ℱ := by
  -- a member covering `extraPoint` if needed
  have hp : ∃ ℱ ⊆ 𝒰, ℱ.Finite ∧ (extraPoint ∈ U → extraPoint ∈ ⋃₀ ℱ) := by
    by_cases hpU : extraPoint ∈ U
    · obtain ⟨W, hW, hpW⟩ := mem_sUnion.1 (hcov hpU)
      exact ⟨{W}, singleton_subset_iff.2 hW, finite_singleton W, fun _ => mem_sUnion.2
        ⟨W, rfl, hpW⟩⟩
    · exact ⟨∅, empty_subset _, finite_empty, fun h => absurd h hpU⟩
  obtain ⟨ℱ₁, hℱ₁, hℱ₁f, hℱ₁p⟩ := hp
  -- a member covering the ordinal part
  have ho : ∃ ℱ ⊆ 𝒰, ℱ.Finite ∧ ∀ a ∈ ordinalPart U, ofOrdinal a ∈ ⋃₀ ℱ := by
    rcases (ordinalPart U).eq_empty_or_nonempty with h | h
    · exact ⟨∅, empty_subset _, finite_empty, fun a ha => by rw [h] at ha; exact absurd ha id⟩
    · obtain ⟨a, ha, hmin⟩ := WellFounded.has_min wellFounded_lt _ h
      obtain ⟨W, hW, haW⟩ := mem_sUnion.1 (hcov ha)
      refine ⟨{W}, singleton_subset_iff.2 hW, finite_singleton W, fun b hb => mem_sUnion.2
        ⟨W, rfl, (h𝒰 W hW).1 (not_lt.1 (hmin b hb)) haW⟩⟩
  obtain ⟨ℱ₂, hℱ₂, hℱ₂f, hℱ₂o⟩ := ho
  refine ⟨ℱ₁ ∪ ℱ₂, union_subset hℱ₁ hℱ₂, hℱ₁f.union hℱ₂f, fun x hx => ?_⟩
  cases x with
  | none => exact sUnion_mono subset_union_left (hℱ₁p hx)
  | some a => exact sUnion_mono subset_union_right (hℱ₂o a hx)

/-- The space is core-compact: every open set is way below itself. -/
instance : CoreCompactSpace OmegaOneUpperPlusPoint :=
  ⟨fun U hU _ hx => ⟨U, hU, hx, subset_rfl, fun 𝒰 h𝒰 hcov => finite_subcover 𝒰 h𝒰 hcov⟩⟩

/-- No path joins `extraPoint` to an ordinal. -/
theorem not_joined (a : OmegaOne) : ¬ Joined extraPoint (ofOrdinal a) := by
  rintro ⟨γ⟩
  let S : Set unitInterval := γ ⁻¹' {extraPoint}
  have hord : IsOpen ({extraPoint}ᶜ : Set OmegaOneUpperPlusPoint) :=
    (isOpen_iff _).2 ⟨fun _ y _ _ => Option.some_ne_none y, fun h => absurd rfl h⟩
  have hclosed : IsClosed S := ⟨hord.preimage γ.continuous⟩
  have hopen : IsOpen S := by
    rw [← isClosed_compl_iff, ← closure_subset_iff_isClosed]
    intro t ht
    by_contra htS
    simp only [S, mem_compl_iff, not_not, mem_preimage, mem_singleton_iff] at htS
    obtain ⟨u, hu, hut⟩ := mem_closure_iff_seq_limit.1 ht
    have hval : ∀ n, ∃ α, γ (u n) = ofOrdinal α := fun n => by
      cases h : γ (u n) with
      | none => exact absurd h (hu n)
      | some α => exact ⟨α, rfl⟩
    choose α hα using hval
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range α)
    obtain ⟨c, hc⟩ := exists_gt b
    let W : Set OmegaOneUpperPlusPoint := {x | x = extraPoint ∨ ∃ β, x = ofOrdinal β ∧ c ≤ β}
    have hW : IsOpen W := by
      refine (isOpen_iff _).2 ⟨fun β β' hββ' hβ => ?_, fun _ => ⟨c, Or.inr ⟨c, rfl, le_rfl⟩⟩⟩
      rcases hβ with h | ⟨δ, hδ, hcδ⟩
      · cases h
      · cases hδ
        exact Or.inr ⟨β', rfl, hcδ.trans hββ'⟩
    have hev := ((γ.continuous.tendsto t).comp hut).eventually_mem (hW.mem_nhds (Or.inl htS))
    obtain ⟨n, hn⟩ := hev.exists
    rcases hn with h | ⟨δ, hδ, hcδ⟩
    · exact hu n h
    · have hδ' : ofOrdinal (α n) = ofOrdinal δ := (hα n).symm.trans hδ
      cases hδ'
      exact absurd (hc.trans_le hcδ) (not_lt.2 (hb ⟨n, rfl⟩))
  have h0 : (0 : unitInterval) ∈ S := by simp [S, γ.source]
  have := (IsClopen.eq_univ ⟨hclosed, hopen⟩ ⟨0, h0⟩) ▸ mem_univ (1 : unitInterval)
  have h1 : γ 1 = extraPoint := this
  rw [γ.target] at h1
  exact Option.some_ne_none a h1

/-- The space is not locally path-connected. -/
theorem not_locallyPathConnectedSpace : ¬ LocallyPathConnectedSpace OmegaOneUpperPlusPoint := by
  intro h
  have hU := IsOpen.pathComponent extraPoint
  obtain ⟨a, ha⟩ := hU.2 (mem_pathComponent_self extraPoint)
  exact not_joined a ha

end OmegaOneUpperPlusPoint

end TopologyByExample
