/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.OpenProblems.Resolved.CardinalInvariantsAndPartitions

/-!
# Width obstructions at the height of a scattered space

Choose one point from each level strictly below the height. The bound on the
size of a regular scattered space in terms of its isolated points then bounds
the cardinality of the height, including when the derivative there is empty.

This file was written by GPT-6.3 Astra (OpenAI's AI model) via Codex working under
the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.ScatteredWidthBounds

open Set Weiss CardinalInvariantsAndPartitions
open scoped Cardinal

/-- The number of nonempty initial levels is bounded by the power set of level zero. -/
theorem height_bound {X : Type} [TopologicalSpace X] [RegularSpace X] [ScatteredSpace X]
    {δ : Ordinal.{0}} (h : ∀ β < δ, (level X β).Nonempty) :
    δ.card ≤ 2 ^ #(level X 0) := by
  choose f hf using fun i : δ.ToType => h _ (Ordinal.ToType.mk.symm i).property
  have sep {i j : δ.ToType} (hij : i < j) : f i ≠ f j := by
    intro he
    have hlt := (Ordinal.ToType.mk (o := δ)).symm.strictMono hij
    exact (hf i).2 (iteratedDerivedSet_antitone _ (Order.succ_le_of_lt hlt) (he.symm ▸ (hf j).1))
  refine le_trans ?_ (mk_le_power_isolated (X := X))
  rw [← Cardinal.mk_toType]
  apply Cardinal.mk_le_of_injective (f := f)
  exact fun i j h' => le_antisymm (le_of_not_gt fun e => sep e h'.symm)
    (le_of_not_gt fun e => sep e h')

/-- TBE-OP-0351 fails under GCH. Even the zeroth level must have size greater than ℵ₁. -/
theorem not_width_one_of_gch (hg : Cardinals.GCH.{0}) :
    ¬ LcsSpaceWidthAlephOneHeightOmegaThree := by
  rintro ⟨X, _, _, _, _, hw, -, hn⟩
  have h := (height_bound (X := X) fun β hβ => level_nonempty β (hn β hβ)).trans
    (Cardinal.power_le_power_left two_ne_zero (hw 0))
  rw [Ordinal.card_omega, hg ℵ₁ (Cardinal.aleph0_le_aleph 1), Cardinal.succ_aleph] at h
  have hlt : (1 : Ordinal) + 1 < 3 := by exact_mod_cast (by decide : 1 + 1 < 3)
  exact (Cardinal.aleph_lt_aleph.mpr hlt).not_ge h

/-- TBE-OP-4060 holds under CH because its assumed space cannot exist. -/
theorem propagation_of_ch (hc : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    LcsSpaceConstantOmegaHeightOmegaTwoImpliesAllLtOmegaThree := by
  rintro ⟨X, _, _, _, _, -, hw⟩
  have h : (Ordinal.omega (2 : Ordinal.{0})).card ≤ 2 ^ #(level X 0) := by
    apply height_bound
    intro β hβ
    by_contra! he
    have hcard : #(level X β) = ℵ₀ := hw β hβ
    rw [he, Cardinal.mk_eq_zero_iff.mpr (by infer_instance)] at hcard
    exact Cardinal.aleph0_ne_zero hcard.symm
  have hw₀ : #(level X 0) = ℵ₀ := hw 0 (Ordinal.omega_pos _)
  rw [Ordinal.card_omega, hw₀, Cardinal.two_power_aleph0, hc] at h
  exact False.elim ((Cardinal.aleph_lt_aleph.mpr (by norm_num : (1 : Ordinal) < 2)).not_ge h)

end TopologyByExample.OpenProblems.Resolved.ScatteredWidthBounds
