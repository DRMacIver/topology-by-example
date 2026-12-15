/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardExamples
public import TopologyByExample.Cardinals.StandardDominatingOne
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.FortissimoSierpinski

/-!
# Two additional variants of the Fort topology

In the Fort space on the subsets of ℝ the character is controlled by
finite complements. In the variant of Fortissimo with an additional
isolated point in every neighbourhood of the limit point, this one
singleton already supplies a local π-base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open _root_.OnePoint

/-- A basis of finite complements at each non-isolated point bounds character. -/
theorem character_le_of_cofinite {X : Type u} [TopologicalSpace X] [Infinite X] [T1Space X]
    (hc : ∀ x : X, ¬ IsOpen ({x} : Set X) → ∀ U : Set X, IsOpen U → x ∈ U → Uᶜ.Finite) :
    character X ≤ #X := by
  rw [character_le_iff (aleph0_le_mk X)]
  intro x
  by_cases hx : IsOpen ({x} : Set X)
  · exact ⟨{{x}}, by simpa using hx, fun _ _ h ↦ ⟨_, mem_singleton _, singleton_subset_iff.mpr h⟩,
      (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans (aleph0_le_mk X)⟩
  let f (s : Finset X) := (s : Set X)ᶜ
  refine ⟨f '' {s : Finset X | x ∉ s}, ?_, ?_,
    mk_image_le.trans ((mk_set_le _).trans_eq (mk_finset_of_infinite _))⟩
  · rintro _ ⟨s, hs, rfl⟩
    exact ⟨s.finite_toSet.isClosed.isOpen_compl, hs⟩
  intro U ho hu
  have hf := hc x hx U ho hu
  refine ⟨f hf.toFinset, mem_image_of_mem f ?_, ?_⟩
  · simpa using hu
  simp [f]

theorem fortPower_size : #FortTwoToC.Space = 2 ^ 𝔠 := by
  change #(Option (WithDiscreteTopology (Set ℝ))) = 2 ^ 𝔠
  rw [mk_option, mk_congr (WithTopology.equiv (Set ℝ) ⊥), mk_set, mk_real,
    add_one_eq (aleph0_le_continuum.trans (cantor 𝔠).le)]

theorem fortPower_character : character FortTwoToC.Space ≤ #FortTwoToC.Space := by
  have : Infinite FortTwoToC.Space := aleph0_le_mk_iff.mp
    ((aleph0_le_continuum.trans (cantor 𝔠).le).trans fortPower_size.ge)
  apply character_le_of_cofinite
  intro x hx U ho hu
  cases x using OnePoint.rec with
  | coe x => exact (hx (FortSpaces.isOpen_singleton_coe x)).elim
  | infty => exact Filter.mem_cofinite.mp (FortSpaces.nhds_infty_le_cofinite (ho.mem_nhds hu))

theorem fortPower_pseudocharacter : #FortTwoToC.Space ≤ pseudocharacter FortTwoToC.Space := by
  apply mk_le_pseudocharacter ∞
  intro U ho hx
  exact (Filter.mem_cofinite.mp (FortSpaces.nhds_infty_le_cofinite (ho.mem_nhds hx))).countable

open FortissimoSierpinski

theorem fortSierpinski_piCharacter : piCharacter FortissimoSierpinski ≤ ℵ₀ := by
  apply piCharacter_le_of_closure le_rfl
  intro x hx
  have he : x = p := by_contra fun hn ↦ hx (isOpen_singleton_of_ne hn)
  subst x
  refine ⟨{q}, le_aleph0_iff_set_countable.mpr (countable_singleton _),
    by simpa using isOpen_singleton_of_ne q_ne_p, ?_⟩
  exact mem_closure_iff.mpr fun _ ho hp ↦ ⟨q, (ho hp).1, rfl⟩

theorem fortSierpinski_character : character FortissimoSierpinski ≤ ℵ₁ := by
  rw [character_le_iff aleph0_lt_aleph_one.le]
  intro x
  by_cases he : x = p
  · subst x
    let V (a : OmegaOne) := (pt '' Iic a)ᶜ
    refine ⟨range V, ?_, ?_, mk_range_le.trans_eq mk_omegaOne⟩
    · rintro _ ⟨a, rfl⟩
      refine ⟨fun _ ↦ ⟨by simp [V], ?_⟩, by simp [V]⟩
      exact (OmegaOne.countable_Iic a).mono fun b hb ↦
        pt_injective.mem_set_image.mp (not_not.mp hb)
    intro U ho hp
    obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (ho hp).2
    refine ⟨_, mem_range_self a, fun z hz ↦ ?_⟩
    cases z with
    | p => exact hp
    | q => exact (ho hp).1
    | pt b => exact by_contra fun hn ↦ hz (mem_image_of_mem _ (ha hn))
  exact ⟨{{x}}, by simpa using isOpen_singleton_of_ne he,
    fun _ _ h ↦ ⟨_, mem_singleton _, singleton_subset_iff.mpr h⟩,
    (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans aleph0_lt_aleph_one.le⟩

end TopologyByExample.Cardinals.Standard
