/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Condensation
public import TopologyByExample.Theorems.CWComplexProperties
import Mathlib.Tactic.FunProp

/-!
# A homotopy obstruction to H-space structures

On a path connected H-space every left and right translation is
homotopic to the identity. Two different points cannot both be
fixed by every such map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

open scoped unitInterval

/-- In a path connected H-space there is at most one point fixed by
every self-map homotopic to the identity. -/
theorem fixed_subsingleton {X : Type*} [TopologicalSpace X] [PathConnectedSpace X]
    (h : AdmitsHSpaceStructure X) :
    {p : X | ∀ f : C(X, X), f.Homotopic (ContinuousMap.id X) → f p = p}.Subsingleton := by
  obtain ⟨m⟩ := h.out
  intro p hp q hq
  obtain ⟨α⟩ := PathConnectedSpace.joined p m.e
  obtain ⟨β⟩ := PathConnectedSpace.joined q m.e
  let L : C(X, X) :=
    ⟨fun x ↦ m.hmul (p, x), m.hmul.continuous.comp (continuous_const.prodMk continuous_id)⟩
  let R : C(X, X) :=
    ⟨fun x ↦ m.hmul (x, q), m.hmul.continuous.comp (continuous_id.prodMk continuous_const)⟩
  have hl : L.Homotopic (ContinuousMap.id X) := by
    refine ContinuousMap.Homotopic.trans ?_ ⟨m.eHmul.toHomotopy⟩
    refine ⟨⟨⟨fun a : I × X ↦ m.hmul (α a.1, a.2),
      m.hmul.continuous.comp ((α.continuous.comp continuous_fst).prodMk continuous_snd)⟩,
      ?_, ?_⟩⟩
    · exact fun x ↦ congrArg (fun y ↦ m.hmul (y, x)) α.source
    exact fun x ↦ congrArg (fun y ↦ m.hmul (y, x)) α.target
  have hr : R.Homotopic (ContinuousMap.id X) := by
    refine ContinuousMap.Homotopic.trans ?_ ⟨m.hmulE.toHomotopy⟩
    refine ⟨⟨⟨fun a : I × X ↦ m.hmul (a.2, β a.1),
      m.hmul.continuous.comp (continuous_snd.prodMk (β.continuous.comp continuous_fst))⟩,
      ?_, ?_⟩⟩
    · exact fun x ↦ congrArg (fun y ↦ m.hmul (x, y)) β.source
    exact fun x ↦ congrArg (fun y ↦ m.hmul (x, y)) β.target
  exact (hp R hr).symm.trans (hq L hl)

/-- No H-space structure can exist when the set of sites is
uncountable and thin. -/
theorem Thin.not_hSpace {E : Set ℝ} [PathConnectedSpace (Space E)] (h : Thin E)
    (hb : ∀ x ∈ E, |x| ≤ 1) (he : ¬E.Countable) :
    ¬AdmitsHSpaceStructure (Space E) := by
  obtain ⟨p, q, hp, hq, hn⟩ := h.two_points hb he
  exact fun h' ↦ hn (fixed_subsingleton h' (fun _ hf ↦ hp.fixed h hf)
    (fun _ hf ↦ hq.fixed h hf))

end TopologyByExample.LuzinResolution
