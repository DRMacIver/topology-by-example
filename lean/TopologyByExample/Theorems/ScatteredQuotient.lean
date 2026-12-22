/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScatteredQuotientNormal
import Mathlib.Tactic.TypeStar

/-!
# Prescribed quasicomponents of perfectly normal spaces

Every perfectly normal Hausdorff space embeds as a closed subspace in a
perfectly normal Hausdorff space in which all its points have precisely that
subspace as their quasicomponent. Outside that subspace quasicomponents are
singletons. Scatteredness is preserved.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.Scatter.Extension

variable {S : Type*} [TopologicalSpace S]

/-- All the points of the original space have that space as their quasicomponent. -/
public theorem quasicomponent_core (x : S) :
    {y : Extension S | ∀ U : Set (Extension S), IsClopen U → core x ∈ U → y ∈ U} =
      range core := by
  ext y
  constructor
  · intro hy
    by_contra hn
    obtain ⟨C, hc, he, _, hd⟩ := exists_clopen_off_core hn isOpen_univ (mem_univ y)
    exact hy _ hc.compl (disjoint_right.mp hd (mem_range_self x)) he
  · rintro ⟨z, rfl⟩ U hu h
    by_contra hn
    apply no_clopen
    refine ⟨_, hu.preimage (continuous_attach x z), ?_, disjoint_left.mpr ?_⟩
    · intro w hw
      rwa [mem_preimage, attach_left _ _ hw]
    · intro w hw he
      rw [mem_preimage, attach_right _ _ he] at hw
      exact hn hw

/-- Every quasicomponent outside the original space is a singleton. -/
public theorem quasicomponent_off_core [T1Space S] {x : Extension S} (hx : x ∉ range core) :
    {y : Extension S | ∀ U : Set (Extension S), IsClopen U → x ∈ U → y ∈ U} = {x} := by
  ext y
  constructor
  · intro hy
    by_contra hn
    have hxy : x ∈ ({y} : Set (Extension S))ᶜ := fun h ↦ hn (Eq.symm h)
    obtain ⟨C, hc, he, hs, _⟩ := exists_clopen_off_core hx isClosed_singleton.isOpen_compl hxy
    exact hs (hy C hc he) rfl
  · rintro rfl U _ h
    exact h

/-- A nonempty set meeting the complement of the original space has an
isolated point in that complement. -/
public theorem exists_isolated_outside {M : Set (Extension S)} (hm : ¬M ⊆ range core) :
    ∃ y ∈ M, y ∉ range core ∧ ∃ U ∈ 𝓝 y, U ∩ M ⊆ {y} := by
  obtain ⟨x, hx, hne⟩ := not_subset.mp hm
  cases x with
  | core z => exact (hne (mem_range_self z)).elim
  | side a b z =>
    let F := fibre 0 ∪ fibre 1
    have ht : (attach a b ⁻¹' M \ F).Nonempty := by
      refine ⟨z.val, ?_, z.property⟩
      rw [mem_preimage, attach_side _ _ z.property]
      exact hx
    obtain ⟨w, ⟨hw, hw'⟩, W, hW, hs⟩ := ScatteredSpace.exists_isolated ht
    obtain ⟨V, hv, ho, he⟩ := mem_nhds_iff.mp hW
    have hvo := isOpen_attach_image a b (ho.sdiff
      ((isClosed_fibre 0).union (isClosed_fibre 1))) disjoint_sdiff_left
    refine ⟨attach a b w, hw, ?_, _, hvo.mem_nhds (mem_image_of_mem _ ⟨he, hw'⟩), ?_⟩
    · rw [attach_side _ _ hw']
      rintro ⟨_, h⟩
      cases h
    · rintro _ ⟨⟨v, ⟨hV, hF⟩, rfl⟩, hm⟩
      exact congrArg (attach a b) (show v = w from hs ⟨hv hV, hm, hF⟩)

/-- The extension of a scattered space is scattered. -/
public theorem scatteredSpace [ScatteredSpace S] : ScatteredSpace (Extension S) := by
  refine scatteredSpace_iff_exists_isolated.mpr fun M hm ↦ ?_
  by_cases hs : M ⊆ range core
  · exact ScatteredSpace.exists_isolated_of_isEmbedding isClosedEmbedding_core.isEmbedding hs hm
  obtain ⟨y, hy, _, h⟩ := exists_isolated_outside hs
  exact ⟨y, hy, h⟩

end TopologyByExample.Scatter.Extension

namespace TopologyByExample

universe u

/-- Every nonempty perfectly normal Hausdorff space occurs as a quasicomponent
of another such space. All other quasicomponents are singletons, and the
ambient space can be taken scattered whenever the given space is scattered. -/
public theorem exists_prescribed_quasicomponent (S : Type u) [TopologicalSpace S]
    [PerfectlyNormalSpace S] [T2Space S] :
    ∃ (Y : Type u) (_ : TopologicalSpace Y) (e : S → Y), IsClosedEmbedding e ∧
      PerfectlyNormalSpace Y ∧ T2Space Y ∧ (ScatteredSpace S → ScatteredSpace Y) ∧
      (∀ x : S, {y | ∀ U : Set Y, IsClopen U → e x ∈ U → y ∈ U} = range e) ∧
      (∀ x ∉ range e, {y | ∀ U : Set Y, IsClopen U → x ∈ U → y ∈ U} = {x}) := by
  have h : PerfectlyNormalSpace (Scatter.Extension S) := Scatter.Extension.perfectlyNormalSpace
  exact ⟨Scatter.Extension S, inferInstance, Scatter.Extension.core,
    Scatter.Extension.isClosedEmbedding_core, h, inferInstance,
    fun _ ↦ Scatter.Extension.scatteredSpace, Scatter.Extension.quasicomponent_core,
    fun _ hx ↦ Scatter.Extension.quasicomponent_off_core hx⟩

end TopologyByExample
