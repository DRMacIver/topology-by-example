/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2

/-!
# A criterion for a non-Baire Wijsman hyperspace

Let `(Y, d)` be a metric space, and let `U = B(u, ρ)` be an open ball covered by sets `F n`, each
of which has dense complement. Suppose that for every `n` there are points `p n k` such that
`d(p n k, z) ≤ 1` for every `z ∈ F n`, and such that every finite set `E` missing `F n` lies at
distance more than `1` from some `p n k`. Then the hyperspace of nonempty closed subsets of `Y`
with the Wijsman topology is not a Baire space (`not_baireSpace_wijsman`).

Indeed the sets `G n = {A | d(p n k, A) > 1 for some k}` are Wijsman-open, and dense because
every closed set is Wijsman-approximated by finite sets missing `F n`; a closed set in every
`G n` misses every `F n`, hence misses `U`, while the closed sets meeting `U` form a nonempty
Wijsman-open set.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Metric Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1835

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ2

variable {Y : Type*} [MetricSpace Y]

/-- The distance from a point to a nonempty closed set, as it enters the Wijsman topology. -/
noncomputable def wdist (A : VietorisHyperspace Y) (x : Y) : ℝ :=
  sInf ((fun a : Y => dist x a) '' A.val)

/-- The distance to a fixed point is continuous for the Wijsman topology. -/
theorem continuous_wdist (x : Y) :
    Continuous[wijsmanTopology Y, _] (fun A : VietorisHyperspace Y => wdist A x) := by
  let _ : TopologicalSpace (VietorisHyperspace Y) := wijsmanTopology Y
  have h : Continuous (fun (A : VietorisHyperspace Y) (y : Y) =>
      sInf ((fun a : Y => dist y a) '' A.val)) := continuous_induced_dom
  exact (continuous_apply x).comp h

/-- The distance to a closed set is at most the distance to any of its points. -/
theorem wdist_le (A : VietorisHyperspace Y) {x a : Y} (ha : a ∈ A.val) : wdist A x ≤ dist x a :=
  csInf_le ⟨0, by rintro _ ⟨b, _, rfl⟩; exact dist_nonneg⟩ ⟨a, ha, rfl⟩

/-- A strict upper bound for the distance to a set is beaten by one of its points. -/
theorem exists_lt_of_wdist_lt {A : VietorisHyperspace Y} {x : Y} {c : ℝ} (h : wdist A x < c) :
    ∃ a ∈ A.val, dist x a < c := by
  obtain ⟨_, ⟨a, ha, rfl⟩, h⟩ := exists_lt_of_csInf_lt (A.property.2.image _) h
  exact ⟨a, ha, h⟩

/-- A lower bound for the distances to all points of a set bounds the distance to it. -/
theorem le_wdist {A : VietorisHyperspace Y} {x : Y} {c : ℝ} (h : ∀ a ∈ A.val, c ≤ dist x a) :
    c ≤ wdist A x :=
  le_csInf (A.property.2.image _) (by rintro _ ⟨a, ha, rfl⟩; exact h a ha)

/-- The distance to a finite set exceeds a strict lower bound for the distances to
its points. -/
theorem lt_wdist_of_finite {A : VietorisHyperspace Y} (hA : A.val.Finite) {x : Y} {c : ℝ}
    (h : ∀ a ∈ A.val, c < dist x a) : c < wdist A x := by
  obtain ⟨a, ha, hax⟩ := (A.property.2.image (fun a : Y => dist x a)).csInf_mem (hA.image _)
  change c < sInf _
  rw [← hax]
  exact h a ha

