/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SnakeDg.Graph
import Mathlib.Tactic.TypeStar

/-!
# Lifting connected intervals in the graph

The full lift of a closed interval at a fixed branch is connected,
by compactness and the connectedness of the individual vertical fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.SnakeDg

open TopologicalSpace
open scoped Function
open Filter
open scoped unitInterval

/-- A compact set with connected image and connected fibres is connected. -/
theorem connected_of_fibres {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T2Space Y]
    {K : Set X} {f : X → Y} (hk : IsCompact K) (hf : Continuous f)
    (hi : IsConnected (f '' K))
    (hc : ∀ y ∈ f '' K, IsPreconnected (K ∩ f ⁻¹' {y})) : IsConnected K := by
  refine ⟨image_nonempty.mp hi.nonempty, isPreconnected_closed_iff.mpr ?_⟩
  intro U V hu hv hs hku hkv
  obtain ⟨y, hy, ⟨x, hx, hx'⟩, w, hw, hw'⟩ :=
    isPreconnected_closed_iff.mp hi.2 _ _
      (((hk.inter_right hu).image hf).isClosed) (((hk.inter_right hv).image hf).isClosed)
      (by
        rintro _ ⟨z, hz, rfl⟩
        exact (hs hz).imp (fun he ↦ ⟨z, ⟨hz, he⟩, rfl⟩) (fun he ↦ ⟨z, ⟨hz, he⟩, rfl⟩))
      ((hku.image f).mono (fun _ h ↦ ⟨image_mono inter_subset_left h, h⟩))
      ((hkv.image f).mono (fun _ h ↦ ⟨image_mono inter_subset_left h, h⟩))
  obtain ⟨z, hz, he⟩ := isPreconnected_closed_iff.mp (hc y hy) U V hu hv
    (inter_subset_left.trans hs) ⟨x, ⟨hx.1, hx'⟩, hx.2⟩ ⟨w, ⟨hw.1, hw'⟩, hw.2⟩
  exact ⟨z, hz.1, he⟩

namespace Graph

/-- The full portion over the given code and set of heights. -/
def vertical (c : Codes) (T : Set I) : Set Graph := {z | code z = c ∧ height z ∈ T}

theorem compact_vertical (c : Codes) {T : Set I} (h : IsClosed T) :
    IsCompact (vertical c T) :=
  ((isClosed_eq code.continuous continuous_const).inter (h.preimage height.continuous)).isCompact

theorem image_vertical (c : Codes) (T : Set I) : height '' vertical c T = T := by
  refine Subset.antisymm (image_subset_iff.mpr fun _ h ↦ h.2) ?_
  intro t ht
  obtain ⟨z, hz, he⟩ := exists_above c t
  exact ⟨z, ⟨hz, he.symm ▸ ht⟩, he⟩

theorem connected_singleton (c : Codes) (t : I) : IsConnected (vertical c {t}) := by
  let f : allowed c t → Graph := fun r ↦ ⟨(c, t, r.val), r.property⟩
  have he : range f = vertical c {t} := by
    refine Subset.antisymm (range_subset_iff.mpr fun _ ↦ ⟨rfl, rfl⟩) ?_
    rintro ⟨⟨d, u, r⟩, hr⟩ ⟨hc, ht⟩
    change d = c at hc
    change u = t at ht
    subst d u
    exact ⟨⟨r, hr⟩, rfl⟩
  have := isConnected_iff_connectedSpace.mp (connected_allowed c t)
  rw [← he]
  exact isConnected_range (show Continuous f from by unfold f; fun_prop)

theorem connected_vertical (c : Codes) {T : Set I} (h : IsClosed T) (ht : IsConnected T) :
    IsConnected (vertical c T) := by
  refine connected_of_fibres (compact_vertical c h) height.continuous
    (by rwa [image_vertical]) ?_
  rw [image_vertical]
  intro t he
  have hb : vertical c T ∩ height ⁻¹' {t} = vertical c {t} := by
    ext z
    simp only [vertical, mem_inter_iff, mem_ofPred_eq, mem_preimage, mem_singleton_iff]
    exact ⟨fun e ↦ ⟨e.1.1, e.2⟩, fun e ↦ ⟨⟨e.1, e.2.symm ▸ he⟩, e.2⟩⟩
  rw [hb]
  exact (connected_singleton c t).2

end Graph

end TopologyByExample.SnakeDg
