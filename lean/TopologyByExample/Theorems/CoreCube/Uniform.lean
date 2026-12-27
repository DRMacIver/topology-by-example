/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Tubes
public import Mathlib.Topology.Bases

/-!
# Countably many neighbourhoods suffice on the base in the uniform case

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

namespace Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

/-- A uniform open set contains a full tube around each of its base points. -/
theorem tube_inside (ha : A.uniform = true) {U : Set (Space A S T)} (hu : IsOpen U)
    {b : A.B} (hb : base b ∈ U) : ∃ V : Set A.B, IsOpen V ∧ b ∈ V ∧
      ∃ n : ℕ, tube V (fun _ ↦ n) ⊆ U := by
  obtain ⟨W, hw, hbw, n, hn⟩ := (open_iff.mp hu).tails b hb
  refine ⟨W ∩ base ⁻¹' U, hw.inter (open_iff.mp hu).trace, ⟨hbw, hb⟩, n, ?_⟩
  rintro (c | ⟨⟨d, j⟩, i⟩ | s | t) hx
  · exact (base_tube.mp hx).2
  · exact hn d hx.2.1 hx.1.1 (.inl ha) j hx.2.2 i
  · exact (show False from hx.2).elim
  · exact (show False from hx.2).elim

omit [TopologicalSpace S] [TopologicalSpace T] in
theorem tube_mono {V W : Set A.B} {f g : A.D → ℕ}
    (hv : V ⊆ W) (hf : g ≤ f) : (tube V f : Set (Space A S T)) ⊆ tube W g := by
  rintro (b | ⟨⟨d, j⟩, i⟩ | s | t) hx
  · exact base_tube.mpr (hv (base_tube.mp hx))
  · exact row_tube.mpr ⟨hv hx.1, hx.2.1, (hf d).trans hx.2.2⟩
  · exact (show False from hx.2).elim
  · exact (show False from hx.2).elim

variable [SecondCountableTopology A.B]

/-- A countable π-base for the whole space in the uniform case. -/
def basic (A : Design) [SecondCountableTopology A.B] (S T : Type) :
    Set (Set (Space A S T)) :=
  range fun u : countableBasis A.B × ℕ ↦ tube u.1.val (fun _ ↦ u.2)

theorem basic_open {U : Set (Space A S T)} (h : U ∈ basic A S T) :
    IsOpen U ∧ U.Nonempty := by
  obtain ⟨⟨⟨V, hv⟩, n⟩, rfl⟩ := h
  obtain ⟨b, hb⟩ := ne_empty_iff_nonempty.mp
    (show V ≠ ∅ from fun he ↦ empty_notMem_countableBasis A.B (he ▸ hv))
  exact ⟨open_tube (isOpen_of_mem_countableBasis hv) (allowed_const _ _),
    base b, base_tube.mpr hb⟩

theorem basic_inside (ha : A.uniform = true) {U : Set (Space A S T)} (hu : IsOpen U)
    (hne : U.Nonempty) : ∃ V ∈ basic A S T, V ⊆ U := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨V, hv, hb, n, hn⟩ := tube_inside ha hu ((open_iff.mp hu).site x hx)
  obtain ⟨W, hw, _, hsub⟩ := (isBasis_countableBasis A.B).exists_subset_of_mem_open hb hv
  exact ⟨_, ⟨(⟨W, hw⟩, n), rfl⟩, (tube_mono hsub le_rfl).trans hn⟩

end Space

end TopologyByExample.CoreCube
