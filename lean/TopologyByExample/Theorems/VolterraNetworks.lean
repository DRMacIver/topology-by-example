/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaLocallyFinitePiBase
public import TopologyByExample.Theorems.FeebleCompactness
public import TopologyByExample.Theorems.OrbitInteriors
import Mathlib.Tactic.TypeStar

/-!
# Obtaining π-bases from networks

In a Baire space, outside a meagre set, each network member containing a point
has that point in the interior of its closure. If each nonempty open set contains
a nonempty regular open set, these interiors form a π-base after discarding the
empty sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SigmaLocallyFinitePiBase

variable {X : Type*} [TopologicalSpace X]

/-- Feeble compactness makes every locally finite layer finite. -/
theorem countable_of_feeblyCompact (h : SigmaLocallyFinitePiBase X)
    (hf : FeeblyCompactSpace X) : CountablePiWeight X := by
  obtain ⟨B, hb, hl⟩ := h
  refine ⟨⋃ n, B n, hb, countable_iUnion fun n ↦ ?_⟩
  have hc := hf.finite_nonempty (hl n)
    (fun b ↦ (hb.1 _ (mem_iUnion.mpr ⟨n, b.property⟩)).1)
  exact countable_univ_iff.mp (hc.countable.mono fun b _ ↦
    (hb.1 _ (mem_iUnion.mpr ⟨n, b.property⟩)).2)

variable [BaireSpace X] [SigmaLocallyFiniteNetwork X]

/-- In a Baire space a sigma-locally finite network yields a sigma-locally finite
π-base provided that the regular open sets refine every nonempty open set. -/
theorem of_network (h : ∀ U : Set X, IsOpen U → U.Nonempty →
    ∃ V, IsOpen V ∧ V.Nonempty ∧ interior (closure V) ⊆ U) :
    SigmaLocallyFinitePiBase X := by
  obtain ⟨N, hn, hf⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  let V (n : ℕ) (A : N n) := interior (closure (A : Set X))
  have hl (n) : LocallyFinite (V n) := (hf n).closure.subset fun _ ↦ interior_subset
  refine of_indexed (fun _ _ ↦ isOpen_interior) hl ?_
  intro U hu hnu
  obtain ⟨W, hw, hnw, hs⟩ := h U hu hnu
  obtain ⟨x, hx, hg⟩ := (OrbitInteriors.dense_off_boundaries_of_closures hf).inter_open_nonempty
    W hw hnw
  obtain ⟨A, ha, hxa, haw⟩ := hn x W hw hx
  obtain ⟨n, hn⟩ := mem_iUnion.mp ha
  exact ⟨n, ⟨A, hn⟩, ⟨x, hg A ha (subset_closure hxa)⟩,
    (interior_mono (closure_mono haw)).trans hs⟩

/-- Quasi-regularity suffices to obtain the π-base from the network. -/
theorem of_quasiRegular (h : QuasiRegularSpace X) : SigmaLocallyFinitePiBase X := by
  apply of_network
  intro U hu hn
  obtain ⟨V, hv, hnv, hs⟩ := h U hu hn
  exact ⟨V, hv, hnv, interior_subset.trans hs⟩

/-- Semiregularity also suffices. -/
theorem of_semiregular [SemiregularSpace X] : SigmaLocallyFinitePiBase X := by
  apply of_network
  rintro U hu ⟨x, hx⟩
  obtain ⟨V, hv, hxv, hs⟩ :=
    SemiregularSpace.isTopologicalBasis.mem_nhds_iff.mp (hu.mem_nhds hx)
  have hr : IsRegularOpen V := hv
  exact ⟨V, hr.isOpen, ⟨x, hxv⟩, (isRegularOpen_iff.mp hr).subset.trans hs⟩

end TopologyByExample.SigmaLocallyFinitePiBase
