/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.SymmetricDendrites
import TopologyByExample.OpenProblems.Resolved.VertexPairs
import TopologyByExample.OpenProblems.Resolved.PairCard
import TopologyByExample.OpenProblems.Resolved.Descent
import TopologyByExample.OpenProblems.Resolved.LineProducts
import all TopologyByExample.OpenProblems.Resolved.FanProducts
import all TopologyByExample.OpenProblems.Resolved.SymmetricProducts
import Mathlib.Tactic

/-!
# Dendrites have unique symmetric products

Let `X` and `Y` be dendrites with homeomorphic symmetric products `F_n(X)` and `F_n(Y)`, `n ≥ 2`.
Then `X` and `Y` are homeomorphic (`op4451`). Since a metric continuum `Y` with the same
symmetric product as a dendrite is a dendrite, every dendrite has unique symmetric products
(`op3377`).

If `n ≥ 4`, then a homeomorphism maps the sets with at most `n - 2` elements onto the sets with at
most `n - 2` elements, and so it suffices to consider the cases `n = 2` and `n = 3`. In these
cases a homeomorphism maps the pairs which contain a fixed vertex `r` of a simple triod onto the
pairs which contain a fixed vertex `a`. These sets of pairs are copies of `X` and `Y`. If there are
no vertices of simple triods, then `X` and `Y` are arcs.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval
open TopologyByExample.OpenProblems.Resolved.SymmetricProducts

namespace TopologyByExample.OpenProblems.Resolved.DendriteProducts

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- The second and third symmetric products determine nondegenerate dendrites. -/
theorem nonempty_homeomorph_of_le_one {n : ℕ} (hn : n ≤ 1) (hX : DendriteSpace X)
    (hY : DendriteSpace Y) [Nontrivial X] [Nontrivial Y]
    (Φ : SymmetricProductSpace X (n + 2) ≃ₜ SymmetricProductSpace Y (n + 2)) :
    Nonempty (X ≃ₜ Y) := by
  have := hX.2.1
  have := hY.2.1
  let := metrizableSpaceMetric X
  let := metrizableSpaceMetric Y
  have hΦ : IsGood Φ := by
    interval_cases n
    · exact ⟨lineEmbeds_one, Or.inl rfl, fun _ _ _ ↦ pts_ncard _, fun _ _ _ ↦ pts_ncard _⟩
    · exact ⟨lineEmbeds_two, Or.inr ⟨rfl, le_rfl⟩, fun _ hr x ↦ ncard_image_pair_le hX hY Φ hr x,
        fun _ ha y ↦ ncard_image_pair_le hY hX Φ.symm ha y⟩
  by_cases hXv : ∃ r : X, IsVertex r
  · obtain ⟨r, hr⟩ := hXv
    exact hΦ.nonempty_homeomorph hn hX hY hr
  by_cases hYv : ∃ a : Y, IsVertex a
  · obtain ⟨a, ha⟩ := hYv
    obtain ⟨e⟩ := hΦ.symm.nonempty_homeomorph hn hY hX ha
    exact ⟨e.symm⟩
  obtain ⟨e⟩ := nonempty_homeomorph_of_forall_not_isVertex hX fun x hx ↦ hXv ⟨x, hx⟩
  obtain ⟨e'⟩ := nonempty_homeomorph_of_forall_not_isVertex hY fun y hy ↦ hYv ⟨y, hy⟩
  exact ⟨e.trans e'.symm⟩

/-- Symmetric products determine nondegenerate dendrites. -/
theorem nonempty_homeomorph (hX : DendriteSpace X) (hY : DendriteSpace Y) [Nontrivial X]
    [Nontrivial Y] (n : ℕ) (hn : 2 ≤ n)
    (h : Nonempty (SymmetricProductSpace X n ≃ₜ SymmetricProductSpace Y n)) :
    Nonempty (X ≃ₜ Y) := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    by_cases h4 : 4 ≤ n
    · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' (show 2 ≤ n from hn)
      exact ih m (by omega) (by omega) (descent hX hY (by omega) h)
    · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' (show 2 ≤ n from hn)
      obtain ⟨Φ⟩ := h
      exact nonempty_homeomorph_of_le_one (by omega) hX hY Φ

/-- Spaces with homeomorphic symmetric products are degenerate at the same time. -/
theorem subsingleton_of_homeomorph [T1Space Y] {n : ℕ} (hn : 2 ≤ n)
    (Φ : SymmetricProductSpace X n ≃ₜ SymmetricProductSpace Y n) [Subsingleton X] :
    Subsingleton Y := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
  have h1 : Subsingleton (SymmetricProductSpace X (m + 2)) := ⟨fun A B ↦ pts_injective (by
    rw [(pts_nonempty A).eq_univ, (pts_nonempty B).eq_univ])⟩
  have h2 : Subsingleton (SymmetricProductSpace Y (m + 2)) := Φ.symm.injective.subsingleton
  exact ⟨fun a b ↦ pair_injective (n := m) a (Subsingleton.elim _ _)⟩

/-- **Symmetric products determine dendrites**: the sets of ordinary points need not be open. -/
public theorem op4451 : Opit2Ch18To37.IllanesDendriteOpenOrdinaryPointsUniqueHigherFn := by
  intro X Y _ _ n hn hX hY _ _ ⟨Φ⟩
  have := hX.2.1
  have := hY.2.1
  have := hX.2.2.1
  have := hY.2.2.1
  let := metrizableSpaceMetric X
  let := metrizableSpaceMetric Y
  by_cases h1 : Nontrivial X
  · have h2 : Nontrivial Y := by
      by_contra h2
      have := not_nontrivial_iff_subsingleton.1 h2
      have := subsingleton_of_homeomorph (by omega) Φ.symm
      exact not_subsingleton X this
    exact nonempty_homeomorph hX hY n (by omega) ⟨Φ⟩
  · have := not_nontrivial_iff_subsingleton.1 h1
    have := subsingleton_of_homeomorph (by omega) Φ
    obtain ⟨x⟩ : Nonempty X := inferInstance
    obtain ⟨y⟩ : Nonempty Y := inferInstance
    have := uniqueOfSubsingleton x
    have := uniqueOfSubsingleton y
    exact ⟨Homeomorph.homeomorphOfUnique X Y⟩

/-- **Dendrites have unique symmetric products**. -/
public theorem op3377 : QagtPartQ1.IllanesAllDendritesUniqueSymmetricProduct := by
  intro X _ n hn hX Y _ hY ⟨Φ⟩
  have : NeZero n := ⟨by omega⟩
  obtain ⟨⟨⟨⟨hnt, hc, hcon, -⟩, hm⟩, hl⟩, hS⟩ := hX
  have hXd : DendriteSpace X := by
    refine ⟨hc, hm, hcon, hl, fun f hf ↦ hS ⟨f, ?_⟩⟩
    exact (f.continuous.isClosedEmbedding hf).isEmbedding
  have hYd := SymmetricDendrites.dendriteSpace_of_homeomorph hXd hY Φ
  have := hY.1.1
  exact nonempty_homeomorph hXd hYd n hn ⟨Φ⟩

end TopologyByExample.OpenProblems.Resolved.DendriteProducts
