/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CircleTower
public import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# Initial segments of the circle tower

Every compact set is bounded above in the tower. On an initial segment
ending at level n, iterated squaring gives a retraction to circle n,
moving every point to a specialisation of itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.CircleTower

open CWManifolds

/-- All circles up to and including a given level. -/
def stage (n : ℕ) : Set Space := {z | z.index ≤ n}

theorem stage_mono {m n : ℕ} (h : m ≤ n) : stage m ⊆ stage n := by
  intro z hz
  exact le_trans (show z.index ≤ (m : ℤ) from hz) (Int.ofNat_le.mpr h)

theorem open_stage (n : ℕ) : IsOpen (stage n) := by
  constructor
  · intro i
    by_cases h : i ≤ (n : ℤ) <;> simp [preimage, stage, h]
  · intro i x
    change i + 1 ≤ (n : ℤ) → i ≤ (n : ℤ)
    omega

theorem bounded (K : Set Space) (hk : IsCompact K) : ∃ n, K ⊆ stage n := by
  obtain ⟨F, hF⟩ := hk.elim_finite_subcover stage open_stage fun z _ ↦
    mem_iUnion.mpr ⟨z.index.toNat, Int.self_le_toNat _⟩
  obtain ⟨b, hb⟩ := F.finite_toSet.bddAbove
  refine ⟨b, fun z hz ↦ ?_⟩
  obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp (hF hz)
  exact stage_mono (hb hi) h

/-- Map an earlier point to its descendant on a given level. -/
def push (n : ℕ) (z : Space) : Circle :=
  circleSq^[(n - z.index : ℤ).toNat] z.point

theorem push_step {i : ℤ} {n : ℕ} (hi : i + 1 ≤ (n : ℤ)) (x : Circle) :
    push n ⟨i, x⟩ = push n ⟨i + 1, x ^ 2⟩ := by
  simp only [push]
  rw [show ((n : ℤ) - i).toNat = ((n : ℤ) - (i + 1)).toNat + 1 by omega,
    iterate_succ_apply]
  rfl

/-- The map to the last circle is continuous on the initial segment. -/
def retract (n : ℕ) : C(stage n, Circle) where
  toFun z := push n z.val
  continuous_toFun := by
    refine (show ContinuousOn (push n) (stage n) from ?_).domRestrict
    rw [continuousOn_open_iff (open_stage n)]
    intro U hU
    constructor
    · intro i
      rw [preimage_inter]
      exact ((open_stage n).1 i).inter
        (hU.preimage (circleSq.continuous.iterate ((n : ℤ) - i).toNat))
    · rintro i x ⟨hi, hx⟩
      exact ⟨(open_stage n).2 i x hi, show push n ⟨i, x⟩ ∈ U by rwa [push_step hi]⟩

theorem push_top (n : ℕ) (x : Circle) : push n ⟨n, x⟩ = x := by simp [push]

theorem specializes_push (n : ℕ) (z : stage n) : z.val ⤳ level n (retract n z) := by
  rcases z with ⟨⟨i, x⟩, hi⟩
  change i ≤ (n : ℤ) at hi
  change Space.mk i x ⤳ Space.mk n (push n ⟨i, x⟩)
  generalize he : ((n : ℤ) - i).toNat = k
  induction k generalizing i x with
  | zero =>
    rw [show i = (n : ℤ) by omega, push_top]
  | succ k ih =>
    have h : i + 1 ≤ (n : ℤ) := by omega
    rw [push_step h]
    have he : Space.mk i x ⤳ Space.mk (i + 1) (x ^ 2) :=
      specializes_iff_forall_open.mpr fun _ hu hx ↦ hu.2 i x hx
    exact he.trans (ih (i + 1) (x ^ 2) h (by omega))

/-- Inclusion of the last circle into the initial segment. -/
def top (n : ℕ) : C(Circle, stage n) :=
  ⟨fun x ↦ ⟨level n x, le_refl (n : ℤ)⟩, (level n).continuous.subtype_mk _⟩

/-- Each initial segment has the homotopy type of its last circle. -/
def equiv (n : ℕ) : ContinuousMap.HomotopyEquiv (stage n) Circle where
  toFun := retract n
  invFun := top n
  left_inv := by
    apply ContinuousMap.Homotopic.symm
    apply SpecializationContractions.homotopic_of_specializes
    exact fun z ↦ (subtype_specializes_iff _ _).mpr (specializes_push n z)
  right_inv := by
    rw [show (retract n).comp (top n) = ContinuousMap.id Circle from
      ContinuousMap.ext (push_top n)]

/-- Any two points can be joined inside some initial segment. -/
theorem pathConnected : PathConnectedSpace Space := by
  refine ⟨⟨⟨0, 1⟩⟩, fun x y ↦ ?_⟩
  obtain ⟨n, h⟩ := bounded {x, y} ((finite_singleton y).insert x).isCompact
  have := pathConnectedSpace_of_homotopyEquiv (equiv n)
  exact (PathConnectedSpace.joined (⟨x, h (by simp)⟩ : stage n) ⟨y, h (by simp)⟩).map
    continuous_subtypeVal

end TopologyByExample.CircleTower
