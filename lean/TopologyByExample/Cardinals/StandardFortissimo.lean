/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardLimits
public import TopologyByExample.Cardinals.StandardCofinality
public import TopologyByExample.Theorems.FortissimoSpaces

/-!
# Fortissimo spaces

At the added point a local basis must omit each countable subset
of the isolated points. A local π-base has a different requirement.
Singletons from any ℵ₁ isolated points suffice, but a countable family
can always be defeated by removing one isolated point from each open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Fortissimo TopologicalSpace

variable {X : Type u}

theorem fortissimo_cellularity (X : Type u) :
    #X ≤ cellularity (Fortissimo X) :=
  mk_le_cellularity_of_isolated some_injective isOpen_singleton_some

theorem fortissimo_complement {U : Set (Fortissimo X)} (ho : IsOpen U) (h : point ∈ U) :
    Uᶜ.Countable := by
  have hc := (Fortissimo.isOpen_iff.mp ho h).image Fortissimo.some
  rw [← preimage_compl, image_some_preimage_some (by simpa using h)] at hc
  exact hc

theorem fortissimo_pseudocharacter (X : Type u) :
    #(Fortissimo X) ≤ pseudocharacter (Fortissimo X) :=
  mk_le_pseudocharacter point fun _ ↦ fortissimo_complement

theorem fortissimo_tightness (X : Type u) : tightness (Fortissimo X) ≤ ℵ₁ := by
  apply tightness_le_aleph_one
  intro x hn
  cases x with
  | point => exact fun _ ↦ fortissimo_complement
  | coe x => exact (hn (isOpen_singleton_some x)).elim

theorem fortissimo_piCharacter [Uncountable X] : piCharacter (Fortissimo X) = ℵ₁ := by
  apply le_antisymm
  · apply piCharacter_le_of_closure aleph0_lt_aleph_one.le
    intro x hn
    cases x with
    | coe x => exact (hn (isOpen_singleton_some x)).elim
    | point =>
      obtain ⟨D, hd⟩ := le_mk_iff_exists_set.mp
        (aleph_one_le_iff.mpr (aleph0_lt_mk (α := X)))
      refine ⟨Fortissimo.some '' D, mk_image_le.trans_eq hd, ?_, point_mem_closure ?_⟩
      · rintro _ ⟨x, _, rfl⟩
        exact isOpen_singleton_some x
      exact fun hc ↦ (aleph_one_le_iff.mp hd.ge).not_ge (le_aleph0_iff_set_countable.mpr hc)
  apply aleph_one_le_iff.mpr
  by_contra! h
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piCharacter_le_iff le_rfl).mp h point
  have he (b : B) : ∃ x : X, (x : Fortissimo X) ∈ b.val := by
    obtain ⟨y, hy⟩ := (ho _ b.property).2
    cases y with
    | coe x => exact ⟨x, hy⟩
    | point =>
      have hc := Fortissimo.isOpen_iff.mp (ho _ b.property).1 hy
      by_contra! hn
      exact _root_.not_countable (α := X)
        (countable_univ_iff.mp (hc.mono fun x _ ↦ hn x))
  choose f hf using he
  have : Countable B := mk_le_aleph0_iff.mp hb
  have hc := (countable_range f).image Fortissimo.some
  have hop := (isClosed_of_countable (hc.preimage some_injective)).isOpen_compl
  obtain ⟨b, hB, hsub⟩ := hr _ hop (by simp)
  exact hsub (hf ⟨b, hB⟩) (mem_image_of_mem _ (mem_range_self _))

/-- A cofinal family of countable sets gives the weight upper bound. -/
theorem fortissimo_weight {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ) (hx : #X ≤ κ)
    (h : CountableCover X κ) : weight (Fortissimo X) ≤ κ := by
  obtain ⟨B, hb, hc, hr⟩ := h
  let f (b : Set X) := (Fortissimo.some '' b)ᶜ
  let g (x : X) := ({(x : Fortissimo X)} : Set (Fortissimo X))
  refine (weight_le_iff hk).mpr ⟨f '' B ∪ range g,
    isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · rintro _ (⟨b, hB, rfl⟩ | ⟨x, rfl⟩)
    · exact (isClosed_of_countable
        (((hc _ hB).image Fortissimo.some).preimage some_injective)).isOpen_compl
    exact isOpen_singleton_some x
  · intro y U hy ho
    cases y with
    | coe x => exact ⟨_, Or.inr (mem_range_self x), rfl, singleton_subset_iff.mpr hy⟩
    | point =>
      obtain ⟨b, hB, hsub⟩ := hr _ (Fortissimo.isOpen_iff.mp ho hy)
      refine ⟨_, Or.inl (mem_image_of_mem _ hB), ?_, fun z hz ↦ ?_⟩
      · simp [f]
      cases z with
      | point => exact hy
      | coe x => exact by_contra fun hn ↦ hz (mem_image_of_mem _ (hsub hn))
  exact (mk_union_le _ _).trans ((add_le_add (mk_image_le.trans hb)
    (mk_range_le.trans hx)).trans_eq (add_eq_self hk))

end TopologyByExample.Cardinals.Standard
