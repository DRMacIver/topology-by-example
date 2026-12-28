/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RightOrderCategory
public import TopologyByExample.Theorems.CompletelyBairePieces
public import TopologyByExample.Theorems.VolterraSpaces
import TopologyByExample.Theorems.WellOrderUpperSets

/-!
# A closed point approached through final rays

Adjoin one closed point to the countable ordinals in the right order
topology. Its neighbourhoods trace out exactly the nonempty open sets.
Countable intersections of such traces contain a final ray.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OrdinalTip

/-- The original open subspace. -/
abbrev Ray := WithUpper OmegaOne

/-- Adjoin a single closed point. -/
inductive Space
  /-- A countable ordinal. -/
  | ord (r : Ray)
  /-- The added point. -/
  | tip

open Space

instance : Nontrivial Space := ⟨ord (WithUpper.toUpper ⊥), tip, by simp⟩

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (ord ⁻¹' U) ∧ (tip ∈ U → ∃ r, ord r ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨WithUpper.toUpper ⊥, trivial⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun h ↦ ?_⟩
    obtain ⟨a, ha⟩ := hu.2 h.1
    obtain ⟨b, hb⟩ := hv.2 h.2
    exact ⟨max a b, IsUpper.isUpperSet_of_isOpen hu.1 (le_max_left a b) ha,
      IsUpper.isUpperSet_of_isOpen hv.1 (le_max_right a b) hb⟩
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    rintro ⟨U, hu, hx⟩
    obtain ⟨a, ha⟩ := (hs U hu).2 hx
    exact ⟨a, mem_sUnion.mpr ⟨U, hu, ha⟩⟩

theorem embedding : IsOpenEmbedding ord := by
  have hi : Function.Injective ord := fun _ _ h ↦ ord.inj h
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.1) hi fun U hu ↦ ?_
  exact ⟨by rwa [preimage_image_eq _ hi], by simp⟩

theorem range_eq : range ord = {tip}ᶜ := by
  ext x
  cases x <;> simp

theorem completelyBaire : CompletelyBaire Space := by
  refine (CompletelyBaire.iff_one_point embedding ?_).mpr
    RightOrderTopologies.completelyBaire_omegaOne
  rw [range_eq, compl_compl]
  exact subsingleton_singleton

theorem noetherian : NoetherianSpace Space := by
  let : WellFoundedLT Ray := inferInstanceAs (WellFoundedLT OmegaOne)
  have : NoetherianSpace Ray := noetherianSpace_of_isOpen_isUpperSet
    fun _ h ↦ IsUpper.isUpperSet_of_isOpen h
  rw [noetherianSpace_iff_isCompact]
  intro S
  have he : S = ord '' (ord ⁻¹' S) ∪ ({tip} ∩ S) := by
    ext x
    cases x <;> simp
  rw [he]
  exact ((NoetherianSpace.isCompact _).image embedding.continuous).union
    ((finite_singleton tip).subset inter_subset_left).isCompact

theorem bound {A : Type*} [Countable A] (r : A → Ray) : ∃ b : Ray, ∀ a, r a ≤ b := by
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range
    (fun a ↦ WithUpper.ofUpper (r a)))
  exact ⟨WithUpper.toUpper b, fun a ↦ hb (mem_range_self a)⟩

theorem higher (b : Ray) : ∃ c : Ray, b < c := by
  obtain ⟨c, hc⟩ := exists_gt (WithUpper.ofUpper b)
  exact ⟨WithUpper.toUpper c, hc⟩

theorem tail_open (b : Ray) : IsOpen (ord '' Iic b)ᶜ := by
  refine ⟨?_, fun _ ↦ ?_⟩
  · rw [preimage_compl, preimage_image_eq _ embedding.injective]
    exact isClosed_Iic.isOpen_compl
  obtain ⟨c, hc⟩ := higher b
  exact ⟨c, fun h ↦ hc.not_ge (embedding.injective.mem_set_image.mp h)⟩

/-- Every nonempty countable intersection of open sets contains an
ordinary final ray. -/
theorem almostP : AlmostPSpace Space := by
  intro S hs hn
  obtain ⟨U, ho, rfl⟩ := hs.eq_iInter_nat
  obtain ⟨x, hx⟩ := hn
  have hit (n : ℕ) : ∃ a, ord a ∈ U n := by
    have hu := mem_iInter.mp hx n
    cases x with
    | ord a => exact ⟨a, hu⟩
    | tip => exact (ho n).2 hu
  choose a ha using hit
  obtain ⟨b, hb⟩ := bound a
  obtain ⟨c, hc⟩ := higher b
  refine ⟨ord c, interior_maximal ?_ (embedding.isOpenMap (Ioi b) isOpen_Ioi)
    (mem_image_of_mem _ hc)⟩
  rintro _ ⟨y, hy, rfl⟩
  exact mem_iInter.mpr fun n ↦
    IsUpper.isUpperSet_of_isOpen (ho n).1 ((hb n).trans (le_of_lt hy)) (ha n)

end TopologyByExample.OrdinalTip
