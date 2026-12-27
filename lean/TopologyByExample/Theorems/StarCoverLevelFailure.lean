/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarCoverFeeble
public import TopologyByExample.Operators.LevelLines
import Mathlib.Tactic.TypeStar

/-!
# Failure of compactness conditions on level cones

An infinite discrete coordinate on level zero gives a locally finite
sequence of nonempty open sets. Projection to the cone over a singleton
excludes star-compactness for an arbitrary nonempty base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarCover

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y] {b : ClosureCoverSize}

open LevelCone LevelledSpace

variable [Nonempty X] {L : Type*} [TopologicalSpace L] [LevelledSpace L]

/-- A continuous natural number coordinate taking every value at level
zero prevents feeble compactness of a nonempty level cone. -/
theorem not_feebly_level {f : L → ℕ} (hf : Continuous f)
    (hs : ∀ n, ∃ y, level y = 0 ∧ f y = n) : ¬ FeeblyCompactSpace (LevelCone L X) := by
  intro h
  let B := {y : L | 2 * 0 + 1 ≤ level y}ᶜ
  let V (n : ℕ) : Set (X × L) := Prod.snd ⁻¹' (B ∩ f ⁻¹' {n})
  let U (n : ℕ) : Set (LevelCone L X) := of '' V n
  have ho (n : ℕ) : IsOpen (U n) :=
    isOpenEmbedding_of.isOpenMap _ (((isClosed_odd 0).isOpen_compl.inter
      ((isOpen_discrete {n}).preimage hf)).preimage continuous_snd)
  have hn (n : ℕ) : (U n).Nonempty := by
    obtain ⟨x⟩ := ‹Nonempty X›
    obtain ⟨y, hy, hy'⟩ := hs n
    exact ⟨of (x, y), (x, y), ⟨by change ¬2 * 0 + 1 ≤ level y; omega, hy'⟩, rfl⟩
  obtain ⟨z, hz⟩ := h U ho hn
  cases z with
  | apex =>
    obtain ⟨n, a, ha, p, hp, rfl⟩ := (hz _ (tail_mem_nhds 1)).exists
    have hlo : ¬2 * 0 + 1 ≤ level p.2 := hp.1
    have hhi := of_mem_tail.mp ha
    omega
  | of p =>
    let W : Set (LevelCone L X) := of '' (Prod.snd ⁻¹' (f ⁻¹' {f p.2}))
    have hw : W ∈ 𝓝 (of p) :=
      isOpenEmbedding_of.image_mem_nhds.mpr
        ((((isOpen_discrete {f p.2}).preimage hf).preimage continuous_snd).mem_nhds rfl)
    obtain ⟨n, hlt, a, ⟨q, hq, rfl⟩, r, hr, he⟩ := frequently_atTop'.mp (hz W hw) (f p.2)
    obtain rfl := of_injective he
    exact hlt.ne ((show f r.2 = f p.2 from hq).symm.trans hr.2)

/-- A star-compact level cone over a nonempty base would give a feebly
compact cone over a point. -/
theorem not_starCompact_level [T1Space L] {f : L → ℕ} (hf : Continuous f)
    (hs : ∀ n, ∃ y, level y = 0 ∧ f y = n) : ¬ StarCompact (LevelCone L X) := by
  intro h
  obtain ⟨x⟩ := ‹Nonempty X›
  have hp : Function.Surjective (proj : LevelCone L X → LevelCone L Unit) := by
    intro z
    cases z with
    | apex => exact ⟨apex, rfl⟩
    | of p => exact ⟨of (x, p.2), rfl⟩
  have hi : StarCompact (LevelCone L Unit) := FamilyStar.image h continuous_proj hp
  exact not_feebly_level hf hs hi.feeblyCompact

variable {M : Type*} [TopologicalSpace M] [Nonempty M] {ℓ : M → ℕ} [LevelLine.DenseLevels ℓ]

private theorem level_zero {g : M → ℕ} (hg : Continuous g) (hs : Function.Surjective g)
    (n : ℕ) : ∃ y : LevelLine ℓ, level y = 0 ∧ g (LevelLine.toBase y) = n := by
  obtain ⟨x, hx⟩ := hs n
  obtain ⟨y, hy, hy'⟩ := LevelLine.exists_near (ℓ := ℓ)
    ((isOpen_discrete {n}).preimage hg) ⟨x, hx⟩ 0
  exact ⟨y, hy', hy⟩

private theorem thin_zero (n : ℕ) :
    ∃ y : ThinLevels, level y = 0 ∧ (LevelLine.toBase y).val 0 = n :=
  level_zero (ℓ := eventualValue) (g := fun x : EventuallyConstant ↦ x.val 0)
    ((continuous_apply 0).comp continuous_subtypeVal)
    (fun m ↦ ⟨⟨fun _ ↦ m, m, .of_forall fun _ ↦ rfl⟩, rfl⟩) n

private theorem thick_zero (n : ℕ) :
    ∃ y : ThickLevels, level y = 0 ∧ LevelLine.toBase y 0 = n :=
  level_zero (continuous_apply 0) (fun m ↦ ⟨fun _ ↦ m, rfl⟩) n

/-- Thin cones over nonempty bases fail feeble compactness. -/
theorem not_feebly_thin : ¬ FeeblyCompactSpace (LevelCone ThinLevels X) :=
  not_feebly_level (((continuous_apply 0).comp continuous_subtypeVal).comp
    LevelLine.continuous_toBase) thin_zero

/-- Thick cones over nonempty bases fail feeble compactness. -/
theorem not_feebly_thick : ¬ FeeblyCompactSpace (LevelCone ThickLevels X) :=
  not_feebly_level ((continuous_apply 0).comp LevelLine.continuous_toBase) thick_zero

/-- Thin cones over nonempty bases fail star-compactness. -/
theorem not_starCompact_thin : ¬ StarCompact (LevelCone ThinLevels X) :=
  not_starCompact_level (((continuous_apply 0).comp continuous_subtypeVal).comp
    LevelLine.continuous_toBase) thin_zero

/-- Thick cones over nonempty bases fail star-compactness. -/
theorem not_starCompact_thick : ¬ StarCompact (LevelCone ThickLevels X) :=
  not_starCompact_level ((continuous_apply 0).comp LevelLine.continuous_toBase) thick_zero

end TopologyByExample.StarCover
