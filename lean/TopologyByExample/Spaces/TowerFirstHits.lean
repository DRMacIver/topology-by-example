/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PuncturedTower
public import TopologyByExample.Theorems.FirstHitAlpha

/-!
# First-hit tests on the Michael modification of a sparse tower

All finite supports occur, and the tower supplies infinite supports
missing infinitely many prescribed intervals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Cardinal Filter

namespace TopologyByExample.MichaelTower

open GammaPair MichaelModification SelectionPrinciples SparseTower

variable (hCH : continuum.{0} = aleph 1)

/-- Retain all points with finite support and isolate the tower points. -/
abbrev Full := Space core (family hCH)

theorem full_gamma : OmegaGamma (Full hCH) :=
  (exists_family hCH).choose_spec.1

theorem full_not_ccc :
    ¬∀ S : Set (Set (Full hCH)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro hc
  let V (p : Full hCH) : Set (Full hCH) := {p}
  have hi : Injective V := singleton_injective
  refine (exists_family hCH).choose_spec.2.1
    (Set.MapsTo.countable_of_injOn (mapsTo_image V _) hi.injOn (hc _ ?_ ?_))
  · rintro _ ⟨p, hp, rfl⟩
    exact ⟨open_singleton hp, singleton_nonempty _⟩
  · rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩ hn
    exact disjoint_singleton.mpr (fun h ↦ hn (congrArg V h))

theorem full_uncountable : Uncountable (Full hCH) :=
  ⟨fun _ ↦ full_not_ccc hCH countableChainCondition_of_separableSpace⟩

theorem full_submetrizable : SubmetrizableSpace (Full hCH) :=
  RealExtension.submetrizableSpace_of_continuous_injective continuous_out injective_out

theorem full_first : FirstCountableTopology (Full hCH) := first_countable

theorem full_zero : ZeroDimensionalSpace (Full hCH) := zero_dimensional

private def code (L : Set Bits) : C(Space core L, ℕ → Bool) := ⟨out, continuous_out⟩

private theorem singletons (L : Set Bits) (m : ℕ) :
    ∃ p, FirstHit.support (code L) p = {m} := by
  have h : bits {m} ∈ core := by
    change ∀ᶠ n : ℕ in atTop, bits {m} n = false
    filter_upwards [eventually_gt_atTop m] with n hn
    exact Bool.eq_false_iff.mpr (fun h ↦ hn.ne' ((bits_apply _ _).mp h))
  refine ⟨keep L ⟨_, h⟩, ?_⟩
  ext i
  exact bits_apply {m} i

theorem full_not_half : ¬ Alpha.Space .half (PointwiseFunctionSpace (Full hCH) ℝ) := by
  unfold Full
  generalize he : family hCH = L
  have hf : IsFamily L := he ▸ (show IsFamily (family hCH) from
    (exists_family hCH).choose_spec.2.2)
  obtain ⟨ι, lo, wf, x, hι, -, hx, rfl⟩ := hf
  apply FirstHit.not_half (code _) (singletons _)
  intro a ha
  obtain ⟨i, -⟩ := hι.exists_gt ∅ countable_empty
  obtain ⟨j, -, hj⟩ := hx.exists_sparse i a ha
  have h : FirstHit.support (code (range (bits ∘ x))) (spike x j) = x j := by
    ext k
    exact bits_apply (x j) k
  refine ⟨spike x j, ?_⟩
  rw [h]
  exact ⟨hx.infinite j, hj⟩

end TopologyByExample.MichaelTower
