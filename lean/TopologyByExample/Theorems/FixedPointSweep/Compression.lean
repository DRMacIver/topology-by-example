/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Coordinates

/-!
# Simultaneous compression towards the dual faces

Exchange the two weights of an incidence pair. This produces a
homeomorphism, continuous in both the weight and the point, and
moving every point by less than the mesh bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

namespace Tiling

variable {m : ℕ} {P : Tiling m} {A B C : Panel m} {x : V m}

variable {t : Weight}

/-- Compress towards the dual blocks as the weight tends to zero. -/
def compress (P : Tiling m) (t : Weight) : cube m ≃ₜ cube m :=
  (P.coords (flipWeight t)).symm.trans (P.coords t)

theorem compress_symm (P : Tiling m) (t : Weight) :
    (P.compress t).symm = P.compress (flipWeight t) := by
  rw [compress, compress, flipWeight_flip]
  rfl

@[simp] theorem compress_half (P : Tiling m) (x : cube m) : P.compress half x = x := by
  simp [compress]

@[fun_prop] theorem continuous_compress {X : Type*} [TopologicalSpace X] {t : X → Weight}
    {y : X → cube m} (ht : Continuous t) (hy : Continuous y) :
    Continuous fun x ↦ P.compress (t x) (y x) :=
  continuous_read ht (continuous_coords_symm (continuous_flipWeight.comp ht) hy)

theorem compress_pair (P : Tiling m) (t : Weight) (y : cube m) :
    ∃ x z, (x, z) ∈ P.incidence ∧ y.val = mix (1 - t.val) x z ∧
      (P.compress t y).val = mix t.val x z := by
  let p := (P.coords (flipWeight t)).symm y
  exact ⟨_, _, p.property, congrArg Subtype.val ((P.coords (flipWeight t)).apply_symm_apply y).symm,
    rfl⟩

theorem compress_distance {δ : ℝ} (hp : P.Fine δ) (t : Weight) (y : cube m) :
    dist (P.compress t y).val y.val < δ := by
  obtain ⟨x, z, h, eq, eq'⟩ := P.compress_pair t y
  rw [eq', eq]
  have hs := (flipWeight t).property
  exact incidence_distance hp h ⟨t.property.1.le, t.property.2.le⟩ ⟨hs.1.le, hs.2.le⟩

end Tiling

end TopologyByExample.FixedPointIndex.Sweep