/-- **A non-Baire Wijsman hyperspace.** If a ball `B(u, ρ)` is covered by sets `F n` with dense
complements, and for each `n` the points `p n k` are within `1` of `F n` but some `p n k` is
farther than `1` from any given finite set missing `F n`, then the Wijsman hyperspace is not
Baire. -/
theorem not_baireSpace_wijsman {u : Y} {ρ : ℝ} (hρ : 0 < ρ) {F : ℕ → Set Y}
    (hUF : ∀ y, dist y u < ρ → ∃ n, y ∈ F n)
    (hF : ∀ n (y : Y) (ε : ℝ), 0 < ε → ∃ e, e ∉ F n ∧ dist y e < ε) (p : ℕ → ℕ → Y)
    (hp₁ : ∀ n k, ∀ z ∈ F n, dist (p n k) z ≤ 1)
    (hp₂ : ∀ n (E : Set Y), E.Finite → (∀ e ∈ E, e ∉ F n) → ∃ k, ∀ e ∈ E, 1 < dist (p n k) e) :
    ¬ @BaireSpace (VietorisHyperspace Y) (wijsmanTopology Y) := by
  let : TopologicalSpace (VietorisHyperspace Y) := wijsmanTopology Y
  intro hB
  let G : ℕ → Set (VietorisHyperspace Y) := fun n => ⋃ k, {A | 1 < wdist A (p n k)}
  have hGo : ∀ n, IsOpen (G n) := fun n => isOpen_iUnion fun k =>
    isOpen_lt continuous_const (continuous_wdist _)
  have hGd : ∀ n, Dense (G n) := by
    intro n
    rw [dense_iff_inter_open]
    rintro V hV ⟨A, hAV⟩
    obtain ⟨S, hS, rfl⟩ := isOpen_induced_iff.1 hV
    have hSn := hS.mem_nhds hAV
    rw [nhds_pi, Filter.mem_pi] at hSn
    obtain ⟨I, hI, t, ht, hIt⟩ := hSn
    have hev : ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ x ∈ I, ∀ y : ℝ, |y - wdist A x| < ε → y ∈ t x := by
      refine (eventually_all_finite hI).2 fun x _ => ?_
      obtain ⟨ε, hε, hεt⟩ := Metric.mem_nhds_iff.1 (ht x)
      filter_upwards [Ioo_mem_nhdsGT hε] with η hη y hy
      exact hεt (by rw [mem_ball, Real.dist_eq]; exact hy.trans hη.2)
    obtain ⟨ε, hεI, hε⟩ := (hev.and self_mem_nhdsWithin).exists
    have hε : (0 : ℝ) < ε := hε
    have hε3 : 0 < ε / 3 := by positivity
    choose a haA ha using fun x =>
      exists_lt_of_wdist_lt (show wdist A x < wdist A x + ε / 3 by linarith)
    have hnd : ∀ y : Y, ∃ e, e ∉ F n ∧ dist y e < ε / 3 := fun y => hF n y _ hε3
    choose e he hde using hnd
    obtain ⟨a₀, ha₀⟩ := A.property.2
    let S₀ : Set Y := insert a₀ (a '' I)
    have hS₀A : ∀ s ∈ S₀, s ∈ A.val := by
      rintro s (rfl | ⟨y, _, rfl⟩)
      exacts [ha₀, haA y]
    have hE : (e '' S₀).Finite := ((hI.image a).insert a₀).image e
    let B : VietorisHyperspace Y := ⟨e '' S₀, hE.isClosed, (insert_nonempty _ _).image e⟩
    obtain ⟨k, hk⟩ := hp₂ n (e '' S₀) hE (by rintro _ ⟨s, _, rfl⟩; exact he s)
    refine ⟨B, hIt fun x hx => hεI x hx _ ?_, mem_iUnion.2 ⟨k, lt_wdist_of_finite hE hk⟩⟩
    change |wdist B x - wdist A x| < ε
    have hup : wdist B x ≤ wdist A x + 2 * ε / 3 := by
      calc wdist B x ≤ dist x (e (a x)) :=
            wdist_le B ⟨a x, mem_insert_of_mem _ ⟨x, hx, rfl⟩, rfl⟩
        _ ≤ dist x (a x) + dist (a x) (e (a x)) := dist_triangle _ _ _
        _ ≤ wdist A x + 2 * ε / 3 := by linarith [ha x, hde (a x)]
    have hlo : wdist A x - ε / 3 ≤ wdist B x := by
      refine le_wdist ?_
      rintro _ ⟨s, hs, rfl⟩
      have h1 : wdist A x ≤ dist x s := wdist_le A (hS₀A s hs)
      have h2 := dist_triangle x (e s) s
      have h3 := hde s
      rw [dist_comm] at h3
      linarith
    rw [abs_lt]
    constructor <;> linarith
  let O : Set (VietorisHyperspace Y) :=
    ⋃ (x : Y) (r : ℝ) (_ : ∀ y, dist x y < r → dist y u < ρ), {A | wdist A x < r}
  have hOo : IsOpen O := isOpen_iUnion fun x => isOpen_iUnion fun r => isOpen_iUnion fun _ =>
    isOpen_lt (continuous_wdist _) continuous_const
  have hOne : O.Nonempty := by
    refine ⟨⟨{u}, isClosed_singleton, singleton_nonempty u⟩,
      mem_iUnion₂.2 ⟨u, ρ, mem_iUnion.2 ⟨fun y hy => by rwa [dist_comm], ?_⟩⟩⟩
    change wdist _ u < ρ
    calc wdist _ u ≤ dist u u := wdist_le _ (mem_singleton u)
      _ < ρ := by simpa using hρ
  obtain ⟨A, hAO, hAG⟩ :=
    (dense_iInter_of_isOpen_nat hGo hGd).inter_open_nonempty O hOo hOne
  simp only [O, mem_iUnion] at hAO
  obtain ⟨x, r, hrU, hA⟩ := hAO
  obtain ⟨a, haA, hxa⟩ := exists_lt_of_wdist_lt hA
  obtain ⟨n, hn⟩ := hUF a (hrU a hxa)
  obtain ⟨k, hk⟩ := mem_iUnion.1 (mem_iInter.1 hAG n)
  have h1 : wdist A (p n k) ≤ dist (p n k) a := wdist_le A haA
  have h2 := hp₁ n k a hn
  change 1 < wdist A (p n k) at hk
  linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp1835
