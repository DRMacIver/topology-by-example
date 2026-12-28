/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerBasis
public import TopologyByExample.Spaces.MartinPowerRealcompact
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.ContinuousMap.Compact

/-!
# Open images of compact groups with a countable dense set of Gδ points

Translate each of countably many real functions by every group
element at once. The resulting function spaces are metrizable,
and equality of the resulting codes implies equality in the image.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

variable {G Y : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [CompactSpace G] [TopologicalSpace Y] [T2Space Y]

/-- An open continuous image of a compact group is second countable if it
has a countable dense subset consisting of Gδ points. -/
theorem group_image {p : G → Y} (hp : Continuous p) (ho : IsOpenMap p) (hs : Surjective p)
    {D : Set Y} (hc : D.Countable) (hd : Dense D) (hg : ∀ d ∈ D, IsGδ ({d} : Set Y)) :
    SecondCountableTopology Y := by
  have : Countable D := hc.to_subtype
  have : CompactSpace Y := ⟨hs.range_eq ▸ isCompact_range hp⟩
  choose f hf hi using fun d : D ↦ singleton_fibre (hg d d.property)
  let v (j : D × ℕ) : C(G × G, ℝ) :=
    ⟨fun z ↦ f j.1 (p (z.2 * z.1)) j.2, (continuous_apply _).comp
      ((hf _).comp (hp.comp (continuous_snd.mul continuous_fst)))⟩
  let T (x : G) (j : D × ℕ) := (v j).curry x
  have ht : Continuous T := continuous_pi fun j ↦ (v j).curry.continuous
  refine countable_base hp ho hs ht fun x y he ↦ ?_
  have h : Dense {g : G | p (g * x) ∈ D} := hd.preimage (ho.comp (isOpenMap_mul_right x))
  have ha : {g : G | p (g * x) ∈ D} ⊆ {g | p (g * x) = p (g * y)} := by
    intro g hgd
    let d : D := ⟨p (g * x), hgd⟩
    refine (hi d (p (g * y)) (funext fun n ↦ ?_)).symm
    exact (congrArg (fun a : C(G, ℝ) ↦ a g) (congrFun he (d, n))).symm
  have hb : IsClosed {g : G | p (g * x) = p (g * y)} :=
    isClosed_eq (hp.comp (continuous_id.mul continuous_const))
      (hp.comp (continuous_id.mul continuous_const))
  have he' : p (1 * x) = p (1 * y) := closure_minimal ha hb (h 1)
  simpa using he'

end TopologyByExample.MartinPower
