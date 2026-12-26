/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.FSpaceRealBounds
public import TopologyByExample.Theorems.FSpaceRealStrategy
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.DimensionPairs

/-!
# Real images under cover selection hypotheses on F-spaces

For F-spaces of cardinality less than two to the continuum, a winning
Menger strategy forces all continuous real images to be countable. The
ordinary k-Rothberger property makes them Rothberger. Either condition
separates disjoint zero sets by clopen sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace CoverGames

/-- A continuous surjection sending compact sets to finite sets transfers
a selection rule on k-covers to one on omega-covers, with the same number
of responses and the same information available to the second player. -/
theorem Wins.omega_of_finite_images {r : Size} {m : Memory} (h : Wins .compact r m X)
    {f : X → Y} (hf : Continuous f) (hs : Function.Surjective f)
    (hfin : ∀ K : Set X, IsCompact K → (f '' K).Finite) : Wins .omega r m Y := by
  have legal (U : Set (Set Y)) (hU : Legal .omega U) : Legal .compact (preimage f '' U) := by
    refine ⟨hU.1.image _, ?_, ?_, ?_⟩
    · rintro _ ⟨u, hu, rfl⟩
      exact (hU.2.1 u hu).preimage hf
    · rintro _ ⟨u, hu, he⟩
      have hu' : u = Set.univ := by
        rw [← image_preimage_eq u hs, he, image_univ, hs.range_eq]
      exact hU.2.2.1 (by nofun) (hu' ▸ hu)
    intro K hk
    obtain ⟨u, hu, hsub⟩ := hU.2.2.2 _ (hfin K hk)
    exact ⟨_, mem_image_of_mem _ hu, image_subset_iff.mp hsub⟩
  obtain ⟨F, hg, hw⟩ := h.out
  let pull (U : ℕ → Set (Set Y)) := fun n ↦ preimage f '' U n
  refine ⟨fun U n ↦ Set.image f '' F (pull U) n, ?_, ?_⟩
  · intro U V n he
    exact congrArg _ (hg _ _ n fun i hi ↦ congrArg (Set.image (preimage f)) (he i hi))
  intro U hU
  obtain ⟨ht, hc⟩ := hw (pull U) fun n ↦ legal _ (hU n)
  refine ⟨fun n ↦ ⟨?_, push_size _ (ht n).2⟩, ?_⟩
  · rintro _ ⟨V, hv, rfl⟩
    obtain ⟨u, hu, rfl⟩ := (ht n).1 hv
    rwa [image_preimage_eq u hs]
  intro S hS
  let i := Function.surjInv hs
  obtain ⟨V, hv, hsub⟩ := hc _ (((show S.Finite from hS).image i).isCompact)
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  exact ⟨_, mem_iUnion.mpr ⟨n, V, hn, rfl⟩, fun y hy ↦
    ⟨i y, hsub (mem_image_of_mem i hy), Function.surjInv_eq hs y⟩⟩

end CoverGames

namespace FSpace

open CoverGames

variable [FSpace X]

/-- Every continuous real image of a strategically Menger F-space of
cardinality less than two to the continuum is countable. -/
theorem countable_range_of_strategicallyMenger (hs : #X < 2 ^ 𝔠)
    (h : Wins .point .fin .history X) {f : X → ℝ} (hf : Continuous f) : (range f).Countable :=
  countable_range_of_finite_images h (fun _ hb ↦ hb.isClosed.isGδ.preimage hf)
    fun _ ha ↦ finite_image_of_closure_cover hs ha hf

/-- A winning Menger strategy gives clopen separators on a small F-space. -/
theorem stronglyZeroDimensional_of_strategicallyMenger (hs : #X < 2 ^ 𝔠)
    (h : Wins .point .fin .history X) : StronglyZeroDimensionalSpace X := by
  apply StronglyZeroDimensionalSpace.of_interval_omission
  intro f hf hsub
  have hle := ((countable_range_of_strategicallyMenger hs h hf).mono hsub).le_aleph0
  rw [mk_Icc_real (by norm_num : (0 : ℝ) < 5)] at hle
  exact aleph0_lt_continuum.not_ge hle

/-- Even without a strategy, k-Rothberger selection on a small F-space
gives clopen separators for disjoint zero sets. -/
theorem stronglyZeroDimensional_of_kRothberger (hs : #X < 2 ^ 𝔠)
    (h : Wins .compact .one .sequence X) : StronglyZeroDimensionalSpace X := by
  apply StronglyZeroDimensionalSpace.of_interval_omission
  intro f hf hsub
  have ho : Wins .omega .one .sequence (range f) := by
    refine h.omega_of_finite_images hf.rangeFactorization rangeFactorization_surjective ?_
    intro K hk
    refine Set.Finite.of_finite_image ?_ Subtype.val_injective.injOn
    rw [image_image]
    exact finite_image_of_compact hs hk hf
  refine not_rothberger_of_interval (f := (Subtype.val : range f → ℝ)) continuous_subtypeVal ?_
    (rothberger_of_omega ho)
  rwa [Subtype.range_val]

end FSpace

end TopologyByExample
