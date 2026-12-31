/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoTowerBasic
public import TopologyByExample.Spaces.AlphaTwoTowerFails
public import TopologyByExample.Spaces.TowerFirstHits
public import TopologyByExample.Theorems.FrechetAlpha
import TopologyByExample.Theorems.GammaJordan
import TopologyByExample.Theorems.AlphaProductsBound

/-!
# A countable precompact strictly Fréchet Boolean group failing α₁.₅

Under CH the usual topology on the union of the finite supports
and the sparse tower makes it a γ-set, by forgetting the Michael
modification. Use Okunev's group of restrictions of finite-coordinate
functions. Every nonempty countable power is strictly Fréchet and fails
the disjoint-row property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Filter Cardinal

namespace TopologyByExample.Alpha.TowerGroup

open GammaPair SelectionPrinciples MichaelTower MichaelModification SparseTower
  OpenProblems.Solutions.OkunevProduct

variable (h : continuum.{0} = aleph 1)

/-- The Cantor-space subspace before making the tower points isolated. -/
def base : Set Bits := core ∪ family h

/-- The countable Boolean group of finite-coordinate functions on this base. -/
abbrev Carrier := ↥(Hgrp (base h))

/-- Forgetting the isolated points of the Michael modification is continuous. -/
theorem gamma : GerlitsNagy (base h) := by
  let f (p : Full h) : base h := ⟨out p, p.property⟩
  have hf : Continuous f := IsInducing.subtypeVal.continuous_iff.mpr continuous_out
  exact selectionS1_of_omegaGamma ((full_gamma h).of_surjective hf
    fun b ↦ ⟨point b.val b.property, rfl⟩)

/-- The finite supports and the tower supply both parts of the sparsity condition. -/
theorem sparse : Sparse (base h) := by
  refine ⟨fun s hs ↦ ?_, ?_⟩
  · have hc : bits s ∈ core := by
      change ∀ᶠ n : ℕ in atTop, bits s n = false
      have hn := hs.eventually_cofinite_notMem
      rw [Nat.cofinite_eq_atTop] at hn
      exact hn.mono fun n he ↦ Bool.eq_false_iff.mpr fun h' ↦ he ((bits_apply s n).mp h')
    exact ⟨⟨bits s, .inl hc⟩, Set.ext (bits_apply s)⟩
  unfold base
  generalize he : family h = L
  have hf : IsFamily L := he ▸ (show IsFamily (family h) from
    (exists_family h).choose_spec.2.2)
  obtain ⟨ι, lo, wf, x, hι, -, hx, rfl⟩ := hf
  intro a ha
  obtain ⟨i, -⟩ := hι.exists_gt ∅ countable_empty
  obtain ⟨j, -, hj⟩ := hx.exists_sparse i a ha
  let b : ↥(core ∪ range (bits ∘ x)) := ⟨bits (x j), .inr (mem_range_self j)⟩
  have hb : FirstHit.support (code _) b = x j := Set.ext (bits_apply (x j))
  refine ⟨b, ?_⟩
  rw [hb]
  exact ⟨hx.infinite j, hj⟩

/-- The γ-set property gives strict Fréchet selection. -/
theorem strictly_frechet : StrictlyFrechetUrysohn (Carrier h) := strict (gamma h)

/-- In particular every row can be met infinitely often. -/
theorem alpha_two : Space .two (Carrier h) := (strictly_frechet h).alphaTwo

/-- No common convergent set can almost contain infinitely many first-hit rows. -/
theorem not_alpha_half : ¬Space .half (Carrier h) := not_half (sparse h)

/-- There are infinitely many distinct first-hit tests. -/
instance : Infinite (Carrier h) :=
  Infinite.of_injective (test (base h) 0) (fun _ _ he ↦ target (sparse h).1 he)

/-- Every nonempty countable power exhibits the same gap. -/
theorem countable_power (ι : Type*) [Countable ι] [Nonempty ι] :
    StrictlyFrechetUrysohn (ι → Carrier h) ∧ ¬Space .half (ι → Carrier h) := by
  obtain ⟨i⟩ := ‹Nonempty ι›
  have he : IsEmbedding (fun x : Carrier h ↦ fun _ : ι ↦ x) :=
    Function.LeftInverse.isEmbedding (f := fun g : ι → Carrier h ↦ g i)
      (fun _ ↦ rfl) (continuous_apply i) (continuous_pi fun _ ↦ continuous_id)
  exact ⟨strict_power (gamma h) ι, fun _ ↦ not_alpha_half h (of_embedding he)⟩

open CardinalCharacteristics in
/-- In contrast, every uncountable power fails even the fourth α-property. -/
theorem uncountable_power (ι : Type) [Uncountable ι] :
    ¬Space .four (ι → Carrier h) := by
  intro hf
  have hs := small_of_four_pi (Y := fun _ : ι ↦ Carrier h) hf
  have he : #ι ≤ #{_i : ι | NontrivialTopology (Carrier h)} :=
    ⟨⟨fun i ↦ ⟨i, inferInstance⟩, fun _ _ h ↦ congrArg Subtype.val h⟩⟩
  have hi : ℵ₁ ≤ #ι := aleph_one_le_iff.mpr aleph0_lt_mk
  exact (he.trans_lt hs).not_ge (boundingNumber_le_continuum.trans (h.le.trans hi))

end TopologyByExample.Alpha.TowerGroup
