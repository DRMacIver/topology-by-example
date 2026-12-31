/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Terminal.Free
public import TopologyByExample.Theorems.PlaneReturns.Sparse
import Mathlib.Tactic.FinCases
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The spanning disk in an arc prepared for cancellation

The closed region between the offset graph and the axis is a
compact planar set in the fixed-point-free part of the chart. The
image parameter covers the whole interval by the intermediate
value theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

namespace Tent

open Crossing

variable {X : Type} [MetricSpace X] {e : Space → X} {f : X ≃ₜ X}
  {O : Set X} {a b : ℝ} {l : ℝ → ℝ}

/-- The vertical fibres between the two sides of the loop. -/
def disk (e : Space → X) (a b : ℝ) (l : ℝ → ℝ) : Set X :=
  strip e a b 0 l

theorem heights (h : Tent f e O a b l) : Heights a b 0 l := by
  have hz (s) (hs : s ∉ Ioo a b) : (0 : ℝ → ℝ) s = l s := (h.zero s hs).symm
  refine ⟨h.lt.le, continuousOn_const, h.cont.continuousOn, fun s _ ↦ ?_,
    hz _ fun h' ↦ lt_irrefl _ h'.1, hz _ fun h' ↦ lt_irrefl _ h'.2⟩
  by_cases hs : s ∈ Ioo a b
  · exact (h.pos s hs).le
  exact (hz s hs).le

theorem compact_disk (h : Tent f e O a b l) (he : IsOpenEmbedding e) :
    IsCompact (disk e a b l) := by
  have heq : disk e a b l = e '' strip id a b 0 l := by
    ext x
    constructor
    · rintro ⟨s, hs, z, hz, rfl⟩
      exact ⟨_, ⟨s, hs, z, hz, rfl⟩, rfl⟩
    rintro ⟨_, ⟨s, hs, z, hz, rfl⟩, rfl⟩
    exact ⟨s, hs, z, hz, rfl⟩
  rw [heq]
  exact h.heights.compact.image he.continuous

private def flat : PlaneReturns.Space ≃ₜ Space where
  toFun z := (z 0, z 2, z 1)
  invFun p := ![p.1, p.2.2, p.2.1]
  left_inv := by
    intro z
    funext i
    fin_cases i <;> rfl
  right_inv _ := rfl
  continuous_toFun := by fun_prop
  continuous_invFun := by
    refine continuous_pi fun i ↦ ?_
    fin_cases i
    · exact continuous_fst
    · exact continuous_snd.snd
    exact continuous_snd.fst

theorem planar_disk (he : IsOpenEmbedding e) : PlaneReturns.Planar (disk e a b l) := by
  refine ⟨e ∘ flat, he.comp flat.isOpenEmbedding, ?_⟩
  rintro _ ⟨s, _, z, _, rfl⟩
  exact ⟨![s, z, 0], rfl, rfl⟩

theorem disk_offEnds (h : Tent f e O a b l) (he : IsOpenEmbedding e) :
    disk e a b l ⊆ offEnds e O := by
  rintro _ ⟨s, hs, z, hz, rfl⟩
  have hs' : s ∈ Ioo (0 : ℝ) 1 := ⟨h.left.trans_le hs.1, hs.2.trans_lt h.right⟩
  refine ⟨h.span s (Ioo_subset_Icc_self hs') z hz, ?_⟩
  rintro (h' | h')
  · exact hs'.1.ne' (congrArg Prod.fst (he.injective h'))
  exact hs'.2.ne (congrArg Prod.fst (he.injective h'))

theorem disk_parameter (he : IsOpenEmbedding e) {p : Space}
    (hp : e p ∈ disk e a b l) : p.1 ∈ Icc a b := by
  obtain ⟨s, hs, z, _, h⟩ := hp
  rw [← he.injective h]
  exact hs

theorem parameter_surjective (h : Tent f e O a b l) (he : IsOpenEmbedding e)
    (hr : Radial f e) (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) :
    ∃ s ∈ Icc (0 : ℝ) 1, f (e (s, 0)) = e (t, 0, l t) := by
  let γ (s : ℝ) := invFun e (f (e (s, 0)))
  have hγ : LeftInverse (invFun e) e := leftInverse_invFun he.injective
  have hc : ContinuousOn γ (Icc (0 : ℝ) 1) := by
    refine he.isInducing.continuousOn_iff.mpr
      ((show Continuous (fun s : ℝ ↦ f (e (s, 0))) by fun_prop).continuousOn.congr ?_)
    intro s hs
    obtain ⟨u, _, hu, -⟩ := h.image s hs
    change e (invFun e (f (e (s, 0)))) = f (e (s, 0))
    rw [hu, hγ _]
  have h₀ : (γ 0).1 = 0 := by
    change (invFun e (f (e 0))).1 = 0
    rw [hr.zero, hγ _]
    rfl
  have h₁ : (γ 1).1 = 1 := by
    change (invFun e (f (e (1, 0)))).1 = 1
    rw [hr.one, hγ _]
  have ht' : t ∈ Icc (γ 0).1 (γ 1).1 := by rwa [h₀, h₁]
  obtain ⟨s, hs, hst⟩ := intermediate_value_Icc zero_le_one hc.fst ht'
  obtain ⟨u, _, hu, -⟩ := h.image s hs
  change (invFun e (f (e (s, 0)))).1 = t at hst
  rw [hu, hγ _] at hst
  exact ⟨s, hs, hst ▸ hu⟩

end Tent

end TopologyByExample.FixedPointIndex.Cancellation.Three
