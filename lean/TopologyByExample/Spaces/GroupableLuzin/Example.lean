/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GroupableLuzin.Subcovers
public import TopologyByExample.Spaces.CondensedLuzin
public import TopologyByExample.Spaces.MichaelCovers
import all TopologyByExample.Spaces.SpecialLuzinMenger
import all TopologyByExample.Theorems.CoverGames

/-!
# A Baire Rothberger space with groupable ω-subcovers failing ω-Menger

Under CH enlarge a Luzin subset of the countable product of the integers whose
pairwise sums already cover the whole group. The Luzin property gives Rothberger
selection and the enlargement gives groupable ω-subcovers. Pairs summing to
arbitrarily prescribed sequences obstruct finite ω-selections.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.GroupableLuzin

open Cardinal TopologicalSpace LuzinGeneric

open CoverGames SelectionPrinciples

variable {X : Type} [TopologicalSpace X] {Y : Set X}

/-- A second-countable Luzin subspace is concentrated on a countable dense set,
so we can choose one set from each open cover in a sequence to cover the space. -/
theorem rothberger_of_luzin [SecondCountableTopology X] (hY : IsLuzinSet Y) :
    Wins .point .one .sequence Y := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense Y
  apply MichaelModification.rothberger_of_concentrated hc
  intro U ho hu
  exact hY.countable_of_isMeagre
    (isClosed_compl_and_isNowhereDense_compl.mpr ⟨ho, hd.mono hu⟩).2.isMeagre

variable [MeasurableSpace X] [BorelSpace X] [T1Space X]
  [PerfectSpace X] [BaireSpace X]

/-- Every nonempty ambient open set contains uncountably many points of the enlargement. -/
theorem ExtendsCovers.uncountable_inter (h : ExtendsCovers Y)
    {U : Set X} (ho : IsOpen U) (hne : U.Nonempty) : ¬(Y ∩ U).Countable := by
  intro hc
  let D := Uᶜ ∪ (Y ∩ U)
  have hs : Y ⊆ D := fun x hx ↦ or_iff_not_imp_left.mpr fun hx' ↦ ⟨hx, not_not.mp hx'⟩
  obtain ⟨T, _, _, ht, he⟩ := h (fun _ ↦ D)
    (fun _ ↦ ho.isClosed_compl.measurableSet.union hc.measurableSet)
    (fun _ ha ↦ ⟨0, ha.trans hs⟩)
  have hsub : U ⊆ Tᶜ ∪ (Y ∩ U) := by
    intro x hx
    by_cases hxt : x ∈ T
    · obtain ⟨_, hh⟩ := he {x} (by simpa using hxt)
      exact Or.inr ((hh (show x ∈ (↑({x} : Finset X) : Set X) by simp)).resolve_left
        (not_not.mpr hx))
    exact Or.inl hxt
  exact not_isMeagre_of_isOpen ho hne ((ht.union (LuzinCH.isMeagre_of_countable hc)).mono hsub)

/-- The enlargement is Baire because its condensed part is all of it. -/
theorem ExtendsCovers.baireSpace [SecondCountableTopology X] (h : ExtendsCovers Y)
    (hY : IsLuzinSet Y) : BaireSpace Y := by
  have he : condensedPart Y = Y := by
    refine Subset.antisymm condensedPart_subset fun x hx ↦ ⟨hx, fun U hu hc ↦ ?_⟩
    obtain ⟨V, hvu, ho, hv⟩ := mem_nhds_iff.mp hu
    exact h.uncountable_inter ho ⟨x, hv⟩ (hc.mono (inter_subset_inter_right _ hvu))
  have hb := hY.baireSpace_condensedPart
  rw [he] at hb
  exact hb

end TopologyByExample.GroupableLuzin

namespace TopologyByExample

open Cardinal TopologicalSpace CoverGames SelectionPrinciples

/-- Under CH, enlarge the special Luzin set to make countable covers extend to
comeager Borel supersets. -/
@[expose] def groupableLuzinSet : Set (ℕ → ℤ) :=
  if h : continuum.{0} = aleph 1 then
    (GroupableLuzin.exists_extension h (SpecialLuzinSpace.isLuzinSet h)).choose
  else ∅

/-- A Luzin subspace of the countable power of the integers with groupable ω-subcovers. -/
abbrev GroupableLuzinSpace := groupableLuzinSet

namespace GroupableLuzinSpace

/-- The product of the discrete integer alphabets induces a clopen basis. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace GroupableLuzinSpace :=
  zeroDimensionalSpace_of_isInducing Topology.IsInducing.subtypeVal

