/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CubeOpenProjection
public import TopologyByExample.Theorems.CubeContinuityCoordinates
public import TopologyByExample.Theorems.NormalANRChain
public import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# Polish quotients of absolute neighbourhood retracts for normal spaces

A continuous map to a Hausdorff space with a Gδ diagonal factors
through an open continuous surjection onto a Polish space. First
reduce to countably many interval coordinates, then apply the open
projection theorem to the evaluation embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace unitInterval

namespace TopologyByExample.IsNormalANR

open StoneCechConstruction ProductCoordinates

universe u

variable {Y : Type u} [TopologicalSpace Y]

/-- Any countable set of interval coordinates can be retained in an
open projection of the evaluation image onto a Polish space. -/
theorem exists_open_polish_projection (hY : IsNormalANR Y)
    {S : Set C(Y, I)} (hs : S.Countable) :
    ∃ M : Set C(Y, I), S ⊆ M ∧ M.Countable ∧
      PolishSpace ↥(range (project M ∘ evaluation Y)) ∧
      IsOpenMap (rangeFactorization (project M ∘ evaluation Y)) := by
  obtain ⟨f, hf, hc⟩ := hY.evaluation_leftInverse
  obtain ⟨M, h, hm, hg, ho⟩ := exists_open_projection (continuous_evaluation Y) hf hc hs
  have : Countable M := hm.to_subtype
  exact ⟨M, h, hm, hg.polishSpace, ho⟩

/-- A continuous map from an absolute neighbourhood retract for normal
spaces to a Hausdorff space with a Gδ diagonal factors through an open
continuous surjection onto a Polish space. -/
theorem open_polish_factor_of_diagonal {Z : Type*} [TopologicalSpace Z] [T2Space Z]
    (hY : IsNormalANR Y) (g : C(Y, Z)) (hg : IsGδ (diagonal Z)) :
    ∃ (T : Type u) (_ : TopologicalSpace T) (_ : PolishSpace T) (p : C(Y, T)) (q : C(T, Z)),
      IsOpenMap p ∧ Surjective p ∧ ∀ y, q (p y) = g y := by
  obtain ⟨f, hf, hc⟩ := hY.evaluation_leftInverse
  obtain ⟨S, hs, h⟩ := countable_of_continuousAt (g ∘ f) hg
  obtain ⟨M, hm, _, hT, ho⟩ := hY.exists_open_polish_projection hs
  let T := range (project M ∘ evaluation Y)
  let p : C(Y, T) := ⟨_, ((continuous_project M).comp
    (continuous_evaluation Y)).rangeFactorization⟩
  have hs : Surjective p := rangeFactorization_surjective
  obtain ⟨r, hr⟩ := hs.hasRightInverse
  have he : (g ∘ r) ∘ p = g := by
    funext y
    have hh := h _ _ (g.continuous.continuousAt.comp (hc (r (p y))))
      (g.continuous.continuousAt.comp (hc y)) (fun i hi ↦
        congrFun (congrArg Subtype.val (hr (p y))) (⟨i, hm hi⟩ : M))
    simpa only [comp_apply, hf _] using hh
  have hq : Continuous (g ∘ r) :=
    (ho.isQuotientMap p.continuous hs).continuous_iff.mpr (he.symm ▸ g.continuous)
  exact ⟨T, inferInstance, hT, p, ⟨_, hq⟩, ho, hs, congrFun he⟩

/-- In particular, maps to arbitrary metrizable spaces factor through
open Polish quotients. -/
theorem open_polish_factor {Z : Type*} [TopologicalSpace Z] [MetrizableSpace Z]
    (hY : IsNormalANR Y) (g : C(Y, Z)) :
    ∃ (T : Type u) (_ : TopologicalSpace T) (_ : PolishSpace T) (p : C(Y, T)) (q : C(T, Z)),
      IsOpenMap p ∧ Surjective p ∧ ∀ y, q (p y) = g y :=
  hY.open_polish_factor_of_diagonal g isClosed_diagonal.isGδ

end TopologyByExample.IsNormalANR
