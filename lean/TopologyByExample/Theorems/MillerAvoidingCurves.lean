/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.TietzeExtension
public import TopologyByExample.Theorems.MillerGraphRectangles
public import TopologyByExample.Theorems.MillerStripGraphs

/-!
# `TopologyByExample.Theorems.MillerAvoidingCurves`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.MillerAvoidingExtensions
section _Consolidated_001

/-!
# Extending graphs across gaps while avoiding countably many points

Tietze extension first preserves the height band. A small multiple of the
bounded distance to the closed horizontal set then changes values only in
the gaps. Each forbidden gap point excludes just one scalar parameter, so
an actual choice outside the countable set of bad parameters avoids all
of them while retaining the original graph exactly.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.MillerGraphs

/-- A real open interval contains a point outside every countable set. -/
theorem exists_interval_notMem_countable {S : Set ℝ} (hS : S.Countable)
    {a b : ℝ} (hab : a < b) : ∃ x ∈ Ioo a b, x ∉ S := by
  by_contra h
  push Not at h
  exact (not_le_of_gt hab) (Cardinal.Real.Ioo_countable_iff.mp (hS.mono h))

/-- Bounded distance vanishes on the horizontal closed set and is positive in every gap. -/
def gapWeight (C : Set ℝ) (x : ℝ) : ℝ := Metric.infDist x C / (1 + Metric.infDist x C)

/-- Bounded distance depends continuously on the horizontal coordinate. -/
theorem continuous_gapWeight (C : Set ℝ) : Continuous (gapWeight C) := by
  apply (Metric.continuous_infDist_pt C).div (continuous_const.add (Metric.continuous_infDist_pt C))
  intro x
  change 1 + Metric.infDist x C ≠ 0
  exact ne_of_gt (by have := Metric.infDist_nonneg (x := x) (s := C); linarith)

/-- The gap weight is between zero and one. -/
theorem gapWeight_mem_Icc (C : Set ℝ) (x : ℝ) : gapWeight C x ∈ Icc (0 : ℝ) 1 := by
  have hd := Metric.infDist_nonneg (x := x) (s := C)
  have hden : 0 < 1 + Metric.infDist x C := by linarith
  exact ⟨div_nonneg hd hden.le, (div_le_iff₀ hden).mpr (by linarith)⟩

/-- The gap weight is zero at each retained horizontal coordinate. -/
theorem gapWeight_eq_zero {C : Set ℝ} {x : ℝ} (hx : x ∈ C) : gapWeight C x = 0 := by
  simp [gapWeight, Metric.infDist_zero_of_mem hx]

/-- Outside a nonempty closed set the gap weight is strictly positive. -/
theorem gapWeight_pos {C : Set ℝ} (hC : IsClosed C) (hCne : C.Nonempty)
    {x : ℝ} (hx : x ∉ C) : 0 < gapWeight C x := by
  have hd := (hC.notMem_iff_infDist_pos hCne).mp hx
  exact div_pos hd (by linarith)

