/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ContinuousLogarithms
public import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Analysis.Complex.CoveringMap

/-!
# Continuous logarithms from compact universal covers

Deck transformations change a continuous logarithm by a constant. This
constant vanishes on a compact covering space by the extreme value theorem,
so the logarithm descends.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Function Topology

namespace TopologyByExample.HasContinuousLog

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- A nonvanishing complex function on a locally path-connected simply
connected space has a continuous logarithm. -/
public theorem of_simplyConnected [SimplyConnectedSpace Y] [LocallyPathConnectedSpace Y]
    {f : Y → ℂ} (hc : Continuous f) (hn : ∀ y, f y ≠ 0) : HasContinuousLog f := by
  let F : C(Y, {z : ℂ // z ≠ 0}) := ⟨fun y ↦ ⟨f y, hn y⟩, hc.subtype_mk _⟩
  obtain ⟨a⟩ := (inferInstance : Nonempty Y)
  obtain ⟨L, ⟨-, hL⟩, -⟩ := Complex.isCoveringMap_exp.existsUnique_continuousMap_lifts
    F a (Complex.log (f a)) (Subtype.ext (Complex.exp_log (hn a)))
  exact ⟨L, L.continuous, fun y ↦ congrArg Subtype.val (congrFun hL y)⟩

private theorem invariant [CompactSpace Y] [ConnectedSpace Y]
    {τ : Y → Y} (hτ : Continuous τ) {L : Y → ℂ} (hc : Continuous L)
    (h : ∀ z, Complex.exp (L (τ z)) = Complex.exp (L z)) (y : Y) : L (τ y) = L y := by
  let d := L (τ y) - L y
  by_contra hne
  have hd : d ≠ 0 := sub_ne_zero.mpr hne
  have ht : Continuous (fun z ↦ (L z / d).re) := Complex.continuous_re.comp (hc.div_const _)
  obtain ⟨z, -, hz⟩ := isCompact_univ.exists_isMaxOn univ_nonempty ht.continuousOn
  have he : L (τ z) - L z = d := sub_const (hc.comp hτ) hc h z y
  have hle : (L (τ z) / d).re ≤ (L z / d).re := hz (mem_univ _)
  rw [sub_eq_iff_eq_add.mp he, add_div, div_self hd, Complex.add_re, Complex.one_re] at hle
  exact (lt_add_of_pos_left _ zero_lt_one).not_ge hle

/-- A compact simply connected covering space ensures that every nonvanishing
complex function on the base has a continuous logarithm. -/
public theorem of_compact_cover [CompactSpace Y] [SimplyConnectedSpace Y]
    [LocallyPathConnectedSpace Y] {q : Y → X} (hq : IsCoveringMap q) (hs : Surjective q)
    {f : X → ℂ} (hc : Continuous f) (hn : ∀ x, f x ≠ 0) : HasContinuousLog f := by
  obtain ⟨L, hL, he⟩ := of_simplyConnected (hc.comp hq.continuous) (fun y ↦ hn (q y))
  let Q : C(Y, X) := ⟨q, hq.continuous⟩
  have hQ : IsQuotientMap Q := hq.isQuotientMap hs
  let u : C(Y, ℂ) := ⟨L, hL⟩
  have hu : FactorsThrough u Q := by
    intro x y hxy
    obtain ⟨τ, ⟨hτ, h⟩, -⟩ := hq.existsUnique_continuousMap_lifts Q x y hxy.symm
    have hh (z) : Complex.exp (L (τ z)) = Complex.exp (L z) :=
      (he _).trans ((congrArg f (congrFun h z)).trans (he z).symm)
    exact ((congrArg L hτ).symm.trans (invariant τ.continuous hL hh x)).symm
  refine ⟨_, (hQ.lift u hu).continuous, fun x ↦ ?_⟩
  obtain ⟨y, rfl⟩ := hs x
  exact (congrArg Complex.exp (DFunLike.congr_fun (hQ.lift_comp u hu) y)).trans (he y)

end TopologyByExample.HasContinuousLog
