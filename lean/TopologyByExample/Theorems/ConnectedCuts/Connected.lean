/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Quotient
public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Topology.Separation.Regular

/-!
# The double fan forces equality

For each pair of sufficiently small cylinders in the source there is
a common root of matched sequences from those cylinders. Images of the
two cylinders therefore have intersecting closures for any continuous
map that agrees on the matched pairs. This argument survives restriction
to a cofinal set of columns on each side of each row.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts.Fan

open Filter TopologicalSpace

variable {Z : Type*} [TopologicalSpace Z] {f : Source → Z}

/-- Enough constraints survive to reach every common root. -/
def OftenAgrees (f : Source → Z) : Prop :=
  ∀ (n : ℕ) (b : Bool), ∃ᶠ m in atTop, f (old n (b, m)) = f (young n (b, m))

theorem OftenAgrees.root_mem (h : OftenAgrees f) (hc : Continuous f)
    {r : Request} {b : Bool} {x : Source} {k : ℕ} {U : Set Z}
    (hr : r b = prefixOf x k) (hu : cylinder x k ⊆ f ⁻¹' U) :
    f (root (reserve r)) ∈ closure U := by
  apply isClosed_closure.mem_of_frequently_of_tendsto _
    (hc.continuousAt.tendsto.comp (young_tendsto (reserve r) b))
  refine (h (reserve r) b).mono fun m he ↦ ?_
  rw [comp_apply, ← he]
  exact subset_closure (hu (reserve_mem hr m))

theorem OftenAgrees.constant [T25Space Z] (h : OftenAgrees f) (hc : Continuous f)
    (x y : Source) : f x = f y := by
  by_contra hne
  obtain ⟨U, hx, hu, V, hy, hv, hd⟩ := exists_open_nhds_disjoint_closure hne
  obtain ⟨k, hk⟩ := cylinder_subset (hu.preimage hc) hx
  obtain ⟨l, hl⟩ := cylinder_subset (hv.preimage hc) hy
  let r : Request := fun b ↦ if b then prefixOf y l else prefixOf x k
  exact Set.disjoint_left.mp hd (h.root_mem (r := r) (b := false) hc rfl hk)
    (h.root_mem (r := r) (b := true) hc rfl hl)

/-- Every continuous map out of the quotient to a Urysohn space is constant. -/
theorem continuous_constant [T25Space Z] {g : Space → Z} (hg : Continuous g)
    (x y : Space) : g x = g y := by
  have h : OftenAgrees (g ∘ project) := fun n b ↦
    (Eventually.of_forall fun m ↦ congrArg g (project_pair n (b, m))).frequently
  obtain ⟨u, rfl⟩ := quotient_map.surjective x
  obtain ⟨v, rfl⟩ := quotient_map.surjective y
  exact h.constant (hg.comp quotient_map.continuous) u v

instance : ConnectedSpace Space where
  toPreconnectedSpace := preconnectedSpace_of_forall_constant (fun _ hg ↦ continuous_constant hg)
  toNonempty := inferInstance

theorem not_urysohn : ¬ T25Space Space := by
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne Space
  exact hxy (continuous_constant continuous_id x y)

theorem not_metrizable : ¬ MetrizableSpace Space := by
  intro h
  exact not_urysohn inferInstance

end TopologyByExample.ConnectedCuts.Fan
