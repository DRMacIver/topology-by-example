/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Covering.Basic
public import Mathlib.Topology.ExtremallyDisconnected
public import TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.SparseTwin029
import all TopologyByExample.Theorems.PeanoRecognitionLocal

/-!
# Coverings of extremally disconnected spaces

Extremal disconnectedness lifts through local homeomorphisms. Consequently
any preconnected covering space of an extremally disconnected space is
hyperconnected. Distinct points of the same fibre would have disjoint
neighbourhoods. Applied to the path-class covering, injectivity gives
simple connectivity from the semilocal loop condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ExtremallyDisconnectedCovers

variable {E X : Type*} [TopologicalSpace E] [TopologicalSpace X]
  [ExtremallyDisconnected X] {p : E → X}

/-- The source of a local homeomorphism to an extremally disconnected
space is extremally disconnected. -/
theorem extremallyDisconnected (hp : IsLocalHomeomorph p) : ExtremallyDisconnected E := by
  constructor
  intro U hu
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨V, hv, hxv, hinj⟩ := hp.isLocallyInjective x
  have hmem : p x ∈ closure (p '' (V ∩ U)) := by
    apply image_closure_subset_closure_image hp.continuous
    refine ⟨x, mem_closure_iff.mpr ?_, rfl⟩
    intro W hw hxw
    obtain ⟨y, ⟨hyw, hyv⟩, hyu⟩ := mem_closure_iff.mp hx _ (hw.inter hv) ⟨hxw, hxv⟩
    exact ⟨y, hyw, hyv, hyu⟩
  have ho := ExtremallyDisconnected.open_closure _ (hp.isOpenMap _ (hv.inter hu))
  filter_upwards [hv.mem_nhds hxv, hp.continuous.continuousAt.preimage_mem_nhds
    (ho.mem_nhds hmem)] with y hy hym
  apply mem_closure_iff.mpr
  intro W hw hyw
  obtain ⟨_, ⟨a, ⟨hav, haw⟩, rfl⟩, b, ⟨hbv, hbu⟩, he⟩ :=
    mem_closure_iff.mp hym _ (hp.isOpenMap _ (hv.inter hw)) ⟨y, ⟨hy, hyw⟩, rfl⟩
  exact ⟨a, haw, (hinj hbv hav he) ▸ hbu⟩

variable [PreconnectedSpace E]

/-- A separated local homeomorphism from a preconnected space to an
extremally disconnected space embeds its source as an open subspace. -/
theorem isOpenEmbedding (hp : IsLocalHomeomorph p) (hs : IsSeparatedMap p) :
    IsOpenEmbedding p := by
  have : ExtremallyDisconnected E := extremallyDisconnected hp
  have : PreirreducibleSpace E := ExtremallyDisconnected.toPreirreducibleSpace
  refine hp.isOpenEmbedding_of_injective fun x y he ↦ by_contra fun hn ↦ ?_
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := hs x y he hn
  obtain ⟨z, hzu, hzv⟩ := nonempty_preirreducible_inter hu hv ⟨x, hx⟩ ⟨y, hy⟩
  exact disjoint_left.mp hd hzu hzv

/-- A preconnected covering space of an extremally disconnected space
has at most one point over any point of the base. -/
theorem injective (hp : IsCoveringMap p) : Function.Injective p :=
  (isOpenEmbedding hp.isLocalHomeomorph hp.isSeparatedMap).injective

/-- In a path connected, locally path connected, extremally disconnected
space, the semilocal loop condition implies simple connectivity. -/
theorem simplyConnected [PathConnectedSpace X] [LocallyPathConnectedSpace X]
    (h : LocalHomotopy.SemiSimple X) : SimplyConnectedSpace X := by
  rw [simply_connected_iff_paths_homotopic]
  refine ⟨inferInstance, fun x y ↦ ⟨fun a b ↦ ?_⟩⟩
  have hp := CWComplexes.PathCover.quotientCover (x := x) (PolishSpaces.trivial_paths h)
  have he : CWComplexes.PathCover.mk y a = CWComplexes.PathCover.mk y b :=
    injective hp.isCoveringMap rfl
  exact eq_of_heq (CWComplexes.PathCover.mk.inj he).2

end TopologyByExample.ExtremallyDisconnectedCovers