/-- Extend a graph exactly, with a slightly enlarged height band and countable avoidance. -/
theorem exists_avoiding_extension {C : Set ℝ} (hC : IsClosed C) (hCne : C.Nonempty)
    (f : C(C, ℝ)) {a b : ℝ} (hab : a < b) (hf : ∀ x, f x ∈ Ioo a b)
    (H : Set (ℝ × ℝ)) (hH : H.Countable)
    (havoid : ∀ p ∈ H, ∀ hp : p.1 ∈ C, f ⟨p.1, hp⟩ ≠ p.2)
    {δ : ℝ} (hδ : 0 < δ) :
    ∃ g : C(ℝ, ℝ), (∀ x : C, g x = f x) ∧
      (∀ x, g x ∈ Ioo (a - δ) (b + δ)) ∧ ∀ p ∈ H, g p.1 ≠ p.2 := by
  obtain ⟨F, hF, hFf⟩ := f.exists_restrict_eq_forall_mem_of_closed hf (nonempty_Ioo.mpr hab) hC
  let bad : ℝ × ℝ → ℝ := fun p ↦ (p.2 - F p.1) / gapWeight C p.1
  obtain ⟨θ, hθ, hθbad⟩ := exists_interval_notMem_countable (hH.image bad)
    (show -δ < δ by linarith)
  let g : C(ℝ, ℝ) :=
    ⟨fun x ↦ F x + θ * gapWeight C x,
      F.continuous.add (continuous_const.mul (continuous_gapWeight C))⟩
  have hext (x : C) : g x = f x := by
    change F x + θ * gapWeight C x = f x
    rw [gapWeight_eq_zero x.property, mul_zero, add_zero]
    exact congrArg (fun h : C(C, ℝ) ↦ h x) hFf
  refine ⟨g, hext, ?_, ?_⟩
  · intro x
    have hw := gapWeight_mem_Icc C x
    have hθabs : |θ| < δ := abs_lt.mpr hθ
    have hp : |θ * gapWeight C x| < δ := by
      rw [abs_mul, abs_of_nonneg hw.1]
      exact (mul_le_mul_of_nonneg_left hw.2 (abs_nonneg θ)).trans_lt (by simpa using hθabs)
    have hb := abs_lt.mp hp
    have hFx := hF x
    change a - δ < F x + θ * gapWeight C x ∧ F x + θ * gapWeight C x < b + δ
    constructor <;> linarith [hb.1, hb.2, hFx.1, hFx.2]
  · intro p hp he
    by_cases hx : p.1 ∈ C
    · apply havoid p hp hx
      exact (hext ⟨p.1, hx⟩).symm.trans he
    · have hw : gapWeight C p.1 ≠ 0 := ne_of_gt (gapWeight_pos hC hCne hx)
      apply hθbad
      refine ⟨p, hp, ?_⟩
      change (p.2 - F p.1) / gapWeight C p.1 = θ
      apply (div_eq_iff hw).mpr
      change F p.1 + θ * gapWeight C p.1 = p.2 at he
      linarith

end TopologyByExample.MillerGraphs

end
end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.MillerAvoidingCurves
section _Consolidated_002

/-!
# Countably avoiding closed graph curves over a compact Cantor window

Two uniformly fused graphs occupy separated height bands. Countably
avoiding extensions retain their exact prescribed traces, and vertical
caps at unused horizontal coordinates close the actual separating curve.
Every selected Cantor fibre meets it in exactly the two graph values.
The explicit circle identification is supplied separately.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.MillerGraphs

/-- The plane inclusion of a compact horizontal window times the real line is injective. -/
theorem injective_stripInclusion (C : Set ℝ) :
    Function.Injective (fun p : C × ℝ ↦ ((p.1 : ℝ), p.2)) := by
  intro p q he
  apply Prod.ext
  · exact Subtype.ext (congrArg Prod.fst he)
  · simpa only using congrArg Prod.snd he

/-- Separated global graphs retain dense prescribed traces and avoid a countable set. -/
theorem exists_two_avoiding_graphs {C : Set ℝ} (hC : IsClosed C) (hCne : C.Nonempty)
    [CompactSpace C] [ZeroDimensionalSpace C]
    (T : Set (C × ℝ)) (hTc : T.Countable) (H : Set (ℝ × ℝ)) (hH : H.Countable)
    (hdis : ∀ p ∈ T, ((p.1 : ℝ), p.2) ∉ H) {c d : ℝ} (hcd : c < d)
    (hT : {p : C × ℝ | p.2 ∈ Ioo c d} ⊆ closure T) :
    ∃ F G : C(ℝ, ℝ), (∀ x, c < F x ∧ F x < G x ∧ G x < d) ∧
      (∀ p ∈ H, F p.1 ≠ p.2 ∧ G p.1 ≠ p.2) ∧
      Dense {x : C | (x, F x) ∈ T} ∧ Dense {x : C | (x, G x) ∈ T} := by
  let : Nonempty C := hCne.to_subtype
  let K : Set (C × ℝ) := (fun p : C × ℝ ↦ ((p.1 : ℝ), p.2)) ⁻¹' H
  have hK : K.Countable := hH.preimage (injective_stripInclusion C)
  have hKT : Disjoint K T := disjoint_left.mpr fun p hpK hpT ↦ hdis p hpT hpK
  let e : ℝ := (d - c) / 10
  have he : 0 < e := by dsimp [e]; linarith
  have hed : d = c + 10 * e := by dsimp [e]; ring
  have hlow : {p : C × ℝ | p.2 ∈ Ioo (c + 2 * e) (c + 3 * e)} ⊆ closure T := by
    intro p hp
    apply hT
    change c < p.2 ∧ p.2 < d
    constructor <;> linarith [hp.1, hp.2]
  have hhigh : {p : C × ℝ | p.2 ∈ Ioo (c + 7 * e) (c + 8 * e)} ⊆ closure T := by
    intro p hp
    apply hT
    change c < p.2 ∧ p.2 < d
    constructor <;> linarith [hp.1, hp.2]
  obtain ⟨f, hf, hfa, hfT⟩ := exists_graph_in_strip T K hTc hK hKT
    (show c + 2 * e < c + 3 * e by linarith) hlow
  obtain ⟨g, hg, hga, hgT⟩ := exists_graph_in_strip T K hTc hK hKT
    (show c + 7 * e < c + 8 * e by linarith) hhigh
  obtain ⟨F, hFf, hF, hFa⟩ := exists_avoiding_extension hC hCne f
    (show c + 2 * e < c + 3 * e by linarith) hf H hH
    (fun p hp hpx ↦ hfa (⟨p.1, hpx⟩, p.2) hp) he
  obtain ⟨G, hGg, hG, hGa⟩ := exists_avoiding_extension hC hCne g
    (show c + 7 * e < c + 8 * e by linarith) hg H hH
    (fun p hp hpx ↦ hga (⟨p.1, hpx⟩, p.2) hp) he
  refine ⟨F, G, ?_, (fun p hp ↦ ⟨hFa p hp, hGa p hp⟩), ?_, ?_⟩
  · intro x
    have hFx := hF x
    have hGx := hG x
    exact ⟨by linarith [hFx.1], by linarith [hFx.2, hGx.1], by linarith [hGx.2]⟩
  · simpa only [hFf] using hfT
  · simpa only [hGg] using hgT

