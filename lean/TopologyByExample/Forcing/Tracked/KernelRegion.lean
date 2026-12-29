/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.KernelGraph

/-!
# A common attainable limit on a neighbourhood

If no kernel has a terminal point, the closure of the projection is a
compact subset of the scattered remainder. Isolating a point of a minimal
closed set meeting all kernels gives an open region in the second coordinate
on which this point belongs to every kernel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel FarRelationRows CompactPoints CompactPoints.Cells

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {R k I δ ξ η α β U W x : ZFSet.{u}}
  {L : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

namespace Decisions

variable (h : Decisions V T R k I δ L) (S : Prepared V R k I)
  (hT : T.Good V) (hδ : δ ∈ aleph1In V) (h0 : ∅ ∈ δ)

include h S hT hδ h0

/-- Local constancy of one possible value when all possible values lie in the remainder. -/
theorem region (hn : ∀ ξ ∈ aleph1In V, Early I δ ξ →
    ∀ t ∈ T.X, t ∉ kernel V T R k δ L ξ) :
    ∃ t ∈ T.R, ∃ ξ ∈ aleph1In V, Early I δ ξ ∧ ∃ U ∈ realsIn V,
      Inside V R k ξ U ∧ ∀ η ∈ aleph1In V, Early I δ η → In k η U →
        t ∈ kernel V T R k δ L η := by
  let P := projection V T R k I δ L
  let H := T.closure P
  have hP : P ∈ V := h.projection_mem S hT hδ
  have hH : H ∈ V := Space.closure_mem hT.toInternal hP
  have hr : H ⊆ T.R := by
    intro t ht
    obtain ⟨ht, had⟩ := Space.mem_closure.mp ht
    rw [hT.rem]
    refine ZFSet.mem_sdiff.mpr ⟨ht, fun hx ↦ ?_⟩
    obtain ⟨ξ, hξ, he, hξt⟩ := h.project_terminal S hT hδ hx had
    exact hn ξ hξ he t hx hξt
  have hw := aleph1In_mem (M := V)
  have hd := trans hw hδ
  have hI := S.setting.seq_mem
  have hK := hT.k_mem
  let F := ZFSet.sep (fun D ↦ ∃ ξ ∈ aleph1In V, Early I δ ξ ∧
    ∀ t ∈ T.K, t ∈ D ↔ t ∈ kernel V T R k δ L ξ) (powersetIn V T.K)
  have hF : F ∈ V := sep_mem_of_definable
    (by unfold Early At; zfdef [h.def_kernel S.setting hT hδ]) (powersetIn_mem hK)
  have hmem ξ (hξ : ξ ∈ aleph1In V) (he : Early I δ ξ) :
      kernel V T R k δ L ξ ∈ F := by
    have hξV := trans hw hξ
    have hkv : kernel V T R k δ L ξ ∈ V :=
      sep_mem_of_definable (by zfdef [S.setting.definable_inside, h.def_approaches hT,
        realsIn_mem]) hK
    exact ZFSet.mem_sep.mpr ⟨(mem_powersetIn hK).mpr ⟨hkv, ZFSet.sep_subset⟩,
      ξ, hξ, he, fun t _ ↦ Iff.rfl⟩
  have rep D (hD : D ∈ F) :
      ∃ ξ ∈ aleph1In V, Early I δ ξ ∧ D = kernel V T R k δ L ξ := by
    obtain ⟨hs, ξ, hξ, he, hD⟩ := ZFSet.mem_sep.mp hD
    refine ⟨ξ, hξ, he, ?_⟩
    ext x
    exact ⟨fun hx ↦ (hD x (((mem_powersetIn hK).mp hs).2 hx)).mp hx,
      fun hx ↦ (hD x (ZFSet.sep_subset hx)).mpr hx⟩
  have hf D (hD : D ∈ F) : T.Closed D ∧ ∃ t ∈ D, t ∈ H := by
    obtain ⟨ξ, hξ, he, rfl⟩ := rep D hD
    obtain ⟨t, ht⟩ := h.nonempty S.setting hT hδ h0 hξ he
    exact ⟨closed_kernel, t, ht, Space.subset_closure (D := P) ZFSet.sep_subset
      (ZFSet.mem_sep.mpr ⟨ZFSet.sep_subset ht, ξ, hξ, he, ht⟩)⟩
  obtain ⟨η, hη, hηδ⟩ := S.setting.exists_at hδ
  have he : Early I δ η := fun _ hα ↦ S.setting.at_anti hα hηδ
  obtain ⟨C, hC, hc, t, ht, ⟨D, hD, hmiss⟩, hall⟩ := Space.isolated_hit hT hH
    (T.closed_closure P) hr hF hf ⟨_, hmem η hη he⟩
  obtain ⟨ξ, hξ, he, rfl⟩ := rep D hD
  obtain ⟨U, hU, hu, hm⟩ := h.miss S.setting hT hδ h0 hξ hC hc hmiss
  exact ⟨t, ht, ξ, hξ, he, U, hU, hu, fun η hη he hi ↦ hall _ (hmem η hη he) (hm η hi)⟩

end Decisions

end TopologyByExample.Forcing.Tracked
