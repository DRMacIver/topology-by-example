/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailExtent
public import TopologyByExample.Cardinals.Inequalities

/-!
# The first-hit partition maps onto a large discrete space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

open Cardinals

variable {I : Type} [LinearOrder I] [Nonempty I] {Y : Type} [TopologicalSpace Y]

theorem Alternating.hit_map (e : Alternating I) (u : OmegaOne → Y) :
    ∃ f : Space I → Y, Continuous f ∧ ∀ i, f (point (e.b i)) = u i := by
  classical
  have hh (x : Space I) (hx : ⊤ ∈ x.val) : ∃ i, x ∈ e.cell i := by
    let S := {i | (e.b i : WithTop I) ∈ x.val}
    obtain ⟨b, hb⟩ := settled x
    obtain ⟨i, hi⟩ := e.cofinal b
    have hs : S.Nonempty := ⟨i, (hb (e.b i) (hi.trans (e.same i).le)).mpr hx⟩
    exact ⟨_, hx, wellFounded_lt.min_mem S hs,
      fun k hk hv ↦ wellFounded_lt.not_lt_min S hv hk⟩
  let f (x : Space I) := if hx : ⊤ ∈ x.val then u (hh x hx).choose
    else u (Classical.arbitrary OmegaOne)
  have ha (x : Space I) (i) (hx : x ∈ e.cell i) : f x = u i := by
    rw [show f x = u (hh x hx.1).choose from dite_eq_left hx.1,
      e.unique (hh x hx.1).choose_spec hx]
  refine ⟨f, continuous_def.mpr fun U _ ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_,
    fun i ↦ ha _ i (e.mem_cell i)⟩
  change f x ∈ U at hx
  by_cases hv : ⊤ ∈ x.val
  · obtain ⟨i, hi⟩ := hh x hv
    filter_upwards [(e.open_cell i).mem_nhds hi] with y hy
    change f y ∈ U
    rwa [ha y i hy, ← ha x i hi]
  filter_upwards [(test_clopen (F := span (tails I)) ⊤).isClosed.isOpen_compl.mem_nhds hv]
    with y hy
  change f y ∈ U
  change ⊤ ∉ y.val at hy
  simpa only [f, dite_eq_right hv, dite_eq_right hy] using hx

theorem network_discrete [DiscreteTopology Y] : #Y ≤ networkWeight Y := by
  obtain ⟨N, hn, hs⟩ := exists_network_mk_le_networkWeight Y
  choose g hg hx he using fun y : Y ↦ hn y {y} (isOpen_discrete _) (mem_singleton y)
  let f (y : Y) : N := ⟨g y, hg y⟩
  have hi : Function.Injective f := by
    intro y z h
    have hh : g y = g z := congrArg Subtype.val h
    exact he z (hh ▸ hx y)
  exact (mk_le_of_injective hi).trans hs

end TopologyByExample.OrdinalTail
