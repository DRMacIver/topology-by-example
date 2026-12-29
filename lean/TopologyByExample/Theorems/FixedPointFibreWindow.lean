/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Group.Real
public import Mathlib.Topology.Order.Compact
import Mathlib.Analysis.Normed.Group.Continuity
import Mathlib.Topology.Order.Lattice
import Mathlib.Tactic.Linarith

/-!
# A uniform neighbourhood of the intervals joining fibre heights

On the compact set of candidate outputs in the forbidden region,
either the two base points are separated, or the height is below
the first prescribed value or above the second. Compactness gives
a uniform positive margin for this alternative.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {P Z : Type} [TopologicalSpace P] [CompactSpace P] [MetricSpace Z]

/-- An open neighbourhood containing every prescribed interval on
a single fibre also contains the corresponding approximate intervals
over nearby fibres, for bounded movements from the starting graph. -/
theorem fibre_window {z : P → Z} (hz : Continuous z)
    {u v : P → ℝ} (hu : Continuous u) (hv : Continuous v)
    {U : Set (ℝ × Z)} (ho : IsOpen U)
    (hs : ∀ x y, z x = z y → ∀ w ∈ Icc (v x) (v y), (w, z x) ∈ U) (a : ℝ) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ x y, dist (z x) (z y) < δ →
      ∀ w, dist w (u x) ≤ a → v x - w < δ → w - v y < δ → (w, z x) ∈ U := by
  let w (p : P × P × ℝ) := p.2.2 + u p.1
  let b (p : P × P × ℝ) := (w p, z p.1)
  let f (p : P × P × ℝ) :=
    max (dist (z p.1) (z p.2.1)) (max (v p.1 - w p) (w p - v p.2.1))
  have hw : Continuous w := continuous_snd.snd.add (hu.comp continuous_fst)
  have hb : Continuous b := hw.prodMk (hz.comp continuous_fst)
  have hf : Continuous f := ((hz.comp continuous_fst).dist (hz.comp continuous_snd.fst)).max
    (((hv.comp continuous_fst).sub hw).max (hw.sub (hv.comp continuous_snd.fst)))
  let B := (univ ×ˢ univ ×ˢ Icc (-a) a) ∩ b ⁻¹' Uᶜ
  have hk : IsCompact B :=
    (isCompact_univ.prod (isCompact_univ.prod isCompact_Icc)).inter_right
      (ho.isClosed_compl.preimage hb)
  have hpos (p) (hp : p ∈ B) : 0 < f p := by
    by_contra! h
    obtain ⟨h₁, h₂⟩ := max_le_iff.mp h
    obtain ⟨h₃, h₄⟩ := max_le_iff.mp h₂
    exact hp.2 (hs _ _ (dist_le_zero.mp h₁) _
      ⟨sub_nonpos.mp h₃, sub_nonpos.mp h₄⟩)
  have hbound : ∃ δ : ℝ, 0 < δ ∧ ∀ p ∈ B, δ ≤ f p := by
    rcases B.eq_empty_or_nonempty with he | hn
    · exact ⟨1, one_pos, fun p hp ↦ (he ▸ hp : p ∈ (∅ : Set (P × P × ℝ))).elim⟩
    obtain ⟨p, hp, hm⟩ := hk.exists_isMinOn hn hf.continuousOn
    exact ⟨f p, hpos _ hp, fun q hq ↦ hm hq⟩
  obtain ⟨δ, hδ, hd⟩ := hbound
  refine ⟨δ, hδ, fun x y hxy r hr h₁ h₂ ↦ ?_⟩
  by_contra hn
  let p := (x, y, r - u x)
  have he : w p = r := sub_add_cancel _ _
  have hp : p ∈ B := by
    rw [Real.dist_eq, abs_le] at hr
    refine ⟨⟨mem_univ _, mem_univ _, hr⟩, ?_⟩
    change (w p, z x) ∉ U
    rwa [he]
  exact (hd p hp).not_gt (max_lt hxy (max_lt (by rwa [he]) (by rwa [he])))

end TopologyByExample.FixedPointIndex
