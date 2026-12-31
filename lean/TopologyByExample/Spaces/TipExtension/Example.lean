/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TipExtension.Covers
public import TopologyByExample.Theorems.TipExtension.Compact
public import TopologyByExample.Theorems.TipExtension.Prefixes
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.DenseSets

/-!
# Selecting ultrafilters on an uncountable Cantor tree

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, adapting and extending an argument supplied to the project.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TipExtension

noncomputable section

open Cardinal MrowkaQSetConstruction

/-- Under this axiom the tower number equals the continuum. -/
theorem tower (ma : SetTheory.MartinsAxiomSigmaCentredFull) : towerNumber = 𝔠 :=
  towerNumber_le_continuum.antisymm
    ((SetTheory.pseudoIntersectionNumber_eq_continuum_of_maSigmaCentred ma).ge.trans
      CardinalCharacteristics.pseudoIntersectionNumber_le_towerNumber)

variable (ma : SetTheory.MartinsAxiomSigmaCentredFull)
    (nch : Cardinal.continuum.{0} ≠ ℵ₁)

/-- Fix a free ultrafilter with the singleton selection rule. -/
def selected : Ultrafilter ℕ := (UltrafilterSelection.exists_selecting (tower ma)).choose

theorem free : (selected ma : Filter ℕ) ≤ cofinite :=
  (UltrafilterSelection.exists_selecting (tower ma)).choose_spec.1

theorem selects : UltrafilterSelection.Selects (selected ma) :=
  (UltrafilterSelection.exists_selecting (tower ma)).choose_spec.2

/-- The tree of finite prefixes with one new point for each member of an ℵ₁-sized Q-set. -/
abbrev Example (ma : SetTheory.MartinsAxiomSigmaCentredFull)
    (_nch : Cardinal.continuum.{0} ≠ ℵ₁) :=
  Space (branches cantorQ (selected ma))

theorem cardinality : #(Example ma nch) = ℵ₁ := by
  rw [Cardinal.mk_congr (equiv (branches cantorQ (selected ma))), mk_sum,
    Cardinal.lift_id, Cardinal.lift_id, mk_nat, cantorQ_card]
  exact Cardinal.add_eq_right (aleph0_le_aleph 1) (aleph0_le_aleph 1)

theorem completelyNormal : CompletelyNormalSpace (Example ma nch) := by
  have : CompletelyNormalSpace (MrowkaQSet cantorQ) :=
    MrowkaQSet.completelyNormalSpace ma nch cantorQ_card.le
  exact completely_normal (branches_code (free ma))

theorem extremal : ExtremallyDisconnected (Example ma nch) :=
  (selection (branches_select (Q := cantorQ) (selects ma))).1

theorem strongFan : FanTightness .one (Example ma nch) :=
  (selection (branches_select (Q := cantorQ) (selects ma))).2

theorem stronglyKC : StronglyKCSpace (Example ma nch) :=
  strongly_kc (branches_free (free ma))

theorem notPara : ¬ParaLindelofSpace (Example ma nch) := by
  have : Uncountable cantorQ :=
    not_countable_iff.mp fun h ↦ cantorQ_uncountable (countable_coe_iff.mp h)
  exact not_para

variable {I : Type*} {U : I → Ultrafilter ℕ}

theorem dense_isolated : DenseIsolatedPoints (Space U) := by
  refine (dense (U := U)).mono ?_
  rintro _ ⟨n, rfl⟩
  exact isolated n

theorem locally_countable : LocallyCountableSpace (Space U) := by
  constructor
  rintro (n | i)
  · exact ⟨_, (isolated n).mem_nhds rfl, countable_singleton _⟩
  exact ⟨range (chart U i), (embedding i).isOpen_range.mem_nhds
    ⟨SingleUltrafilter.point (U i), rfl⟩, countable_range _⟩

theorem uncountable_tips [Uncountable I] :
    ¬∀ s : Set (Space U), ¬s.Countable → ∃ x, AccPt x (𝓟 s) := by
  intro h
  let f := @Space.tip I U
  have hi : Function.Injective f := fun _ _ he ↦ Space.tip.inj he
  have hu : ¬(range f).Countable := by
    intro hc
    have := hc.to_subtype
    exact not_countable_iff.mpr ‹Uncountable I› (rangeFactorization_injective.mpr hi).countable
  obtain ⟨x, hx⟩ := h _ hu
  have ho : IsOpen ((range f \ {x})ᶜ) :=
    (show IsClosed (range f \ {x}) from
      image_preimage_eq_of_subset (sdiff_subset : range f \ {x} ⊆ range f) ▸
        tips_closed (f ⁻¹' (range f \ {x}))).isOpen_compl
  obtain ⟨y, ⟨hy, hy'⟩, hne⟩ := accPt_iff_nhds.mp hx _ (ho.mem_nhds (by simp))
  exact hy ⟨hy', hne⟩

theorem extent : ¬∀ s : Set (Example ma nch), ¬s.Countable → ∃ x, AccPt x (𝓟 s) := by
  have : Uncountable cantorQ :=
    not_countable_iff.mp fun h ↦ cantorQ_uncountable (countable_coe_iff.mp h)
  exact uncountable_tips

end

end TopologyByExample.TipExtension
