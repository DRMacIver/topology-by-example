/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplementEscape
public import TopologyByExample.Theorems.ConcentratedSelection
public import TopologyByExample.Theorems.SelectionImages

/-!
# The Menger/non-Hurewicz construction when b equals d

The bounding-scale recursion applied to dominating targets produces a
dominating increasing scale under b=d. Each stage gives complementary
infinite supports whose enumerations escape that stage. The selected supports
with all finite supports are d-concentrated, but their complement enumeration
has unbounded continuous image. Thus the space has S1(Gamma,O), is Menger,
and fails the Hurewicz property, with exact cardinality d.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.CardinalCharacteristics

/-- Under b=d, the bounding-scale recursion can dominate all Baire functions. -/
theorem exists_increasing_dominating_scale (hbd : boundingNumber = dominatingNumber) :
    ∃ f : BoundingIndex → ℕ → ℕ, (∀ a, StrictMono (f a)) ∧
      (∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) ∧ IsDominating (range f) := by
  obtain ⟨D, hD, hc⟩ := exists_dominating_cardinal_eq
  let E : BoundingIndex ≃ D := Classical.choice (Cardinal.eq.mp
    (cardinal_boundingIndex.trans (hbd.trans hc.symm)))
  let d (a : BoundingIndex) := (E a).val
  refine ⟨BoundingScale.family d, BoundingScale.strictMono_family d,
    fun _ _ hab ↦ BoundingScale.eventually_lt_family d hab, ?_⟩
  intro g
  obtain ⟨h, hh, hgh⟩ := hD g
  obtain ⟨a, ha⟩ := E.surjective ⟨h, hh⟩
  have he : d a = h := congrArg Subtype.val ha
  refine ⟨BoundingScale.family d a, mem_range_self a, ?_⟩
  rw [← he] at hgh
  exact hgh.trans (Eventually.of_forall (BoundingScale.le_family d a))

end TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics SelectionPrinciples

/-- The actual alternating-interval supports, with every finite support adjoined. -/
def escapedScaleSet (f : BoundingIndex → ℕ → ℕ) : Set (ℕ → Bool) :=
  finiteSupport ∪ range (fun a ↦ ComplementEscape.code (f a))

/-- Every point of this space has infinite complementary support. -/
theorem complement_infinite_escapedScaleSet (f : BoundingIndex → ℕ → ℕ)
    (x : escapedScaleSet f) : bitComplement x.val ∈ infiniteSupport := by
  rcases x.property with hfin | ⟨a, ha⟩
  · change (support (bitComplement x.val)).Infinite
    rw [support_bitComplement]
    exact hfin.infinite_compl
  · rw [← ha]
    exact ComplementEscape.complement_code_infiniteSupport (f a)

/-- Increasing enumeration of complements defines the obstruction map. -/
def complementEnumeration (f : BoundingIndex → ℕ → ℕ) (x : escapedScaleSet f) : ℕ → ℕ :=
  supportEnum ⟨bitComplement x.val, complement_infinite_escapedScaleSet f x⟩

/-- The obstruction map is continuous into Baire space. -/
theorem continuous_complementEnumeration (f : BoundingIndex → ℕ → ℕ) :
    Continuous (complementEnumeration f) := by
  apply continuous_supportEnum.comp
  exact (continuous_bitComplement.comp continuous_subtypeVal).subtype_mk _

/-- Domination by the original scale forces unboundedness of the complement image. -/
theorem unbounded_complementEnumeration (f : BoundingIndex → ℕ → ℕ)
    (hd : IsDominating (range f)) : IsUnbounded (range (complementEnumeration f)) := by
  rintro ⟨g, hg⟩
  obtain ⟨_, ⟨a, rfl⟩, hga⟩ := hd g
  let x : escapedScaleSet f := ⟨ComplementEscape.code (f a), Or.inr (mem_range_self a)⟩
  exact ComplementEscape.complement_code_not_eventually_le (f a)
    ((hg _ (mem_range_self x)).trans hga)

/-- The unbounded continuous complement image rules out the Hurewicz property. -/
theorem not_hurewicz_escapedScaleSet (f : BoundingIndex → ℕ → ℕ)
    (hd : IsDominating (range f)) : ¬Hurewicz (escapedScaleSet f) := by
  intro h
  exact unbounded_complementEnumeration f hd
    (h.isEventuallyBounded_range (continuous_complementEnumeration f))

