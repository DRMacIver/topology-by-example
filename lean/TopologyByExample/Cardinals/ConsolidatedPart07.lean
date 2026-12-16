/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Antichain
public import Mathlib.Order.ConditionallyCompleteLattice.Finset
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Covering.Quotient
public import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.Topology.Order.IsLUB
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.ConsolidatedPart01
public import TopologyByExample.Cardinals.ConsolidatedPart02
public import TopologyByExample.Cardinals.ConsolidatedPart06
public import TopologyByExample.Cardinals.Inequalities
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
public import TopologyByExample.Spaces.CWComplexes.Bundle06
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.RealAndMetric.Bundle13
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle05
import all TopologyByExample.Spaces.CofiniteAndFilter.Bundle05
public import TopologyByExample.Spaces.SetTheoretic.Bundle04
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Spaces.RealAndMetric.Bundle09
public import TopologyByExample.Spaces.General.Bundle20
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle04
public import TopologyByExample.Spaces.RealAndMetric.Bundle11
public import TopologyByExample.Spaces.GroupsAndActions.Bundle05
public import TopologyByExample.Spaces.DomainTheory.Bundle05
import all TopologyByExample.Spaces.DomainTheory.Bundle05
public import TopologyByExample.Spaces.CompactHausdorff.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle11
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle21

/-!
# `TopologyByExample.Cardinals.ConsolidatedPart07`

Consolidated from 29 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Cardinals.StandardFanFalse
section _Consolidated_001

/-!
# Column thresholds at the false apex

A neighbourhood contains a tail in every column of this colour. At a
limit rank, its thresholds must be bounded by the coherent function
on a final segment. Coherence extends this bound to the whole initial
segment with only finitely many exceptions. Conversely such thresholds
give an open neighbourhood by taking the indicated tails and the apex.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology Order

namespace TopologyByExample.Cardinals.Standard.OrdinalFanOrder

open VaughanSpace OrdinalFan OmegaOne

/-- An apex and the column tails specified by a threshold. -/
def tails (g : Poset) : Set OrdinalFan :=
  {x | match x with
    | apex c => c = false
    | grid a n => ∃ h, g.val ⟨a, h⟩ ≤ n}

theorem tails_subset {g h : Poset} : tails h ⊆ tails g ↔ g ≤ h := by
  constructor
  · intro hs j
    obtain ⟨_, he⟩ := hs (show grid j.val (h.val j) ∈ tails h from ⟨j.property, le_rfl⟩)
    exact he
  · rintro hle (⟨a, n⟩ | ⟨c⟩) hx
    · obtain ⟨h, hn⟩ := hx
      exact ⟨h, (hle ⟨a, h⟩).trans hn⟩
    exact hx

theorem isOpen_tails (g : Poset) : IsOpen (tails g) := by
  apply isOpen_coinduced.mpr
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro (⟨a, i⟩ | ⟨a, ha⟩ | ⟨μ, hμ, c⟩) hx
  · obtain ⟨h, _⟩ := (show grid a i ∈ tails g from hx)
    refine (hasBasis_nhds _).mem_of_superset (isIndex_bot _ 0) ?_
    rw [basic_pt_of_not_isSuccLimit h.1]
    exact singleton_subset_iff.mpr hx
  · have h : tipColour a = false := hx
    let j : Column := ⟨a, ha, h⟩
    refine (hasBasis_nhds _).mem_of_superset (isIndex_bot _ (g.val j)) ?_
    rintro _ (rfl | ⟨n, rfl, hn⟩)
    · exact hx
    · exact ⟨j.property, hn⟩
  · change c = false at hx
    subst c
    obtain ⟨b, hb, hm⟩ := exists_lt_forall_le_of_finite hμ.bot_lt
      ((g.property μ).image Subtype.val) (by rintro _ ⟨j, hj, rfl⟩; exact hj.1)
    refine (hasBasis_nhds _).mem_of_superset (show IsIndex _ (b, 0) from Or.inr hb) ?_
    rintro (⟨a, n⟩ | ⟨a, ha⟩ | ⟨a, ha, c⟩) ⟨hl, hu, hc, _⟩
    · obtain ⟨ha, he, hn⟩ := colour_pt_eq_false_iff.mp hc
      let j : Column := ⟨a, ha, he⟩
      have hlt : a < μ := lt_of_le_of_ne hu (fun h ↦ ha (h.symm ▸ hμ))
      refine ⟨j.property, le_trans ?_ hn⟩
      exact not_lt.mp fun h ↦ hl.not_ge (hm a (mem_image_of_mem _
        (show j ∈ exceptions g.val μ from ⟨hlt, h⟩)))
    · exact hc
    · exact hc

private theorem finite_below (g : Column → ℕ) {b μ : OmegaOne} (h : b < μ)
    (hf : (exceptions g b).Finite) :
    {j : Column | j.val < b ∧ coherentSeq μ j.val < g j}.Finite := by
  refine (hf.union (smallChanges h)).subset fun j hj ↦ ?_
  by_cases he : coherentSeq μ j.val = coherentSeq b j.val
  · exact Or.inl ⟨hj.1, he ▸ hj.2⟩
  exact Or.inr ⟨hj.1, he⟩

