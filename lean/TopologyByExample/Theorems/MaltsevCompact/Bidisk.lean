/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Commutator
public import TopologyByExample.Theorems.MaltsevCompact.Fill
public import TopologyByExample.Theorems.MaltsevCompact.Operation
import Mathlib.Tactic.Group

/-!
# A boundary adjustment on the bidisk

On either face of the bidisk we wish to pull the corresponding circle
factor through a quaternionic product. Swapping factors directly would
give incompatible extension data. Moving the exponent of the commutator
by a relative homotopy instead gives both symmetries for roots of unity
of square order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact

open scoped unitInterval

private theorem swap_discrepancy (x y : Q) : y * x * discrepancy x y = x * y := by
  unfold discrepancy
  group

/-- A map from the bidisk with explicit values on its two boundary faces. -/
theorem bidisk_faces (m : ℕ) :
    ∃ F : C(Disk × Disk, Q),
      (∀ (u : Circle) (z : Disk), F (rim u, z) = scalar u ^ m * fill z ^ m) ∧
      ∀ (v : Circle) (z : Disk), F (z, rim v) = scalar v ^ m * fill z ^ m *
        discrepancy (fill z) (scalar v ^ (m * m)) := by
  let A : Set (Disk × Disk) := Prod.snd ⁻¹' range rim
  let B : Set (Disk × Disk) := Prod.fst ⁻¹' range rim
  let a : C(Disk × Disk, Q) := fill.comp ContinuousMap.fst
  let b : C(Disk × Disk, Q) := fill.comp ContinuousMap.snd
  have h (q : Disk × Disk) (hq : q ∈ A ∩ B) : Commute (a q) (b q) := by
    rcases q with ⟨u, v⟩
    obtain ⟨w, hw⟩ := hq.1
    obtain ⟨z, hz⟩ := hq.2
    change rim w = v at hw
    change rim z = u at hz
    subst u v
    change Commute (fill (rim z)) (fill (rim w))
    rw [fill_rim, fill_rim]
    exact (Commute.all z w).map scalar
  obtain ⟨D⟩ := discrepancy_powers (fill_null ContinuousMap.fst)
    (fill_null ContinuousMap.snd) h m m
  let f := a ^ m * b ^ m
  let H : I × Disk × Disk → Q := fun p ↦ b p.2 ^ m * a p.2 ^ m * D p
  have hH : Continuous H := (((b.continuous.comp continuous_snd).pow m).mul
    ((a.continuous.comp continuous_snd).pow m)).mul D.continuous
  have h₀ (q : Disk × Disk) : H (0, q) = f q := by
    change b q ^ m * a q ^ m * D (0, q) = a q ^ m * b q ^ m
    rw [D.apply_zero]
    exact swap_discrepancy _ _
  have he (t : I) (q : Disk × Disk) (ha : q ∈ A) (hb : q ∈ B) : H (t, q) = f q := by
    change b q ^ m * a q ^ m * D (t, q) = a q ^ m * b q ^ m
    rw [D.eq_fst t (show q ∈ A ∩ B from ⟨ha, hb⟩)]
    exact swap_discrepancy _ _
  obtain ⟨F, hA, hB⟩ := compactANE_Q.adjust (isClosed_rim.preimage continuous_snd)
    (isClosed_rim.preimage continuous_fst) f.continuous hH
    (f.continuous.comp continuous_snd) (fun q _ ↦ h₀ q) (fun _ _ ↦ rfl) he
  refine ⟨F, fun u z ↦ ?_, fun v z ↦ ?_⟩
  · exact (hB (rim u, z) (mem_range_self u)).trans
      (congrArg (fun v ↦ v ^ m * fill z ^ m) (fill_rim u))
  · rw [hA (z, rim v) (mem_range_self v)]
    change fill (rim v) ^ m * fill z ^ m * D (1, (z, rim v)) = _
    rw [D.apply_one]
    change fill (rim v) ^ m * fill z ^ m * discrepancy (fill z) (fill (rim v) ^ (m * m)) = _
    rw [fill_rim]

/-- Independent boundary equivariance under the roots of order m². -/
theorem bidisk (m : ℕ) :
    ∃ F : C(Disk × Disk, Q), ∀ u : Circle, u ^ (m * m) = 1 →
      (∀ z ∈ range rim, ∀ w : Disk, F (rim u * z, w) = scalar (u ^ m) * F (z, w)) ∧
      ∀ w ∈ range rim, ∀ z : Disk, F (z, rim u * w) = scalar (u ^ m) * F (z, w) := by
  obtain ⟨F, hf, hg⟩ := bidisk_faces m
  refine ⟨F, fun u hu ↦ ⟨?_, ?_⟩⟩
  · rintro _ ⟨v, rfl⟩ w
    rw [← map_mul, hf, hf, ← map_pow, mul_pow, map_mul, map_pow scalar v, mul_assoc]
  · rintro _ ⟨v, rfl⟩ z
    rw [← map_mul, hg, hg, ← map_pow scalar, ← map_pow scalar, mul_pow,
      mul_pow, hu, one_mul,
      map_mul, map_pow scalar v, map_pow scalar v, mul_assoc, mul_assoc, mul_assoc]

end TopologyByExample.MaltsevCompact