/-- The escaping scale space remains concentrated on its finite-support core. -/
theorem concentrated_escapedScaleSet (f : BoundingIndex → ℕ → ℕ)
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hd : IsDominating (range f)) :
    ConcentratedOn (escapedScaleSet f) finiteSupport boundingNumber := by
  intro U hU hQU
  have hdisj : Disjoint Uᶜ finiteSupport := Set.disjoint_left.mpr fun _ hx hq ↦ hx (hQU hq)
  obtain ⟨g, hg⟩ := exists_bound_of_compact_disjoint_finiteSupport hU.isClosed_compl.isCompact hdisj
  obtain ⟨_, ⟨a, rfl⟩, hga⟩ := hd g
  have hs : escapedScaleSet f \ U ⊆ range (fun b : Iio a ↦ ComplementEscape.code (f b.val)) := by
    rintro x ⟨hx, hxU⟩
    rcases hx with hfin | ⟨b, rfl⟩
    · exact False.elim (hxU (hQU hfin))
    · let z : infiniteSupport :=
        ⟨ComplementEscape.code (f b), ComplementEscape.code_infiniteSupport (f b)⟩
      have hbg : supportEnum z ≤ᶠ[atTop] g := by
        apply Eventually.of_forall
        apply hg _ (strictMono_supportEnum z)
        rwa [rangeCode_supportEnum]
      have hba : b < a := by
        by_contra! hab
        have hab' : f a ≤ᶠ[atTop] f b := by
          rcases hab.eq_or_lt with he | hlt
          · exact Eventually.of_forall fun _ ↦ he ▸ le_rfl
          · exact (hi a b hlt).mono fun _ hn ↦ hn.le
        exact ComplementEscape.code_not_eventually_le (f b) (hbg.trans (hga.trans hab'))
      exact ⟨⟨b, hba⟩, rfl⟩
  exact (mk_le_mk_of_subset hs).trans_lt
    (mk_range_le.trans_lt (cardinal_initial_boundingIndex a))

/-- The escaping support space has exactly b points. -/
theorem cardinal_escapedScaleSet (f : BoundingIndex → ℕ → ℕ)
    (hd : IsDominating (range f)) : #(escapedScaleSet f) = boundingNumber := by
  apply le_antisymm
  · calc
      #(escapedScaleSet f) ≤ #finiteSupport + #(range (fun a ↦ ComplementEscape.code (f a))) :=
        mk_union_le _ _
      _ ≤ ℵ₀ + boundingNumber := add_le_add
        (le_aleph0_iff_set_countable.mpr countable_finiteSupport)
        (mk_range_le.trans cardinal_boundingIndex.le)
      _ = boundingNumber := Cardinal.add_eq_right aleph0_lt_boundingNumber.le
        aleph0_lt_boundingNumber.le
  · exact (unbounded_complementEnumeration f hd).boundingNumber_le.trans mk_range_le

/-- Under b=d, an actual Cantor subspace of size d has S1(Gamma,O) but is not Hurewicz. -/
theorem exists_cantor_menger_not_hurewicz_of_bounding_eq_dominating
    (hbd : boundingNumber = dominatingNumber) :
    ∃ A : Set (ℕ → Bool), #A = dominatingNumber ∧
      SOne (gammaCovers A) (openCovers A) ∧ Menger A ∧ ¬Hurewicz A := by
  obtain ⟨f, _, hi, hd⟩ := exists_increasing_dominating_scale hbd
  have hc : ConcentratedOn (escapedScaleSet f) finiteSupport dominatingNumber :=
    hbd ▸ concentrated_escapedScaleSet f hi hd
  have hs := sOne_gamma_open_of_concentrated hc countable_finiteSupport
    finiteSupport_nonempty (show finiteSupport ⊆ escapedScaleSet f from subset_union_left)
  exact ⟨escapedScaleSet f, (cardinal_escapedScaleSet f hd).trans hbd,
    hs, menger_of_sOne_gamma_open hs, not_hurewicz_escapedScaleSet f hd⟩

end TopologyByExample.ScaleSets