private theorem finite_exceptions (g : Column → ℕ)
    (h : ∀ μ, IsSuccLimit μ → ∃ b < μ, ∃ n : ℕ,
      ∀ j : Column, b < j.val → j.val < μ → g j ≤ max n (coherentSeq μ j.val))
    (μ : OmegaOne) : (exceptions g μ).Finite := by
  induction μ using (wellFounded_lt : WellFounded (fun a b : OmegaOne ↦ a < b)).induction with
  | h μ ih =>
    rcases isMin_or_mem_range_succ_or_isSuccLimit μ with hm | ⟨b, rfl⟩ | hμ
    · exact finite_empty.subset fun _ hj ↦ (hm.not_lt hj.1).elim
    · have hf := finite_below g (lt_succ b) (ih b (lt_succ b))
      have ha : {j : Column | j.val = b}.Finite :=
        (finite_singleton b).preimage Subtype.val_injective.injOn
      refine (hf.union ha).subset fun j hj ↦ ?_
      rcases (le_of_lt_succ hj.1).eq_or_lt with he | hl
      · exact Or.inr he
      · exact Or.inl ⟨hl, hj.2⟩
    obtain ⟨b, hb, n, hn⟩ := h μ hμ
    have hl := hμ.succ_lt hb
    have hf := finite_below g hl (ih _ hl)
    have ha : {j : Column | j.val < μ ∧ coherentSeq μ j.val ≤ n}.Finite :=
      (finite_coherentSeq_le μ n).preimage Subtype.val_injective.injOn
    refine (hf.union ha).subset fun j hj ↦ ?_
    rcases lt_or_ge j.val (succ b) with h' | h'
    · exact Or.inl ⟨h', hj.2⟩
    have hle := hn j ((lt_succ b).trans_le h') hj.1
    have hgt := hj.2
    exact Or.inr ⟨hj.1, by omega⟩

theorem exists_tails_subset {U : Set OrdinalFan} (hu : IsOpen U) (hx : apex false ∈ U) :
    ∃ g : Poset, tails g ⊆ U := by
  have ho := hu.preimage continuous_collapse
  have hex (j : Column) : ∃ n, ∀ i ≥ n, grid j.val i ∈ U := by
    have h : tip j.val j.property.1 ∈ collapse ⁻¹' U := by
      simpa only [mem_preimage, collapse, j.property.2] using hx
    obtain ⟨k, _, hs⟩ := (hasBasis_nhds _).mem_iff.mp (ho.mem_nhds h)
    exact ⟨k.2, fun i hi ↦ hs (show pt j.val i ∈ basic (tip j.val j.property.1) k from
      Or.inr ⟨i, rfl, hi⟩)⟩
  classical
  let g (j : Column) := Nat.find (hex j)
  have hf (μ : OmegaOne) : (exceptions g μ).Finite := by
    refine finite_exceptions g ?_ μ
    intro a ha
    have h : top a ha false ∈ collapse ⁻¹' U := hx
    obtain ⟨k, hk, hs⟩ := (hasBasis_nhds _).mem_iff.mp (ho.mem_nhds h)
    refine ⟨k.1, hk.lt ha, k.2, fun j hl hu ↦ Nat.find_min' (hex j) ?_⟩
    intro i hi
    exact hs (show pt j.val i ∈ basic (top a ha false) k from
      ⟨hl, hu.le, colour_pt_eq_false_iff.mpr
        ⟨j.property.1, j.property.2, (le_max_right _ _).trans hi⟩, (le_max_left _ _).trans hi⟩)
  refine ⟨⟨g, hf⟩, ?_⟩
  rintro (⟨a, i⟩ | ⟨c⟩) hy
  · obtain ⟨h, hn⟩ := hy
    exact Nat.find_spec (hex ⟨a, h⟩) i hn
  · change c = false at hy
    exact hy.symm ▸ hx

/-- Taking a cofinal family of thresholds gives a local base and conversely. -/
theorem localCharacter_false : localCharacter OrdinalFan (apex false) = Order.cof Poset := by
  apply le_antisymm
  · obtain ⟨S, hs, he⟩ := Order.exists_cof_eq Poset
    refine (localCharacter_le_of_basis (B := tails '' S) ?_ ?_).trans
      (mk_image_le.trans_eq he)
    · rintro _ ⟨g, _, rfl⟩
      exact ⟨isOpen_tails g, rfl⟩
    intro U hu hx
    obtain ⟨g, hg⟩ := exists_tails_subset hu hx
    obtain ⟨t, ht, hgt⟩ := hs g
    exact ⟨tails t, mem_image_of_mem _ ht, (tails_subset.mpr hgt).trans hg⟩
  obtain ⟨B, ho, hr, hb⟩ := exists_nhds_basis_mk_eq_localCharacter (apex false)
  choose f hf using fun b : B ↦
    exists_tails_subset (ho _ b.property).1 (ho _ b.property).2
  refine (Order.cof_le (s := range f) ?_).trans (mk_range_le.trans_eq hb)
  intro g
  obtain ⟨b, h, hs⟩ := hr _ (isOpen_tails g) rfl
  exact ⟨_, mem_range_self (⟨b, h⟩ : B), tails_subset.mp ((hf ⟨b, h⟩).trans hs)⟩

assert_standard_axioms localCharacter_false

end TopologyByExample.Cardinals.Standard.OrdinalFanOrder

end

end _Consolidated_001

-- Source: TopologyByExample.Cardinals.StandardFanModels
section _Consolidated_002

/-!
# Varying the enumerations in the ordinal fan

Leave the enumerations of the countable initial segments as parameters.
The recursion uses the first term reaching the target ordinal, with a
zero boundary value when the target has already been reached. This gives
a statement about possible cofinalities without fixing a choice function.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Order

namespace TopologyByExample.Cardinals.Standard

namespace OrdinalFanOrder

open OmegaOne

/-- The conditions on an enumeration and the corresponding walk function.
For each nonzero μ the enumeration may repeat terms. -/
def Presentation (e : OmegaOne → ℕ → OmegaOne) (f : OmegaOne → OmegaOne → ℕ) : Prop :=
  (∀ n, e ⊥ n = ⊥) ∧
  (∀ μ, ⊥ < μ → range (e μ) = Iio μ) ∧
  (∀ μ a, μ ≤ a → f μ a = 0) ∧
  (∀ μ a, a < μ → ∃ j : ℕ, a ≤ e μ j ∧ (∀ i < j, e μ i < a) ∧
    f μ a = max j (f (e μ j) a))

/-- The pointwise order on thresholds for the specified walk function. -/
abbrev PosetFor (f : OmegaOne → OmegaOne → ℕ) :=
  {g : Column → ℕ // ∀ μ : OmegaOne, {j : Column | j.val < μ ∧ f μ j.val < g j}.Finite}

/-- The enumerations in the definition of the space satisfy the presentation. -/
theorem presentation_enumIio : Presentation enumIio coherentSeq := by
  classical
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro n
    simp [enumIio]
  · intro μ hμ
    exact Subset.antisymm (range_subset_iff.mpr fun n ↦ enumIio_lt ⟨⊥, hμ⟩ n)
      (fun _ h ↦ exists_enumIio_eq h)
  · intro μ a h
    rw [coherentSeq, WellFounded.fix_eq, dite_eq_right h.not_gt]
  · intro μ a ha
    refine ⟨enumIdx μ a, le_enumIio_enumIdx ha, ?_, coherentSeq_of_lt ha⟩
    exact fun _ h ↦ lt_of_not_ge fun he ↦ h.not_ge (enumIdx_le he)

end OrdinalFanOrder

open OrdinalFanOrder OmegaOne

/-- Some enumeration of each countable initial segment gives this cofinality. -/
def AdmitsOrdinalFanCof (κ : Cardinal.{0}) : Prop :=
  ∃ (e : OmegaOne → ℕ → OmegaOne) (f : OmegaOne → OmegaOne → ℕ),
    Presentation e f ∧ Order.cof (PosetFor f) = κ

/-- The particular choices defining the ordinal fan give its threshold cofinality. -/
theorem admits_ordinalFanCof : AdmitsOrdinalFanCof ordinalFanCof :=
  ⟨enumIio, coherentSeq, presentation_enumIio, ordinalFanCof_eq.symm⟩

assert_standard_axioms admits_ordinalFanCof

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_002

-- Source: TopologyByExample.Cardinals.StandardOnePoint
section _Consolidated_003

/-!
# Character at the added point

A closed compact subset determines its corresponding neighbourhood of
infinity. When the collection of these sets is countable, the added point
does not increase the character. This includes countable anticompact
spaces and the cofinite topology on a countable set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open _root_.OnePoint

variable {X : Type u} [TopologicalSpace X]

/-- Local bases restrict along the open embedding into the one-point compactification. -/
theorem character_le_onePoint (X : Type u) [TopologicalSpace X] :
    character X ≤ character (OnePoint X) := by
  rw [character_le_iff (aleph0_le_character _)]
  intro x
  obtain ⟨B, ho, hr, hb⟩ := (character_le_iff
    (X := OnePoint X) (aleph0_le_character _)).mp le_rfl x
  refine ⟨Set.preimage OnePoint.some '' B, ?_, ?_, mk_image_le.trans hb⟩
  · rintro _ ⟨b, hB, rfl⟩
    exact ⟨(ho _ hB).1.preimage OnePoint.continuous_coe, (ho _ hB).2⟩
  intro U hu hx
  obtain ⟨b, hB, hs⟩ := hr _ (OnePoint.isOpen_image_coe.mpr hu) (mem_image_of_mem _ hx)
  exact ⟨_, mem_image_of_mem _ hB, fun _ h ↦ OnePoint.coe_injective.mem_set_image.mp (hs h)⟩

/-- Countably many closed compact sets suffice to preserve floored character. -/
theorem character_onePoint (hc : {s : Set X | IsClosed s ∧ IsCompact s}.Countable) :
    character (OnePoint X) = character X := by
  refine le_antisymm ?_ (character_le_onePoint X)
  rw [character_le_iff (aleph0_le_character _)]
  intro x
  cases x with
  | coe x =>
    obtain ⟨B, ho, hr, hb⟩ := (character_le_iff (X := X) (aleph0_le_character _)).mp le_rfl x
    refine ⟨Set.image OnePoint.some '' B, ?_, ?_, mk_image_le.trans hb⟩
    · rintro _ ⟨b, hB, rfl⟩
      exact ⟨OnePoint.isOpen_image_coe.mpr (ho _ hB).1, mem_image_of_mem _ (ho _ hB).2⟩
    intro U hu hx
    obtain ⟨b, hB, hs⟩ := hr _ (hu.preimage OnePoint.continuous_coe) hx
    exact ⟨_, mem_image_of_mem _ hB, image_subset_iff.mpr hs⟩
  | infty =>
    let F (s : Set X) := (OnePoint.some '' s)ᶜ
    refine ⟨F '' {s : Set X | IsClosed s ∧ IsCompact s}, ?_, ?_,
      (le_aleph0_iff_set_countable.mpr (hc.image F)).trans (aleph0_le_character X)⟩
    · rintro _ ⟨s, hs, rfl⟩
      exact ⟨OnePoint.isOpen_compl_image_coe.mpr hs, OnePoint.infty_notMem_image_coe⟩
    intro U hu hx
    refine ⟨F (OnePoint.some ⁻¹' U)ᶜ, mem_image_of_mem F
      ((OnePoint.isOpen_iff_of_mem hx).mp hu), fun z hz ↦ ?_⟩
    cases z with
    | infty => exact hx
    | coe y => exact by_contra fun hn ↦ hz (mem_image_of_mem _ hn)

/-- Character is preserved over any countable space with only finite compact sets. -/
theorem character_onePoint_of_finite_compacts [Countable X]
    (hf : ∀ s : Set X, IsCompact s → s.Finite) : character (OnePoint X) = character X :=
  character_onePoint (Set.Countable.ofPred_finite.mono fun s h ↦ hf s h.2)

theorem opc_cofinite_character : character (OnePoint (CofiniteTopology ℕ)) = ℵ₀ := by
  refine (character_onePoint ?_).trans (character_eq_aleph0_iff.mpr inferInstance)
  refine (Set.Countable.ofPred_finite.insert Set.univ).mono ?_
  intro s h
  rcases CofiniteTopology.isOpen_iff'.mp h.1.isOpen_compl with he | hf
  · exact Or.inl (compl_empty_iff.mp he)
  exact Or.inr (by simpa using hf)

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_003

-- Source: TopologyByExample.Cardinals.StandardArens
section _Consolidated_004

/-!
# The dominating number as the character of Arens–Fort

A neighbourhood of the exceptional point contains a tail of every
sufficiently late column. The lengths of the deleted initial segments
can be chosen from a dominating family, after moving past finitely many
more columns. Conversely any local basis gives a dominating family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open ArensFort CardinalCharacteristics Filter

private def tailSet (i : ℕ) (f : ℕ → ℕ) : Set ArensFort :=
  {x | x = basePoint ∨ i ≤ (equivProd x).1 ∧ f (equivProd x).1 ≤ (equivProd x).2}

private theorem tailSet_open (i : ℕ) (f : ℕ → ℕ) : IsOpen (tailSet i f) := by
  apply ArensFort.isOpen_iff.mpr
  intro _
  rw [Nat.cofinite_eq_atTop]
  exact (eventually_ge_atTop i).mono fun m hm ↦
    (eventually_ge_atTop (f m)).mono fun _ hn ↦ Or.inr ⟨hm, hn⟩

private theorem tailSet_subset {U : Set ArensFort} (ho : IsOpen U) (hx : basePoint ∈ U) :
    ∃ (i : ℕ) (f : ℕ → ℕ), tailSet i f ⊆ U := by
  have hh := ArensFort.isOpen_iff.mp ho hx
  rw [Nat.cofinite_eq_atTop] at hh
  obtain ⟨i, hi⟩ := eventually_atTop.1 hh
  choose! f hf using fun m hm ↦ eventually_atTop.1 (hi m hm)
  refine ⟨i, f, fun x h ↦ ?_⟩
  rcases h with rfl | ⟨hm, hn⟩
  · exact hx
  exact hf _ hm _ hn

private theorem tailSet_mono {i j : ℕ} {f g : ℕ → ℕ} (hs : tailSet i f ⊆ tailSet j g) :
    g ≤ᶠ[atTop] f := by
  filter_upwards [eventually_ge_atTop i, eventually_gt_atTop 0] with m hm hp
  have h : equivProd.symm (m, f m) ∈ tailSet i f := Or.inr ⟨hm, le_rfl⟩
  rcases hs h with he | he
  · exact (hp.ne' (congrArg Prod.fst (equivProd.symm.injective he))).elim
  exact he.2

private theorem dominating_le_character : dominatingNumber ≤ character ArensFort := by
  obtain ⟨B, ho, hr, hb⟩ := (character_le_iff (X := ArensFort)
    (aleph0_le_character _)).mp le_rfl basePoint
  choose i f hf using fun b : B ↦ tailSet_subset (ho _ b.property).1 (ho _ b.property).2
  refine le_trans (b := #(range f)) (IsDominating.dominatingNumber_le ?_) (mk_range_le.trans hb)
  intro g
  obtain ⟨b, hB, hs⟩ := hr _ (tailSet_open 0 g) (Or.inl rfl)
  exact ⟨_, mem_range_self ⟨b, hB⟩, tailSet_mono ((hf ⟨b, hB⟩).trans hs)⟩

private theorem character_le_dominating : character ArensFort ≤ dominatingNumber := by
  have hk := aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber
  rw [character_le_iff hk]
  intro x
  by_cases he : x = basePoint
  · subst x
    obtain ⟨F, hd, hm⟩ := exists_dominating_cardinal_eq
    let b (p : ℕ × F) := tailSet p.1 p.2.val
    refine ⟨range b, ?_, ?_, mk_range_le.trans ?_⟩
    · rintro _ ⟨p, rfl⟩
      exact ⟨tailSet_open _ _, Or.inl rfl⟩
    · intro U ho hx
      obtain ⟨i, f, hs⟩ := tailSet_subset ho hx
      obtain ⟨g, hg, h⟩ := hd f
      obtain ⟨j, hj⟩ := eventually_atTop.1 h
      refine ⟨_, mem_range_self (max i j, ⟨g, hg⟩), fun y hy ↦ hs ?_⟩
      rcases hy with rfl | ⟨hm, hn⟩
      · exact Or.inl rfl
      exact Or.inr ⟨(le_max_left i j).trans hm, (hj _ ((le_max_right i j).trans hm)).trans hn⟩
    rw [mk_prod, lift_id, lift_id, mk_nat, hm, aleph0_mul_eq hk]
  exact ⟨{{x}}, by simpa using isOpen_singleton_of_ne he,
    fun _ _ hx ↦ ⟨_, mem_singleton _, singleton_subset_iff.mpr hx⟩,
    (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans hk⟩

theorem arensFort_character : character ArensFort = dominatingNumber :=
  le_antisymm character_le_dominating dominating_le_character

theorem opc_arensFort_character : character (OnePoint ArensFort) = dominatingNumber :=
  (character_onePoint_of_finite_compacts fun _ ↦ ArensFort.finite_of_isCompact).trans
    arensFort_character

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_004

-- Source: TopologyByExample.Cardinals.StandardCountRationals
section _Consolidated_005

/-!
# Character of the one-point compactification of the rationals

At infinity local bases correspond to cofinal families of compact
subsets. For the lower bound choose rational sequences approaching
irrational points near zero. Any compact subset misses each sequence
eventually, but can be required to contain one given term of each.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open CardinalCharacteristics Filter CompactCodes

/-- The original character and compact cofinality together determine character
after adjoining a point at infinity to a Hausdorff space. -/
theorem character_onePoint_eq_max_cof (X : Type) [TopologicalSpace X] [T2Space X] :
    character (OnePoint X) = max (character X) (Order.cof {s : Set X // IsCompact s}) := by
  let κ := max (character X) (Order.cof {s : Set X // IsCompact s})
  have hk : ℵ₀ ≤ κ := (aleph0_le_character _).trans (le_max_left _ _)
  refine le_antisymm ((character_le_iff hk).mpr ?_) (max_le (character_le_onePoint _) ?_)
  · intro x
    cases x with
    | coe y =>
      obtain ⟨B, ho, hr, hb⟩ := (character_le_iff hk).mp (le_max_left _ _) y
      refine ⟨Set.image OnePoint.some '' B, ?_, ?_, mk_image_le.trans hb⟩
      · rintro _ ⟨b, hB, rfl⟩
        exact ⟨OnePoint.isOpen_image_coe.mpr (ho _ hB).1, mem_image_of_mem _ (ho _ hB).2⟩
      intro U hu hx
      obtain ⟨b, hB, hs⟩ := hr _ (hu.preimage OnePoint.continuous_coe) hx
      exact ⟨_, mem_image_of_mem _ hB, image_subset_iff.mpr hs⟩
    | infty =>
      obtain ⟨F, hf, hc⟩ := Order.exists_cof_eq {s : Set X // IsCompact s}
      let V (s : {s : Set X // IsCompact s}) := (OnePoint.some '' s.val)ᶜ
      refine ⟨V '' F, ?_, ?_, mk_image_le.trans (hc.trans_le (le_max_right _ _))⟩
      · rintro _ ⟨s, -, rfl⟩
        exact ⟨OnePoint.isOpen_compl_image_coe.mpr ⟨s.property.isClosed, s.property⟩,
          OnePoint.infty_notMem_image_coe⟩
      intro U hu hx
      obtain ⟨s, hs, h⟩ := hf ⟨(OnePoint.some ⁻¹' U)ᶜ, ((OnePoint.isOpen_iff_of_mem hx).mp hu).2⟩
      refine ⟨_, mem_image_of_mem _ hs, fun z hz ↦ ?_⟩
      cases z with
      | infty => exact hx
      | coe y => exact by_contra fun hn ↦ hz (mem_image_of_mem _ (h hn))
  obtain ⟨B, ho, hr, hb⟩ := (character_le_iff (aleph0_le_character (OnePoint X))).mp
    le_rfl OnePoint.infty
  let f (b : B) : {s : Set X // IsCompact s} :=
    ⟨(OnePoint.some ⁻¹' b.val)ᶜ, (OnePoint.isOpen_iff_of_mem
      (ho _ b.property).2 |>.mp (ho _ b.property).1).2⟩
  refine le_trans (b := #(range f)) (Order.cof_le ?_) (mk_range_le.trans hb)
  intro s
  obtain ⟨b, hB, hs⟩ := hr _ (OnePoint.isOpen_compl_image_coe.mpr
    ⟨s.property.isClosed, s.property⟩) OnePoint.infty_notMem_image_coe
  exact ⟨_, mem_range_self ⟨b, hB⟩, fun y hy hu ↦ hs hu (mem_image_of_mem _ hy)⟩

private theorem rational_array :
    ∃ q : ℕ → ℕ → ℚ, (∀ g : ℕ → ℕ, Tendsto (fun n ↦ q n (g n)) atTop (𝓝 0)) ∧
      ∀ K : Set ℚ, IsCompact K → ∀ n, ∀ᶠ j in atTop, q n j ∉ K := by
  choose z hi hz hu using fun n ↦ exists_irrational_btwn (radius_pos n)
  choose q hlo hhi using fun n j ↦ exists_rat_btwn
    (max_lt (hz n) (sub_lt_self (z n) (radius_pos j)))
  have hr : Tendsto radius atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  refine ⟨q, ?_, ?_⟩
  · intro g
    rw [Rat.isEmbedding_coe_real.tendsto_nhds_iff, Rat.cast_zero]
    exact squeeze_zero (fun n ↦ (le_max_left _ _).trans (hlo n (g n)).le)
      (fun n ↦ (hhi n (g n)).le.trans (hu n).le) hr
  intro K hk n
  have ht : Tendsto (fun j ↦ (q n j : ℝ)) atTop (𝓝 (z n)) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le
      (show Tendsto (fun j ↦ z n - radius j) atTop (𝓝 (z n)) by
        simpa using tendsto_const_nhds (x := z n) |>.sub hr)
      tendsto_const_nhds (fun j ↦ (le_max_right _ _).trans (hlo n j).le)
        (fun j ↦ (hhi n j).le)
  have hn : z n ∉ ((↑) : ℚ → ℝ) '' K := fun h ↦ hi n (image_subset_range _ _ h)
  have hc := (hk.image Rat.continuous_coe_real).isClosed.isOpen_compl.mem_nhds hn
  exact (ht.eventually hc).mono fun j h hq ↦ h (mem_image_of_mem _ hq)

theorem cof_compacts_rationals :
    Order.cof {K : Set ℚ // IsCompact K} = dominatingNumber := by
  refine le_antisymm (cof_compacts_le_dominating _) (Order.le_cof_iff.mpr ?_)
  intro F hF
  obtain ⟨q, hq, he⟩ := rational_array
  choose f hf using fun a : F ↦ fun n ↦ eventually_atTop.mp (he a.val.val a.val.property n)
  refine le_trans (b := #(range f)) (IsDominating.dominatingNumber_le ?_) mk_range_le
  intro g
  obtain ⟨K, hK, hs⟩ := hF ⟨_, (hq g).isCompact_insert_range⟩
  let a : F := ⟨K, hK⟩
  exact ⟨_, mem_range_self a, Eventually.of_forall fun n ↦ le_of_not_ge fun hn ↦
    hf a n _ hn (hs (Or.inr (mem_range_self n)))⟩

theorem opc_rationals_character : character (OnePoint ℚ) = dominatingNumber := by
  rw [character_onePoint_eq_max_cof, cof_compacts_rationals,
    character_eq_aleph0_iff.mpr inferInstance]
  exact max_eq_right (aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber)

theorem opc_rationals_square_character :
    character (OnePoint ℚ × OnePoint ℚ) = dominatingNumber := by
  rw [character_prod, opc_rationals_character, max_self]

assert_standard_axioms cof_compacts_rationals
assert_standard_axioms opc_rationals_square_character

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_005

-- Source: TopologyByExample.Cardinals.StandardPixleyRoy
section _Consolidated_006

/-!
# Independent families and local bases in Pixley–Roy spaces

Each finite membership pattern in an independent family can be realised on
a set of full cardinality, by repeating each point of an independent example.
Local bases in the Pixley–Roy hyperspace are assembled from those at finitely
many points. At singleton sets this estimate is exact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals

universe u

/-- On any infinite set there are as many independent subsets as its power
set, with every finite prescription realised by a set of full cardinality. -/
theorem exists_independent_family (X : Type u) [Infinite X] :
    ∃ f : Set X → Set X, Function.Injective f ∧
      ∀ P N : Finset (Set X), Disjoint P N →
        #((⋂ s ∈ P, f s) ∩ (⋂ s ∈ N, (f s)ᶜ) : Set X) = #X := by
  obtain ⟨e⟩ : Nonempty ((IndepCarrier X × X) ≃ X) := Cardinal.eq.mp (by
    rw [mk_prod, lift_id, lift_id, mk_indepCarrier, mul_eq_self (aleph0_le_mk X)])
  let f (S : Set X) := (fun x ↦ (e.symm x).1) ⁻¹' indepSet S
  have h (P N : Finset (Set X)) (hd : Disjoint P N) :
      #((⋂ s ∈ P, f s) ∩ (⋂ s ∈ N, (f s)ᶜ) : Set X) = #X := by
    obtain ⟨p, hp, hn⟩ := (indepSet_bool_comb_infinite P N hd).nonempty
    apply le_antisymm (mk_set_le _)
    have hm (x : X) : e (p, x) ∈ (⋂ s ∈ P, f s) ∩ (⋂ s ∈ N, (f s)ᶜ) := by
      simpa only [f, mem_inter_iff, mem_iInter, mem_compl_iff, mem_preimage,
        e.symm_apply_apply] using And.intro hp hn
    exact mk_le_of_injective (f := fun x ↦
      (⟨e (p, x), hm x⟩ : ↥((⋂ s ∈ P, f s) ∩ (⋂ s ∈ N, (f s)ᶜ) : Set X)))
      fun _ _ he ↦ (Prod.mk.inj (e.injective (congrArg Subtype.val he))).2
  refine ⟨f, ?_, h⟩
  intro A B he
  by_contra hn
  have hc := h {A} {B} (Finset.disjoint_singleton.mpr hn)
  apply (aleph0_pos.trans_le (aleph0_le_mk X)).ne
  simpa [he] using hc

/-- Character is preserved under the Pixley–Roy construction on finite sets. -/
theorem PixleyRoy.character_eq (X : Type u) [TopologicalSpace X] :
    character (PixleyRoy X) = character X := by
  classical
  apply le_antisymm
  · have hk := aleph0_le_character X
    rw [character_le_iff hk]
    intro F
    choose B ho hb hc using fun x : F.toFinset ↦
      (character_le_iff hk).mp le_rfl x.val
    let D := ⋃ x, B x
    have hd : #D ≤ character X := (mk_iUnion_le _).trans
      ((mul_le_mul' (mk_le_aleph0.trans hk) (ciSup_le' hc)).trans_eq (mul_eq_self hk))
    let U (S : Finset D) := ⋃ b ∈ S, b.val
    let J := {S : Finset D | (F.toFinset : Set X) ⊆ U S}
    let V (j : J) := interval F.toFinset (U j.val)
    refine ⟨range V, ?_, ?_, mk_range_le.trans ((mk_set_le _).trans
      ((mk_finset_le_max_aleph0 D).trans (max_le hk hd)))⟩
    · rintro _ ⟨j, rfl⟩
      refine ⟨isOpen_interval _ (isOpen_biUnion fun b _ ↦ ?_), Subset.rfl, j.property⟩
      obtain ⟨x, hx⟩ := mem_iUnion.mp b.property
      exact (ho x _ hx).1
    intro W hw hw'
    obtain ⟨T, ht, hT, hs⟩ := PixleyRoy.isOpen_iff.mp hw F hw'
    choose b hB hsub using fun x : F.toFinset ↦ hb x T ht (hT x.property)
    let g (x : F.toFinset) : D := ⟨b x, mem_iUnion.mpr ⟨x, hB x⟩⟩
    let S := F.toFinset.attach.image g
    have hS : S ∈ J := fun x hx ↦ mem_iUnion₂.mpr
      ⟨g ⟨x, hx⟩, Finset.mem_image_of_mem _ (Finset.mem_attach _ _), (ho _ _ (hB ⟨x, hx⟩)).2⟩
    refine ⟨_, mem_range_self (f := V) ⟨S, hS⟩, fun G hG ↦ hs ⟨hG.1, hG.2.trans ?_⟩⟩
    intro x hx
    obtain ⟨c, hc, hx'⟩ := mem_iUnion₂.mp hx
    obtain ⟨z, _, rfl⟩ := Finset.mem_image.mp hc
    exact hsub z hx'
  have hk := aleph0_le_character (PixleyRoy X)
  rw [character_le_iff hk]
  intro x
  obtain ⟨B, ho, hb, hc⟩ := (character_le_iff hk).mp le_rfl (single x)
  choose V hv hx hs using fun b : B ↦
    PixleyRoy.isOpen_iff.mp (ho _ b.property).1 _ (ho _ b.property).2
  refine ⟨range V, ?_, ?_, mk_range_le.trans hc⟩
  · rintro _ ⟨b, rfl⟩
    exact ⟨hv b, hx b (Finset.mem_singleton_self _)⟩
  intro W hw hxw
  obtain ⟨b, hB, hsub⟩ := hb _ (isOpen_interval {x} hw)
    (show single x ∈ _ from ⟨Subset.rfl, by simpa [single] using hxw⟩)
  let j : B := ⟨b, hB⟩
  refine ⟨_, mem_range_self j, ?_⟩
  intro y hy
  have hg : (⟨{x, y}⟩ : PixleyRoy X) ∈ interval (single x).toFinset (V j) := by
    refine ⟨?_, ?_⟩
    · simp [single]
    simp only [Finset.coe_insert, Finset.coe_singleton]
    exact insert_subset (hx j (Finset.mem_singleton_self _)) (singleton_subset_iff.mpr hy)
  exact (hsub (hs j hg)).2 (show y ∈ ({x, y} : Finset X) by simp)

assert_standard_axioms exists_independent_family
assert_standard_axioms PixleyRoy.character_eq

end TopologyByExample.Cardinals

end

end _Consolidated_006

-- Source: TopologyByExample.Cardinals.StandardScaleSizes
section _Consolidated_007

/-!
# Cardinalities of two second-countable scale spaces

The Scott space has countable stages indexed by a set of size 𝔡.
The metric example consists of the finite modifications of an
eventually increasing scale of length ω₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open CardinalCharacteristics ScaleDcpo in
theorem scaleDcpo_size : #ScaleDcpo = dominatingNumber := by
  have hi : #DominatingIndex = dominatingNumber := cardinal_dominatingIndex
  refine le_antisymm ?_ ?_
  · let f (p : DominatingIndex × ℕ) := point p.1 p.2
    have hs : Function.Surjective f := by
      intro x
      obtain ⟨a, n, he⟩ := x.mem
      exact ⟨(a, n), eq_of_val he.symm⟩
    refine (mk_le_of_surjective hs).trans_eq ?_
    rw [mk_prod, lift_id, lift_id, hi, mk_nat, mul_aleph0_eq aleph0_lt_dominatingNumber.le]
  have h : Function.Injective (fun a ↦ point a 0) := by
    intro a b hab
    have he : pt a 0 = pt b 0 := congrArg ScaleDcpo.val hab
    exact (ScaleDcpo.rank he.le).antisymm (ScaleDcpo.rank he.ge)
  exact hi.symm.trans_le (mk_le_of_injective h)

open OpenProblems.Solutions.TbeOp1778 in
theorem fitzpatrickZhou_size :
    #OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric = ℵ₁ := by
  change #Carrier = ℵ₁
  refine le_antisymm ?_ ?_
  · have he : Carrier = ⋃ a, tailClass (scale a) := by
      ext x
      simp [Carrier, tailClass]
    rw [he]
    have hk := aleph0_lt_aleph_one.le
    exact (mk_iUnion_le _).trans ((mul_le_mul' mk_omegaOne.le
      (ciSup_le' fun a ↦ le_aleph0_iff_set_countable.mpr (countable_tailClass (scale a)))).trans_eq
        (mul_aleph0_eq hk))
  have := uncountable_carrier
  exact aleph_one_le_iff.mpr (lt_of_not_ge fun h ↦
    not_countable (le_aleph0_iff_set_countable.mp h).to_subtype)

assert_standard_axioms scaleDcpo_size
assert_standard_axioms fitzpatrickZhou_size

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_007

-- Source: TopologyByExample.Cardinals.StandardSecondCountable
section _Consolidated_008

/-!
# Underlying sets of second-countable examples

The two lines contain copies of the real set. In the upper Vietoris
hyperspace we code subsets of the naturals by compacta consisting of
selected terms of a convergent sequence together with its limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Filter Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals.Standard

private theorem mk_bound (X : Type) [TopologicalSpace X] [T0Space X]
    [SecondCountableTopology X] : #X ≤ 𝔠 := by
  refine (mk_le_card X).trans ((card_le_two_pow_weight X).trans_eq ?_)
  rw [weight_eq_aleph0_iff.mpr (inferInstance : SecondCountableTopology X), two_power_aleph0]

/-- The rational K-topology retains the real carrier. -/
theorem mk_rationalK : #RationalKTopology = 𝔠 :=
  (mk_congr RationalKTopology.toReal).trans mk_real

open LineWithDoubledRationals in
/-- Doubling each rational leaves the size of the line unchanged. -/
theorem mk_doubledRationals : #LineWithDoubledRationals = 𝔠 := by
  have := LineWithDoubledRationals.t1Space
  have := LineWithDoubledRationals.secondCountableTopology
  refine le_antisymm (mk_bound _) (mk_real.ge.trans ?_)
  exact mk_le_of_injective (show Function.LeftInverse coord' lower' from coord'_lower').injective

/-- Compact nonempty subsets of the rationals can code arbitrary sets of naturals. -/
theorem mk_smythRat : #(SmythPowerdomain ℚ) = 𝔠 := by
  classical
  obtain ⟨u, hu, hpos, hlim⟩ := exists_seq_strictAnti_tendsto (0 : ℚ)
  let v (s : Set ℕ) (n : ℕ) := if n ∈ s then u n else 0
  have lim (s : Set ℕ) : Tendsto (v s) atTop (𝓝 0) := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hlim ?_ ?_
    · intro n
      change 0 ≤ v s n
      unfold v
      split <;> simp [le_of_lt (hpos n)]
    · intro n
      unfold v
      split <;> simp [le_of_lt (hpos n)]
  let K (s : Set ℕ) : SmythPowerdomain ℚ :=
    ⟨insert 0 (range (v s)), insert_nonempty _ _, (lim s).isCompact_insert_range,
      SmythPowerdomain.isSaturated_of_t1Space _⟩
  have mem (s : Set ℕ) (n : ℕ) : u n ∈ (K s).val ↔ n ∈ s := by
    change u n ∈ insert 0 (range (v s)) ↔ _
    rw [mem_insert_iff, or_iff_right (hpos n).ne']
    constructor
    · rintro ⟨m, hm⟩
      by_cases h : m ∈ s
      · rw [show v s m = u m from ite_eq_left h] at hm
        exact hu.injective hm ▸ h
      · exact ((hpos n).ne ((show v s m = 0 from ite_eq_right h).symm.trans hm)).elim
    · intro h
      exact ⟨n, ite_eq_left h⟩
  have hi : Function.Injective K := by
    intro s t e
    ext n
    rw [← mem, ← mem t, e]
  have : T0Space (SmythPowerdomain ℚ) := SmythPowerdomain.t0Space
  have : SecondCountableTopology (SmythPowerdomain ℚ) := SmythPowerdomain.secondCountableTopology
  refine le_antisymm (mk_bound _) ?_
  simpa only [mk_set, mk_nat, two_power_aleph0] using mk_le_of_injective hi

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_008

-- Source: TopologyByExample.Cardinals.StandardStoneMatrix
section _Consolidated_009

/-!
# An independent matrix of clopen sets in the natural number remainder

For each length use all maps from binary strings of that length to themselves.
A pair of infinite strings selects those maps taking the first prefix to the
second. In a fixed row distinct columns have only finitely many codes in
common. Finitely many choices in distinct rows admit a common code at every
sufficiently large length.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace Matrix

open Filter StoneCechRemainder

private abbrev Bits := ℕ → Bool
private abbrev Block (n : ℕ) := Fin n → Bool
private abbrev Code := Σ n : ℕ, Block n → Block n

private def initialBits (n : ℕ) (x : Bits) : Block n := fun i ↦ x i.val

private def code : Code → ℕ := (Countable.exists_injective_nat Code).choose

private theorem code_inj : Function.Injective code :=
  (Countable.exists_injective_nat Code).choose_spec

private def entry (x y : Bits) : Set ℕ :=
  code '' {p | p.2 (initialBits p.1 x) = initialBits p.1 y}

private theorem disjoint {x y z : Bits} (h : y ≠ z) :
    Disjoint (basicSet (entry x y)) (basicSet (entry x z)) := by
  obtain ⟨k, hk⟩ := Function.ne_iff.mp h
  apply disjoint_basic_of_finite_inter
  have hf : (⋃ n ∈ Iic k, range (fun f ↦ code ⟨n, f⟩)).Finite :=
    (finite_Iic k).biUnion fun n _ ↦ finite_range _
  apply hf.subset
  rintro _ ⟨⟨⟨n, f⟩, hn, rfl⟩, p, hp, he⟩
  obtain rfl := code_inj he
  have heq : initialBits n y = initialBits n z := Eq.trans (Eq.symm hn) hp
  have hnk : n ≤ k := le_of_not_gt fun hkn ↦ hk (congrFun heq ⟨k, hkn⟩)
  exact mem_iUnion₂.mpr ⟨n, hnk, f, rfl⟩

private theorem intersect {I : Type} (x y : I → Bits) (hx : Function.Injective x)
    (F : Finset I) : (⋂ i ∈ F, basicSet (entry (x i) (y i))).Nonempty := by
  classical
  have he : ∀ᶠ n in atTop, ∀ i j : F, initialBits n (x i) = initialBits n (x j) → i = j := by
    refine eventually_all.mpr fun i ↦ eventually_all.mpr fun j ↦ ?_
    by_cases h : i = j
    · exact Eventually.of_forall fun _ _ ↦ h
    obtain ⟨k, hk⟩ := Function.ne_iff.mp (hx.ne (Subtype.val_injective.ne h))
    exact (eventually_gt_atTop k).mono fun n hn hpre ↦
      (hk (congrFun hpre ⟨k, hn⟩)).elim
  obtain ⟨N, hN⟩ := eventually_atTop.mp he
  let f (k : ℕ) : Block (N + k) → Block (N + k) :=
    Function.extend (fun i : F ↦ initialBits (N + k) (x i))
      (fun i ↦ initialBits (N + k) (y i)) id
  let g := fun k ↦ code ⟨N + k, f k⟩
  have hg : Function.Injective g := fun _ _ h ↦
    Nat.add_left_cancel (congrArg Sigma.fst (code_inj h))
  obtain ⟨u, hu⟩ := basic_nonempty_of_infinite (infinite_range_of_injective hg)
  refine ⟨u, mem_iInter₂.mpr fun i hi ↦ ?_⟩
  apply Filter.mem_of_superset hu
  rintro _ ⟨k, rfl⟩
  refine ⟨⟨N + k, f k⟩, ?_, rfl⟩
  have h : Function.Injective (fun j : F ↦ initialBits (N + k) (x j)) :=
    fun a b ↦ hN _ (Nat.le_add_right _ _) a b
  exact h.extend_apply (fun i ↦ initialBits (N + k) (y i)) id ⟨i, hi⟩

/-- Each row consists of continuum many disjoint clopens. Every transversal
has a common point by compactness. -/
theorem exists_matrix {I : Type} (hi : #I = 𝔠) :
    ∃ U : I → I → Set StoneCechRemainder, (∀ i j, IsOpen (U i j)) ∧
      (∀ i, Pairwise (fun j k ↦ Disjoint (U i j) (U i k))) ∧
      ∀ f : I → I, ∃ x, ∀ i, x ∈ U i (f i) := by
  obtain ⟨e⟩ : Nonempty (I ≃ Bits) := Cardinal.eq.mp (by
    rw [hi, show Bits = (ℕ → Bool) from rfl, mk_arrow, lift_id, lift_id, mk_bool, mk_nat,
      two_power_aleph0])
  refine ⟨fun i j ↦ basicSet (entry (e i) (e j)), fun _ _ ↦ (isClopen_basicSet _).isOpen,
    fun _ _ _ h ↦ disjoint (e.injective.ne h), fun f ↦ ?_⟩
  obtain ⟨x, hx⟩ := CompactSpace.iInter_nonempty (fun i ↦
    (isClopen_basicSet (entry (e i) (e (f i)))).isClosed)
    (intersect e (e ∘ f) e.injective)
  exact ⟨x, mem_iInter.mp hx⟩

assert_standard_axioms exists_matrix

end Matrix

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_009

-- Source: TopologyByExample.Cardinals.StandardTreeModels
section _Consolidated_010

/-!
# Varying the ultrafilters in a countable tree layer

Quantify over witnesses to the same existence theorem used to build the
space. The induced topology of the original layer satisfies this description.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Filter

namespace TopologyByExample.Cardinals.Standard

open Kannan

/-- The π-weight of layer zero can be κ for some choice of incomparable
ultrafilters refining the specified row filter. -/
def AdmitsTreePiWeight (κ : Cardinal.{0}) : Prop :=
  ∃ v : ℕ → Ultrafilter D, (∀ n, (v n : Filter D) ≤ rows) ∧
    (∀ i j, i ≠ j → ∀ g : D → D, (v i).map g ≠ v j) ∧
    ∃ t : TopologicalSpace Node, (∀ A, @IsOpen Node t A ↔
      ∀ x ∈ A, ∀ᶠ d in (v (label (0, x)) : Filter D), d :: x ∈ A) ∧
      @piWeight Node t = κ

/-- The original layer supplies an instance of the parameterised problem. -/
theorem admits_treePiWeight : AdmitsTreePiWeight (piWeight RigidTreeLayer.X) := by
  refine ⟨exists_incomparable.choose, exists_incomparable.choose_spec.1,
    exists_incomparable.choose_spec.2, inferInstanceAs (TopologicalSpace RigidTreeLayer.X),
    fun _ ↦ RigidTreeLayer.isOpen_iff_treeOpen, rfl⟩

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_010

-- Source: TopologyByExample.Cardinals.Subspaces
section _Consolidated_011

/-!
# Subspaces and topological cardinal functions

Spread, hereditary density, hereditary Lindelöf degree and tightness are monotone
under embeddings. Extent is monotone under closed embeddings. In particular all
five are invariant under homeomorphisms. Restricting a network to each subspace
bounds both hereditary density and hereditary Lindelöf degree by network weight.
A dense subset of any subspace has the same closure as that subspace, so hereditary
density bounds tightness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
  {κ : Cardinal.{u}}

/-! ### Spread and extent -/

/-- Every discrete subset has cardinality at most the spread. -/
theorem mk_le_spread {D : Set X} (hd : IsDiscrete D) : #D ≤ spread X := by
  have hb : BddAbove {μ : Cardinal.{u} | ∃ E : Set X, DiscreteTopology E ∧ #E = μ} :=
    ⟨#X, by rintro _ ⟨E, _, rfl⟩; exact mk_set_le E⟩
  exact (le_csSup hb ⟨D, hd.to_subtype, rfl⟩).trans (le_max_right _ _)

/-- An infinite cardinal bounds the spread iff it bounds the sizes of all discrete subsets. -/
theorem spread_le_iff (hκ : ℵ₀ ≤ κ) :
    spread X ≤ κ ↔ ∀ D : Set X, IsDiscrete D → #D ≤ κ := by
  refine ⟨fun h _ hd ↦ (mk_le_spread hd).trans h, fun h ↦ ?_⟩
  refine max_le hκ (csSup_le ⟨0, ∅, inferInstance, by simp⟩ ?_)
  rintro _ ⟨D, hd, rfl⟩
  exact h D (isDiscrete_iff_discreteTopology.mpr hd)

/-- An infinite cardinal lies strictly below the spread iff some discrete set is larger. -/
theorem lt_spread_iff (hκ : ℵ₀ ≤ κ) :
    κ < spread X ↔ ∃ D : Set X, IsDiscrete D ∧ κ < #D := by
  simp only [← not_le, spread_le_iff hκ, not_forall, exists_prop]

/-- Spread is monotone under embeddings. -/
theorem spread_le_of_isEmbedding (hf : IsEmbedding f) : spread X ≤ spread Y := by
  rw [spread_le_iff (aleph0_le_spread Y)]
  intro D hd
  simpa only [mk_image_eq hf.injective] using mk_le_spread (hd.image hf.isInducing)

/-- Spread is invariant under homeomorphisms. -/
theorem spread_homeomorph (e : X ≃ₜ Y) : spread X = spread Y :=
  le_antisymm (spread_le_of_isEmbedding e.isEmbedding)
    (spread_le_of_isEmbedding e.symm.isEmbedding)

/-- Every closed discrete subset has cardinality at most the extent. -/
theorem mk_le_extent {D : Set X} (hc : IsClosed D) (hd : IsDiscrete D) : #D ≤ extent X := by
  have hb : BddAbove {μ : Cardinal.{u} | ∃ E : Set X, IsClosed E ∧ DiscreteTopology E ∧ #E = μ} :=
    ⟨#X, by rintro _ ⟨E, _, _, rfl⟩; exact mk_set_le E⟩
  exact (le_csSup hb ⟨D, hc, hd.to_subtype, rfl⟩).trans (le_max_right _ _)

/-- An infinite cardinal bounds the extent iff it bounds the sizes of all closed discrete sets. -/
theorem extent_le_iff (hκ : ℵ₀ ≤ κ) :
    extent X ≤ κ ↔ ∀ D : Set X, IsClosed D → IsDiscrete D → #D ≤ κ := by
  refine ⟨fun h _ hc hd ↦ (mk_le_extent hc hd).trans h, fun h ↦ ?_⟩
  refine max_le hκ (csSup_le ⟨0, ∅, isClosed_empty, inferInstance, by simp⟩ ?_)
  rintro _ ⟨D, hc, hd, rfl⟩
  exact h D hc (isDiscrete_iff_discreteTopology.mpr hd)

/-- An infinite cardinal lies strictly below the extent iff some closed discrete set is larger. -/
theorem lt_extent_iff (hκ : ℵ₀ ≤ κ) :
    κ < extent X ↔ ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ κ < #D := by
  simp only [← not_le, extent_le_iff hκ, not_forall, exists_prop]

/-- A closed discrete subset of size at least the continuum gives the same bound on extent. -/
theorem continuum_le_extent_of_exists_closed_discrete
    (h : ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D) : 𝔠 ≤ extent X := by
  obtain ⟨D, hc, hd, hD⟩ := h
  exact hD.trans (mk_le_extent hc hd)

/-- Extent is monotone under closed embeddings. -/
theorem extent_le_of_isClosedEmbedding (hf : IsClosedEmbedding f) : extent X ≤ extent Y := by
  rw [extent_le_iff (aleph0_le_extent Y)]
  intro D hc hd
  simpa only [mk_image_eq hf.injective] using
    mk_le_extent (hf.isClosedMap D hc) (hd.image hf.isInducing)

/-- Extent is invariant under homeomorphisms. -/
theorem extent_homeomorph (e : X ≃ₜ Y) : extent X = extent Y :=
  le_antisymm (extent_le_of_isClosedEmbedding e.isClosedEmbedding)
    (extent_le_of_isClosedEmbedding e.symm.isClosedEmbedding)

/-! ### Hereditary invariants and networks -/

/-- An infinite cardinal bounds hereditary density iff it bounds the density of every subspace. -/
theorem hereditaryDensity_le_iff (hκ : ℵ₀ ≤ κ) :
    hereditaryDensity X ≤ κ ↔ ∀ S : Set X, density S ≤ κ := by
  rw [hereditaryDensity, max_le_iff, and_iff_right hκ, ciSup_le_iff bddAbove_of_small]

/-- The density of a subspace is bounded by the hereditary density of the ambient space. -/
theorem density_subspace_le_hereditaryDensity (S : Set X) : density S ≤ hereditaryDensity X :=
  (hereditaryDensity_le_iff (aleph0_le_hereditaryDensity X)).mp le_rfl S

/-- Hereditary density is monotone under embeddings. -/
theorem hereditaryDensity_le_of_isEmbedding (hf : IsEmbedding f) :
    hereditaryDensity X ≤ hereditaryDensity Y := by
  rw [hereditaryDensity_le_iff (aleph0_le_hereditaryDensity Y)]
  intro S
  rw [density_homeomorph (hf.homeomorphImage S)]
  exact density_subspace_le_hereditaryDensity _

/-- Hereditary density is invariant under homeomorphisms. -/
theorem hereditaryDensity_homeomorph (e : X ≃ₜ Y) :
    hereditaryDensity X = hereditaryDensity Y :=
  le_antisymm (hereditaryDensity_le_of_isEmbedding e.isEmbedding)
    (hereditaryDensity_le_of_isEmbedding e.symm.isEmbedding)

/-- An infinite bound on hereditary Lindelöf degree amounts to that bound on every subspace. -/
theorem hereditaryLindelof_le_iff (hκ : ℵ₀ ≤ κ) :
    hereditaryLindelof X ≤ κ ↔ ∀ S : Set X, lindelofDegree S ≤ κ := by
  rw [hereditaryLindelof, max_le_iff, and_iff_right hκ, ciSup_le_iff bddAbove_of_small]

/-- The Lindelöf degree of each subspace is bounded by the hereditary Lindelöf degree. -/
theorem lindelofDegree_subspace_le_hereditaryLindelof (S : Set X) :
    lindelofDegree S ≤ hereditaryLindelof X :=
  (hereditaryLindelof_le_iff (aleph0_le_hereditaryLindelof X)).mp le_rfl S

/-- Hereditary Lindelöf degree is monotone under embeddings. -/
theorem hereditaryLindelof_le_of_isEmbedding (hf : IsEmbedding f) :
    hereditaryLindelof X ≤ hereditaryLindelof Y := by
  rw [hereditaryLindelof_le_iff (aleph0_le_hereditaryLindelof Y)]
  intro S
  rw [lindelofDegree_homeomorph (hf.homeomorphImage S)]
  exact lindelofDegree_subspace_le_hereditaryLindelof _

/-- Hereditary Lindelöf degree is invariant under homeomorphisms. -/
theorem hereditaryLindelof_homeomorph (e : X ≃ₜ Y) :
    hereditaryLindelof X = hereditaryLindelof Y :=
  le_antisymm (hereditaryLindelof_le_of_isEmbedding e.isEmbedding)
    (hereditaryLindelof_le_of_isEmbedding e.symm.isEmbedding)

/-- Pulling back a network along an inducing map gives a network. -/
theorem IsNetwork.preimage {N : Set (Set Y)} (hN : IsNetwork N) (hf : IsInducing f) :
    IsNetwork ((fun V ↦ f ⁻¹' V) '' N) := by
  intro x U hU hx
  obtain ⟨V, hV, rfl⟩ := hf.isOpen_iff.mp hU
  obtain ⟨B, hB, hfx, hBV⟩ := hN (f x) V hV hx
  exact ⟨f ⁻¹' B, mem_image_of_mem _ hB, hfx, preimage_mono hBV⟩

/-- Network weight is monotone under inducing maps. -/
theorem networkWeight_le_of_isInducing (hf : IsInducing f) :
    networkWeight X ≤ networkWeight Y := by
  rw [networkWeight_le_iff (aleph0_le_networkWeight Y)]
  obtain ⟨N, hN, hcard⟩ := exists_network_mk_le_networkWeight Y
  exact ⟨_, hN.preimage hf, mk_image_le.trans hcard⟩

/-- `hd(X) ≤ nw(X)`. -/
theorem hereditaryDensity_le_networkWeight (X : Type u) [TopologicalSpace X] :
    hereditaryDensity X ≤ networkWeight X := by
  rw [hereditaryDensity_le_iff (aleph0_le_networkWeight X)]
  exact fun S ↦ (density_le_networkWeight S).trans (networkWeight_le_of_isInducing .subtypeVal)

/-- `hL(X) ≤ nw(X)`. -/
theorem hereditaryLindelof_le_networkWeight (X : Type u) [TopologicalSpace X] :
    hereditaryLindelof X ≤ networkWeight X := by
  rw [hereditaryLindelof_le_iff (aleph0_le_networkWeight X)]
  exact fun S ↦ (lindelofDegree_le_networkWeight S).trans
    (networkWeight_le_of_isInducing .subtypeVal)

/-! ### Tightness -/

/-- Tightness is monotone under embeddings. -/
theorem tightness_le_of_isEmbedding (hf : IsEmbedding f) : tightness X ≤ tightness Y := by
  rw [tightness_le_iff (aleph0_le_tightness Y)]
  intro A x hx
  rw [hf.closure_eq_preimage_closure_image] at hx
  obtain ⟨B, hB, hcard, hcl⟩ :=
    (tightness_le_iff (aleph0_le_tightness Y)).mp le_rfl (f '' A) (f x) hx
  refine ⟨f ⁻¹' B, ?_, (mk_preimage_of_injective f B hf.injective).trans hcard, ?_⟩
  · exact (preimage_mono hB).trans (preimage_image_eq A hf.injective).subset
  · rw [hf.closure_eq_preimage_closure_image,
      image_preimage_eq_of_subset (hB.trans (image_subset_range f A))]
    exact hcl

/-- Tightness is invariant under homeomorphisms. -/
theorem tightness_homeomorph (e : X ≃ₜ Y) : tightness X = tightness Y :=
  le_antisymm (tightness_le_of_isEmbedding e.isEmbedding)
    (tightness_le_of_isEmbedding e.symm.isEmbedding)

/-- A dense subset of a subspace has the same closure, so `t(X) ≤ hd(X)`. -/
theorem tightness_le_hereditaryDensity (X : Type u) [TopologicalSpace X] :
    tightness X ≤ hereditaryDensity X := by
  rw [tightness_le_iff (aleph0_le_hereditaryDensity X)]
  intro A x hx
  obtain ⟨D, hd, hcard⟩ := exists_dense_mk_le_density A
  refine ⟨Subtype.val '' D, Subtype.coe_image_subset A D,
    mk_image_le.trans (hcard.trans (density_subspace_le_hereditaryDensity A)), ?_⟩
  refine closure_minimal ?_ isClosed_closure hx
  simpa only [Subtype.range_coe] using continuous_subtypeVal.range_subset_closure_image_dense hd

/-- `t(X) ≤ nw(X)`. -/
theorem tightness_le_networkWeight (X : Type u) [TopologicalSpace X] :
    tightness X ≤ networkWeight X :=
  (tightness_le_hereditaryDensity X).trans (hereditaryDensity_le_networkWeight X)

/-- `t(X) ≤ card(X)` with the usual infinite floor. -/
theorem tightness_le_card (X : Type u) [TopologicalSpace X] :
    tightness X ≤ card X :=
  (tightness_le_hereditaryDensity X).trans (hereditaryDensity_le_card X)

end TopologyByExample.Cardinals

end

end _Consolidated_011

-- Source: TopologyByExample.Cardinals.CountableSpread
section _Consolidated_012

/-!
# Countable spread as a cardinal bound

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals

/-- The floored spread is countable iff every discrete subspace is countable. -/
theorem spread_eq_aleph0_iff {X : Type*} [TopologicalSpace X] :
    spread X = ℵ₀ ↔ CountableSpread X := by
  rw [le_antisymm_iff, and_iff_left (aleph0_le_spread X), spread_le_iff le_rfl]
  simp_rw [le_aleph0_iff_set_countable]
  exact ⟨fun h ↦ ⟨h⟩, fun h ↦ h.out⟩

end TopologyByExample.Cardinals

end

end _Consolidated_012

-- Source: TopologyByExample.Cardinals.StandardNovakExtent
section _Consolidated_013

/-!
# Extent and the cofinite extension

The original space embeds as a closed subspace of its cofinite extension.
Conversely the extension is a continuous image of the product of the space
with a compact T₁ factor. This gives equality of extent, including for
corresponding powers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- One lift of each point of a closed discrete set is closed discrete in a T₁ domain. -/
theorem extent_le_of_surjective [T1Space X] {f : X → Y}
    (hf : Continuous f) (hs : Function.Surjective f) : extent Y ≤ extent X := by
  choose g hg using hs
  have hi : Function.Injective g := Function.RightInverse.injective hg
  rw [extent_le_iff (aleph0_le_extent X)]
  intro D hc hd
  have h (E : Set Y) (he : E ⊆ D) : IsClosed (g '' E) := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hx
    have hE := isClosed_of_subset_discrete_closed he hd hc
    by_cases hm : f x ∈ E
    · have hF := isClosed_of_subset_discrete_closed
        ((sdiff_subset (s := E) (t := {f x})).trans he) hd hc
      refine ⟨(f ⁻¹' (E \ {f x})ᶜ) ∩ {g (f x)}ᶜ, ?_,
        (hF.isOpen_compl.preimage hf).inter isClosed_singleton.isOpen_compl,
        fun h ↦ h.2 rfl, fun heq ↦ hx ⟨_, hm, heq.symm⟩⟩
      rintro _ ⟨hu, hn⟩ ⟨y, hy, rfl⟩
      have heq : y = f x := by_contra fun h ↦ hu (by
        rw [hg]
        exact ⟨hy, h⟩)
      exact hn (congrArg g heq)
    refine ⟨f ⁻¹' Eᶜ, ?_, hE.isOpen_compl.preimage hf, hm⟩
    rintro _ hu ⟨y, hy, rfl⟩
    exact hu (by rwa [hg])
  rw [← mk_image_eq (s := D) hi]
  refine mk_le_extent (h D (Subset.refl _)) (isDiscrete_iff_forall_mem_exists_isClosed.mpr ?_)
  intro E he
  have him := image_preimage_eq_of_subset (he.trans (image_subset_range g D))
  refine ⟨E, ?_, inter_eq_left.mpr he⟩
  rw [← him]
  apply h
  rintro y hy
  obtain ⟨z, hz, hz'⟩ := he hy
  exact hi hz' ▸ hz

/-- Projection of a closed discrete set along a compact factor is closed discrete
with finite fibres. -/
theorem extent_prod_compact_le [CompactSpace Y] : extent (X × Y) ≤ extent X := by
  rw [extent_le_iff (aleph0_le_extent X)]
  intro D hc hd
  let E := Prod.fst '' D
  have hE : IsClosed E := isClosedMap_fst_of_compactSpace _ hc
  have he : IsDiscrete E := by
    rw [isDiscrete_iff_forall_mem_exists_isClosed]
    intro A ha
    have hA : IsClosed A := by
      have eq : Prod.fst '' (D ∩ Prod.fst ⁻¹' A) = A := by
        rw [image_inter_preimage, inter_eq_right.mpr ha]
      rw [← eq]
      exact isClosedMap_fst_of_compactSpace _
        (isClosed_of_subset_discrete_closed inter_subset_left hd hc)
    exact ⟨A, hA, inter_eq_left.mpr ha⟩
  let F (e : E) := D ∩ Prod.fst ⁻¹' {e.val}
  have hF (e : E) : (F e).Finite := by
    have hk : IsCompact ((Prod.fst : X × Y → X) ⁻¹' {e.val}) := by
      rw [← prod_univ]
      exact isCompact_singleton.prod isCompact_univ
    exact (hk.inter_left hc).finite (hd.mono inter_subset_left)
  have hs : D ⊆ ⋃ e, F e :=
    fun z hz ↦ mem_iUnion.mpr ⟨⟨_, mem_image_of_mem _ hz⟩, hz, rfl⟩
  have hk := aleph0_le_extent X
  exact (mk_le_mk_of_subset hs).trans ((mk_iUnion_le F).trans
    ((mul_le_mul' (mk_le_extent hE he) (ciSup_le' fun e ↦
      (le_aleph0_iff_set_countable.mpr (hF e).countable).trans hk)).trans_eq (mul_eq_self hk)))

open Spaces.NovakCofiniteExtension

/-- The cofinite extension contains a closed copy of the base. -/
theorem cofiniteExtension_embedding : IsClosedEmbedding (base (X := X)) :=
  closedEmbedding_base

private abbrev K := A ⊕ Unit

private theorem t1K : T1Space K := by
  constructor
  rintro (a|u)
  · rw [← image_singleton]
    exact isClosedMap_inl _ isClosed_singleton
  · rw [← image_singleton]
    exact isClosedMap_inr _ isClosed_singleton

private def extend (z : X × K) : Extension X :=
  Sum.elim extra (fun _ ↦ base z.1) z.2

private theorem extend_continuous : Continuous (extend (X := X)) := by
  have hc := continuous_extra (X := X)
  have he : extend (X := X) = Sum.elim (fun y : X × A ↦ extra y.2)
      (fun y : X × Unit ↦ base y.1) ∘ Homeomorph.prodSumDistrib := by
    funext z
    rcases z with ⟨x, _|_⟩ <;> rfl
  rw [he]
  exact ((hc.comp continuous_snd).sumElim
    (cofiniteExtension_embedding.continuous.comp continuous_fst)).comp
      Homeomorph.prodSumDistrib.continuous

omit [TopologicalSpace X] in
private theorem extend_surjective [Nonempty X] : Function.Surjective (extend (X := X)) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  rintro (y|a)
  · exact ⟨(y, .inr ()), rfl⟩
  · exact ⟨(x, .inl a), rfl⟩

theorem cofiniteExtension_extent_square [Nonempty X] [T1Space X] :
    extent (Extension X × Extension X) = extent (X × X) := by
  refine le_antisymm ?_ (extent_le_of_isClosedEmbedding
    (cofiniteExtension_embedding.prodMap cofiniteExtension_embedding))
  let f := fun z : (X × X) × (K × K) ↦ (extend (z.1.1, z.2.1), extend (z.1.2, z.2.2))
  have hc : Continuous f := (extend_continuous.comp
    (continuous_fst.fst.prodMk continuous_snd.fst)).prodMk
      (extend_continuous.comp (continuous_fst.snd.prodMk continuous_snd.snd))
  have := t1K
  refine (extent_le_of_surjective hc ?_).trans extent_prod_compact_le
  rintro ⟨x, y⟩
  obtain ⟨⟨a, b⟩, ha⟩ := extend_surjective x
  obtain ⟨⟨c, d⟩, hc⟩ := extend_surjective y
  exact ⟨((a, c), (b, d)), Prod.ext ha hc⟩

theorem cofiniteExtension_extent_power [Nonempty X] [T1Space X] (I : Type) :
    extent (I → Extension X) = extent (I → X) := by
  refine le_antisymm ?_ (extent_le_of_isClosedEmbedding
    (IsClosedEmbedding.piMap fun _ : I ↦ cofiniteExtension_embedding))
  let f := fun z : (I → X) × (I → K) ↦ fun i ↦ extend (z.1 i, z.2 i)
  have hc : Continuous f := continuous_pi fun i ↦ extend_continuous.comp
    (((continuous_apply i).comp continuous_fst).prodMk ((continuous_apply i).comp continuous_snd))
  have := t1K
  refine (extent_le_of_surjective hc ?_).trans extent_prod_compact_le
  intro x
  choose y hy using fun i ↦ extend_surjective (x i)
  exact ⟨(fun i ↦ (y i).1, fun i ↦ (y i).2), funext hy⟩

assert_standard_axioms cofiniteExtension_extent_power
assert_standard_axioms cofiniteExtension_extent_square

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_013

-- Source: TopologyByExample.Cardinals.StandardNovakModels
section _Consolidated_014

/-!
# Varying the choices in Novák's construction

Keep the enumeration fixed and allow every legal selection of accumulation
points. The extent of the square and that of the countable power are
considered together for the same selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set

namespace TopologyByExample.Cardinals.Standard

open NovakSpace NovakAccumulation

/-- The allowed point choices, expressed in terms of the full sequence. -/
def NovakSelection (f : NovakRecursion.Index κ → Ultrafilter ℕ) : Prop :=
  Function.Injective f ∧ (∀ a, f a ∈ eligible (enumeration a)) ∧
    Disjoint (range f) (NovakInvolution.extension '' range f)

/-- The extent pair realised by a common legal selection in Novák's construction. -/
def AdmitsNovakExtents (square power : Cardinal.{0}) : Prop :=
  ∃ f, NovakSelection f ∧
    let X := ↥(principals ∪ range f)
    extent (X × X) = square ∧ extent (ℕ → X) = power

/-- The point choices used for Novák's space are legal. -/
theorem novakSelection_chosen : NovakSelection chosen :=
  ⟨NovakRecursion.points_injective κ aleph0_lt_kappa.le NovakInvolution.extension
    (fun a ↦ eligible (enumeration a)) (fun a ↦ (cardinal_eligible (enumeration a)).ge),
    chosen_mem, selected_disjoint_image⟩

/-- In particular the invariants of the specified example constitute one admissible pair. -/
theorem admits_novakExtents :
    AdmitsNovakExtents (extent (Carrier × Carrier)) (extent (ℕ → Carrier)) :=
  ⟨chosen, novakSelection_chosen, rfl, rfl⟩

assert_standard_axioms admits_novakExtents

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_014

-- Source: TopologyByExample.Cardinals.StandardStoneCube
section _Consolidated_015

/-!
# Quotients of a Stone–Čech compactification and Cantor cube lower bounds

A dense map into a compact Hausdorff space extends to a surjection.
In the Cantor cube, finite supports witness the lower bound for tightness
and singleton supports give a discrete subspace of full weight.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Cardinals.Standard

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Spread does not increase under a continuous surjection. -/
theorem spread_le_of_continuous_surjective {f : X → Y} (hf : Continuous f)
    (hs : Function.Surjective f) : spread Y ≤ spread X := by
  choose g hg using hs
  have hinj : Function.Injective g := Function.RightInverse.injective hg
  rw [spread_le_iff (aleph0_le_spread X)]
  intro D hd
  rw [← mk_image_eq (s := D) hinj]
  refine mk_le_spread (isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_)
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨U, ho, hu⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
  refine ⟨f ⁻¹' U, ho.preimage hf, Subset.antisymm ?_ (singleton_subset_iff.mpr
    ⟨?_, mem_image_of_mem _ hx⟩)⟩
  · rintro _ ⟨hy, y, hyD, rfl⟩
    apply congrArg g
    apply mem_singleton_iff.mp
    rw [← hu]
    exact ⟨by simpa [hg] using hy, hyD⟩
  · have h : x ∈ U ∩ D := hu.symm ▸ mem_singleton x
    simpa [hg] using h.1

/-- Tightness does not increase under a closed continuous surjection. -/
theorem tightness_le_of_closed_surjection {f : X → Y} (hf : Continuous f)
    (hc : IsClosedMap f) (hs : Function.Surjective f) : tightness Y ≤ tightness X := by
  rw [tightness_le_iff (aleph0_le_tightness X)]
  intro A y hy
  have hsub : closure A ⊆ f '' closure (f ⁻¹' A) := by
    refine closure_minimal ?_ (hc _ isClosed_closure)
    intro a ha
    obtain ⟨x, rfl⟩ := hs a
    exact ⟨x, subset_closure ha, rfl⟩
  obtain ⟨x, hx, rfl⟩ := hsub hy
  obtain ⟨B, hB, hb, hxB⟩ := (tightness_le_iff
    (X := X) (aleph0_le_tightness X)).mp le_rfl _ _ hx
  exact ⟨f '' B, image_subset_iff.mpr hB, mk_image_le.trans hb,
    image_closure_subset_closure_image hf (mem_image_of_mem _ hxB)⟩

omit [TopologicalSpace X] in
/-- The Stone–Čech compactification maps onto every nonempty compact Hausdorff
space with a dense set of size at most that of the discrete space. -/
theorem exists_surjection_ultrafilter [Nonempty Y] [CompactSpace Y] [T2Space Y]
    (h : density Y ≤ #X) :
    ∃ f : Ultrafilter X → Y, Continuous f ∧ Function.Surjective f := by
  obtain ⟨D, hd, hb⟩ := exists_dense_mk_le_density Y
  have : Nonempty D := hd.nonempty.to_subtype
  obtain ⟨e⟩ := Cardinal.lift_mk_le.{u, u}.mp (Cardinal.lift_le.mpr (hb.trans h))
  let g := Subtype.val ∘ Function.invFun e
  refine ⟨Ultrafilter.extend g, continuous_ultrafilter_extend _, fun y ↦ ?_⟩
  change y ∈ range (Ultrafilter.extend g)
  refine closure_minimal ?_ (isCompact_range (continuous_ultrafilter_extend g)).isClosed (hd y)
  intro d hdD
  obtain ⟨x, hx⟩ := Function.invFun_surjective e.injective (⟨d, hdD⟩ : D)
  refine ⟨pure x, (congrFun (ultrafilter_extend_extends g) x).trans ?_⟩
  exact congrArg Subtype.val hx

/-- All the unit vectors in a Cantor cube form a discrete subspace. -/
theorem le_spread_cube (I : Type u) : #I ≤ spread (I → Bool) := by
  classical
  let g : I → I → Bool := fun i j ↦ decide (i = j)
  have hg : Function.Injective g := by
    intro i j h
    simpa [g] using (congrFun h j)
  rw [← mk_range_eq _ hg]
  refine mk_le_spread (isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_)
  rintro _ ⟨i, rfl⟩
  refine ⟨{x | x i = true},
    (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply (A := fun _ : I ↦ Bool) i),
    Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨by simp [g], mem_range_self i⟩)⟩
  rintro _ ⟨h, j, rfl⟩
  exact congrArg g (by simpa [g] using h)

/-- Approximating the all-ones point requires enough finite supports to
cover the index set. -/
theorem le_tightness_cube (I : Type u) : #I ≤ tightness (I → Bool) := by
  classical
  let A : Set (I → Bool) := {x | {i | x i = true}.Finite}
  have hx : (fun _ ↦ true) ∈ closure A := by
    rw [mem_closure_iff]
    intro U ho hm
    obtain ⟨F, t, ht, hs⟩ := isOpen_pi_iff.mp ho _ hm
    refine ⟨fun i ↦ decide (i ∈ F), hs fun i hi ↦ ?_, F.finite_toSet.subset ?_⟩
    · rw [show decide (i ∈ F) = true from decide_eq_true hi]
      exact (ht i hi).2
    · intro i hi
      simpa using hi
  have hk := aleph0_le_tightness (I → Bool)
  obtain ⟨B, hB, hb, hxB⟩ := (tightness_le_iff
    (X := I → Bool) hk).mp le_rfl _ _ hx
  have hcov : Set.univ ⊆ ⋃ b : B, {i | b.val i = true} := by
    intro i _
    obtain ⟨b, ht, hm⟩ := mem_closure_iff.mp hxB _
      ((isOpen_discrete ({true} : Set Bool)).preimage
        (continuous_apply (A := fun _ : I ↦ Bool) i)) rfl
    exact mem_iUnion.mpr ⟨⟨b, hm⟩, ht⟩
  rw [← mk_univ]
  exact (mk_le_mk_of_subset hcov).trans ((mk_iUnion_le _).trans ((mul_le_mul' hb
    (ciSup_le' fun b ↦ (le_aleph0_iff_set_countable.mpr
      (Set.Finite.countable (hB b.property))).trans hk)).trans_eq (mul_eq_self hk)))

assert_standard_axioms le_tightness_cube
assert_standard_axioms le_spread_cube
assert_standard_axioms exists_surjection_ultrafilter
assert_standard_axioms tightness_le_of_closed_surjection
assert_standard_axioms spread_le_of_continuous_surjective

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_015

-- Source: TopologyByExample.Cardinals.Width
section _Consolidated_016

/-!
# Width and hereditary cardinal functions of finite spaces

In a finite space a subspace is discrete exactly when it is an antichain
for specialization. The maximum size of such an antichain gives the spread,
the hereditary density and the hereditary Lindelöf degree, all without the
infinite floor. The extent counts the closed points. No separation axiom is
needed for these results.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample.Cardinals.Unfloored

universe u

/-- The supremum of the sizes of discrete subspaces, with no infinite floor. -/
noncomputable def spread (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sSup {κ : Cardinal.{u} | ∃ D : Set X, IsDiscrete D ∧ #D = κ}

/-- The supremum of the sizes of closed discrete subspaces, with no infinite floor. -/
noncomputable abbrev extent (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  OpenProblems.topExtent X

/-- The supremum of the densities of subspaces, with no infinite floor. -/
noncomputable def hereditaryDensity (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  ⨆ Y : Set X, density Y

/-- The supremum of the Lindelöf degrees of subspaces, with no infinite floor. -/
noncomputable def hereditaryLindelof (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  ⨆ Y : Set X, lindelofDegree Y

variable (X : Type u) [TopologicalSpace X]

/-- Restoring the infinite floor recovers classical spread. -/
theorem spread_eq_max : Cardinals.spread X = max ℵ₀ (spread X) := by
  simp only [Cardinals.spread, spread, isDiscrete_iff_discreteTopology]

/-- Restoring the infinite floor recovers classical extent. -/
theorem extent_eq_max : Cardinals.extent X = max ℵ₀ (extent X) := by
  simp only [Cardinals.extent, extent, OpenProblems.topExtent, isDiscrete_iff_discreteTopology]

private theorem max_iSup_max {ι : Type u} (f : ι → Cardinal.{u}) :
    max ℵ₀ (⨆ i, max ℵ₀ (f i)) = max ℵ₀ (⨆ i, f i) := by
  refine le_antisymm (max_le (le_max_left _ _) (ciSup_le' fun i ↦ ?_)) ?_
  · exact max_le_max_left _ (le_ciSup bddAbove_of_small i)
  · exact max_le_max_left _ (ciSup_mono bddAbove_of_small fun _ ↦ le_max_right _ _)

/-- Restoring the infinite floor recovers classical hereditary density. -/
theorem hereditaryDensity_eq_max :
    Cardinals.hereditaryDensity X = max ℵ₀ (hereditaryDensity X) :=
  max_iSup_max (fun Y : Set X ↦ density Y)

/-- Restoring the infinite floor recovers classical hereditary Lindelöf degree. -/
theorem hereditaryLindelof_eq_max :
    Cardinals.hereditaryLindelof X = max ℵ₀ (hereditaryLindelof X) :=
  max_iSup_max (fun Y : Set X ↦ lindelofDegree Y)

/-! ## Antichains -/

/-- Every discrete subset has size at most the unfloored spread. -/
theorem mk_le_spread {D : Set X} (hd : IsDiscrete D) : #D ≤ spread X := by
  refine le_csSup ⟨#X, ?_⟩ ⟨D, hd, rfl⟩
  rintro _ ⟨E, _, rfl⟩
  exact mk_set_le E

/-- To bound spread it suffices to bound every discrete subset. -/
theorem spread_le_iff {κ : Cardinal.{u}} :
    spread X ≤ κ ↔ ∀ D : Set X, IsDiscrete D → #D ≤ κ := by
  refine ⟨fun h _ hd ↦ (mk_le_spread X hd).trans h, fun h ↦ ?_⟩
  refine csSup_le ⟨0, ∅, isDiscrete_iff_discreteTopology.mpr inferInstance, by simp⟩ ?_
  rintro _ ⟨D, hd, rfl⟩
  exact h D hd

/-- The unfloored spread is monotone under passage to a subspace. -/
theorem spread_subspace_le (S : Set X) : spread S ≤ spread X := by
  refine (spread_le_iff S).mpr fun D hd ↦ ?_
  simpa only [mk_image_eq Subtype.val_injective] using
    mk_le_spread X (hd.image IsInducing.subtypeVal)

/-- In an Alexandrov space the discrete subsets are the antichains for specialization. -/
theorem isDiscrete_iff_isAntichain_specializes [AlexandrovDiscrete X] {D : Set X} :
    IsDiscrete D ↔ IsAntichain (· ⤳ ·) D := by
  refine ⟨fun hd _ ha _ hb hne hab ↦ hne (hd.eq_of_specializes hab ha hb), fun h ↦ ?_⟩
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨nhdsKer {x}, isOpen_nhdsKer, ?_⟩
  refine Subset.antisymm (fun y hy ↦ ?_) (singleton_subset_iff.mpr
    ⟨subset_nhdsKer (mem_singleton x), hx⟩)
  exact h.eq hy.2 hx (mem_nhdsKer_singleton.mp hy.1)

/-- A family with no specialization between distinct indices witnesses a lower
bound for the spread of an Alexandrov space. -/
theorem mk_le_spread_of_specializes [AlexandrovDiscrete X] {ι : Type u} (f : ι → X)
    (hsep : ∀ i j, f i ⤳ f j → i = j) : #ι ≤ spread X := by
  have hinj : Function.Injective f := fun i j h ↦ hsep i j (h ▸ specializes_refl _)
  rw [← mk_range_eq f hinj]
  refine mk_le_spread X ((isDiscrete_iff_isAntichain_specializes X).mpr ?_)
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne h
  exact hne (congrArg f (hsep i j h))

/-- For the upper set topology, spread equals the width of the preorder. -/
theorem spread_eq_width [Preorder X] [Topology.IsUpperSet X] :
    spread X = sSup {κ : Cardinal.{u} | ∃ D : Set X, IsAntichain (· ≤ ·) D ∧ #D = κ} := by
  have h (D : Set X) : IsDiscrete D ↔ IsAntichain (· ≤ ·) D := by
    rw [isDiscrete_iff_isAntichain_specializes]
    exact ⟨fun h _ ha _ hb hne hab ↦ h hb ha (Ne.symm hne)
      (Topology.IsUpperSet.specializes_iff_le.mpr hab),
      fun h _ ha _ hb hne hab ↦ h hb ha (Ne.symm hne)
        (Topology.IsUpperSet.specializes_iff_le.mp hab)⟩
  simp only [spread, h]

/-- In a finite space an antichain for specialization attains the spread. -/
theorem exists_isAntichain_mk_eq_spread [Finite X] :
    ∃ D : Set X, IsAntichain (· ⤳ ·) D ∧ #D = spread X := by
  simp only [← isDiscrete_iff_isAntichain_specializes]
  have hne : {κ : Cardinal.{u} | ∃ D : Set X, IsDiscrete D ∧ #D = κ}.Nonempty :=
    ⟨0, ∅, isDiscrete_iff_discreteTopology.mpr inferInstance, by simp⟩
  exact hne.csSup_mem ((finite_range fun D : Set X ↦ #D).subset
    fun _ ⟨D, _, he⟩ ↦ ⟨D, he⟩)

/-! ## Closed points -/

/-- The extent of an Alexandrov space counts its closed points. -/
theorem extent_eq_mk_closed [AlexandrovDiscrete X] :
    extent X = #{x : X | IsClosed ({x} : Set X)} := by
  let C := {x : X | IsClosed ({x} : Set X)}
  have hc (S : Set X) (hS : S ⊆ C) : IsClosed S := by
    have he : (⋃ x ∈ S, ({x} : Set X)) = S := by ext; simp
    rw [← he]
    exact isClosed_iUnion₂ fun _ hx ↦ hS hx
  refine le_antisymm ?_ ?_
  · refine csSup_le ⟨0, ∅, isClosed_empty, isDiscrete_iff_discreteTopology.mpr inferInstance,
      by simp⟩ ?_
    rintro _ ⟨D, hD, hd, rfl⟩
    refine mk_le_mk_of_subset fun x hx ↦ ?_
    obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isClosed.mp hd {x}
      (singleton_subset_iff.mpr hx)
    change IsClosed ({x} : Set X)
    exact he ▸ hu.inter hD
  · have hd : IsDiscrete C := isDiscrete_iff_forall_mem_exists_isClosed.mpr
      fun S hS ↦ ⟨S, hc S hS, inter_eq_self_of_subset_left hS⟩
    refine le_csSup ⟨#X, ?_⟩ ⟨C, hc C Subset.rfl, hd, rfl⟩
    rintro _ ⟨D, _, _, rfl⟩
    exact mk_set_le D

/-- On finite T₀ spaces extent equals Lindelöf degree. -/
theorem extent_eq_lindelofDegree [Finite X] [T0Space X] : extent X = lindelofDegree X :=
  (extent_eq_mk_closed X).trans (lindelofDegree_eq_mk_closed X).symm

/-! ## The hereditary invariants -/

variable [Finite X]

/-- Choosing one representative of each minimal nonempty open set
gives a discrete subset of size the density. -/
theorem density_le_spread : density X ≤ spread X := by
  rw [density_eq_mk_minimalOpens]
  choose f hf using fun U : minimalOpens X ↦ U.property.1.2
  refine mk_le_spread_of_specializes X f fun U V h ↦ ?_
  by_contra hne
  exact disjoint_left.mp (pairwiseDisjoint_minimalOpens X U.property V.property
    (fun e ↦ hne (Subtype.ext e))) (hf U) (h.mem_open V.property.1.1 (hf V))

/-- One generator for each maximal kernel gives a discrete subset
of size the Lindelöf degree. -/
theorem lindelofDegree_le_spread : lindelofDegree X ≤ spread X := by
  rw [lindelofDegree_eq_mk_maximalKernels]
  choose f hf using fun V : maximalKernels X ↦ V.property.1
  change ∀ V, nhdsKer {f V} = V.val at hf
  refine mk_le_spread_of_specializes X f fun U V h ↦ ?_
  have hsub := specializes_iff_nhdsKer_subset.mp h
  rw [hf, hf] at hsub
  exact Subtype.ext (hsub.antisymm (U.property.2 V.property.1 hsub))

/-- In a finite space hereditary density equals spread. -/
theorem hereditaryDensity_eq_spread : hereditaryDensity X = spread X := by
  refine le_antisymm
    (ciSup_le' fun S ↦ (density_le_spread S).trans (spread_subspace_le X S)) ?_
  refine (spread_le_iff X).mpr fun D hd ↦ ?_
  let := hd.to_subtype
  refine le_trans ?_ (le_ciSup bddAbove_of_small D)
  rw [density_eq_mk_isolated]
  simp [isOpen_discrete]

/-- In a finite space hereditary Lindelöf degree equals spread. -/
theorem hereditaryLindelof_eq_spread : hereditaryLindelof X = spread X := by
  refine le_antisymm
    (ciSup_le' fun S ↦ (lindelofDegree_le_spread S).trans (spread_subspace_le X S)) ?_
  refine (spread_le_iff X).mpr fun D hd ↦ ?_
  let := hd.to_subtype
  refine le_trans ?_ (le_ciSup bddAbove_of_small D)
  rw [lindelofDegree_eq_mk_closed]
  simp [isClosed_discrete]

end TopologyByExample.Cardinals.Unfloored

end

end _Consolidated_016

-- Source: TopologyByExample.Cardinals.FiniteProfile
section _Consolidated_017

/-!
# Computing all cardinal functions on a finite space

The size, weight, density, Lindelöf degree, spread and extent determine
all the values. The local invariants distinguish empty from inhabited
spaces, with the pseudocharacter also distinguishing singletons from
larger T₁ spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored

open Cardinal Set

/-- The actual cardinalities of the finite invariants, with pseudocharacter
restricted to T₁ spaces. -/
structure Profile (X : Type) [TopologicalSpace X] (n w d l s e : ℕ) : Prop where
  size : #X = n
  weight : Unfloored.weight X = w
  density : Unfloored.density X = d
  cellularity : Unfloored.cellularity X = d
  lindelofDegree : Unfloored.lindelofDegree X = l
  character : Unfloored.character X = if n = 0 then 0 else 1
  piWeight : Unfloored.piWeight X = d
  networkWeight : Unfloored.networkWeight X = w
  piCharacter : Unfloored.piCharacter X = if n = 0 then 0 else 1
  pseudocharacter : T1Space X → Unfloored.pseudocharacter X = if n ≤ 1 then 0 else 1
  tightness : Unfloored.tightness X = if n = 0 then 0 else 1
  spread : Unfloored.spread X = s
  extent : Unfloored.extent X = e
  hereditaryDensity : Unfloored.hereditaryDensity X = s
  hereditaryLindelof : Unfloored.hereditaryLindelof X = s

variable {X : Type} [TopologicalSpace X] {n w d l s e : ℕ}

/-- Package the six counts, using the coincidences valid for all finite spaces. -/
theorem profile [Finite X] (hn : #X = n) (hw : weight X = w) (hd : density X = d)
    (hl : lindelofDegree X = l) (hs : spread X = s) (he : extent X = e) :
    Profile X n w d l s e := by
  have hlocal : character X = (if n = 0 then 0 else 1) ∧
      piCharacter X = (if n = 0 then 0 else 1) ∧ tightness X = (if n = 0 then 0 else 1) := by
    split
    · rename_i hz
      have : IsEmpty X := mk_eq_zero_iff.mp (by simp [hn, hz])
      exact ⟨character_eq_zero X, piCharacter_eq_zero X, tightness_eq_zero X⟩
    · rename_i hz
      have : Nonempty X := mk_ne_zero_iff.mp (by rw [hn]; exact_mod_cast hz)
      exact ⟨character_eq_one X, piCharacter_eq_one X, tightness_eq_one X⟩
  refine ⟨hn, hw, hd, ?_, hl, hlocal.1, ?_, (networkWeight_eq_weight X).trans hw,
    hlocal.2.1, ?_, hlocal.2.2, hs, he, (hereditaryDensity_eq_spread X).trans hs,
    (hereditaryLindelof_eq_spread X).trans hs⟩
  · rwa [cellularity_eq_mk_minimalOpens, ← density_eq_mk_minimalOpens]
  · rwa [piWeight_eq_mk_minimalOpens, ← density_eq_mk_minimalOpens]
  · intro ht
    split
    · rename_i h
      have : Subsingleton X := le_one_iff_subsingleton.mp (by rw [hn]; exact_mod_cast h)
      exact pseudocharacter_eq_zero X
    · rename_i h
      have : Nontrivial X := one_lt_iff_nontrivial.mp (by rw [hn]; exact_mod_cast not_le.mp h)
      exact pseudocharacter_eq_one X

/-- In a finite T₁ space every subspace is discrete, even in the empty case. -/
theorem profile_discrete [T1Space X] (hn : #X = n) : Profile X n n n n n n := by
  have : Finite X := mk_lt_aleph0_iff.mp (by rw [hn]; exact natCast_lt_aleph0)
  have hd : density X = n := by rw [density_eq_mk_isolated]; simp [isOpen_discrete, hn]
  have hl : lindelofDegree X = n := by rw [lindelofDegree_eq_mk_closed]; simp [hn]
  refine profile hn ((weight_eq_mk X).trans hn) hd hl ?_ ((extent_eq_lindelofDegree X).trans hl)
  exact le_antisymm ((spread_le_iff X).mpr fun D _ ↦ (mk_set_le D).trans_eq hn)
    (hd.ge.trans (density_le_spread X))

end TopologyByExample.Cardinals.Unfloored

end

end _Consolidated_017

-- Source: TopologyByExample.Cardinals.FiniteProfileBounds
section _Consolidated_018

/-!
# Finite witnesses for the six counts

An antichain meeting every principal down-set counts the minimal
open sets. The dual condition counts maximal kernels. For the width,
one antichain and a covering by equally many chains suffice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored

open Cardinal Set Function

variable {X : Type} [TopologicalSpace X] {n : ℕ}

private theorem kernels_injective {f : Fin n → X} (h : ∀ i j, f i ⤳ f j → i = j) :
    Injective (fun i ↦ nhdsKer {f i}) :=
  fun i j he ↦ h i j (specializes_iff_nhdsKer_subset.mpr he.le)

theorem density_of_generators [Finite X] (f : Fin n → X)
    (h : ∀ i j, f i ⤳ f j → i = j) (hc : ∀ x, ∃ i, f i ⤳ x) : density X = n := by
  have he : minimalOpens X = range (fun i ↦ nhdsKer {f i}) := by
    ext U
    constructor
    · intro hu
      obtain ⟨x, hx⟩ := hu.1.2
      obtain ⟨i, hi⟩ := hc x
      have hsub := nhdsKer_minimal (singleton_subset_iff.mpr (hi.mem_open hu.1.1 hx)) hu.1.1
      exact ⟨i, hsub.antisymm (hu.2
        ⟨isOpen_nhdsKer, _, subset_nhdsKer (mem_singleton (f i))⟩ hsub)⟩
    · rintro ⟨i, rfl⟩
      refine ⟨⟨isOpen_nhdsKer, _, subset_nhdsKer (mem_singleton (f i))⟩, ?_⟩
      rintro V ⟨ho, x, hx⟩ hs
      obtain ⟨j, hj⟩ := hc x
      have hc := hj.mem_open ho hx
      have hji := h j i (mem_nhdsKer_singleton.mp (hs hc))
      exact nhdsKer_minimal (singleton_subset_iff.mpr (hji ▸ hc)) ho
  rw [density_eq_mk_minimalOpens, he, mk_range_eq _ (kernels_injective h), mk_fin]

theorem lindelofDegree_of_generators [Finite X] (f : Fin n → X)
    (h : ∀ i j, f i ⤳ f j → i = j) (hc : ∀ x, ∃ i, x ⤳ f i) :
    lindelofDegree X = n := by
  have he : maximalKernels X = range (fun i ↦ nhdsKer {f i}) := by
    ext U
    constructor
    · intro hu
      obtain ⟨x, rfl⟩ := hu.1
      obtain ⟨i, hi⟩ := hc x
      have hs := specializes_iff_nhdsKer_subset.mp hi
      exact ⟨i, (hu.2 ⟨f i, rfl⟩ hs).antisymm hs⟩
    · rintro ⟨i, rfl⟩
      refine ⟨⟨f i, rfl⟩, ?_⟩
      rintro _ ⟨x, rfl⟩ hs
      obtain ⟨j, hj⟩ := hc x
      have hij := h i j ((specializes_iff_nhdsKer_subset.mpr hs).trans hj)
      exact specializes_iff_nhdsKer_subset.mp (hij.symm ▸ hj)
  rw [lindelofDegree_eq_mk_maximalKernels, he, mk_range_eq _ (kernels_injective h), mk_fin]

theorem spread_of_chains [Finite X] (a : Fin n → X) (c : X → Fin n)
    (h : ∀ i j, a i ⤳ a j → i = j)
    (hc : ∀ x y, c x = c y → x ⤳ y ∨ y ⤳ x) : spread X = n := by
  have ha := mk_le_spread_of_specializes X a h
  rw [mk_fin] at ha
  refine le_antisymm ((spread_le_iff X).mpr fun D hd ↦ ?_) ha
  rw [← mk_fin]
  refine mk_le_of_injective (f := fun x : D ↦ c x.val) (fun x y he ↦ Subtype.ext ?_)
  rcases hc _ _ he with hxy | hyx
  · exact hd.eq_of_specializes hxy x.property y.property
  · exact (hd.eq_of_specializes hyx y.property x.property).symm

theorem weight_of_representatives [Finite X] (f : Fin n → X)
    (h : ∀ i j, f i ⤳ f j → f j ⤳ f i → i = j)
    (hc : ∀ x, ∃ i, x ⤳ f i ∧ f i ⤳ x) : weight X = n := by
  have hi : Injective (fun i ↦ nhdsKer {f i}) := fun i j he ↦
    h i j (specializes_iff_nhdsKer_subset.mpr he.le) (specializes_iff_nhdsKer_subset.mpr he.ge)
  have he : range (fun x : X ↦ nhdsKer {x}) = range (fun i ↦ nhdsKer {f i}) := by
    refine Subset.antisymm ?_ ?_
    · rintro _ ⟨x, rfl⟩
      obtain ⟨i, hxi, hix⟩ := hc x
      exact ⟨i, (specializes_iff_nhdsKer_subset.mp hix).antisymm
        (specializes_iff_nhdsKer_subset.mp hxi)⟩
    · rintro _ ⟨i, rfl⟩
      exact ⟨f i, rfl⟩
  rw [weight_eq_mk_range_nhdsKer, he, mk_range_eq _ hi, mk_fin]

theorem extent_of_closed [Finite X] (f : Fin n → X)
    (h : ∀ i j, f i = f j → i = j)
    (hc : ∀ x, (∀ y, x ⤳ y → y = x) ↔ ∃ i, f i = x) : extent X = n := by
  have he : {x : X | IsClosed ({x} : Set X)} = range f := by
    ext x
    rw [mem_ofPred, ← closure_subset_iff_isClosed]
    simpa only [subset_def, mem_singleton_iff, ← specializes_iff_mem_closure, mem_range] using hc x
  rw [extent_eq_mk_closed, he, mk_range_eq f h, mk_fin]

end TopologyByExample.Cardinals.Unfloored

end

end _Consolidated_018

-- Source: TopologyByExample.Cardinals.FiniteProfileCheck
section _Consolidated_019

/-!
# Certificates from a specialization table

A table gives decidable specialization for a chosen numbering of points.
The certificate checks generators for both extremal families, and an
antichain and chain cover witnessing the same width. In the presence of
indistinguishable points it also checks a transversal and the list of
closed points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored

open Cardinal

/-- An enumeration of X with a computable specialization relation. -/
structure Table (I X : Type) [TopologicalSpace X] where
  /-- The bijection between indices and points. -/
  point : I ≃ X
  /-- The entry in row i, column j records whether i specializes to j. -/
  rel : I → I → Bool
  /-- Correctness of the relation. -/
  spec : ∀ i j, point i ⤳ point j ↔ rel i j = true

namespace Table

variable {I X : Type} [TopologicalSpace X] {n w d l s e : ℕ}

/-- Checks for the size, minimal opens, maximal kernels and width. -/
abbrev Valid [Fintype I] (t : Table I X) (n : ℕ) (a : Fin d → I) (b : Fin l → I)
    (u : Fin s → I) (c : I → Fin s) : Prop :=
  Fintype.card I = n ∧
  (∀ i j, t.rel (a i) (a j) = true → i = j) ∧ (∀ x, ∃ i, t.rel (a i) x = true) ∧
  (∀ i j, t.rel (b i) (b j) = true → i = j) ∧ (∀ x, ∃ i, t.rel x (b i) = true) ∧
  (∀ i j, t.rel (u i) (u j) = true → i = j) ∧
  ∀ x y, c x = c y → t.rel x y = true ∨ t.rel y x = true

/-- Additional checks for the number of classes and the closed points. -/
abbrev Classes (t : Table I X) (p : Fin w → I) (z : Fin e → I) : Prop :=
  (∀ i j, t.rel (p i) (p j) = true → t.rel (p j) (p i) = true → i = j) ∧
  (∀ x, ∃ i, t.rel x (p i) = true ∧ t.rel (p i) x = true) ∧
  (∀ i j, z i = z j → i = j) ∧
  ∀ x, (∀ y, t.rel x y = true → y = x) ↔ ∃ i, z i = x

variable [Fintype I]

private theorem values (t : Table I X) (a : Fin d → I) (b : Fin l → I)
    (u : Fin s → I) (c : I → Fin s) (h : t.Valid n a b u c) :
    #X = n ∧ density X = d ∧ lindelofDegree X = l ∧ spread X = s := by
  have : Finite X := Finite.of_equiv I t.point
  obtain ⟨hn, ha, hca, hb, hcb, hu, hc⟩ := h
  refine ⟨by rw [← mk_congr t.point, mk_fintype, hn],
    density_of_generators (t.point ∘ a) (fun i j h ↦ ha i j ((t.spec _ _).mp h)) ?_,
    lindelofDegree_of_generators (t.point ∘ b) (fun i j h ↦ hb i j ((t.spec _ _).mp h)) ?_,
    spread_of_chains (t.point ∘ u) (c ∘ t.point.symm)
      (fun i j h ↦ hu i j ((t.spec _ _).mp h)) ?_⟩
  · intro x
    obtain ⟨i, rfl⟩ := t.point.surjective x
    obtain ⟨j, h⟩ := hca i
    exact ⟨j, (t.spec _ _).mpr h⟩
  · intro x
    obtain ⟨i, rfl⟩ := t.point.surjective x
    obtain ⟨j, h⟩ := hcb i
    exact ⟨j, (t.spec _ _).mpr h⟩
  · intro x y
    obtain ⟨i, rfl⟩ := t.point.surjective x
    obtain ⟨j, rfl⟩ := t.point.surjective y
    simpa only [Function.comp_apply, Equiv.symm_apply_apply, t.spec] using hc i j

theorem profile_t0 [T0Space X] (t : Table I X) (a : Fin d → I) (b : Fin l → I)
    (u : Fin s → I) (c : I → Fin s) (h : t.Valid n a b u c) :
    Profile X n n d l s l := by
  have : Finite X := Finite.of_equiv I t.point
  obtain ⟨hn, hd, hl, hs⟩ := t.values a b u c h
  exact profile hn ((weight_eq_mk X).trans hn) hd hl hs ((extent_eq_lindelofDegree X).trans hl)

theorem profile_all (t : Table I X) (a : Fin d → I) (b : Fin l → I)
    (u : Fin s → I) (c : I → Fin s) (p : Fin w → I) (z : Fin e → I)
    (h : t.Valid n a b u c) (h' : t.Classes p z) : Profile X n w d l s e := by
  have : Finite X := Finite.of_equiv I t.point
  obtain ⟨hn, hd, hl, hs⟩ := t.values a b u c h
  obtain ⟨hp, hcp, hz, hcz⟩ := h'
  refine profile hn (weight_of_representatives (t.point ∘ p) ?_ ?_) hd hl hs
    (extent_of_closed (t.point ∘ z) ?_ ?_)
  · exact fun i j h h' ↦ hp i j ((t.spec _ _).mp h) ((t.spec _ _).mp h')
  · intro x
    obtain ⟨i, rfl⟩ := t.point.surjective x
    obtain ⟨j, h1, h2⟩ := hcp i
    exact ⟨j, (t.spec _ _).mpr h1, (t.spec _ _).mpr h2⟩
  · exact fun i j h ↦ hz i j (t.point.injective h)
  · intro x
    obtain ⟨i, rfl⟩ := t.point.surjective x
    rw [← t.point.forall_congr_right]
    simpa only [t.spec, Equiv.apply_eq_iff_eq, Function.comp_apply] using hcz i

end Table

end TopologyByExample.Cardinals.Unfloored

end

end _Consolidated_019

-- Source: TopologyByExample.Cardinals.FiniteProfileExistence
section _Consolidated_020

/-!
# Finite T₀ spaces of prescribed width and extremal counts

Start with a chain and isolated incomparable points. Comparisons with
the top and bottom of the chain reduce the two extremal counts. The size
condition leaves a point on the chain incomparable with all outside
points, giving the required width.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored

open Cardinal

namespace ChainWitness

/-- The topology of upper sets realizes a finite partial order. A cofinal antichain
counts the maximal points, a coinitial antichain counts the minimal points, and
matching antichain and chain cover give the width. -/
theorem topology_of_order {X : Type} [Finite X] {n w a b : ℕ} (hs : #X = n)
    (r : X → X → Prop) (hr : ∀ x, r x x)
    (ht : ∀ x y z, r x y → r y z → r x z)
    (ha : ∀ x y, r x y → r y x → x = y)
    (u : Fin a → X) (hu : ∀ i j, r (u i) (u j) → i = j) (hcu : ∀ x, ∃ i, r x (u i))
    (v : Fin b → X) (hv : ∀ i j, r (v i) (v j) → i = j) (hcv : ∀ x, ∃ j, r (v j) x)
    (p : Fin w → X) (hp : ∀ i j, r (p i) (p j) → i = j)
    (c : X → Fin w) (hc : ∀ x y, c x = c y → r x y ∨ r y x) :
    ∃ _ : TopologicalSpace X, T0Space X ∧ Profile X n n a b w b := by
  let : PartialOrder X := { le := r, le_refl := hr, le_trans := ht, le_antisymm := ha }
  let : TopologicalSpace X := Topology.upperSet X
  have spec (x y : X) : x ⤳ y ↔ r y x := Topology.IsUpperSet.specializes_iff_le
  have h0 : T0Space X := (t0Space_iff_inseparable X).mpr fun x y h ↦
    ha x y ((spec _ _).mp h.specializes') ((spec _ _).mp h.specializes)
  have hl := lindelofDegree_of_generators v
    (fun i j h ↦ (hv j i ((spec _ _).mp h)).symm)
    (fun x ↦ (hcv x).imp fun _ h ↦ (spec _ _).mpr h)
  refine ⟨_, h0, profile hs ((weight_eq_mk X).trans hs) ?_ hl ?_
    ((extent_eq_lindelofDegree X).trans hl)⟩
  · exact density_of_generators u (fun i j h ↦ (hu j i ((spec _ _).mp h)).symm)
      (fun x ↦ (hcu x).imp fun _ h ↦ (spec _ _).mpr h)
  · exact spread_of_chains p c (fun i j h ↦ (hp j i ((spec _ _).mp h)).symm)
      (fun x y h ↦ (hc y x h.symm).imp (spec _ _).mpr (spec _ _).mpr)

variable {n w a b : ℕ}

/-- The last n − w + 1 labels form a chain. Its endpoints also compare to
the outside points above the respective cutoffs. -/
def rel (w a b : ℕ) (x y : Fin n) : Prop :=
  x.val = y.val ∨
  w ≤ x.val + 1 ∧ x.val ≤ y.val ∨
  a ≤ x.val + 1 ∧ y.val + 1 = n ∨
  x.val + 1 = w ∧ b ≤ y.val + 1

theorem trans (ha : a ≤ w) (hb : b ≤ w) (hn : w ≤ n)
    (he : w = n → a = w ∧ b = w) :
    ∀ x y z : Fin n, rel w a b x y → rel w a b y z → rel w a b x z := by
  intro x y z
  unfold rel
  omega

theorem antisymm (he : w = n → a = w ∧ b = w) :
    ∀ x y : Fin n, rel w a b x y → rel w a b y x → x = y := by
  intro x y
  unfold rel
  omega

/-- Take the first k − 1 outside points together with a chosen chain point. -/
def family {k : ℕ} (h : k ≤ n) (z : Fin n) (i : Fin k) : Fin n :=
  if i.val + 1 = k then z else ⟨i.val, i.isLt.trans_le h⟩

theorem antichain {k : ℕ} (h : k ≤ n) (hk : k ≤ w) (z : Fin n)
    (hz : w ≤ z.val + 1) (hu : z.val + 1 = n → k ≤ a) (hl : z.val + 1 = w → k ≤ b) :
    ∀ i j, rel w a b (family h z i) (family h z j) → i = j := by
  intro i j
  unfold rel family
  split_ifs <;> simp only <;> omega

theorem cofinal (ha : 0 < a) (h : a ≤ n) (z : Fin n) (hz : z.val + 1 = n) :
    ∀ x, ∃ i, rel w a b x (family h z i) := by
  intro x
  by_cases hx : a ≤ x.val + 1
  · refine ⟨⟨a - 1, by omega⟩, ?_⟩
    simp only [family, ite_eq_left (show a - 1 + 1 = a by omega)]
    exact Or.inr (Or.inr (Or.inl ⟨hx, hz⟩))
  · refine ⟨⟨x.val, by omega⟩, ?_⟩
    simp only [family, ite_eq_right (show x.val + 1 ≠ a by omega)]
    exact Or.inl rfl

theorem coinitial (hb : 0 < b) (h : b ≤ n) (z : Fin n) (hz : z.val + 1 = w) :
    ∀ x, ∃ j, rel w a b (family h z j) x := by
  intro x
  by_cases hx : b ≤ x.val + 1
  · refine ⟨⟨b - 1, by omega⟩, ?_⟩
    simp only [family, ite_eq_left (show b - 1 + 1 = b by omega)]
    exact Or.inr (Or.inr (Or.inr ⟨hz, hx⟩))
  · refine ⟨⟨x.val, by omega⟩, ?_⟩
    simp only [family, ite_eq_right (show x.val + 1 ≠ b by omega)]
    exact Or.inl rfl

/-- A labelled partial order with certificates of width and both extremal counts. -/
structure Presentation (n w a b : ℕ) where
  /-- The order relation on the labels. -/
  r : Fin n → Fin n → Prop
  refl : ∀ x, r x x
  trans : ∀ x y z, r x y → r y z → r x z
  antisymm : ∀ x y, r x y → r y x → x = y
  /-- Maximal labels. -/
  upper : Fin a → Fin n
  upper_anti : ∀ i j, r (upper i) (upper j) → i = j
  cofinal : ∀ x, ∃ i, r x (upper i)
  /-- Minimal labels. -/
  lower : Fin b → Fin n
  lower_anti : ∀ i j, r (lower i) (lower j) → i = j
  coinitial : ∀ x, ∃ i, r (lower i) x
  /-- A largest antichain. -/
  middle : Fin w → Fin n
  middle_anti : ∀ i j, r (middle i) (middle j) → i = j
  /-- A chain cover of the same size. -/
  chain : Fin n → Fin w
  comparable : ∀ x y, chain x = chain y → r x y ∨ r y x

/-- The first w − 1 labels are incomparable. The remaining labels form
a chain whose endpoints control both extremal counts. -/
theorem exists_presentation (n w a b : ℕ) (ha : 0 < a) (hb : 0 < b) (haw : a ≤ w)
    (hbw : b ≤ w) (hn : w + (if a < w then 1 else 0) + (if b < w then 1 else 0) ≤ n) :
    Nonempty (Presentation n w a b) := by
  have hw : w ≤ n := by omega
  have he : w = n → a = w ∧ b = w := by split_ifs at hn <;> omega
  let u : Fin n := ⟨n - 1, by omega⟩
  let v : Fin n := ⟨w - 1, by omega⟩
  let z : Fin n := ⟨w - 1 + (if b < w then 1 else 0), by omega⟩
  let c (x : Fin n) : Fin w := ⟨min x.val (w - 1), by omega⟩
  have hu : u.val + 1 = n := by dsimp [u]; omega
  have hv : v.val + 1 = w := by dsimp [v]; omega
  have hz : z.val + 1 = w + (if b < w then 1 else 0) := by dsimp [z]; omega
  refine ⟨Presentation.mk (rel w a b) (fun _ ↦ Or.inl rfl)
    (ChainWitness.trans haw hbw hw he) (ChainWitness.antisymm he)
    (family (haw.trans hw) u) (antichain _ haw u (by omega) (fun _ ↦ le_rfl) (by omega))
    (cofinal ha _ u hu)
    (family (hbw.trans hw) v) (antichain _ hbw v hv.ge (by omega) (fun _ ↦ le_rfl))
    (coinitial hb _ v hv)
    (family hw z) (antichain _ le_rfl z (by omega) ?_ ?_) c ?_⟩
  · intro he
    by_contra! h
    rw [ite_eq_left h] at hn
    omega
  · intro he
    by_contra! h
    rw [ite_eq_left h] at hz
    omega
  · intro x y h
    have h' : min x.val (w - 1) = min y.val (w - 1) := congrArg Fin.val h
    unfold rel
    omega

end ChainWitness

open ChainWitness

/-- All feasible positive widths and counts of maximal and minimal points occur
in the topology of upper sets of a finite partial order. -/
theorem exists_t0_profile (n w a b : ℕ) (ha : 0 < a) (hb : 0 < b) (haw : a ≤ w)
    (hbw : b ≤ w) (hn : w + (if a < w then 1 else 0) + (if b < w then 1 else 0) ≤ n) :
    ∃ (X : Type) (_ : TopologicalSpace X), T0Space X ∧ Profile X n n a b w b := by
  obtain ⟨P⟩ := exists_presentation n w a b ha hb haw hbw hn
  exact ⟨Fin n, topology_of_order (mk_fin n) P.r P.refl P.trans P.antisymm P.upper
    P.upper_anti P.cofinal P.lower P.lower_anti P.coinitial P.middle P.middle_anti
    P.chain P.comparable⟩

assert_standard_axioms exists_t0_profile

end TopologyByExample.Cardinals.Unfloored

end

end _Consolidated_020

-- Source: TopologyByExample.Cardinals.FiniteProfileGeneral
section _Consolidated_021

/-!
# Realizing finite profiles with indistinguishable points

Repeat selected labels in the partial order, using the topology of upper
sets of the resulting preorder. The minimal labels without repetitions
are exactly the closed points. Each other minimal label must be repeated
at least once.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored

open Cardinal

namespace ChainWitness.Presentation

variable {n r w a b e k : ℕ} (P : Presentation r w a b)

theorem lower_injective : Function.Injective P.lower :=
  fun i j h ↦ P.lower_anti i j (h ▸ P.refl _)

/-- Every minimal label outside the first e occurs at least once among the
extra points. The first e never occur there. -/
theorem repetitions (he : e ≤ b) (hsize : r + (b - e) ≤ n)
    (hextra : r < n → e < r) :
    ∃ f : Fin (n - r) → Fin r, ∀ i : Fin b, (∃ j, f j = P.lower i) ↔ e ≤ i.val := by
  have hex (j : Fin (n - r)) : ∃ x : Fin r, ∀ i : Fin b, i.val < e → x ≠ P.lower i := by
    by_contra! h
    have hs : Function.Surjective (fun t : Fin e ↦ P.lower (Fin.castLE he t)) := by
      intro x
      obtain ⟨i, hi, hx⟩ := h x
      exact ⟨⟨i.val, hi⟩, hx.symm⟩
    have hle := Fintype.card_le_of_surjective _ hs
    rw [Fintype.card_fin, Fintype.card_fin] at hle
    have hj := j.isLt
    exact (hextra (by omega)).not_ge hle
  choose y hy using hex
  let f (j : Fin (n - r)) : Fin r :=
    if h : e + j.val < b then P.lower ⟨e + j.val, h⟩ else y j
  refine ⟨f, fun i ↦ ⟨?_, ?_⟩⟩
  · rintro ⟨j, hj⟩
    unfold f at hj
    split at hj
    · have heq := congrArg Fin.val (P.lower_injective hj)
      dsimp at heq
      omega
    · exact le_of_not_gt fun h ↦ hy j i h hj
  · intro hi
    let j : Fin (n - r) := ⟨i.val - e, by omega⟩
    have hj : e + j.val = i.val := by dsimp [j]; omega
    refine ⟨j, ?_⟩
    unfold f
    rw [dite_eq_left (show e + j.val < b by omega)]
    exact congrArg P.lower (Fin.ext hj)

/-- Repeating labels preserves the width and both extremal counts. The
extent is the number of minimal labels which occur exactly once. -/
theorem profile_of_repetitions (he : e ≤ b) (hn : r + k = n) (f : Fin k → Fin r)
    (hf : ∀ i : Fin b, (∃ j, f j = P.lower i) ↔ e ≤ i.val) :
    ∃ _ : TopologicalSpace (Fin r ⊕ Fin k), Profile (Fin r ⊕ Fin k) n r a b w e := by
  let q : Fin r ⊕ Fin k → Fin r := Sum.elim id f
  let : Preorder (Fin r ⊕ Fin k) :=
    { le := fun x y ↦ P.r (q x) (q y)
      lt := fun x y ↦ P.r (q x) (q y) ∧ ¬P.r (q y) (q x)
      le_refl := fun x ↦ P.refl (q x)
      le_trans := fun _ _ _ ↦ P.trans _ _ _ }
  let : TopologicalSpace (Fin r ⊕ Fin k) := Topology.upperSet _
  have spec (x y : Fin r ⊕ Fin k) : x ⤳ y ↔ P.r (q y) (q x) :=
    Topology.IsUpperSet.specializes_iff_le
  refine ⟨_, profile ?_ ?_ ?_ ?_ ?_ ?_⟩
  · rw [mk_sum, lift_id, lift_id, mk_fin, mk_fin, ← Nat.cast_add, hn]
  · refine weight_of_representatives Sum.inl
      (fun _ _ h h' ↦ P.antisymm _ _ ((spec _ _).mp h') ((spec _ _).mp h)) ?_
    exact fun x ↦ ⟨q x, (spec _ _).mpr (P.refl _), (spec _ _).mpr (P.refl _)⟩
  · refine density_of_generators (fun i ↦ Sum.inl (P.upper i))
      (fun i j h ↦ (P.upper_anti j i ((spec _ _).mp h)).symm) ?_
    exact fun x ↦ (P.cofinal (q x)).imp fun _ h ↦ (spec _ _).mpr h
  · refine lindelofDegree_of_generators (fun i ↦ Sum.inl (P.lower i))
      (fun i j h ↦ (P.lower_anti j i ((spec _ _).mp h)).symm) ?_
    exact fun x ↦ (P.coinitial (q x)).imp fun _ h ↦ (spec _ _).mpr h
  · exact spread_of_chains (fun i ↦ Sum.inl (P.middle i)) (P.chain ∘ q)
      (fun i j h ↦ (P.middle_anti j i ((spec _ _).mp h)).symm)
      (fun x y h ↦ (P.comparable _ _ h.symm).imp (spec _ _).mpr (spec _ _).mpr)
  · refine extent_of_closed (fun i ↦ Sum.inl (P.lower (Fin.castLE he i)))
      (fun _ _ h ↦ Fin.ext (congrArg (@Fin.val b) (P.lower_injective (Sum.inl.inj h)))) ?_
    intro x
    constructor
    · intro hx
      obtain ⟨i, hi⟩ := P.coinitial (q x)
      have hl : Sum.inl (P.lower i) = x := hx _ ((spec _ _).mpr hi)
      have hie : i.val < e := by
        by_contra! hle
        obtain ⟨j, hj⟩ := (hf i).mpr hle
        have hr : Sum.inr j = x :=
          hx _ ((spec _ _).mpr (show P.r (f j) (q x) from hj.symm ▸ hi))
        exact Sum.inl_ne_inr (hl.trans hr.symm)
      exact ⟨⟨i.val, hie⟩, hl⟩
    · rintro ⟨i, rfl⟩ y hy
      have hle : P.r (q y) (P.lower (Fin.castLE he i)) := (spec _ _).mp hy
      obtain ⟨j, hj⟩ := P.coinitial (q y)
      have heq := P.lower_anti j _ (P.trans _ _ _ hj hle)
      subst j
      have hq := P.antisymm _ _ hle hj
      rcases y with y | y
      · exact congrArg Sum.inl hq
      · exact (i.isLt.not_ge ((hf _).mp ⟨y, hq⟩)).elim

end ChainWitness.Presentation

/-- Feasible class counts, width and extremal counts, together with any
feasible number of closed points, are realized by a finite space. -/
theorem exists_finite_profile (n r w a b e : ℕ) (ha : 0 < a) (hb : 0 < b) (haw : a ≤ w)
    (hbw : b ≤ w) (hn : w + (if a < w then 1 else 0) + (if b < w then 1 else 0) ≤ r)
    (he : e ≤ b) (hsize : r + (b - e) ≤ n) (hextra : r < n → b < r ∨ e < b) :
    ∃ (X : Type) (_ : TopologicalSpace X), Profile X n r a b w e := by
  obtain ⟨P⟩ := ChainWitness.exists_presentation r w a b ha hb haw hbw hn
  obtain ⟨f, hf⟩ := P.repetitions he hsize (by omega)
  exact ⟨_, P.profile_of_repetitions he (by omega) f hf⟩

assert_standard_axioms exists_finite_profile

end TopologyByExample.Cardinals.Unfloored

end

end _Consolidated_021

-- Source: TopologyByExample.Cardinals.FiniteProfileNecessary
section _Consolidated_022

/-!
# Constraints on the sizes of finite profiles

Take an antichain of maximum size. If the density is smaller, there is
a class strictly above a member of the antichain. Dually the Lindelöf
degree detects a class strictly below a member. They are distinct even
when the two members coincide.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.Cardinals.Unfloored

open Set Cardinal

variable {X : Type} [TopologicalSpace X] [Finite X] {D : Set (Set X)}

private abbrev kernels (X : Type) [TopologicalSpace X] :=
  range fun x : X ↦ nhdsKer {x}

private theorem smaller (hD : IsAntichain (· ≤ ·) D) (hk : D ⊆ kernels X)
    (ha : density X < #D) : ∃ U ∈ D, ∃ V ∈ kernels X, V ∉ D ∧ V < U := by
  rw [density_eq_mk_minimalOpens] at ha
  obtain ⟨U, hu, hn⟩ := not_subset.mp (fun hs ↦ ha.not_ge (mk_le_mk_of_subset hs))
  obtain ⟨x, rfl⟩ := hk hu
  have ho : IsOpen (nhdsKer {x}) ∧ (nhdsKer {x}).Nonempty :=
    ⟨isOpen_nhdsKer, x, subset_nhdsKer (mem_singleton x)⟩
  obtain ⟨W, hw, hsub, hne⟩ : ∃ W, (IsOpen W ∧ W.Nonempty) ∧ W ≤ nhdsKer {x} ∧
      ¬ nhdsKer {x} ≤ W := by
    by_contra! h
    exact hn ⟨ho, fun _ hw hsub ↦ h _ hw hsub⟩
  obtain ⟨y, hy⟩ := hw.2
  have hl := lt_of_le_of_lt (nhdsKer_minimal (singleton_subset_iff.2 hy) hw.1)
    (lt_of_le_not_ge hsub hne)
  exact ⟨_, hu, _, ⟨y, rfl⟩, fun hd ↦ hl.ne (hD.eq hd hu hl.le), hl⟩

private theorem larger (hD : IsAntichain (· ≤ ·) D) (hk : D ⊆ kernels X)
    (hb : lindelofDegree X < #D) : ∃ U ∈ D, ∃ V ∈ kernels X, V ∉ D ∧ U < V := by
  rw [lindelofDegree_eq_mk_maximalKernels] at hb
  obtain ⟨U, hu, hn⟩ := not_subset.mp (fun hs ↦ hb.not_ge (mk_le_mk_of_subset hs))
  obtain ⟨V, hsub, hm⟩ := Finite.exists_le_maximal (p := (· ∈ kernels X)) (hk hu)
  have hl := lt_of_le_of_ne hsub (fun he ↦ hn (he.symm ▸ hm))
  exact ⟨_, hu, V, hm.1, fun hd ↦ hl.ne (hD.eq hu hd hl.le), hl⟩

private theorem needed {r w a b : ℕ} (hn : weight X = r) (hw : spread X = w)
    (ha : density X = a) (hb : lindelofDegree X = b) :
    w + (if a < w then 1 else 0) + (if b < w then 1 else 0) ≤ r := by
  obtain ⟨A, hA, hd⟩ := exists_isAntichain_mk_eq_spread X
  let k (x : X) := nhdsKer {x}
  let D := k '' A
  have hk : D ⊆ kernels X := image_subset_range _ _
  have hD : IsAntichain (· ≤ ·) D := by
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hne hsub
    exact hne (congrArg k (hA.eq hx hy (specializes_iff_nhdsKer_subset.mpr hsub)))
  have he : #D = w := by
    refine (mk_image_eq_of_injOn k A ?_).trans (hd.trans hw)
    exact fun _ hx _ hy h ↦ hA.eq hx hy (specializes_iff_nhdsKer_subset.mpr h.le)
  rw [weight_eq_mk_range_nhdsKer] at hn
  have one {y : Set X} (hy' : y ∈ kernels X) (hy : y ∉ D) : w + 1 ≤ r := by
    have h := (mk_le_mk_of_subset (insert_subset hy' hk)).trans_eq hn
    rw [mk_insert hy, he] at h
    exact_mod_cast h
  split
  · rename_i ha'
    obtain ⟨x, hx, y, hy', hy, hyx⟩ := smaller hD hk (by rw [ha, he]; exact_mod_cast ha')
    split
    · rename_i hb'
      obtain ⟨u, hu, z, hz', hz, huz⟩ := larger hD hk (by rw [hb, he]; exact_mod_cast hb')
      have hz'' : z ∉ insert y D := by
        rintro (rfl | hz'')
        · have hl := huz.trans hyx
          exact hl.ne (hD.eq hu hx hl.le)
        exact hz hz''
      have h := (mk_le_mk_of_subset (insert_subset hz' (insert_subset hy' hk))).trans_eq hn
      rw [mk_insert hz'', mk_insert hy, he] at h
      exact_mod_cast h
    simpa using one hy' hy
  split
  · rename_i hb'
    obtain ⟨_, _, y, hy', hy, _⟩ := larger hD hk (by rw [hb, he]; exact_mod_cast hb')
    simpa using one hy' hy
  have h := he.ge.trans ((mk_le_mk_of_subset hk).trans_eq hn)
  simpa using (show w ≤ r by exact_mod_cast h)

/-- Necessary conditions for the unfloored invariants on a nonempty finite space. -/
theorem size_constraints [Nonempty X] {n r w a b e : ℕ} (h : Profile X n r a b w e) :
    0 < a ∧ 0 < b ∧ a ≤ w ∧ b ≤ w ∧
    w + (if a < w then 1 else 0) + (if b < w then 1 else 0) ≤ r := by
  refine ⟨?_, ?_, ?_, ?_, needed h.weight h.spread h.density h.lindelofDegree⟩
  · obtain ⟨B, hB, _⟩ := (isPiBase_minimalOpens X).2 univ isOpen_univ univ_nonempty
    have hne := mk_ne_zero_iff.mpr (show Nonempty ↥(minimalOpens X) from ⟨B, hB⟩)
    rw [← density_eq_mk_minimalOpens, h.density] at hne
    exact Nat.pos_of_ne_zero (by exact_mod_cast hne)
  · obtain ⟨B, hB, _⟩ := sUnion_eq_univ_iff.mp (sUnion_maximalKernels X)
      (Classical.arbitrary X)
    have hne := mk_ne_zero_iff.mpr (show Nonempty ↥(maximalKernels X) from ⟨B, hB⟩)
    rw [← lindelofDegree_eq_mk_maximalKernels, h.lindelofDegree] at hne
    exact Nat.pos_of_ne_zero (by exact_mod_cast hne)
  · exact_mod_cast h.density.ge.trans ((density_le_spread X).trans_eq h.spread)
  · exact_mod_cast h.lindelofDegree.ge.trans ((lindelofDegree_le_spread X).trans_eq h.spread)

assert_standard_axioms size_constraints

/-- Counting repeated least neighbourhoods. Each maximal kernel not represented by
a closed point costs one extra copy. If there is an extra copy anywhere, some
kernel is not represented by a closed point. -/
theorem repetition_constraints {n r w a b e : ℕ} (h : Profile X n r a b w e) :
    e ≤ b ∧ r + (b - e) ≤ n ∧ (r < n → b < r ∨ e < b) := by
  let k (x : X) := nhdsKer {x}
  let C := {x : X | IsClosed ({x} : Set X)}
  have hr : #(range k) = r := (weight_eq_mk_range_nhdsKer X).symm.trans h.weight
  have he : #C = e := (extent_eq_mk_closed X).symm.trans h.extent
  have hb := (lindelofDegree_eq_mk_maximalKernels X).symm.trans h.lindelofDegree
  have hclosed {x y : X} (hx : x ∈ C) (hxy : k x ⊆ k y) : y = x := by
    have hc : IsClosed ({x} : Set X) := hx
    exact mem_singleton_iff.mp ((closure_subset_iff_isClosed.mpr hc)
      (specializes_iff_mem_closure.mp (specializes_iff_nhdsKer_subset.mpr hxy)))
  have he' : #(k '' C) = e :=
    (mk_image_eq_of_injOn _ _ (fun _ hx _ _ heq ↦ (hclosed hx heq.le).symm)).trans he
  have hsub : k '' C ⊆ maximalKernels X := by
    rintro _ ⟨x, hx, rfl⟩
    refine ⟨⟨x, rfl⟩, ?_⟩
    rintro _ ⟨y, rfl⟩ hxy
    obtain rfl := hclosed hx hxy
    exact le_rfl
  have heb := he'.ge.trans ((mk_le_mk_of_subset hsub).trans_eq hb)
  obtain ⟨R, hR, hi⟩ := exists_image_eq_injOn_of_subset_range (Subset.refl (range k))
  have hr' : #R = r := by rw [← mk_image_eq_of_injOn k R hi, hR, hr]
  have hsum := (mk_sum_compl R).trans h.size
  rw [hr'] at hsum
  have hex : maximalKernels X ⊆ k '' C ∪ k '' Rᶜ := by
    intro U hU
    obtain ⟨x, hx, rfl⟩ := show U ∈ k '' R by rw [hR]; exact hU.1
    by_cases hc : IsClosed ({x} : Set X)
    · exact Or.inl ⟨x, hc, rfl⟩
    obtain ⟨y, hy, hne⟩ := not_subset.mp (fun hs ↦ hc (closure_subset_iff_isClosed.mp hs))
    have hxy : k x ⊆ k y :=
      specializes_iff_nhdsKer_subset.mp (specializes_iff_mem_closure.mpr hy)
    have hyx := (hU.2 ⟨y, rfl⟩ hxy).antisymm hxy
    exact Or.inr ⟨y, fun hyR ↦ hne (mem_singleton_iff.mpr (hi hyR hx hyx)), hyx⟩
  have hle := hb.ge.trans ((mk_le_mk_of_subset hex).trans
    ((mk_union_le _ _).trans (add_le_add he'.le mk_image_le)))
  have hbn : (r : Cardinal) + b ≤ e + n := by
    rw [← hsum, add_left_comm (e : Cardinal)]
    exact add_le_add_right hle _
  have hbn' : r + b ≤ e + n := by exact_mod_cast hbn
  have heb' : e ≤ b := by exact_mod_cast heb
  refine ⟨heb', by omega, fun hrn ↦ ?_⟩
  obtain ⟨y, hy⟩ : ∃ y, y ∉ R := by
    by_contra! hall
    rw [eq_univ_of_forall hall, mk_univ, h.size] at hr'
    exact hrn.ne (by exact_mod_cast hr'.symm)
  have hy' : k y ∉ k '' C := by
    rintro ⟨x, hx, heq⟩
    have hyx := hclosed hx heq.le
    subst y
    obtain ⟨z, hz, heq'⟩ := show k x ∈ k '' R by rw [hR]; exact mem_range_self x
    exact hy (hclosed hx heq'.ge ▸ hz)
  have hlt := (mk_le_mk_of_subset
    (insert_subset (mem_range_self (f := k) y) (image_subset_range k C))).trans_eq hr
  rw [mk_insert hy', he'] at hlt
  have : e + 1 ≤ r := by exact_mod_cast hlt
  omega

assert_standard_axioms repetition_constraints

end TopologyByExample.Cardinals.Unfloored

end

end _Consolidated_022

-- Source: TopologyByExample.Cardinals.FiniteClassification
section _Consolidated_023

/-!
# Classification of the unfloored finite profiles

In the T₀ quotient one needs at most two points in addition to a largest
antichain to prescribe both the density and the Lindelöf degree. In the
whole space, prescribe the extent by repeating minimal points of this quotient.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.Cardinals.Unfloored

open Cardinal

variable {n r w a b e : ℕ}

/-- The possible triples of density, Lindelöf degree and spread at each positive
finite size in the T₀ case. -/
theorem t0_profile_iff (hn : 0 < n) :
    (∃ (X : Type) (_ : TopologicalSpace X), T0Space X ∧ Profile X n n a b w b) ↔
      0 < a ∧ 0 < b ∧ a ≤ w ∧ b ≤ w ∧
      w + (if a < w then 1 else 0) + (if b < w then 1 else 0) ≤ n := by
  constructor
  · rintro ⟨X, t, _, h⟩
    have : Finite X := mk_lt_aleph0_iff.mp (by rw [h.size]; exact natCast_lt_aleph0)
    have : Nonempty X := mk_ne_zero_iff.mp (by rw [h.size]; exact_mod_cast hn.ne')
    exact size_constraints h
  rintro ⟨ha, hb, haw, hbw, hr⟩
  exact exists_t0_profile n w a b ha hb haw hbw hr

/-- The complete list of constraints on all six counts at each positive finite size. -/
theorem finite_profile_iff (hn : 0 < n) :
    (∃ (X : Type) (_ : TopologicalSpace X), Profile X n r a b w e) ↔
      0 < a ∧ 0 < b ∧ a ≤ w ∧ b ≤ w ∧
      w + (if a < w then 1 else 0) + (if b < w then 1 else 0) ≤ r ∧
      e ≤ b ∧ r + (b - e) ≤ n ∧ (r < n → b < r ∨ e < b) := by
  constructor
  · rintro ⟨X, t, h⟩
    have : Finite X := mk_lt_aleph0_iff.mp (by rw [h.size]; exact natCast_lt_aleph0)
    have : Nonempty X := mk_ne_zero_iff.mp (by rw [h.size]; exact_mod_cast hn.ne')
    obtain ⟨ha, hb, haw, hbw, hr⟩ := size_constraints h
    exact ⟨ha, hb, haw, hbw, hr, repetition_constraints h⟩
  rintro ⟨ha, hb, haw, hbw, hr, he, hs, hx⟩
  exact exists_finite_profile n r w a b e ha hb haw hbw hr he hs hx

/-- The only profile at size zero has every count zero. -/
theorem empty_profile_iff :
    (∃ (X : Type) (_ : TopologicalSpace X), Profile X 0 r a b w e) ↔
      r = 0 ∧ a = 0 ∧ b = 0 ∧ w = 0 ∧ e = 0 := by
  constructor
  · rintro ⟨X, t, h⟩
    have : IsEmpty X := mk_eq_zero_iff.mp (by simp [h.size])
    have h' := profile_discrete h.size
    exact ⟨by exact_mod_cast h.weight.symm.trans h'.weight,
      by exact_mod_cast h.density.symm.trans h'.density,
      by exact_mod_cast h.lindelofDegree.symm.trans h'.lindelofDegree,
      by exact_mod_cast h.spread.symm.trans h'.spread,
      by exact_mod_cast h.extent.symm.trans h'.extent⟩
  rintro ⟨rfl, rfl, rfl, rfl, rfl⟩
  let : TopologicalSpace Empty := ⊥
  exact ⟨Empty, inferInstance, profile_discrete (by simp)⟩

/-- The triple of the 93-point example first occurs on 47 points. -/
theorem example_triple_iff (hn : 0 < n) :
    (∃ (X : Type) (_ : TopologicalSpace X), T0Space X ∧ Profile X n n 6 42 45 42) ↔
      47 ≤ n := by
  rw [t0_profile_iff hn]
  norm_num

assert_standard_axioms t0_profile_iff
assert_standard_axioms finite_profile_iff
assert_standard_axioms empty_profile_iff
assert_standard_axioms example_triple_iff

end TopologyByExample.Cardinals.Unfloored

end

end _Consolidated_023

-- Source: TopologyByExample.Cardinals.FiniteProfilePresentation
section _Consolidated_024

/-!
# The 93-point presentation space

Six minimal opens and 42 closed points give the density and the
Lindelöf degree. An antichain of 45 points consists of the labels
20 through 39, 62 through 85, and 88. A chain cover with 45 colors
certifies that this antichain has maximum size.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored

open FinitePoset FinitePoset.Pi1Cert.Examples

namespace Examples

private def presentation : Table (Fin 93) sample22851dffSpaceCode.Space where
  point := (Code.equivFin (c := sample22851dffSpaceCode)).symm
  rel i j := (sample22851dffSpaceCode.row i).testBit j
  spec i j := Topology.IsUpperSet.specializes_iff_le (a := ⟨i, i.isLt⟩)
    (b := (⟨j, j.isLt⟩ : sample22851dffSpaceCode.Space))

private def sources : Fin 6 → Fin 93 := ![86, 87, 89, 90, 91, 92]

private def sinks : Fin 42 → Fin 93 :=
  ![0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19,
    40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61]

private def middle : Fin 45 → Fin 93 :=
  ![20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39,
    62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81,
    82, 83, 84, 85, 88]

private def chains : Fin 93 → Fin 45 :=
  ![14, 43, 38, 41, 42, 0, 1, 39, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13,
    43, 38, 41, 42, 0, 1, 39, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14,
    35, 44, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34,
    44, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35,
    36, 37, 38, 39, 40, 41, 42, 43, 44]

set_option maxHeartbeats 1200000 in
-- Verify comparability for the chain cover and antichain on all 93 points in the kernel.
/-- The 93-point finite presentation example has spread 45. -/
theorem finitePresentation22851dff :
    Profile sample22851dffSpaceCode.Space 93 93 6 42 45 42 :=
  presentation.profile_t0 sources sinks middle chains (by decide +kernel)

assert_standard_axioms finitePresentation22851dff

end Examples

end TopologyByExample.Cardinals.Unfloored

end

end _Consolidated_024

-- Source: TopologyByExample.Cardinals.FiniteProfileRanked
section _Consolidated_025

/-!
# Profiles from ranked finite covering spaces

A rank strictly increasing along proper generalizations descends along a covering
when the action preserves it. Each level loses the same factor in size. The
largest level still attains the width since an antichain lifts to an antichain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored

open Cardinal Set Topology

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

open Classical in
/-- The size of a subset, as a sum for use in double counting. -/
def tally [Fintype X] (p : X → Prop) : ℕ := ∑ x, if p x then 1 else 0

open Classical in
omit [TopologicalSpace X] in
theorem tally_eq [Fintype X] (p : X → Prop) : tally p = Fintype.card {x // p x} := by
  simp only [tally, Finset.sum_boole, Nat.cast_id, Fintype.card_subtype]

/-- A ranking with extremal levels meeting every maximal chain and a level
attaining the upper bound on antichains. -/
structure Ranked [Fintype X] (r : X → ℕ) (lo mid hi d l s : ℕ) : Prop where
  strict : ∀ x y, x ⤳ y → x ≠ y → r y < r x
  above : ∀ x, ∃ y, r y = hi ∧ y ⤳ x
  below : ∀ x, ∃ y, r y = lo ∧ x ⤳ y
  upper : tally (fun x ↦ r x = hi) = d
  lower : tally (fun x ↦ r x = lo) = l
  middle : tally (fun x ↦ r x = mid) = s
  bound : ∀ p : X → Prop, (∀ x y, p x → p y → x ⤳ y → x = y) → tally p ≤ s

namespace Ranked

variable [Fintype X] {r : X → ℕ} {lo mid hi d l s n : ℕ}

theorem profile_t0 [T0Space X] (h : Ranked r lo mid hi d l s) (hn : Fintype.card X = n) :
    Profile X n n d l s l := by
  classical
  let enum (p : X → Prop) (j : ℕ) (c : tally p = j) :=
    (Fintype.equivFinOfCardEq ((tally_eq p).symm.trans c)).symm
  let he (i j : ℕ) (c : tally (fun x ↦ r x = i) = j) :=
    enum (fun x ↦ r x = i) j c
  have sep (i j : ℕ) (c : tally (fun x ↦ r x = i) = j)
      (x y : Fin j) (hxy : (he i j c x).val ⤳ (he i j c y).val) : x = y := by
    apply (he i j c).injective
    apply Subtype.ext
    by_contra hne
    have ht := h.strict _ _ hxy hne
    rw [(he i j c x).property, (he i j c y).property] at ht
    exact lt_irrefl _ ht
  have hl : lindelofDegree X = l := by
    refine lindelofDegree_of_generators (fun i ↦ (he lo l h.lower i).val) (sep lo l h.lower) ?_
    intro x
    obtain ⟨y, hy, hxy⟩ := h.below x
    exact ⟨(he lo l h.lower).symm ⟨y, hy⟩, by simpa using hxy⟩
  have hh : #X = n := by rw [mk_fintype, hn]
  refine profile hh ((weight_eq_mk X).trans hh)
    (density_of_generators (fun i ↦ (he hi d h.upper i).val) (sep hi d h.upper) ?_) hl ?_
    ((extent_eq_lindelofDegree X).trans hl)
  · intro x
    obtain ⟨y, hy, hyx⟩ := h.above x
    exact ⟨(he hi d h.upper).symm ⟨y, hy⟩, by simpa using hyx⟩
  · refine le_antisymm ((spread_le_iff X).mpr fun D hd ↦ ?_) ?_
    · have hb := h.bound (· ∈ D) (fun _ _ hx hy hxy ↦ hd.eq_of_specializes hxy hx hy)
      rw [tally_eq] at hb
      rw [mk_fintype]
      exact_mod_cast hb
    · rw [← mk_fin]
      exact mk_le_spread_of_specializes X (fun i ↦ (he mid s h.middle i).val) (sep mid s h.middle)

variable {G : Type} [Group G] [MulAction G X] {f : X → Y}

private theorem scale [Fintype Y] (hf : IsQuotientCoveringMap f G) (p : Y → Prop) :
    tally (fun x ↦ p (f x)) = Nat.card G * tally p := by
  classical
  unfold tally
  rw [← Fintype.sum_fiberwise f, Finset.mul_sum]
  refine Finset.sum_congr rfl fun y _ ↦ ?_
  obtain ⟨x, hx⟩ := hf.surjective y
  have hc : Fintype.card {x // f x = y} = Nat.card G := by
    rw [← Nat.card_eq_fintype_card]
    exact Nat.card_congr (hf.fiberEquivGroup (x := y) ⟨x, hx⟩)
  have e : ∀ z : {x // f x = y}, f z.val = y := fun z ↦ z.property
  simp only [e, Finset.sum_const, Finset.card_univ, hc, smul_eq_mul]

/-- For an invariant ranking the cardinalities and the width all divide
by the order of the deck group. -/
theorem quotient [Finite G] [T0Space Y] (h : Ranked r lo mid hi d l s)
    (hf : IsQuotientCoveringMap f G) (hr : ∀ g : G, ∀ x, r (g • x) = r x)
    {n' d' l' s' k : ℕ} (hk : Nat.card G = k) (hn : Fintype.card X = k * n')
    (hd : d = k * d') (hl : l = k * l') (hs : s = k * s') :
    Profile Y n' n' d' l' s' l' := by
  let : Finite Y := Finite.of_surjective _ hf.surjective
  let := Fintype.ofFinite Y
  subst k
  have hk : 0 < Nat.card G := Nat.card_pos
  let b := Function.surjInv hf.surjective
  have hb : ∀ y, f (b y) = y := Function.surjInv_eq hf.surjective
  let t := fun y ↦ r (b y)
  have ht (x) : t (f x) = r x := by
    obtain ⟨g, he⟩ := hf.apply_eq_iff_mem_orbit.mp (hb (f x))
    exact congrArg r he.symm |>.trans (hr g x)
  have count (i : ℕ) : tally (fun x ↦ r x = i) = Nat.card G * tally (fun y ↦ t y = i) := by
    simpa only [ht] using scale hf (fun y ↦ t y = i)
  have hn' := scale hf (fun _ ↦ True)
  simp only [tally, ↓reduceIte, Finset.sum_const, Finset.card_univ, smul_eq_mul, mul_one] at hn'
  refine profile_t0 (r := t) (lo := lo) (hi := hi) (mid := mid)
    ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ (Nat.eq_of_mul_eq_mul_left hk (hn'.symm.trans hn))
  · intro x y hxy hne
    have ho := hf.isCoveringMap.isOpenMap _ (isOpen_nhdsKer (s := {b y}))
    obtain ⟨z, hz, he⟩ := hxy.mem_open ho ⟨b y, subset_nhdsKer (mem_singleton _), hb y⟩
    rw [← he, ht]
    exact h.strict z (b y) (mem_nhdsKer_singleton.mp hz)
      (fun e ↦ hne (he.symm.trans ((congrArg f e).trans (hb y))))
  · intro x
    obtain ⟨y, hy, hxy⟩ := h.above (b x)
    exact ⟨f y, (ht y).trans hy, by simpa only [hb] using hxy.map hf.continuous⟩
  · intro x
    obtain ⟨y, hy, hxy⟩ := h.below (b x)
    exact ⟨f y, (ht y).trans hy, by simpa only [hb] using hxy.map hf.continuous⟩
  · exact Nat.eq_of_mul_eq_mul_left hk ((count hi).symm.trans (h.upper.trans hd))
  · exact Nat.eq_of_mul_eq_mul_left hk ((count lo).symm.trans (h.lower.trans hl))
  · exact Nat.eq_of_mul_eq_mul_left hk ((count mid).symm.trans (h.middle.trans hs))
  · intro p hp
    apply Nat.le_of_mul_le_mul_left _ hk
    rw [← scale hf, ← hs]
    refine h.bound _ fun x y hx hy hxy ↦ ?_
    have he := hp _ _ hx hy (hxy.map hf.continuous)
    by_contra hn
    apply (h.strict x y hxy hn).ne
    rw [← ht y, ← ht x, he]

end Ranked

end TopologyByExample.Cardinals.Unfloored

end

end _Consolidated_025

-- Source: TopologyByExample.Cardinals.FiniteProfileTables
section _Consolidated_026

/-!
# Specialization tables for finite space constructions

The disjoint sum and one-point extension tables are obtained from their
summands. In a finite one-point compactification the new point is clopen.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored

open Set Topology
open scoped _root_.OnePoint

namespace Table

variable {I J X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- In the discrete topology only equal points specialize. -/
def discrete (X : Type) [TopologicalSpace X] [T1Space X] [DecidableEq X] : Table X X where
  point := Equiv.refl X
  rel x y := decide (x = y)
  spec x y := by simp [specializes_iff_eq]

/-- All points specialize to each other in the indiscrete topology. -/
def indiscrete (I : Type) : Table I (WithTopology I ⊤) where
  point := (WithTopology.equiv I ⊤).symm
  rel _ _ := true
  spec _ _ := by simp [specializes_iff_nhds, IndiscreteTopology.nhds_eq]

/-- The Sierpiński specialization relation is implication in reverse. -/
def sierpinski : Table Bool Prop where
  point := Equiv.propEquivBool.symm
  rel i j := !j || i
  spec i j := by
    change (i = true) ⤳ (j = true) ↔ _
    rw [Topology.IsUpper.specializes_iff]
    cases i <;> cases j <;> simp

/-- Points from distinct summands are incomparable. -/
def sum (t : Table I X) (u : Table J Y) : Table (I ⊕ J) (X ⊕ Y) where
  point := Equiv.sumCongr t.point u.point
  rel
    | .inl i, .inl j => t.rel i j
    | .inr i, .inr j => u.rel i j
    | _, _ => false
  spec i j := by
    cases i <;> cases j
    · exact IsEmbedding.inl.isInducing.specializes_iff.trans (t.spec _ _)
    · exact iff_of_false (fun h ↦ by
        have hm := h.mem_open isOpen_range_inr (mem_range_self _)
        obtain ⟨_, he⟩ := hm
        cases he) Bool.false_ne_true
    · exact iff_of_false (fun h ↦ by
        have hm := h.mem_open isOpen_range_inl (mem_range_self _)
        obtain ⟨_, he⟩ := hm
        cases he) Bool.false_ne_true
    · exact IsEmbedding.inr.isInducing.specializes_iff.trans (u.spec _ _)

/-- In an open extension, every old point specializes to the new point. -/
def openExtension (t : Table I X) : Table (Option I) (OpenExtension X) where
  point := Equiv.optionCongr t.point
  rel
    | _, none => true
    | none, some _ => false
    | some i, some j => t.rel i j
  spec i j := by
    cases j with
    | none => exact iff_of_true (OpenExtension.specializes_point _) rfl
    | some j =>
      cases i with
      | none => exact iff_of_false (fun h ↦ OpenExtension.some_ne_point _
          (OpenExtension.point_specializes_iff.mp h)) Bool.false_ne_true
      | some i => exact OpenExtension.some_specializes_some_iff.trans (t.spec i j)

/-- In a closed extension, the new point specializes to every old point. -/
def closedExtension (t : Table I X) : Table (Option I) (ClosedExtension X) where
  point := Equiv.optionCongr t.point
  rel
    | none, _ => true
    | some _, none => false
    | some i, some j => t.rel i j
  spec i j := by
    cases i with
    | none => exact iff_of_true (ClosedExtension.point_specializes _) rfl
    | some i =>
      cases j with
      | none => exact iff_of_false (ClosedExtension.not_some_specializes_point _) Bool.false_ne_true
      | some j =>
        exact ClosedExtension.isEmbedding_some.isInducing.specializes_iff.trans (t.spec i j)

/-- In a one-point compactification of a compact space, the new point is clopen. -/
def compactification (t : Table I X) [CompactSpace X] : Table (Option I) (OnePoint X) where
  point := Equiv.optionCongr t.point
  rel
    | none, none => true
    | some i, some j => t.rel i j
    | _, _ => false
  spec i j := by
    cases i <;> cases j
    · exact iff_of_true specializes_rfl rfl
    · exact iff_of_false OnePoint.not_specializes_infty_coe Bool.false_ne_true
    · have ho : IsOpen ({∞} : Set (OnePoint X)) := by
        rw [OnePoint.isOpen_iff_of_mem (mem_singleton _)]
        have he : ((↑) : X → OnePoint X) ⁻¹' {∞} = ∅ := by ext; simp
        rw [he, compl_empty]
        exact ⟨isClosed_univ, isCompact_univ⟩
      exact iff_of_false (ho.not_specializes (OnePoint.coe_ne_infty _) (mem_singleton _))
        Bool.false_ne_true
    · exact OnePoint.specializes_coe.trans (t.spec _ _)

end Table

end TopologyByExample.Cardinals.Unfloored

end

end _Consolidated_026

-- Source: TopologyByExample.Cardinals.FiniteProfileElementary
section _Consolidated_027

/-!
# Discrete spaces, Sierpiński spaces and finite one-point constructions

For each example the six parameters are size, weight, density,
Lindelöf degree, spread and extent, in that order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored

namespace Examples

theorem emptySpace : Profile Empty 0 0 0 0 0 0 :=
  profile_discrete (by simp)

theorem onePointSpace : Profile Unit 1 1 1 1 1 1 :=
  profile_discrete (by simp)

theorem finiteDiscrete : Profile Bool 2 2 2 2 2 2 :=
  profile_discrete (by simp)

theorem discreteThree : Profile (Fin 3) 3 3 3 3 3 3 :=
  profile_discrete (by simp)

theorem threePointDiscrete : Profile ThreePointDiscrete 3 3 3 3 3 3 :=
  discreteThree

theorem sierpinskiSpace : Profile Prop 2 2 1 1 1 1 :=
  Table.sierpinski.profile_t0 ![true] ![false] ![true] (fun _ ↦ 0) (by decide +kernel)

theorem onePointOpenExtension : Profile (OpenExtension Unit) 2 2 1 1 1 1 :=
  (Table.discrete Unit).openExtension.profile_t0 ![some ()] ![none] ![none]
    (fun _ ↦ 0) (by decide +kernel)

theorem particularPointFinite : Profile (ClosedExtension Bool) 3 3 1 2 2 2 :=
  (Table.discrete Bool).closedExtension.profile_t0 ![none] ![some false, some true]
    ![some false, some true] (fun i ↦ if i = some true then 1 else 0) (by decide +kernel)

theorem excludedPointCountable : Profile (OpenExtension Bool) 3 3 2 1 2 1 :=
  (Table.discrete Bool).openExtension.profile_t0 ![some false, some true] ![none]
    ![some false, some true] (fun i ↦ if i = some true then 1 else 0) (by decide +kernel)

theorem opcSierpinskiSpace : Profile (OnePoint Prop) 3 3 2 2 2 2 :=
  Table.sierpinski.compactification.profile_t0 ![none, some true] ![none, some false]
    ![none, some true] (fun i ↦ if i = none then 1 else 0) (by decide +kernel)

theorem pointPlusSierpinski : Profile (Unit ⊕ Prop) 3 3 2 2 2 2 :=
  ((Table.discrete Unit).sum Table.sierpinski).profile_t0
    ![.inl (), .inr true] ![.inl (), .inr false] ![.inl (), .inr true]
    (Sum.elim (fun _ ↦ 0) (fun _ ↦ 1)) (by decide +kernel)

private def chainThree : Table (Fin 3) (Topology.WithUpper (Fin 3)) where
  point := Topology.WithUpper.toUpper
  rel i j := decide (j ≤ i)
  spec i j := by
    rw [Topology.IsUpper.specializes_iff, decide_eq_true_eq]
    rfl

theorem rightOrderReverseWellOrdered :
    Profile (Topology.WithUpper (Fin 3)) 3 3 1 1 1 1 :=
  chainThree.profile_t0 ![2] ![0] ![1] (fun _ ↦ 0) (by decide +kernel)

end Examples

end TopologyByExample.Cardinals.Unfloored

end

end _Consolidated_027

-- Source: TopologyByExample.Cardinals.FiniteProfileIndiscrete
section _Consolidated_028

/-!
# Examples with indistinguishable points

In each example the transversal counts distinct least neighbourhoods.
A closed extension of a nontrivial indiscrete space has no closed point,
whereas its open extension has exactly one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored

namespace Examples

local notation "PairSpace" => WithTopology Bool ⊤
local notation "TripleSpace" => WithTopology (Fin 3) ⊤

theorem indiscretePair : Profile PairSpace 2 1 1 1 1 0 :=
  (Table.indiscrete Bool).profile_all ![false] ![false] ![false] (fun _ ↦ 0)
    ![false] Fin.elim0 (by decide +kernel) (by decide +kernel)

theorem twoPointIndiscrete :
    Profile SampleTrivialResolutions.TwoPointIndiscrete 2 1 1 1 1 0 := indiscretePair

theorem indiscreteThree : Profile TripleSpace 3 1 1 1 1 0 :=
  (Table.indiscrete (Fin 3)).profile_all ![0] ![0] ![0] (fun _ ↦ 0)
    ![0] Fin.elim0 (by decide +kernel) (by decide +kernel)

theorem indiscretePairOpenExtension : Profile (OpenExtension PairSpace) 3 2 1 1 1 1 :=
  (Table.indiscrete Bool).openExtension.profile_all ![some false] ![none] ![none] (fun _ ↦ 0)
    ![some false, none] ![none] (by decide +kernel) (by decide +kernel)

theorem indiscretePairClosedExtension : Profile (ClosedExtension PairSpace) 3 2 1 1 1 0 :=
  (Table.indiscrete Bool).closedExtension.profile_all ![none] ![some false] ![none] (fun _ ↦ 0)
    ![some false, none] Fin.elim0 (by decide +kernel) (by decide +kernel)

theorem indiscreteThreeOpenExtension : Profile (OpenExtension TripleSpace) 4 2 1 1 1 1 :=
  (Table.indiscrete (Fin 3)).openExtension.profile_all ![some 0] ![none] ![none] (fun _ ↦ 0)
    ![some 0, none] ![none] (by decide +kernel) (by decide +kernel)

theorem indiscreteThreeClosedExtension : Profile (ClosedExtension TripleSpace) 4 2 1 1 1 0 :=
  (Table.indiscrete (Fin 3)).closedExtension.profile_all ![none] ![some 0] ![none] (fun _ ↦ 0)
    ![some 0, none] Fin.elim0 (by decide +kernel) (by decide +kernel)

theorem pointPlusIndiscretePair : Profile (Unit ⊕ PairSpace) 3 2 2 2 2 1 :=
  ((Table.discrete Unit).sum (Table.indiscrete Bool)).profile_all
    ![.inl (), .inr true] ![.inl (), .inr true] ![.inl (), .inr true]
    (Sum.elim (fun _ ↦ 0) (fun _ ↦ 1)) ![.inl (), .inr true] ![.inl ()]
    (by decide +kernel) (by decide +kernel)

theorem twoIndiscretePairs : Profile (PairSpace ⊕ PairSpace) 4 2 2 2 2 0 :=
  ((Table.indiscrete Bool).sum (Table.indiscrete Bool)).profile_all
    ![.inl true, .inr true] ![.inl true, .inr true] ![.inl true, .inr true]
    (Sum.elim (fun _ ↦ 0) (fun _ ↦ 1)) ![.inl true, .inr true] Fin.elim0
    (by decide +kernel) (by decide +kernel)

end Examples

end TopologyByExample.Cardinals.Unfloored

end

end _Consolidated_028

-- Source: TopologyByExample.Cardinals.FiniteProfileOrders
section _Consolidated_029

/-!
# Crown, pseudocircle and finite powers of the Sierpiński space

The crown and the pseudocircle have the same two-level order. In
the Sierpiński cube the single-coordinate true assignments form an
antichain of three points. The three chains extend these in cyclic
order by adjoining a second true coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored

namespace Examples

private theorem crown_iff (x y : FourPointCrown) :
    x ⤳ y ↔ x = y ∨ (y.top = false ∧ x.top = true) := by
  rw [specializes_iff_forall_open]
  constructor
  · intro h
    let U := {z : FourPointCrown | z = y ∨ (y.top = false ∧ z.top = true)}
    have ho : IsOpen U := by
      rintro z (rfl | ⟨_, hz⟩) h w hw
      · exact Or.inr ⟨h, hw⟩
      · exact (Bool.false_ne_true (h.symm.trans hz)).elim
    exact h U ho (Or.inl rfl)
  · rintro (rfl | ⟨hy, hx⟩) V hv h
    · exact h
    · exact hv y h hy x hx

private def crown : Table (Bool × Bool) FourPointCrown where
  point := ⟨fun i ↦ ⟨i.1, i.2⟩, fun x ↦ (x.top, x.side), fun _ ↦ rfl, fun _ ↦ rfl⟩
  rel i j := decide (i = j ∨ (j.1 = false ∧ i.1 = true))
  spec i j := by
    rw [crown_iff, decide_eq_true_eq]
    exact or_congr (by simp [FourPointCrown.mk.injEq, Prod.ext_iff]) Iff.rfl

theorem fourPointCrown : Profile FourPointCrown 4 4 2 2 2 2 := by
  have := FourPointCrown.t0Space
  exact crown.profile_t0 ![(true, false), (true, true)] ![(false, false), (false, true)]
    ![(true, false), (true, true)] (fun i ↦ if i.2 then 1 else 0) (by decide +kernel)

private def circle : Table Pseudocircle Pseudocircle where
  point := Equiv.refl _
  rel x y := decide (y ≤ x)
  spec _ _ := Topology.IsUpperSet.specializes_iff_le.trans decide_eq_true_iff.symm

theorem pseudocircle : Profile Pseudocircle 4 4 2 2 2 2 :=
  circle.profile_t0 ![.b₀, .b₁] ![.a₀, .a₁] ![.a₀, .a₁]
    (fun | .b₀ | .a₀ => 0 | .b₁ | .a₁ => 1) (by decide +kernel)

private def square : Table (Bool × Bool) (Prop × Prop) where
  point := Equiv.prodCongr Table.sierpinski.point Table.sierpinski.point
  rel i j := Table.sierpinski.rel i.1 j.1 && Table.sierpinski.rel i.2 j.2
  spec i j := specializes_prod.trans ((and_congr (Table.sierpinski.spec i.1 j.1)
    (Table.sierpinski.spec i.2 j.2)).trans (by simp [Bool.and_eq_true]))

theorem sierpinskiSquare : Profile (Prop × Prop) 4 4 1 1 2 1 :=
  square.profile_t0 ![(true, true)] ![(false, false)] ![(false, true), (true, false)]
    (fun i ↦ if i = (false, true) then 1 else 0) (by decide +kernel)

private def cube : Table (Fin 3 → Bool) SierpinskiCube where
  point := Equiv.arrowCongr (Equiv.refl _) Table.sierpinski.point
  rel x y := decide (∀ i, Table.sierpinski.rel (x i) (y i) = true)
  spec x y := by
    rw [specializes_pi, decide_eq_true_eq]
    exact forall_congr' fun i ↦ Table.sierpinski.spec (x i) (y i)

private def cubeChain (x : Fin 3 → Bool) : Fin 3 :=
  if x 2 then
    if x 1 then (if x 0 then 0 else 1) else 2
  else if x 1 && !x 0 then 1 else 0

theorem sierpinskiCube : Profile SierpinskiCube 8 8 1 1 3 1 :=
  cube.profile_t0 ![fun _ ↦ true] ![fun _ ↦ false]
    (fun i j ↦ decide (i = j)) cubeChain (by decide +kernel)

end Examples

end TopologyByExample.Cardinals.Unfloored

end

end _Consolidated_029
