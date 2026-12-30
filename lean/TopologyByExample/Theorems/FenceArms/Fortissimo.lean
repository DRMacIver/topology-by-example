/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FenceArms.Features
public import TopologyByExample.Theorems.SparseTwin046
public import TopologyByExample.Theorems.CpFan

/-!
# A closed Fortissimo subspace on the initial fence points

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, adapting Lean arguments supplied to the project.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FenceArms

noncomputable section

variable {I : Type*} {𝒰 : Ultrafilter ℕ}

local notation "A" => (I × ℕ)

local notation "X" => Space I 𝒰
local notation "pt" => @node I 𝒰
local notation "p" => @tip I 𝒰

/-- Countably many initial points can be avoided simultaneously.
Give the selected arms different cutoffs. -/
theorem small_starts (h𝒰 : (𝒰 : Filter ℕ) ≤ cofinite) {S : Set I} (hs : S.Countable) :
    Small 𝒰 ((fun i ↦ (i, 0)) '' S) := by
  classical
  have := hs.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat S
  let C : Set A := {a | ∀ h : a.1 ∈ S, e ⟨a.1, h⟩ < a.2}
  refine ⟨C, ?_, fun r ↦ ?_⟩
  · intro i
    by_cases h : i ∈ S
    · exact mem_of_superset (h𝒰 (finite_Iic (e ⟨i, h⟩)).compl_mem_cofinite)
        fun _ hk _ ↦ lt_of_not_ge hk
    exact mem_of_superset (show univ ∈ 𝒰 from univ_mem) fun _ _ h' ↦ (h h').elim
  · refine (((finite_Iio r).preimage he.injOn).image (fun j : S ↦ (j.val, 0))).subset ?_
    rintro _ ⟨⟨i, hi, rfl⟩, ⟨j, k⟩, hj, h⟩
    have hij : i = j := h.1
    subst j
    have hle : k ≤ 0 + r := h.2.2
    exact ⟨⟨i, hi⟩, mem_Iio.mpr ((hj hi).trans_le (zero_add r ▸ hle)), rfl⟩

/-- Include the Fortissimo space as the tip and the first point of each arm. -/
def starts (z : Fortissimo I) : X :=
  Fortissimo.rec p (fun i ↦ pt (i, 0)) z

theorem starts_injective : Function.Injective (starts (I := I) (𝒰 := 𝒰)) := by
  intro z w h
  cases z <;> cases w
  · rfl
  · exact (Option.some_ne_none _ h.symm).elim
  · exact (Option.some_ne_none _ h).elim
  · exact congrArg Fortissimo.some (congrArg Prod.fst (Option.some.inj h))

theorem continuous_starts : Continuous (starts (I := I) (𝒰 := 𝒰)) := by
  refine continuous_def.mpr fun V hv ↦ Fortissimo.isOpen_iff.mpr fun hp ↦ ?_
  exact (cocountable hv hp).preimage (starts_injective.comp Fortissimo.some_injective)

/-- The initial even nodes are minimal in the fence order. -/
theorem initial {a : A} {i : I} (h : R a (i, 0)) : a = (i, 0) := by
  rcases h with h | ⟨he, hi, hn, -⟩
  · exact h
  change a.2 ≤ 0 + 1 at hn
  exact Prod.ext hi (by dsimp; omega)

/-- The copy of Fortissimo is closed, even though the ambient space
fails T₁ separation. -/
theorem fortissimo (h𝒰 : (𝒰 : Filter ℕ) ≤ cofinite) :
    IsClosedEmbedding (starts (I := I) (𝒰 := 𝒰)) := by
  refine IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
    ⟨continuous_starts, starts_injective, fun T ht ↦ ?_⟩
  refine isOpen_compl_iff.mp ((op _).mpr ⟨?_, ?_⟩)
  · rintro a b ha hr ⟨z, hz, he⟩
    cases z with
    | point => exact Option.some_ne_none b he.symm
    | coe i =>
      have e : (i, 0) = b := Option.some.inj he
      exact ha ⟨_, hz, congrArg pt (initial (e.symm ▸ hr)).symm⟩
  intro hp
  have hh : (Fortissimo.point : Fortissimo I) ∉ T := fun h ↦ hp ⟨_, h, rfl⟩
  have hc := Fortissimo.isOpen_iff.mp ht.isOpen_compl hh
  rw [preimage_compl, compl_compl] at hc
  refine subSmall ?_ (small_starts h𝒰 hc)
  intro a ha
  obtain ⟨z, hz, he⟩ := not_not.mp ha
  cases z with
  | point => exact (hh hz).elim
  | coe i => exact ⟨i, hz, Option.some.inj he⟩

theorem not_countably_tight [Uncountable I] (h𝒰 : (𝒰 : Filter ℕ) ≤ cofinite) :
    ¬CountablyTightSpace X := by
  intro h
  let f := starts (𝒰 := 𝒰) (I := I)
  have he : IsClosedEmbedding f := fortissimo h𝒰
  have hm : Fortissimo.point ∈ closure (Fortissimo.some '' (univ : Set I)) :=
    Fortissimo.point_mem_closure (fun hc ↦ not_countable (countable_univ_iff.mp hc))
  have hx : f Fortissimo.point ∈ closure (f '' (Fortissimo.some '' (univ : Set I))) :=
    he.continuous.closure_preimage_subset _ (closure_mono (subset_preimage_image _ _) hm)
  obtain ⟨B, hb, hc, hp⟩ := CountablyTightSpace.out _ _ hx
  have ht : IsClosed (f ⁻¹' B) := Fortissimo.isClosed_of_countable
    (hc.preimage (he.injective.comp Fortissimo.some_injective))
  have hc' := he.isClosedMap _ ht
  rw [image_preimage_eq_of_subset (hb.trans (image_subset_range _ _))] at hc'
  obtain ⟨_, ⟨i, -, rfl⟩, hi⟩ := hb (hc'.closure_eq ▸ hp)
  exact Fortissimo.some_ne_point i (he.injective hi)

end

end TopologyByExample.FenceArms
