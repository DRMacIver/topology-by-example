/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Split
public import TopologyByExample.Wip.LiphamComplexity.Obstruction
public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1

/-!
# The Polish existence question with moving countable cuts

Countably many pairs of anchors may now have arbitrary analytic sets of eligible
sites. We deduce positive consistency from the construction under constructibility
and negative consistency from Martin's axiom at the first uncountable cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

open Forcing DescriptiveSetTheory SetTheory Cardinal CardinalCharacteristics

variable {X : Type} [TopologicalSpace X] {d : ℕ → X}

/-- The sites of a fixed list in a pair of anchors give an example of a region. -/
def Anchors.region (a : Anchors d) : Region X where
  left := a.left
  right := a.right
  sites := range d ∩ (a.left ∪ a.right)ᶜ
  left_open := a.left_open
  right_open := a.right_open
  left_ne := a.left_ne
  right_ne := a.right_ne
  remaining := inter_subset_right
  separate := by
    intro x
    obtain ⟨i, hi⟩ := x.property.1
    obtain ⟨k, -, h⟩ := a.split (i + 1)
    let S : Set ↥(range d ∩ (a.left ∪ a.right)ᶜ) := Subtype.val ⁻¹' (d '' Iio k)
    have hs : S.Finite := ((finite_Iio k).image d).preimage Subtype.val_injective.injOn
    refine ⟨S, hs, fun y hy ↦ ?_⟩
    obtain ⟨j, hj⟩ := y.property.1
    have hj' : k ≤ j := le_of_not_gt fun h' ↦ hy ⟨j, h', hj⟩
    obtain ⟨C, hc, h1, h2⟩ := h (j + 1)
    exact ⟨C, hc, h1 i (Nat.lt_succ_self i) hi.symm,
      h2 j hj' (Nat.lt_succ_self j) hj.symm⟩

theorem Anchors.mem_region (a : Anchors d) {c : X → Bool} {b : Bool}
    (h : c ∘ d ∈ a.colours b) : c ∈ a.region.colours b := by
  obtain ⟨U, V, hu, hv, hl, hr, hd, h⟩ := h
  have he : (U ∪ V)ᶜ ⊆ range d := by
    intro x hx
    obtain ⟨i, hi, -⟩ := h x hx
    exact ⟨i, hi.symm⟩
  refine ⟨(U ∪ V)ᶜ, U, V, (countable_range d).mono he, fun x hx ↦ ?_,
    fun x hx ↦ ?_, hu, hv, hl, hr, hd, Subset.rfl⟩
  · exact ⟨he hx, fun e ↦ hx ((union_subset_union hl hr) e)⟩
  · obtain ⟨i, rfl, hi⟩ := h x hx
    exact hi

/-- The stock is countable, with no cardinality bound on its analytic sets of sites. -/
def MovingPolishExample : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (_ : PolishSpace X) (_ : Nontrivial X)
    (_ : BiconnectedSpace X), ¬HasDispersionPoint X ∧
      ∃ (ι : Type) (_ : Countable ι) (r : ι → Region X),
        (∀ i, AnalyticSet (r i).sites) ∧ ∀ c, ∃ i b, c ∈ (r i).colours b

/-- The localized example is also an example with the weaker condition. -/
theorem moving_of_localized (h : LocalizedPolishExample) : MovingPolishExample := by
  obtain ⟨Y, _, _, _, _, hn, u, A, hc, hA⟩ := h
  refine ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance, hn, A, hc.to_subtype,
    fun a ↦ a.val.region, ?_, fun c ↦ ?_⟩
  · intro a
    borelize Y
    have hs : a.val.region.sites.Countable := (countable_range u).mono inter_subset_left
    exact hs.measurableSet.analyticSet
  · obtain ⟨a, ha, b, hb⟩ := hA (c ∘ u)
    exact ⟨⟨a, ha⟩, b, a.mem_region hb⟩

/-- Even the weaker hypothesis implies that the pseudointersection number is ℵ₁. -/
theorem p_eq_of_moving (h : MovingPolishExample) : pseudoIntersectionNumber = ℵ₁ := by
  obtain ⟨Y, _, _, _, _, hn, ι, _, r, hs, hc⟩ := h
  refine le_antisymm (le_of_not_gt fun hp ↦ ?_) aleph_one_le_pseudoIntersectionNumber
  obtain ⟨c, _, -, ht⟩ := split_regions le_rfl hp isClosed_univ.analyticSet
    (fun _ hf ↦ isPreconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion hn hf)
    (mk_le_aleph0.trans (aleph0_le_aleph 1)) r hs
  obtain ⟨i, b, hi⟩ := hc c
  exact ht c (fun _ _ ↦ rfl) i b hi

/-- The existence statement with moving countable sets fails under MA at ℵ₁. -/
theorem not_moving_of_ma (hma : MartinsAxiomKappa ℵ₁) : ¬MovingPolishExample := by
  rintro ⟨Y, _, _, _, _, hn, ι, _, r, hs, hc⟩
  have hm : MartinsAxiomSigmaCentred ℵ₁ :=
    fun P _ _ hP ↦ hma P (isSigmaCentred_ccc hP)
  obtain ⟨c, _, -, ht⟩ := split_regions_sigma le_rfl hm isClosed_univ.analyticSet
    (fun _ hf ↦ isPreconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion hn hf)
    (mk_le_aleph0.trans (aleph0_le_aleph 1)) r hs
  obtain ⟨i, b, hi⟩ := hc c
  exact ht c (fun _ _ ↦ rfl) i b hi

/-- Consistency split for monochromatic countable separators with a countable
stock of regions. -/
noncomputable def movingPolishSplit : SplitByConsistentHypotheses MovingPolishExample where
  pos := Satisfies (Set.univ : Set ZFSet.{0}) axL.{0}
  neg := MartinsAxiomKappa ℵ₁
  posConsistent := axLConsistentWithZFC
  negConsistent := martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC
  of_pos := fun h ↦ moving_of_localized
    (localized_of_induction (vidnyanszkyCoanalyticInduction_of_satisfies_axL h))
  not_of_neg := not_moving_of_ma

end TopologyByExample.LiphamComplexity
