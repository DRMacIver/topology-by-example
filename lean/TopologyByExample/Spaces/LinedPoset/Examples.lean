/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Spaces.FiniteSubsetOrder.Examples
public import TopologyByExample.Spaces.LinedPoset.Star
public import TopologyByExample.Spaces.LinedPoset.Wings

/-!
# Two sizes of stars and paired wings with lines attached

The star and the paired wings with lines attached, over the real numbers and over an index set
with more than `2 ^ 𝔠` elements.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample

open LinedPoset LinedPoset.Space

/-- A dense set contains every isolated point. -/
theorem LinedPoset.lt_density {X ι : Type} [TopologicalSpace X] {f : ι → X}
    (hf : Function.Injective f) (ho : ∀ i, IsOpen {f i}) {κ : Cardinal.{0}} (h : κ < #ι) :
    ¬Cardinals.density X ≤ κ := by
  rw [not_le]
  obtain ⟨D, hD, hc⟩ := Cardinals.exists_dense_mk_le_density X
  refine h.trans_le (le_trans ?_ hc)
  have hmem (i : ι) : f i ∈ D := by
    obtain ⟨x, rfl, hx⟩ := hD.inter_open_nonempty _ (ho i) ⟨_, rfl⟩
    exact hx
  exact mk_le_of_injective (f := fun i ↦ (⟨_, hmem i⟩ : D)) fun i j h ↦
    hf (congrArg Subtype.val h)

namespace LinedStar

/-- A nonempty star. -/
theorem nonempty {ι : Type} : Nonempty (LinedStar ι) := ⟨sup none⟩

private theorem injective {ι : Type} :
    Function.Injective fun i : ι ↦ (pt ⟨i⟩ : LinedStar ι) := fun i j h ↦ by simpa using h

/-- The star over the real numbers has at most `𝔠` points. -/
theorem card_real : #(LinedStar ℝ) ≤ 𝔠 := mk_le aleph0_le_continuum mk_real.le

/-- The star over the real numbers is not weakly Lindelöf. -/
theorem real_not_weaklyLindelof : ¬WeaklyLindelofSpace (LinedStar ℝ) := not_weaklyLindelof

/-- The star over the large index set. -/
abbrev Large : Type := LinedStar FiniteSubsetOrder.Index

/-- The large star has more than `2 ^ 𝔠` points. -/
theorem large_card : ¬#Large ≤ 2 ^ 𝔠 :=
  not_le.2 (FiniteSubsetOrder.lt_mk_index.trans_le (mk_le_of_injective injective))

/-- The large star has no dense set of size at most `𝔠`. -/
theorem large_density : ¬Cardinals.density Large ≤ 𝔠 :=
  lt_density injective (fun _ ↦ isOpen_pt (isMax _)) FiniteSubsetOrder.continuum_lt_mk_index

/-- The large star is not weakly Lindelöf. -/
theorem large_not_weaklyLindelof : ¬WeaklyLindelofSpace Large := not_weaklyLindelof

end LinedStar

namespace LinedWings

open LinedWingsPoint

/-- The paired wings are nonempty. -/
theorem nonempty {ι : Type} : Nonempty (LinedWings ι) := ⟨pt hinge⟩

private theorem injective {ι : Type} :
    Function.Injective fun i : ι ↦ (pt (cell i .middle) : LinedWings ι) :=
  fun _ _ h ↦ (cell.inj (Space.pt.inj h)).1

/-- The paired wings over the real numbers have at most `𝔠` points. -/
theorem card_real : #(LinedWings ℝ) ≤ 𝔠 := mk_le aleph0_le_continuum mk_real.le

/-- The paired wings over the real numbers do not have countable extent. -/
theorem real_not_countableExtent :
    ¬∀ s : Set (LinedWings ℝ), ¬s.Countable → ∃ x, AccPt x (Filter.principal s) :=
  not_countableExtent

/-- The paired wings over the large index set. -/
abbrev Large : Type := LinedWings FiniteSubsetOrder.Index

/-- The large paired wings have more than `2 ^ 𝔠` points. -/
theorem large_card : ¬#Large ≤ 2 ^ 𝔠 :=
  not_le.2 (FiniteSubsetOrder.lt_mk_index.trans_le (mk_le_of_injective injective))

/-- The large paired wings have no dense set of size at most `𝔠`. -/
theorem large_density : ¬Cardinals.density Large ≤ 𝔠 :=
  lt_density injective (fun i ↦ isOpen_pt (isMax_cell i rfl))
    FiniteSubsetOrder.continuum_lt_mk_index

/-- The large paired wings do not have countable extent. -/
theorem large_not_countableExtent :
    ¬∀ s : Set Large, ¬s.Countable → ∃ x, AccPt x (Filter.principal s) := not_countableExtent

end LinedWings

end TopologyByExample