theorem metrizableSpace : MetrizableSpace GroupableLuzinSpace := inferInstance

theorem secondCountableTopology : SecondCountableTopology GroupableLuzinSpace := inferInstance

variable (hCH : continuum.{0} = aleph 1)
include hCH

private theorem spec : specialLuzinSet ⊆ groupableLuzinSet ∧
    IsLuzinSet groupableLuzinSet ∧ GroupableLuzin.ExtendsCovers groupableLuzinSet := by
  rw [groupableLuzinSet, dite_eq_left hCH]
  exact (GroupableLuzin.exists_extension hCH (SpecialLuzinSpace.isLuzinSet hCH)).choose_spec

theorem isLuzinSet : IsLuzinSet groupableLuzinSet := (spec hCH).2.1

theorem nontrivial : Nontrivial GroupableLuzinSpace := by
  by_contra h
  have := not_nontrivial_iff_subsingleton.mp h
  exact (isLuzinSet hCH).not_countable_type inferInstance

theorem nonempty : Nonempty GroupableLuzinSpace :=
  have := nontrivial hCH
  inferInstance

theorem cardinalityContinuum : CardinalityContinuum GroupableLuzinSpace :=
  (isLuzinSet hCH).cardinalityContinuum_of_ch hCH

/-- The sumset is already full on the original Luzin subset. -/
theorem full_sumset (z : ℕ → ℤ) :
    ∃ x ∈ groupableLuzinSet, ∃ y ∈ groupableLuzinSet, x + y = z := by
  obtain ⟨x, hx, y, hy, hxy⟩ := SpecialLuzinSpace.full_sumset hCH z
  exact ⟨x, (spec hCH).1 hx, y, (spec hCH).1 hy, hxy⟩

/-- The extension property of countable families of Borel sets. -/
theorem extendsCovers : GroupableLuzin.ExtendsCovers groupableLuzinSet := (spec hCH).2.2

theorem baireSpace : BaireSpace GroupableLuzinSpace :=
  (extendsCovers hCH).baireSpace (isLuzinSet hCH)

theorem rothberger : Wins .point .one .sequence GroupableLuzinSpace :=
  GroupableLuzin.rothberger_of_luzin (isLuzinSet hCH)

theorem omegaChooseGroupable : OmegaChooseGroupable GroupableLuzinSpace :=
  (extendsCovers hCH).groupable

/-- Pairs whose sums grow fast defeat every finite selection. -/
theorem not_omegaMenger : ¬ Wins .omega .fin .sequence GroupableLuzinSpace := by
  apply ForbiddenTriples.no_bound (k := .omega) _ (fun x ↦ x.val)
    (fun n ↦ (continuous_apply n).comp continuous_subtypeVal) (fun _ hs ↦ hs)
  intro b
  obtain ⟨x, hx, y, hy, he⟩ := full_sumset hCH (fun n ↦ b n + b n)
  refine ⟨{⟨x, hx⟩, ⟨y, hy⟩}, (finite_singleton _).insert _, fun n ↦ ?_⟩
  rcases le_or_gt (b n) (x n) with h | h
  · exact ⟨_, Or.inl rfl, h⟩
  exact ⟨_, Or.inr rfl, le_of_not_gt fun h' ↦ (add_lt_add h h').ne (congrFun he n)⟩

/-- Even for zero-dimensional Baire spaces, Rothberger selection and groupable
ω-subcovers need not imply ω-Rothberger selection. -/
theorem not_omegaRothberger : ¬ Wins .omega .one .sequence GroupableLuzinSpace :=
  fun h ↦ not_omegaMenger hCH h.finite

/-- In fact the square already fails the Menger property. -/
theorem square_not_menger :
    ¬ Wins .point .fin .sequence (GroupableLuzinSpace × GroupableLuzinSpace) := by
  apply ForbiddenTriples.no_bound _ (fun x ↦ x.1.val + x.2.val)
  · intro n
    exact (continuous_apply n).comp ((continuous_subtypeVal.comp continuous_fst).add
      (continuous_subtypeVal.comp continuous_snd))
  · rintro _ ⟨x, rfl⟩
    exact finite_singleton _
  · intro b
    obtain ⟨x, hx, y, hy, he⟩ := full_sumset hCH b
    exact ⟨{(⟨x, hx⟩, ⟨y, hy⟩)}, ⟨_, rfl⟩, fun n ↦ ⟨_, rfl, (congrFun he n).ge⟩⟩

end GroupableLuzinSpace

end TopologyByExample
