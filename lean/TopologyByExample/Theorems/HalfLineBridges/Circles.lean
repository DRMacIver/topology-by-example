/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Atlas
public import Mathlib.Topology.Instances.AddCircle.Real
import Mathlib.Order.Interval.Set.IsoIoo
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith

/-!
# A countable family of strips in one circle

Inside a single open real chart choose disjoint translates of a bounded
interval. Each translate has fixed coordinates extending across its boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Circles

/-- A circle of circumference two. -/
abbrev Loop := AddCircle (2 : ℝ)

local instance two_pos : Fact (0 < (2 : ℝ)) := ⟨by norm_num⟩

theorem compact : CompactSpace Loop := inferInstance

theorem second_countable : SecondCountableTopology Loop := inferInstance

theorem project (x : ℝ) : map ((↑) : ℝ → Loop) (𝓝 x) = 𝓝 (x : Loop) := by
  have hc : Continuous ((↑) : ℝ → Loop) := AddCircle.continuous_mk' _
  exact le_antisymm (hc.tendsto x) (QuotientAddGroup.isOpenMap_coe.nhds_le x)

theorem charts (y : Loop) : ChartAt nhds y := by
  obtain ⟨x, rfl⟩ := QuotientAddGroup.mk_surjective y
  refine ⟨((↑) : ℝ → Loop), Ioo (x - 1) (x + 1), x, isOpen_Ioo,
    ⟨by linarith, by linarith⟩, rfl, ?_, fun u _ ↦ project u⟩
  apply (AddCircle.injOn_coe_Ico (2 : ℝ) (x - 1)).mono
  intro u hu
  exact ⟨hu.1.le, by linarith [hu.2]⟩

/-- Fit the whole real line inside one open chart. -/
def strip (x : ℝ) : Loop := ((orderIsoIooNegOneOne ℝ x).val : Loop)

theorem strip_embedding : IsOpenEmbedding strip := by
  let h := (orderIsoIooNegOneOne ℝ).toHomeomorph
  have he : IsOpenEmbedding (fun x ↦ (h x).val) :=
    isOpen_Ioo.isOpenEmbedding_subtypeVal.comp h.isOpenEmbedding
  refine ChartAt.embed ?_ (fun x ↦ ?_)
  · intro x y hxy
    have ha : ∀ t, (h t).val ∈ Ico (-1 : ℝ) (-1 + 2) := by
      intro t
      exact ⟨(h t).property.1.le, by linarith [(h t).property.2]⟩
    exact he.injective (AddCircle.injOn_coe_Ico (2 : ℝ) (-1) (ha x) (ha y) hxy)
  change map (((↑) : ℝ → Loop) ∘ fun t ↦ (h t).val) _ = _
  rw [← map_map, he.map_nhds_eq, project]
  rfl

variable {D : Type} [Countable D]

/-- Number the pieces of any countable family without repetitions. -/
def number (i : D) : ℕ := (Countable.exists_injective_nat D).choose i

theorem number_injective : Injective (number (D := D)) :=
  (Countable.exists_injective_nat D).choose_spec

/-- Assign one block with local coordinates to each label. -/
def block (i : D) (x : ℝ) : Loop := strip (8 * (number i : ℝ) + x)

theorem block_embedding (i : D) : IsOpenEmbedding (block i) :=
  strip_embedding.comp (Homeomorph.addLeft (8 * (number i : ℝ))).isOpenEmbedding

theorem block_eq {i j : D} {x y : ℝ} (hx : x ∈ Ioo (-2 : ℝ) 5) (hy : y ∈ Ioo (-2 : ℝ) 5)
    (he : block i x = block j y) : i = j ∧ x = y := by
  have h : 8 * (number i : ℝ) + x = 8 * (number j : ℝ) + y := strip_embedding.injective he
  rcases lt_trichotomy (number i) (number j) with hl | hq | hr
  · have hn : (number i : ℝ) + 1 ≤ (number j : ℝ) := by exact_mod_cast hl
    linarith [hx.2, hy.1]
  · cases number_injective hq
    exact ⟨rfl, (block_embedding _).injective he⟩
  have hn : (number j : ℝ) + 1 ≤ (number i : ℝ) := by exact_mod_cast hr
  linarith [hx.1, hy.2]

end Circles

end TopologyByExample.HalfLineBridges
