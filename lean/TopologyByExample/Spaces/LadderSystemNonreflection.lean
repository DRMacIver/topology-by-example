/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderSystemGaps
public import TopologyByExample.Spaces.LadderSystemPressingDown
public import TopologyByExample.Spaces.LadderSystemPseudonormal

/-!
# Nonreflecting stationary sets and ladder spaces

A club avoiding the tips below a limit bound has a gap just below
each tip. This is the input to the bounded separation criterion.

The unlabelled version is the construction of Fuchino, Juhász,
Soukup, Szentmiklóssy and Usuba, *Fodor-type Reflection Principle
and reflection of metrizability and meta-Lindelöfness*, extended
version, Proposition 1.5.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LadderSystems

open Set Cardinal Order TopologicalSpace

variable {Γ T : Type} [LinearOrder Γ] {S : Set Γ} (L : Ladders S) (tag : ℕ → T)

/-- No proper limit segment has a stationary set of tips. -/
def Nonreflecting (S : Set Γ) : Prop :=
  ∀ γ : Γ, NoMaxOrder (Iio γ) → ¬ IsStationary ((Subtype.val : Iio γ → Γ) ⁻¹' S)

theorem Ladders.gaps_of_club {γ : Γ} {D : Set (Iio γ)} (hd : IsClub D)
    (he : Disjoint ((Subtype.val : Iio γ → Γ) ⁻¹' S) D)
    (hs : S ⊆ limits Γ) : Gaps S γ (Subtype.val '' D) ∅ := by
  intro i hi _
  by_contra! h
  let a : Iio γ := ⟨i, hi⟩
  have below (b : Γ) (hb : b < i.val) : ∃ c ∈ D ∩ Iio a, b < c.val := by
    obtain ⟨_, ⟨c, hc, rfl⟩, hbc, hci⟩ := h b hb
    exact ⟨c, ⟨hc, hci⟩, hbc⟩
  obtain ⟨s⟩ := hs i.property
  obtain ⟨x, hx, _⟩ := below _ (s.below 0)
  have hu : IsLUB (D ∩ Iio a) a := by
    refine ⟨fun _ hy ↦ (show _ < a from hy.2).le, fun b hb ↦ le_of_not_gt fun hl ↦ ?_⟩
    obtain ⟨c, hc, hbc⟩ := below b.val hl
    exact hbc.not_ge (hb hc)
  exact disjoint_left.mp he (show a.val ∈ S from i.property)
    (hd.isLUB_mem inter_subset_left ⟨x, hx⟩ hu)

theorem Nonreflecting.gaps (h : Nonreflecting S) (hs : S ⊆ limits Γ) : HasGaps S := by
  intro γ
  by_cases hm : ∃ u : Iio γ, ∀ x, x ≤ u
  · obtain ⟨u, hu⟩ := hm
    refine ⟨{u.val}, ∅, singleton_subset_iff.mpr u.property,
      fun x hx ↦ ⟨u.val, rfl, hu ⟨x, hx⟩⟩, finite_empty, ?_⟩
    intro i hi _
    obtain ⟨s⟩ := hs i.property
    refine ⟨_, s.below 0, ?_⟩
    rintro _ rfl _
    exact hu ⟨i.val, hi⟩
  push Not at hm
  have : NoMaxOrder (Iio γ) := ⟨hm⟩
  obtain ⟨D, hd, he⟩ := not_isStationary_iff.mp (h γ this)
  refine ⟨Subtype.val '' D, ∅, image_subset_iff.mpr fun x _ ↦ x.property, ?_,
    finite_empty, Ladders.gaps_of_club hd he hs⟩
  intro x hx
  obtain ⟨u, hu, he⟩ := hd.isCofinal (⟨x, hx⟩ : Iio γ)
  exact ⟨_, mem_image_of_mem _ hu, he⟩

theorem Ladders.of_nonreflection [WellFoundedLT Γ] [IsRegularCardinalOrder Γ]
    (hc : ℵ₀ < Order.cof Γ) (hs : IsStationary S) (hr : Nonreflecting S) :
    L.SeparatesInitial tag ∧ PseudonormalSpace (L.system tag).Space ∧
    (∀ Y : Set (L.system tag).Space, #Y < Order.cof Γ → MetrizableSpace Y) ∧
    ¬ MetaLindelofSpace (L.system tag).Space := by
  have h : S ⊆ limits Γ := fun x hx ↦ ⟨L ⟨x, hx⟩⟩
  have hb := L.separates_of_gaps tag (hr.gaps h)
  exact ⟨hb, hb.pseudonormal hc, fun _ hy ↦ (hb.smallCuts hy).metrizable le_rfl,
    L.not_metaLindelof tag hc hs⟩

end TopologyByExample.LadderSystems
