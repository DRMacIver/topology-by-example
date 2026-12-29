/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.DualBounds
public import TopologyByExample.Theorems.FixedPointSweep.TilingGrid

/-!
# The incidence relation of a grid and its dual

Record a pair consisting of a point in a face and a point in its
dual. Any face containing an interior interpolation between the two
can be used as the last face in the flag describing the pair.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

namespace Tiling

variable {m : ℕ} {P : Tiling m} {A B C : Panel m} {x : V m}

variable {y z : V m} {t : ℝ}

/-- The simultaneous primal and dual coordinates of a point. -/
def incidence (P : Tiling m) := ⋃ A ∈ P.faces, A.region ×ˢ P.dual A

theorem compact_incidence (P : Tiling m) : IsCompact P.incidence :=
  P.finite.isCompact_biUnion fun A _ ↦ A.region_compact.prod (P.dual_compact A)

theorem Flag.incidence (h : P.Flag A B z) (hx : x ∈ A.region) :
    (x, z) ∈ P.incidence :=
  mem_iUnion₂.mpr ⟨A, h.fst, hx, B, h⟩

theorem incidence_core (h : (x, z) ∈ P.incidence) :
    ∃ A B, P.Flag A B z ∧ x ∈ A.region ∧ z ∈ B.core := by
  obtain ⟨A, _, ha, hz⟩ := mem_iUnion₂.mp h
  obtain ⟨B, hb, hy⟩ := dual_core hz
  exact ⟨A, B, hb, ha, hy⟩

theorem mix_in_cube (h : (x, z) ∈ P.incidence) (ht : t ∈ Icc (0 : ℝ) 1) :
    mix t x z ∈ cube m := by
  obtain ⟨_, _, hf, hx, _⟩ := incidence_core h
  exact P.bound hf.last (Panel.mix_mem ht (hf.sub hx) hf.mem)

theorem flag_end (h : (x, z) ∈ P.incidence) (hb : B ∈ P.faces)
    (ht : t ∈ Ioo (0 : ℝ) 1) (he : mix t x z ∈ B.region) :
    ∃ A, P.Flag A B z ∧ x ∈ A.region := by
  obtain ⟨A, C, hf, hx, hz⟩ := incidence_core h
  have hc := Panel.mix_core ⟨ht.1.le, ht.2⟩ (hf.sub hx) hz
  have hs := P.touch hf.last hb hc he
  by_cases e : C = B
  · subst C; exact ⟨A, hf, hx⟩
  have h' := hf.step hb hs e (right_mem_Icc.mpr zero_le_one)
  rw [mix_one] at h'
  exact ⟨A, h', hx⟩

theorem pair_inside (h : (x, z) ∈ P.incidence) (hb : B ∈ P.faces)
    (ht : t ∈ Ioo (0 : ℝ) 1) (he : mix t x z ∈ B.region) : x ∈ B.region ∧ z ∈ B.region := by
  obtain ⟨_, hf, hx⟩ := flag_end h hb ht he
  exact ⟨hf.sub hx, hf.mem⟩

theorem incidence_distance {δ : ℝ} (hp : P.Fine δ) (h : (x, z) ∈ P.incidence)
    (ht : t ∈ Icc (0 : ℝ) 1) {r : ℝ} (hr : r ∈ Icc (0 : ℝ) 1) :
    dist (mix t x z) (mix r x z) < δ := by
  obtain ⟨_, B, hf, hx, _⟩ := incidence_core h
  exact hp B hf.last _ (Panel.mix_mem ht (hf.sub hx) hf.mem) _
    (Panel.mix_mem hr (hf.sub hx) hf.mem)

end Tiling

end TopologyByExample.FixedPointIndex.Sweep
