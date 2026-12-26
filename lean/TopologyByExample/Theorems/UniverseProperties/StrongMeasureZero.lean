/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelSelectionImages
public import TopologyByExample.Theorems.TopologicalAlternatives
import all TopologyByExample.Theorems.TopologicalAlternatives
import all TopologyByExample.Theorems.CoverGames

/-!
# Countable Rothberger spaces and the Borel conjecture

If every metrizable Rothberger space is countable then every set of reals of strong measure zero
is countable. If `𝔟 = ℵ₁` there is an uncountable Rothberger subspace of the Cantor space.
Otherwise a set of strong measure zero of size less than `𝔟` is Rothberger: given open covers
`𝒰 n`, one function `g` eventually bounds, for each point `x`, the least `k` such that the ball
about `x` of radius `1 / (k + 1)` lies in a member of `𝒰 n`. The points for which the bound holds
from `m` on are covered with the covers of an infinite set of indices `n ≥ m`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Metric Set Topology

namespace TopologyByExample.SelectionPrinciples

open CardinalCharacteristics CoverGames

/-- A set of strong measure zero with fewer than `𝔟` points is a Rothberger space. -/
theorem StrongMeasureZero.rothberger_of_mk_lt_boundingNumber {S : Set ℝ}
    (hS : StrongMeasureZero S) (hc : #S < boundingNumber) : Wins .point .one .sequence S := by
  classical
  have main (U : ℕ → Set (Set S)) (hU : ∀ n, Legal .point (U n)) :
      ∃ V : ℕ → Set S, (∀ n, V n ∈ U n) ∧ ∀ x, ∃ n, x ∈ V n := by
    have hex (x : S) (n : ℕ) : ∃ k : ℕ, ∃ u ∈ U n, ball x (1 / ((k : ℝ) + 1)) ⊆ u := by
      obtain ⟨-, ho, -, hcov⟩ := hU n
      obtain ⟨u, hu, hx⟩ := hcov {x} ⟨x, rfl⟩
      obtain ⟨ε, hε, hb⟩ := isOpen_iff.mp (ho u hu) x (hx rfl)
      obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε
      exact ⟨k, u, hu, (ball_subset_ball hk.le).trans hb⟩
    choose f hf using hex
    obtain ⟨g, hg⟩ : IsEventuallyBounded (range f) := by
      by_contra h
      exact ((csInf_le' ⟨_, h, rfl⟩ : boundingNumber ≤ _).trans mk_range_le).not_gt hc
    choose c hcS using fun m ↦ hS (fun j ↦ 1 / ((g (Nat.pair m j) : ℝ) + 1) / 2)
      fun j ↦ by positivity
    have hV (n : ℕ) : ∃ V ∈ U n, ∀ x : S, f x n ≤ g n →
        x.val ∈ ball (c n.unpair.1 n.unpair.2) (1 / ((g n : ℝ) + 1) / 2) → x ∈ V := by
      by_cases h : ∃ y : S, f y n ≤ g n ∧
          y.val ∈ ball (c n.unpair.1 n.unpair.2) (1 / ((g n : ℝ) + 1) / 2)
      · obtain ⟨y, hy, hyb⟩ := h
        obtain ⟨u, hu, hyu⟩ := hf y n
        refine ⟨u, hu, fun x _ hx ↦ hyu (mem_ball.mpr ?_)⟩
        have h1 : 1 / ((g n : ℝ) + 1) ≤ 1 / ((f y n : ℝ) + 1) := by gcongr
        have h2 := dist_triangle_right x.val y.val (c n.unpair.1 n.unpair.2)
        rw [mem_ball] at hx hyb
        rw [Subtype.dist_eq]
        linarith
      · obtain ⟨u, hu⟩ := (hU n).1
        exact ⟨u, hu, fun x h1 h2 ↦ (h ⟨x, h1, h2⟩).elim⟩
    choose V hVU hVx using hV
    refine ⟨V, hVU, fun x ↦ ?_⟩
    obtain ⟨m, hm⟩ := eventually_atTop.mp (hg (f x) ⟨x, rfl⟩)
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hcS m x.property)
    exact ⟨Nat.pair m j, hVx _ x (hm _ (Nat.left_le_pair m j)) (by simpa using hj)⟩
  choose! V hV hx using main
  refine ⟨fun U n ↦ {V U n}, fun U U' n h ↦ ?_, fun U hU ↦ ⟨fun n ↦ ?_, ?_⟩⟩
  · rw [show U = U' from funext fun i ↦ h i trivial]
  · exact ⟨singleton_subset_iff.mpr (hV U hU n), _, rfl⟩
  · rintro _ ⟨x, rfl⟩
    obtain ⟨n, hn⟩ := hx U hU x
    exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, singleton_subset_iff.mpr hn⟩

/-- A winning selection of single members gives the Rothberger property. -/
theorem rothberger_of_wins {X : Type*} [TopologicalSpace X] (h : Wins .point .one .sequence X) :
    Rothberger X := by
  obtain ⟨F, -, hF⟩ := h.out
  intro 𝒰 h𝒰
  obtain ⟨h1, h2⟩ := hF 𝒰 fun n ↦ ⟨(h𝒰 n).nonempty, (h𝒰 n).isOpen, fun h ↦ (h rfl).elim, by
    rintro _ ⟨x, rfl⟩
    obtain ⟨u, hu, hx⟩ := (h𝒰 n).covers x
    exact ⟨u, hu, singleton_subset_iff.mpr hx⟩⟩
  have h3 (n : ℕ) : ∃ u ∈ 𝒰 n, F 𝒰 n = {u} := by
    obtain ⟨hs, u, hu⟩ := h1 n
    exact ⟨u, hs (hu ▸ mem_singleton u), hu⟩
  choose U hU hFU using h3
  refine ⟨U, hU, ⟨⟨range_nonempty U, fun x ↦ ?_, ?_⟩, ?_⟩⟩
  · obtain ⟨u, hu, hx⟩ := h2 {x} ⟨x, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    rw [hFU n] at hn
    exact ⟨U n, ⟨n, rfl⟩, (show u = U n from hn) ▸ hx rfl⟩
  · rintro ⟨n, hn⟩
    exact (h𝒰 n).not_univ (hn ▸ hU n)
  · rintro _ ⟨n, rfl⟩
    exact (h𝒰 n).isOpen _ (hU n)

/-- Every metrizable Rothberger space is countable if and only if the Borel conjecture holds. -/
theorem metrizableRothbergerCountable_iff_borelConjecture :
    TopologicalAlternatives.MetrizableRothbergerCountable ↔ BorelConjecture := by
  refine ⟨fun h S hS ↦ ?_, fun h X _ _ hX ↦ ?_⟩
  · by_contra hc
    have hb : ℵ₁ < boundingNumber := aleph_one_le_boundingNumber.lt_of_ne' fun hb ↦
      TopologicalAlternatives.not_metrizableRothbergerCountable_of_bounding hb h
    have hS1 : ℵ₁ ≤ #S := by
      rw [← succ_aleph0, Order.succ_le_iff]
      exact not_le.mp fun h ↦ hc (le_aleph0_iff_set_countable.mp h)
    obtain ⟨T, hTS, hT⟩ := le_mk_iff_exists_subset.mp hS1
    have hTm : StrongMeasureZero T := fun ε hε ↦ (hS ε hε).imp fun c hc ↦ hTS.trans hc
    have := h T (hTm.rothberger_of_mk_lt_boundingNumber (hT ▸ hb))
    exact aleph0_lt_aleph_one.not_ge (hT ▸ mk_le_aleph0_iff.mpr this)
  · have hR : Rothberger X := rothberger_of_wins hX
    exact countable_univ_iff.mp (by simpa using hR.countable_range h continuous_id)

end TopologyByExample.SelectionPrinciples
