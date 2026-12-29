/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Maps.Basic
public import Mathlib.Topology.ContinuousMap.Basic
import Mathlib.Topology.Separation.Hausdorff

/-!
# Restriction to singleton fibres

A continuous map from a compact space to a Hausdorff space is an
embedding on the part where all fibres are singletons. Paths in that
part of the image therefore lift continuously.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.FixedPointIndex

variable {X Y T : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace T]

theorem embedding_on_unique [T2Space Y] {K U : Set X} (hk : IsCompact K) (hs : U ⊆ K)
    {f : X → Y} (hf : Continuous f)
    (hu : ∀ x ∈ U, ∀ y ∈ K, f y = f x → y = x) :
    IsEmbedding (fun x : U ↦ f x.val) := by
  have hc : Continuous (fun x : U ↦ f x.val) := hf.comp continuous_subtypeVal
  refine ⟨⟨TopologicalSpace.ext (funext fun V ↦ propext ?_)⟩,
    fun x y h ↦ Subtype.ext (hu y y.property x (hs x.property) h)⟩
  constructor
  · intro hv
    obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hv
    apply isOpen_induced_iff.mpr
    have h : IsClosed (f '' (K \ W)) := ((hk.diff hw).image hf).isClosed
    refine ⟨_, h.isOpen_compl, ?_⟩
    ext x
    change f x.val ∉ f '' (K \ W) ↔ x.val ∈ W
    constructor
    · intro hn
      by_contra h
      exact hn ⟨_, ⟨hs x.property, h⟩, rfl⟩
    rintro hx ⟨y, hy, he⟩
    exact hy.2 ((hu _ x.property _ hy.1 he).symm ▸ hx)
  intro hv
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hv
  exact hw.preimage hc

theorem lift_embedded {f : X → Y} (hf : IsEmbedding f) {b : C(T, Y)}
    (h : range b ⊆ range f) : ∃ c : C(T, X), ∀ t, f (c t) = b t := by
  choose c hc using fun t ↦ h (mem_range_self t)
  exact ⟨⟨c, hf.continuous_iff.mpr (b.continuous.congr fun t ↦ (hc t).symm)⟩, hc⟩

end TopologyByExample.FixedPointIndex
