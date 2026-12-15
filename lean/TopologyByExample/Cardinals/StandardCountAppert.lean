/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardCountDensityZero
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Character of Appert space

Complementation reverses inclusion between exceptional neighbourhoods
and sets of density zero, up to adjoining or removing zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Appert

private def appertOpen (A : {s : Set ℕ // IsDensityZero s}) :=
  insert point (ofNat '' A.val)ᶜ

private theorem appertOpen_open (A) : IsOpen (appertOpen A) := by
  refine Appert.isOpen_iff.mpr fun _ ↦ A.property.mono ?_
  intro n hn
  by_contra hm
  exact hn (Or.inr fun h ↦ hm (ofNat_injective.mem_set_image.mp h))

theorem appert_character : character Appert = densityZeroCof := by
  have hk := aleph0_lt_aleph_one.le.trans aleph_one_le_densityZeroCof
  refine le_antisymm ((character_le_iff hk).mpr ?_) ?_
  · intro x
    by_cases he : x = point
    · subst x
      obtain ⟨F, hf, hc⟩ := Order.exists_cof_eq {A : Set ℕ // IsDensityZero A}
      refine ⟨appertOpen '' F, ?_, ?_, mk_image_le.trans_eq hc⟩
      · rintro _ ⟨A, -, rfl⟩
        exact ⟨appertOpen_open _, mem_insert _ _⟩
      intro U hu hx
      obtain ⟨A, ha, hs⟩ := hf ⟨(ofNat ⁻¹' U)ᶜ, Appert.isOpen_iff.mp hu hx⟩
      refine ⟨_, mem_image_of_mem _ ha, insert_subset hx ?_⟩
      intro y hy
      obtain ⟨n, rfl⟩ := exists_eq_ofNat y
      exact by_contra fun hn ↦ hy (mem_image_of_mem ofNat (hs hn))
    exact ⟨{{x}}, by simpa using Appert.isOpen_singleton_of_ne he,
      fun _ _ hx ↦ ⟨_, mem_singleton _, singleton_subset_iff.mpr hx⟩,
      (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans hk⟩
  obtain ⟨B, ho, hr, hb⟩ := (character_le_iff (aleph0_le_character Appert)).mp le_rfl point
  let f (b : B) : {A : Set ℕ // IsDensityZero A} :=
    ⟨(ofNat ⁻¹' b.val)ᶜ ∪ {0}, (Appert.isOpen_iff.mp
      (ho _ b.property).1 (ho _ b.property).2).union (.of_finite (finite_singleton 0))⟩
  refine le_trans (b := #(range f)) (Order.cof_le ?_) (mk_range_le.trans hb)
  intro A
  obtain ⟨V, hv, hs⟩ := hr _ (appertOpen_open A) (mem_insert _ _)
  refine ⟨_, mem_range_self ⟨V, hv⟩, ?_⟩
  intro n hn
  by_cases he : n = 0
  · exact Or.inr he
  exact Or.inl fun h ↦ (hs h).elim (ofNat_ne_point he)
    fun hm ↦ hm (mem_image_of_mem ofNat hn)

assert_standard_axioms appert_character

end TopologyByExample.Cardinals.Standard
