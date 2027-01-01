/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiDefs
public import TopologyByExample.Theorems.DomainTheoryProperties
import Mathlib.Tactic.Linarith

/-!
# Convergent play in locally compact well-filtered quasi-metrizable spaces

Make compact saturated replies inside forward balls of radii tending to
zero. Well-filteredness puts a cluster point of the marks in every reply.
It is below every other common point in the specialisation order, so the
plays converge to it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace QuasiMetrizableSpace

private theorem small [LocallyCompactSpace X] (q : CompatibleQuasiMetric X)
    (n : ℕ) (p : X × Set X) :
    ∃ K : Set X, p.2 ∈ 𝓝 p.1 → K ∈ 𝓝 p.1 ∧ IsCompact K ∧ IsSaturated K ∧
      K ⊆ p.2 ∩ {y | q.d p.1 y < 1 / (n + 1 : ℝ)} := by
  by_cases hp : p.2 ∈ 𝓝 p.1
  · obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp (inter_mem hp
      ((q.basis p.1).mem_of_mem (show (0 : ℝ) < 1 / (n + 1 : ℝ) by positivity)))
    obtain ⟨L, hL, hi, hs⟩ := exists_compact_subset ho hx
    exact ⟨saturation L, fun _ ↦
      ⟨mem_of_superset (mem_interior_iff_mem_nhds.mp hi) (subset_saturation _),
        IsCompact.saturation hL, isSaturated_saturation _, fun _ hy ↦ hu (hy U ⟨ho, hs⟩)⟩⟩
  exact ⟨∅, fun h ↦ (hp h).elim⟩

/-- Well-filteredness lets a convergent play use a decreasing sequence of
compact saturated neighbourhoods, each inside a small forward ball. -/
theorem convergentlyStronglyChoquet [LocallyCompactSpace X] [WellFilteredSpace X]
    (h : QuasiMetrizableSpace X) : ConvergentlyStronglyChoquetSpace X := by
  obtain ⟨q⟩ := h
  choose R hr using small q
  refine ⟨fun n _ p ↦ R n p, fun n _ p hp ↦
    ⟨(hr n p hp).1, (hr n p hp).2.2.2.trans inter_subset_left⟩, fun p hp hs ↦ ?_⟩
  let K (n) := R n (p n)
  let x (n) := (p n).1
  have hsub (n) : K n ⊆ (p n).2 := (hr n _ (hp n)).2.2.2.trans inter_subset_left
  have ha : Antitone K := antitone_nat_of_succ_le fun n ↦ (hsub _).trans (hs n)
  have hd : DirectedOn (· ⊇ ·) (range K) := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
    exact ⟨_, mem_range_self (max i j), ha (le_max_left _ _), ha (le_max_right _ _)⟩
  have test (U : Set X) (ho : IsOpen U) (hu : ⋂₀ range K ⊆ U) : ∃ n, K n ⊆ U := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := WellFilteredSpace.exists_subset_of_sInter_subset
      (range K) (range_nonempty _) hd (by
        rintro _ ⟨n, rfl⟩
        exact ⟨(hr n _ (hp n)).2.1, (hr n _ (hp n)).2.2.1⟩) U ho hu
    exact ⟨i, hi⟩
  have hz : ∃ z ∈ ⋂₀ range K, MapClusterPt z atTop x := by
    by_contra! hn
    obtain ⟨i, hi⟩ := test {z | MapClusterPt z atTop x}ᶜ
      isClosed_setOfPred_clusterPt.isOpen_compl hn
    have hev : ∀ᶠ j in atTop, x j ∈ K i :=
      (eventually_ge_atTop i).mono fun j hj ↦ ha hj (mem_of_mem_nhds (hr j _ (hp j)).1)
    obtain ⟨z, hzi, hc⟩ := (hr i _ (hp i)).2.1.exists_mapClusterPt_of_frequently hev.frequently
    exact hi hzi hc
  obtain ⟨z, hz, hc⟩ := hz
  refine ⟨z, fun n ↦ hsub _ (mem_sInter.mp hz _ (mem_range_self n)), fun U hU ↦ ?_⟩
  obtain ⟨O, hOU, ho, hzo⟩ := mem_nhds_iff.mp hU
  obtain ⟨ε, he, hb⟩ := (q.basis z).mem_iff.mp (ho.mem_nhds hzo)
  have hO : ⋂₀ range K ⊆ O := by
    intro y hy
    have ht : ∀ᶠ n : ℕ in atTop, 1 / (n + 1 : ℝ) < ε / 2 :=
      tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds (half_pos he))
    obtain ⟨n, h₁, h₂⟩ := ((mapClusterPt_iff_frequently.mp hc _
      ((q.basis z).mem_of_mem (half_pos he))).and_eventually ht).exists
    change q.d z (x n) < ε / 2 at h₁
    have h₃ : q.d (x n) y < 1 / (n + 1 : ℝ) :=
      ((hr n _ (hp n)).2.2.2 (mem_sInter.mp hy _ (mem_range_self n))).2
    exact hb (show q.d z y < ε by linarith [q.triangle z (x n) y])
  obtain ⟨n, hn⟩ := test O ho hO
  exact ⟨n + 1, (hs n).trans (hn.trans hOU)⟩

end QuasiMetrizableSpace

end TopologyByExample
