/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.TorontoTraces
import TopologyByExample.Theorems.LeafBundle004
import Mathlib.SetTheory.Cardinal.Pigeonhole
import Mathlib.Topology.Baire.Lemmas

/-!
# Dispersion sets and the Baire property in Toronto spaces

Removing fewer than the full cardinality of points preserves the homeomorphism
type. Without isolated points every proper closed set is small, so a
nonempty open set cannot be covered by countably many proper closed sets
if the cardinality has uncountable cofinality.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal Topology

namespace TopologyByExample.TorontoCategory

universe u

variable {X : Type u} [TopologicalSpace X] [TorontoSpace X]

/-- Every dispersion set of an infinite Toronto space which is not totally
disconnected has the full cardinality of the space. -/
theorem dispersion_card [Infinite X] (ht : ¬TotallyDisconnectedSpace X)
    {D : Set X} (hd : IsTotallyDisconnected Dᶜ) : #D = #X := by
  by_contra hn
  have he := mk_compl_of_infinite D ((mk_set_le _).lt_of_ne hn)
  obtain ⟨e⟩ := TorontoSpace.out _ (Cardinal.eq.mp he.symm)
  exact ht ((Homeomorph.totallyDisconnectedSpace_iff e).mpr
    (totallyDisconnectedSpace_subtype_iff.mpr hd))

/-- Uncountable Toronto spaces with countable dispersion are totally disconnected. -/
theorem totallyDisconnected [HasCountableDispersionSet X] (hn : ¬Countable X) :
    TotallyDisconnectedSpace X := by
  have : Infinite X := ⟨fun h ↦ hn (Finite.to_countable)⟩
  obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  by_contra ht
  exact hn (mk_le_aleph0_iff.mp ((dispersion_card ht hd) ▸ le_aleph0_iff_set_countable.mpr hc))

/-- Uncountable cofinality of the cardinality suffices for the Baire property. -/
theorem baire (h : ℵ₀ < (#X).ord.cof) : BaireSpace X := by
  classical
  have hX := h.trans_le (Ordinal.cof_ord_le _)
  have : Infinite X := aleph0_le_mk_iff.mp hX.le
  refine ⟨fun f ho hd ↦ dense_iff_inter_open.mpr fun U hu hne ↦ ?_⟩
  by_cases hi : HasIsolatedPoint X
  · obtain ⟨a, ha⟩ := hi.exists_isOpen_singleton
    obtain ⟨x, hx, hxo⟩ := (TorontoTraces.dense_iso (X := X) ⟨a, ha⟩).inter_open_nonempty U hu hne
    refine ⟨x, hx, mem_iInter.mpr fun n ↦ ?_⟩
    obtain ⟨_, rfl, hm⟩ := (hd n).inter_open_nonempty {x} hxo (singleton_nonempty _)
    exact hm
  have hU : #U = #X := by
    have hlt := TorontoBeta.small_closed hi hu.isClosed_compl
      (compl_ne_univ.mpr hne)
    simpa using mk_compl_of_infinite Uᶜ hlt
  by_contra hm
  have hex (x : U) : ∃ n, x.val ∉ f n := by
    by_contra! hn
    exact hm ⟨x.val, x.property, mem_iInter.mpr hn⟩
  choose n hn using hex
  obtain ⟨i, he⟩ := infinite_pigeonhole (fun x ↦ ULift.up.{u} (n x))
    (hU.symm ▸ hX.le) (by simpa only [mk_eq_aleph0 (ULift.{u} ℕ), hU] using h)
  let A := (fun x ↦ ULift.up.{u} (n x)) ⁻¹' {i}
  have hs : Subtype.val '' A ⊆ (f i.down)ᶜ := by
    rintro _ ⟨x, hx, rfl⟩
    rw [← (show ULift.up (n x) = i from hx)]
    exact hn x
  have hn' : (f i.down)ᶜ ≠ Set.univ :=
    compl_ne_univ.mpr (hd i.down).nonempty
  have hlt := TorontoBeta.small_closed hi (show IsClosed (f i.down)ᶜ from
    (ho i.down).isClosed_compl) hn'
  have he' : #(Subtype.val '' A) = #X :=
    (mk_image_eq Subtype.val_injective).trans (he.trans hU)
  exact hlt.not_ge (he' ▸ mk_le_mk_of_subset hs)

/-- The successor cardinal ℵ₁ is regular. -/
theorem baire_aleph_one (h : #X = ℵ₁) : BaireSpace X :=
  baire (by rw [h, isRegular_aleph_one.cof_ord]; exact aleph0_lt_aleph_one)

/-- König's theorem gives uncountable cofinality at the continuum. -/
theorem baire_continuum (h : #X = 𝔠) : BaireSpace X :=
  baire (by rw [h, continuum]; exact lt_cof_ord_power le_rfl one_lt_two)

/-- König's theorem gives uncountable cofinality at the power of the continuum. -/
theorem baire_power_continuum (h : #X = 2 ^ 𝔠) : BaireSpace X :=
  baire (by
    rw [h]
    exact aleph0_lt_continuum.trans (lt_cof_ord_power aleph0_lt_continuum.le one_lt_two))

end TopologyByExample.TorontoCategory
