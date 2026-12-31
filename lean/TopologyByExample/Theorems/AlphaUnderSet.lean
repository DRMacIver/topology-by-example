/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnderSetFocal
public import TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Selection above a focal point

The added point has countable character. At every old point the new
hypotheses and the old ones differ by at most one discarded term.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Alpha

open UnderSet UnderSet.Point

variable {X : Type*} [TopologicalSpace X] {k : Kind}

theorem selects_old {D : Set X} (x : X) :
    Selects k (old x : Point D) ↔ Selects k x := by
  refine selects_iff embedding.injective fun S ↦ ?_
  constructor
  · intro h U hu
    have hm : old '' U ∈ 𝓝 (old x : Point D) := embedding.isOpenMap.image_mem_nhds hu
    refine ((h _ hm).preimage embedding.injective.injOn).subset ?_
    rintro y ⟨hy, hy'⟩
    exact ⟨hy, fun hk ↦ hy' (embedding.injective.mem_set_image.mp hk)⟩
  intro h U hu
  have hm := h _ (embedding.continuous.continuousAt.preimage_mem_nhds hu)
  refine ((hm.image (old : X → Point D)).insert root).subset ?_
  rintro (z | _) hz
  · exact Or.inr ⟨z, hz, rfl⟩
  exact mem_insert _ _

theorem focal_iff : Space k (Point (univ : Set X)) ↔ Space k X := by
  refine ⟨fun h ↦ ⟨fun x ↦ (selects_old x).mp (h.out _)⟩, fun h ↦ ⟨?_⟩⟩
  rintro (x | _)
  · exact (selects_old x).mpr (h.out _)
  apply selects_of_countable
  have he : 𝓝 (root : Point (univ : Set X)) = ⊤ := by
    refine top_unique fun U hu ↦ ?_
    rw [mem_top]
    apply eq_univ_of_forall
    rintro (x | _)
    · exact mem_of_mem_nhds (below (mem_univ x) hu)
    exact mem_of_mem_nhds hu
  rw [he]
  infer_instance

end TopologyByExample.Alpha
