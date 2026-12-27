/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PseudoArc
import Mathlib.Analysis.Convex.Topology
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Tactic.Linarith

/-!
# A light height function on the pseudo-arc

The first coordinate on the canonical plane model is nonconstant. No
connected subset of a fibre can have two points, since its projection on
the other coordinate would yield a nonconstant vertical path.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.BellamyPower

open unitInterval PseudoArcConstruction

/-- Normalize a nonconstant continuous reading to have minimum zero and
maximum one while preserving its fibres. -/
theorem normalized {X : Type*} [TopologicalSpace X] [CompactSpace X]
    {q : X → ℝ} (hq : Continuous q) {a b : X} (hab : q a < q b) :
    ∃ (f : X → I) (c d : X), Continuous f ∧ f c = 0 ∧ f d = 1 ∧
      ∀ x y, f x = f y → q x = q y := by
  obtain ⟨c, _, hmin⟩ := isCompact_univ.exists_isMinOn ⟨a, trivial⟩ hq.continuousOn
  obtain ⟨d, _, hmax⟩ := isCompact_univ.exists_isMaxOn ⟨b, trivial⟩ hq.continuousOn
  have hl (x) : q c ≤ q x := hmin (mem_univ _)
  have hr (x) : q x ≤ q d := hmax (mem_univ _)
  have he : 0 < q d - q c := sub_pos.mpr ((hl a).trans_lt (hab.trans_le (hr b)))
  let f (x : X) : I := ⟨(q x - q c) / (q d - q c),
    div_nonneg (sub_nonneg.mpr (hl x)) he.le, (div_le_one he).mpr (by linarith [hr x])⟩
  refine ⟨f, c, d, ((hq.sub continuous_const).div_const _).subtype_mk _,
    Subtype.ext ?_, Subtype.ext ?_, ?_⟩
  · simp [f]
  · exact div_self he.ne'
  · intro x y hxy
    have h : (q x - q c) / (q d - q c) = (q y - q c) / (q d - q c) :=
      congrArg Subtype.val hxy
    exact sub_left_inj.mp ((div_left_inj₀ he.ne').mp h)

theorem vertical_constant {T : Type*} [TopologicalSpace T] [ConnectedSpace T]
    (g : T → Space) (hg : Continuous g)
    (he : ∀ u v, (g u).val.1 = (g v).val.1) (u v : T) : g u = g v := by
  let h (t : T) := (g t).val.2
  have hh : Continuous h := hg.subtypeVal.snd
  have hc := isConnected_range hh
  let := isPathConnected_iff_pathConnectedSpace.mp (hc.isPreconnected.convex.isPathConnected hc.1)
  have hv (y : range h) : ((g u).val.1, y.val) ∈ carrier := by
    obtain ⟨t, ht⟩ := y.property
    rw [he u t, ← ht]
    exact (g t).property
  let k (y : range h) : Space := ⟨_, hv y⟩
  have hk : Continuous k := (continuous_const.prodMk continuous_subtypeVal).subtype_mk _
  have hpath := (PathConnectedSpace.joined (rangeFactorization h u)
    (rangeFactorization h v)).map hk
  have hp := totallyPathDisconnectedSpace.eq_of_joined _ _ hpath
  have heq := congrArg (fun x : Space ↦ x.val.2) hp
  exact Subtype.ext (Prod.ext (he u v) heq)

/-- A continuous height with endpoints and only constant maps into its fibres
from any connected space. -/
theorem height :
    ∃ (p : Space → I) (c d : Space), Continuous p ∧ p c = 0 ∧ p d = 1 ∧
      ∀ (T : Type*) [TopologicalSpace T] [ConnectedSpace T],
        ∀ g : T → Space, Continuous g → (∀ u v, p (g u) = p (g v)) → ∀ u v, g u = g v := by
  let q (x : Space) := x.val.1
  have hq : Continuous q := continuous_subtypeVal.fst
  have h : q ⟨(0, 0), zero_mem_carrier⟩ < q ⟨(1, 0), one_mem_carrier⟩ := zero_lt_one
  obtain ⟨p, c, d, hp, hc, hd, he⟩ := normalized hq h
  exact ⟨p, c, d, hp, hc, hd, fun _ _ _ g hg h' ↦
    vertical_constant g hg (fun u v ↦ he _ _ (h' u v))⟩

end TopologyByExample.BellamyPower
