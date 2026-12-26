/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinCell
public import TopologyByExample.Spaces.CompactCellGames
public import TopologyByExample.Spaces.CompactCellProperties
import Mathlib.Analysis.Real.Cardinality

/-!
# A sequential KC fan with different finite and single compact selections

Put a Bernstein cell in each slot of the fan and run the columns through distinct
leaves. The finite-choice strategy uses the large traces of nonempty open sets on
the leaves. Compact sets are closed, yet no two leaves in one cell have disjoint
neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.BernsteinCellFan

open CompactCellColumns CoverGames

/-- Give each column a different leaf label. -/
def code : Label ↪ BernsteinCell.D := by
  apply Classical.choice
  change #Label ≤ #(Icc (0 : ℝ) 1)
  refine (mk_le_of_injective (f := fun g : Label ↦ fun n ↦ (g n).val) ?_).trans ?_
  · exact fun _ _ h ↦ funext fun n ↦ Fin.ext (congrFun h n)
  · rw [← power_def, mk_nat, aleph0_power_aleph0, mk_Icc_real zero_lt_one]

/-- The column marks in each cell. -/
def embed : Label → BernsteinCell.Space := BernsteinCell.Space.leaf ∘ code

theorem embed_injective : Function.Injective embed :=
  BernsteinCell.leaf_injective.comp code.injective

/-- The fan of Bernstein cells. -/
abbrev Space := CompactCellColumns.Space embed

instance : Nontrivial Space :=
  ⟨CompactCellColumns.Space.tip,
    CompactCellColumns.Space.pt ⟨0, 0⟩ BernsteinCell.Space.top, by nofun⟩

theorem strategicKMenger : Wins .compact .fin .history Space :=
  CompactCellColumns.strategicKMenger embed_injective fun _ hu hn ↦
    (BernsteinCell.open_leaf hu hn).preimage code.injective

theorem not_kRothberger : ¬ Wins .compact .one .sequence Space :=
  CompactCellColumns.not_kRothberger embed_injective

theorem omegaRothberger : Wins .omega .one .sequence Space := by
  apply CompactCellColumns.omegaRothberger
  simpa only [TwoRemainders, compl_eq_univ_sdiff] using BernsteinCell.remainder

private theorem common_leaf (V : ℕ → Set BernsteinCell.Space)
    (h : ∀ n, IsOpen (V n) ∧ (V n).Nonempty) : ∃ z, ∀ n, z ∈ V n := by
  have : Uncountable BernsteinCell.D := by
    rw [← aleph0_lt_mk_iff, show #BernsteinCell.D = 𝔠 from mk_Icc_real zero_lt_one]
    exact aleph0_lt_continuum
  have hc := countable_iUnion fun n ↦ BernsteinCell.open_leaf (h n).1 (h n).2
  obtain ⟨d, -, hd⟩ := not_subset.mp fun hh ↦ not_countable_univ (hc.mono hh)
  exact ⟨BernsteinCell.Space.leaf d, fun n ↦ by
    by_contra hn
    exact hd (mem_iUnion.mpr ⟨n, hn⟩)⟩

theorem stronglyChoquet : StronglyChoquetSpace Space :=
  CompactCellColumns.stronglyChoquet common_leaf

theorem not_t2Space : ¬ T2Space Space := by
  intro h
  have : T2Space BernsteinCell.Space :=
    (isOpenEmbedding_pt (e := embed) ⟨0, 0⟩).isEmbedding.t2Space
  obtain ⟨U, V, hu, hv, h0, h1, hd⟩ := t2_separation
    (BernsteinCell.leaf_injective.ne (zero_ne_one : (0 : BernsteinCell.D) ≠ 1))
  obtain ⟨x, hx⟩ := common_leaf (fun n ↦ if n = 0 then U else V) fun n ↦ by
    split
    · exact ⟨hu, _, h0⟩
    · exact ⟨hv, _, h1⟩
  exact disjoint_left.mp hd (hx 0) (hx 1)

end TopologyByExample.BernsteinCellFan
