/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ContinuaAndDimension
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.Theorems.PolishSpacesAtlasBase
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.OpenProblems.Resolved.OrdinalCubeInd

/-!
# A Tychonoff space with continuous selections and small inductive dimension at least two

We apply the construction of the previous files to the square. The space is a Tychonoff space with
a well-order in which the sets `{y | y ≤ x}` are clopen, so it has continuous selections for all
nonempty closed sets, with a dense set of values at the whole space. Its small inductive dimension is at
least two, because the square has small inductive dimension two.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.OrdinalCube

open Solutions.TbeOp1242

/-- The square. -/
abbrev Square : Type := Fin 2 → unitInterval

theorem not_smallInductiveDimLe_square : ¬ SmallInductiveDimLe 1 Square := by
  intro h
  let _ : MetricSpace Square := inferInstance
  have h1 : HasSmallInductiveDimensionLE Square 1 := by
    refine .succ 1 {V | IsOpen V ∧ SmallInductiveDimLe 0 (frontier V)}
      (TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun V hV ↦ hV.1) fun x U hx hU ↦ ?_)
      fun V hV ↦ ?_
    · obtain ⟨V, hV, hxV, hVU, hf⟩ := h x U hU hx
      exact ⟨V, ⟨hV, hf⟩, hxV, hVU⟩
    · exact zeroDimensionalSpace_def'.1 (smallInductiveDimLe_zero_iff.1 hV.2)
  exact PolishSpaces.not_coveringDimLe_fin_unitInterval 1
    (PolishSpaces.dimAtMostOne_of_smallInductiveDimensionLE_one (X := Square)).out

/-- There is a Tychonoff space of small inductive dimension at least two with a continuous weak
selection and with continuous selections for all nonempty closed sets whose values at the whole
space are dense. -/
theorem exists_space : ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T35Space X ∧
    ¬ SmallInductiveDimLe 1 X ∧ HasWeakSelection X ∧
    Dense {x : X | ∃ s : VietorisHyperspace X → X, Continuous s ∧ (∀ F, s F ∈ F.val) ∧
      ∃ h : (univ : Set X).Nonempty, s ⟨univ, isClosed_univ, h⟩ = x} := by
  obtain ⟨col, hcol⟩ := exists_colouring Square
  obtain ⟨d, hd⟩ := TopologicalSpace.exists_dense_seq Square
  choose ν hν hνs hνg using hcol 2
  -- a well-order with elements of all required cofinalities
  obtain ⟨θ, hθ⟩ : ∃ θ : Ordinal.{0}, ∀ s, (ν s).ord < θ :=
    ⟨Order.succ (⨆ s, (ν s).ord), fun s ↦
      Order.lt_succ_of_le (le_ciSup (Ordinal.bddAbove_of_small) s)⟩
  let I : Type := θ.ToType
  have hl : ∀ s, ∃ l : I, cf l = ν s := by
    intro s
    obtain ⟨l, hl⟩ := Ordinal.typein_surj (· < · : I → I → Prop) (o := (ν s).ord)
      (by rw [Ordinal.type_toType]; exact hθ s)
    refine ⟨l, ?_⟩
    rw [cf, Order.cof_Iio, hl]
    exact (hν s).cof_ord
  let X := Plank I d fun i ↦ col (cf i)
  obtain ⟨l₀, -⟩ := hl fun _ ↦ 0
  have : T35Space X := ⟨⟩
  refine ⟨X, inferInstance, ?_, this, fun h ↦ not_smallInductiveDimLe_square ?_,
    Plank.hasWeakSelection, Plank.dense_values hd⟩
  · refine Infinite.of_injective (fun n : ℕ ↦ (Plank.iso l₀ n : X)) fun m n h ↦ ?_
    exact WithBot.coe_injective (congrArg (fun x : X ↦ (ofLex x).2) h)
  · refine (smallInductiveDimLe_congr (Homeomorph.Set.univ Square)).1
      ((smallInductiveDimLe_iff_at 1).2 ?_)
    rintro ⟨s, hs⟩
    obtain ⟨l, hl⟩ := hl s
    obtain rfl : col (cf l) = s := by rw [hl, hνs]
    have h' : SmallInductiveDimLe 1 (univ : Set X) :=
      (smallInductiveDimLe_congr (Homeomorph.Set.univ X)).2 h
    exact smallIndAtLe_of_good (m := 1) (𝒯 := ∅) isClosed_univ isClosed_univ countable_empty
      (fun _ h ↦ h.elim) (hl ▸ hνg _) (fun _ _ _ _ _ ↦ mem_univ _) (mem_univ _) hs
      ((smallInductiveDimLe_iff_at 1).1 h' _)

/-- There is a Hausdorff space with a continuous selection for all nonempty closed sets and small
inductive dimension greater than one. -/
theorem op2019 : ¬ ContinuaAndDimension.VietorisSelectionImpliesSmallIndDimLeOne := by
  intro h
  obtain ⟨X, _, hinf, hX, hn, -, hd⟩ := exists_space
  have : Nonempty X := inferInstance
  obtain ⟨x, s, hs, hsF, -⟩ := hd.nonempty
  exact hn (h X inferInstance ⟨s, hs, hsF⟩)

/-- There is a Hausdorff space with a continuous weak selection and small inductive dimension
greater than one. -/
theorem op2710 : RecentProgress2.GutevNoguraWeakSelectionSmallIndDimGtOne := by
  obtain ⟨X, _, -, hX, hn, hw, -⟩ := exists_space
  exact ⟨X, _, inferInstance, hw, hn⟩

/-- There is an infinite Tychonoff space which is not zero-dimensional and whose selection values
are dense. -/
theorem op4959 : Opit2Ch01To17.GutevNoguraTychonoffNonZeroDimDenseSelectionValues := by
  obtain ⟨X, _, hinf, hX, hn, -, hd⟩ := exists_space
  exact ⟨X, _, hinf, hX, fun h ↦ hn (smallInductiveDimLe_succ h), hd⟩

/-- There is an infinite regular Hausdorff space which is not zero-dimensional and whose selection
values are dense. -/
theorem op4958 : Opit2Ch01To17.GutevNoguraRegularNonZeroDimDenseSelectionValues := by
  obtain ⟨X, _, hinf, hX, hn, hd⟩ := op4959
  exact ⟨X, _, hinf, inferInstance, inferInstance, hn, hd⟩

end TopologyByExample.OpenProblems.Resolved.OrdinalCube
