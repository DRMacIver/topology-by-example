/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Spaces.AlphaTwoSparseGamma
public import TopologyByExample.Spaces.AlphaTwoTowerRamsey
import TopologyByExample.Theorems.FirstHitAlpha

/-!
# The α₂ gap from 𝔭 = 𝔟

For the same γ-subspace of Cantor space, the countable group of
finite-coordinate binary functions and the full real pointwise space
are strictly Fréchet and Ramsey but fail α₁.₅.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.SparseScale

open CardinalCharacteristics SparseTower SelectionPrinciples GammaPair MichaelTower
  MichaelModification OpenProblems.Solutions.OkunevProduct TowerGroup

/-- The finite supports plus the tower meet the hypotheses of both first-hit tests. -/
theorem sparse {x : BoundingIndex → Set ℕ} (hx : IsSparseTower x) : Sparse (labels x) := by
  refine ⟨fun s hs ↦ ?_, ?_⟩
  · have hc : bits s ∈ core := by
      change ∀ᶠ n : ℕ in atTop, bits s n = false
      have hn := hs.eventually_cofinite_notMem
      rw [Nat.cofinite_eq_atTop] at hn
      exact hn.mono fun n he ↦ Bool.eq_false_iff.mpr fun h' ↦ he ((bits_apply s n).mp h')
    exact ⟨⟨bits s, .inl hc⟩, Set.ext (bits_apply s)⟩
  intro a ha
  obtain ⟨i, -⟩ := above countable_empty
  obtain ⟨j, -, hj⟩ := hx.exists_sparse i a ha
  let b : labels x := ⟨bits (x j), .inr (mem_range_self j)⟩
  have hb : FirstHit.support (code _) b = x j := Set.ext (bits_apply (x j))
  refine ⟨b, ?_⟩
  rw [hb]
  exact ⟨hx.infinite j, hj⟩

/-- The same set of labels works in the two applications. -/
theorem exists_labels (h : pseudoIntersectionNumber = boundingNumber) :
    ∃ B : Set Bits, GerlitsNagy B ∧ Sparse B := by
  obtain ⟨x, hx⟩ := exists_tower h
  exact ⟨labels x, gamma h hx, sparse hx⟩

/-- A countable dense Boolean subgroup with the α₂ gap in every nonempty countable power. -/
theorem boolean_group (h : pseudoIntersectionNumber = boundingNumber) :
    ∃ B : Set Bits, GerlitsNagy B ∧ Sparse B ∧ Countable (Hgrp B) ∧ Infinite (Hgrp B) ∧
      Dense (Hgrp B : Set (B → ZMod 2)) ∧ StrictlyFrechetUrysohn (Hgrp B) ∧
      Ramsey (Hgrp B) ∧ ¬Space .half (Hgrp B) ∧
      ∀ (ι : Type) [Countable ι] [Nonempty ι], StrictlyFrechetUrysohn (ι → Hgrp B) ∧
        Ramsey (ι → Hgrp B) ∧ ¬Space .half (ι → Hgrp B) := by
  obtain ⟨B, hg, hs⟩ := exists_labels h
  obtain ⟨e, he⟩ := induced B
  refine ⟨B, hg, hs, inferInstance,
    Infinite.of_injective (test B 0) (fun _ _ he ↦ target hs.1 he), dense B, strict hg,
    (PointwiseFunctionSpace.ramsey_of_gamma hg).inducing he.isInducing, not_half hs, ?_⟩
  intro ι hc hi
  obtain ⟨i⟩ := hi
  have hd : IsEmbedding (fun x : Hgrp B ↦ fun _ : ι ↦ x) :=
    Function.LeftInverse.isEmbedding (f := fun g : ι → Hgrp B ↦ g i)
      (fun _ ↦ rfl) (continuous_apply i) (continuous_pi fun _ ↦ continuous_id)
  have hr : Ramsey (PointwiseFunctionSpace B (ι → ZMod 2)) :=
    PointwiseFunctionSpace.ramsey_of_gamma hg
  have hp := hr.inducing
    (PointwiseFunctionSpace.piTargetHomeomorph (Y := fun _ : ι ↦ ZMod 2)).symm.isInducing
  exact ⟨strict_power hg ι, hp.inducing (IsEmbedding.piMap fun _ : ι ↦ he).isInducing,
    fun _ ↦ not_half hs (of_embedding hd)⟩

/-- A real-valued pointwise function space with the same separation. -/
theorem pointwise (h : pseudoIntersectionNumber = boundingNumber) :
    ∃ B : Set Bits, GerlitsNagy B ∧ StrictlyFrechetUrysohn (PointwiseFunctionSpace B ℝ) ∧
      Ramsey (PointwiseFunctionSpace B ℝ) ∧ ¬Space .half (PointwiseFunctionSpace B ℝ) := by
  obtain ⟨B, hg, hs⟩ := exists_labels h
  have : Develop.Developable ℝ := Develop.metric
  exact ⟨B, hg, PointwiseFunctionSpace.strict_of_gerlitsNagy hg,
    PointwiseFunctionSpace.ramsey_of_gamma hg,
    FirstHit.not_half (code B) (fun m ↦ hs.1 {m} (finite_singleton m)) hs.2⟩

end TopologyByExample.Alpha.SparseScale
