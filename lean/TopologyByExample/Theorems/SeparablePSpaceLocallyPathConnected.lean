/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PSpaces
public import Mathlib.Topology.Connected.LocallyPathConnected

/-!
# Separable P-spaces are locally path connected

Let `D` be a countable dense subset of a P-space and let `U` be an open neighbourhood of `x`.
For each point of `D` that some neighbourhood of `x` omits, choose an open such neighbourhood;
intersecting these with `U` gives an open neighbourhood `V ⊆ U` of `x` such that every point of
`D ∩ V` lies in every neighbourhood of `x`. Given `y ∈ V`, the same construction at `y` inside
`V` gives a nonempty open set, which meets `D` in a point `d` lying in every neighbourhood of
both `x` and `y`. Each of `x` and `y` is then joined to `d` by a path inside `V`. No separation
axiom is used.

Main result: `TopologyByExample.locallyPathConnectedSpace_of_pSpace_separable`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a P-space, every open neighbourhood `U` of `x` contains an open neighbourhood `V` of `x`
such that every point of a given countable set lying in `V` specializes to `x`. -/
theorem PSpace.exists_isOpen_specializes [PSpace X] {D : Set X} (hD : D.Countable) {x : X}
    {U : Set X} (hU : IsOpen U) (hx : x ∈ U) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ ∀ d ∈ D, d ∈ V → d ⤳ x := by
  have hW : ∀ d : D, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ (¬ (d : X) ⤳ x → (d : X) ∉ W) := by
    intro d
    by_cases hd : (d : X) ⤳ x
    · exact ⟨univ, isOpen_univ, mem_univ _, fun h ↦ (h hd).elim⟩
    · rw [specializes_iff_forall_open] at hd
      push Not at hd
      obtain ⟨W, hWo, hxW, hdW⟩ := hd
      exact ⟨W, hWo, hxW, fun _ ↦ hdW⟩
  choose W hWo hxW hWd using hW
  have := hD.to_subtype
  refine ⟨U ∩ ⋂ d, W d, hU.inter (PSpace.isOpen_iInter W hWo), ⟨hx, mem_iInter.2 hxW⟩,
    inter_subset_left, fun d hd hdV ↦ ?_⟩
  by_contra h
  exact hWd ⟨d, hd⟩ h (mem_iInter.1 hdV.2 ⟨d, hd⟩)

/-- A separable P-space is locally path connected. -/
theorem locallyPathConnectedSpace_of_pSpace_separable [PSpace X]
    [TopologicalSpace.SeparableSpace X] :
    LocallyPathConnectedSpace X := by
  obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense X
  rw [locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds]
  intro x U hU hx
  obtain ⟨V, hVo, hxV, hVU, hV⟩ := PSpace.exists_isOpen_specializes hDc hU hx
  refine mem_of_superset (hVo.mem_nhds hxV) fun y hy ↦ ?_
  obtain ⟨V', hV'o, hyV', hV'V, hV'⟩ := PSpace.exists_isOpen_specializes hDc hVo hy
  obtain ⟨d, hdV', hdD⟩ := hDd.inter_open_nonempty V' hV'o ⟨y, hyV'⟩
  have hdx : d ⤳ x := hV d hdD (hV'V hdV')
  have hdy : d ⤳ y := hV' d hdD hdV'
  have hdU : d ∈ U := hVU (hV'V hdV')
  exact (hdx.joinedIn hdU hx).symm.trans (hdy.joinedIn hdU (hVU hy))

end TopologyByExample
