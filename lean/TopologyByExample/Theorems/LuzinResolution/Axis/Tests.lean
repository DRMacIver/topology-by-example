/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Axis.Family
public import TopologyByExample.Theorems.LuzinResolution.Axis.Cuts
public import TopologyByExample.Theorems.LuzinResolution.Axis.Forget
import Mathlib.Topology.Order.DenselyOrdered

/-!
# Obstructions to continuous maps of the selected axes

In every open patch there is a position that the map can hit
only at that very position on the same axis. The intermediate
value property extends this information to every subinterval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Axis

open Midpoint

namespace Selection

variable {L : Set ℝ} {E : Set ℝ → Set ℝ} (h : Family L E)
  {i j : Set ℝ} {f : Points (E i) → Points (E j)}
include h

/-- Every patch contains a position with no displaced preimage.
Between different spaces it has no preimage at all. -/
theorem Family.omitted (hf : Continuous f) (U : Patch) :
    ∃ y ∈ U.val, ∀ p, pos (f p) = y → pos p = y ∧ i = j := by
  let g : C(Points L, ℝ) := ⟨pos ∘ f ∘ forget (h.sub i),
    (continuous_pos _).comp (hf.comp (continuous_forget _))⟩
  have hs := countable_hits (h.member j) hf
  have hn : ¬targets g U (E i) (E j) (i = j) ⊆ hits f :=
    fun h' ↦ h.tests i j g U (hs.mono h')
  obtain ⟨y, ⟨hy, he, hd⟩, hn⟩ := not_subset.mp hn
  refine ⟨y, hy.2, fun p hp ↦ ?_⟩
  have he' : pos p = y := by
    by_contra hne
    obtain ⟨q, rfl⟩ := surjective_forget (h.sub i) p
    obtain ⟨r, hr, hr'⟩ := hd ⟨q, hp, hne⟩
    exact hn ⟨hy.1, forget (h.sub i) r, hr', hr.1⟩
  refine ⟨he', he (by_contra fun hy' ↦ ?_)⟩
  exact hn ⟨hy.1, p, he' ▸ hy', hp⟩

/-- Distinct images force equal space indices. Both images lie
in the closed interval spanned by the original positions. -/
theorem Family.between (hf : Continuous f) (p q : Points (E i))
    (hne : f p ≠ f q) :
    i = j ∧ uIcc (pos (f p)) (pos (f q)) ⊆ uIcc (pos p) (pos q) := by
  let S := uIcc (pos p) (pos q)
  let V := uIoo (pos (f p)) (pos (f q))
  have hi : V ⊆ Ioo (-1 : ℝ) 1 :=
    Ioo_subset_Ioo (le_min (position (f p).property).1 (position (f q).property).1)
      (max_le (position (f p).property).2 (position (f q).property).2)
  have hn : pos (f p) ≠ pos (f q) := (injective_pos _).ne hne
  have hp : p ∈ pos ⁻¹' S := left_mem_uIcc
  have hq : q ∈ pos ⁻¹' S := right_mem_uIcc
  have hc := (trace (h.member i) (J := S) isPreconnected_uIcc).image (pos ∘ f)
    ((continuous_pos _).comp hf).continuousOn
  have hs : V ⊆ (pos ∘ f) '' (pos ⁻¹' S) := uIoo_subset_uIcc_self.trans
    (hc.ordConnected.uIcc_subset (mem_image_of_mem _ hp) (mem_image_of_mem _ hq))
  have ho : IsOpen V := isOpen_Ioo
  have hk : IsClosed S := isClosed_Icc
  constructor
  · obtain ⟨y, hy, he⟩ := h.omitted hf ⟨V, hi, ho, nonempty_uIoo.mpr hn⟩
    obtain ⟨r, _, hr⟩ := hs hy
    exact (he r hr).2
  rw [← closure_uIoo hn]
  refine closure_minimal ?_ hk
  by_contra h'
  obtain ⟨z, hz, hz'⟩ := not_subset.mp h'
  obtain ⟨y, ⟨hy, hy'⟩, he⟩ := h.omitted hf
    ⟨V \ S, sdiff_subset.trans hi, ho.sdiff hk, z, hz, hz'⟩
  obtain ⟨r, hr, hr'⟩ := hs hy
  exact hy' ((he r hr').1 ▸ (show pos r ∈ S from hr))

/-- There is no nonconstant continuous map between different members. -/
theorem Family.constant (hne : i ≠ j) (hf : Continuous f) :
    ∀ p q, f p = f q := fun p q ↦ by_contra fun hn ↦ hne (h.between hf p q hn).1

end Selection

end Axis

end TopologyByExample.LuzinResolution
