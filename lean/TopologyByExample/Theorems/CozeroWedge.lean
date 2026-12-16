/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroTransfers
public import TopologyByExample.Operators.ConsolidatedPart03
public import TopologyByExample.Theorems.UniformCone

/-!
# Obstructions to cozero complements

A nontrivial hyperconnected summand can leave a nonempty open set invisible to
all potential cozero complements. On a cone a cozero set can be extended up each
spine and a complement projected back to the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

open WedgeAt in
private theorem wedge_failure [PerfectlyNormalSpace X] [PreirreducibleSpace Y] [Nontrivial Y]
    (x : X) (y : Y) (hx : IsClosed ({x} : Set X)) (hy : IsClosed ({y} : Set Y))
    (hi : ¬ HasIsolatedPoint X) (h : CozeroComplementedSpace (WedgeAt X Y x y)) : False := by
  have hu : IsCozero ({x}ᶜ : Set X) := by
    unfold IsCozero
    rw [compl_compl]
    exact isZeroSet_of_closed_perfectlyNormal hx
  obtain ⟨V, hv, hd, hc⟩ := h.out _ (hu.preimage continuous_retractLeft)
  have hn : glue ∉ V := by
    intro hg
    apply hi
    refine ⟨x, ?_⟩
    have he : ({x} : Set X) = inl ⁻¹' V := by
      ext a
      constructor
      · rintro rfl
        simpa using hg
      · intro ha
        by_contra hax
        exact disjoint_left.mp hd (by simpa using hax) ha
    rw [he]
    exact hv.isOpen.preimage WedgeAt.continuous_inl
  obtain ⟨z, hz⟩ := exists_ne y
  have hop := isOpen_image_inr_of_notMem (x₀ := x) hy.isOpen_compl (by simp : y ∉ ({y}ᶜ : Set Y))
  obtain ⟨_, ⟨b, _, rfl⟩, hb⟩ := hc.inter_open_nonempty _ hop ⟨_, z, hz, rfl⟩
  have hb' : inr b ∈ V := hb.resolve_left (by simp)
  obtain ⟨f, hf, he⟩ := hv
  apply (Set.ext_iff.mp he _).mp _ hb'
  have hh := (PreirreducibleSpace.isPreirreducible_univ (X := Y)).image
    (f ∘ inr) (hf.comp WedgeAt.continuous_inr).continuousOn
  have eq := hh.subsingleton (mem_image_of_mem _ (mem_univ b)) (mem_image_of_mem _ (mem_univ y))
  simpa using eq.trans (by simpa using (Set.ext_iff.mp he _).mpr hn)

/-- An open punctured summand invisible to continuous real-valued functions obstructs
cozero complementation when the opposite basepoint is a non-isolated zero set. -/
theorem ClosedPointWedge.isolated_of_cozero [hx : HasClosedPoint X] [hy : HasClosedPoint Y]
    [PerfectlyNormalSpace X] [PreirreducibleSpace Y] [Nontrivial Y]
    (h : CozeroComplementedSpace (ClosedPointWedge X Y)) : HasIsolatedPoint X := by
  by_contra hi
  exact wedge_failure _ _ (isClosed_canonicalBasepoint hx) (isClosed_canonicalBasepoint hy) hi
    ((Homeomorph.cozeroComplementedSpace_iff equivWedgeAt).mp h)

namespace UniformCone

/-- A cozero complement on a cone projects to one on its base. -/
theorem cozero_base (h : CozeroComplementedSpace (UniformCone X)) :
    CozeroComplementedSpace X := by
  refine ⟨fun U hu ↦ ?_⟩
  obtain ⟨f, hf, he⟩ := hu
  let g : UniformCone X → ℝ
    | none => 0
    | some p => min |f p.1| p.2.val
  have cg : Continuous g := by
    rw [continuous_def]
    intro S hs
    apply (isOpen_iff _).mpr
    refine ⟨hs.preimage (((hf.comp continuous_fst).abs).min
      (continuous_subtypeVal.comp continuous_snd)), ?_⟩
    intro hzero
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hs 0 hzero
    refine ⟨ε, hε, fun p hp ↦ hball ?_⟩
    change dist (min |f p.1| p.2.val) 0 < ε
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (le_min (abs_nonneg _) p.2.property.1.le)]
    exact (min_le_right _ _).trans_lt hp
  let W := {z | g z ≠ 0}
  have hw : IsCozero W := ⟨g, cg, by ext; simp [W]⟩
  have hi (p : X × ConeHeight) : of p ∈ W ↔ p.1 ∈ U := by
    have h0 : f p.1 = 0 ↔ p.1 ∉ U := Set.ext_iff.mp he p.1
    change min |f p.1| p.2.val ≠ 0 ↔ _
    constructor
    · intro hn
      by_contra hc
      apply hn
      rw [h0.mpr hc, abs_zero, min_eq_left p.2.property.1.le]
    · intro hp
      exact (lt_min (abs_pos.mpr (mt h0.mp (not_not.mpr hp))) p.2.property.1).ne'
  obtain ⟨V, hv, hd, hc⟩ := h.out _ hw
  have : Nonempty ConeHeight := ⟨⟨1, zero_lt_one, le_rfl⟩⟩
  refine ⟨_, CozeroComplementedSpace.projection (hv.preimage continuous_of), ?_,
    dense_iff_inter_open.mpr ?_⟩
  · apply disjoint_left.mpr
    rintro _ hx ⟨p, hp, rfl⟩
    exact disjoint_left.mp hd ((hi p).mpr hx) hp
  · rintro A ha ⟨x, hx⟩
    obtain ⟨_, ⟨p, hp, rfl⟩, he'⟩ := hc.inter_open_nonempty _
      (isOpen_image_of (ha.preimage (continuous_fst (Y := ConeHeight))))
      ⟨_, (x, ⟨1, zero_lt_one, le_rfl⟩), hx, rfl⟩
    exact ⟨p.1, hp, he'.imp (hi p).mp fun hp ↦ ⟨p, hp, rfl⟩⟩

end UniformCone

end TopologyByExample