/-- Close the avoiding graphs with two caps, giving a separator with two-point fibres. -/
theorem exists_avoiding_graph_curve {C : Set ℝ} (hC : IsClosed C) (hCne : C.Nonempty)
    [CompactSpace C] [ZeroDimensionalSpace C]
    (T : Set (C × ℝ)) (hTc : T.Countable) (H : Set (ℝ × ℝ)) (hH : H.Countable)
    (hdis : ∀ p ∈ T, ((p.1 : ℝ), p.2) ∉ H) {a b c d : ℝ}
    (hab : a < b) (hcd : c < d) (hCab : C ⊆ Ioo a b)
    (haH : a ∉ Prod.fst '' H) (hbH : b ∉ Prod.fst '' H)
    (hT : {p : C × ℝ | p.2 ∈ Ioo c d} ⊆ closure T) :
    ∃ F G : C(ℝ, ℝ), ∃ hfg : ∀ x, F x < G x,
      let J := graphCurve F G hfg a b
      IsCompact J ∧ MillerTheory.SeparatingSet J ∧ Disjoint J H ∧
        J ⊆ Icc a b ×ˢ Ioo c d ∧
        (∀ x ∈ C, ∀ y, (x, y) ∈ J ↔ y = F x ∨ y = G x) ∧
        Dense {x : C | (x, F x) ∈ T} ∧ Dense {x : C | (x, G x) ∈ T} := by
  obtain ⟨F, G, hFG, havoid, hfT, hgT⟩ := exists_two_avoiding_graphs hC hCne
    T hTc H hH hdis hcd hT
  let hfg : ∀ x, F x < G x := fun x ↦ (hFG x).2.1
  refine ⟨F, G, hfg, isCompact_graphCurve F G hfg a b,
    separatingSet_graphCurve F G hfg hab, ?_, ?_, ?_, hfT, hgT⟩
  · apply disjoint_left.mpr
    intro p hpJ hpH
    have hpa : p.1 ≠ a := fun he ↦ haH ⟨p, hpH, he⟩
    have hpb : p.1 ≠ b := fun he ↦ hbH ⟨p, hpH, he⟩
    rcases ((mem_graphCurve_iff_of_ne_caps F G hfg hpa hpb).mp hpJ).2 with h | h
    · exact (havoid p hpH).1 h.symm
    · exact (havoid p hpH).2 h.symm
  · intro p hp
    obtain ⟨hx, hy⟩ := graphCurve_bounds F G hfg hp
    exact ⟨hx, lt_of_lt_of_le (hFG p.1).1 hy.1, lt_of_le_of_lt hy.2 (hFG p.1).2.2⟩
  · intro x hx y
    have hxab := hCab hx
    rw [mem_graphCurve_iff_of_ne_caps F G hfg (ne_of_gt hxab.1) (ne_of_lt hxab.2)]
    exact and_iff_right ⟨hxab.1.le, hxab.2.le⟩

end TopologyByExample.MillerGraphs

end
end
end _Consolidated_002
