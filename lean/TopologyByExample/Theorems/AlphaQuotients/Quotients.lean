/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaQuotients.PairedTest
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Recognizing Fréchet selection on a sequential space by quotient tests

For a sequential Hausdorff space, paired selection means strong
Fréchet–Urysohn selection. For a compact sequential Hausdorff space,
ask only for the fourth α-property in all Hausdorff images.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha


universe u

variable {X : Type u} [TopologicalSpace X] [SequentialSpace X]

/-- Paired limits on a sequential space amount to strong
Fréchet–Urysohn selection. -/
theorem pairedLimits_iff_strong :
    PairedLimits X ↔ StronglyFrechetUrysohn X := by
  constructor
  · intro h
    have : FrechetUrysohnSpace X :=
      ⟨fun S ↦ closure_minimal subset_seqClosure (h.idempotent S).isClosed⟩
    have := h.four
    exact StronglyFrechetUrysohn.of_alphaFour
  intro h
  have := h.frechet
  exact four_iff_iterated_paired.mp h.alphaFour

variable [T2Space X]

/-- On a sequential Hausdorff space, α₄ at every collapsed
convergent sequence characterizes strong Fréchet selection. -/
theorem strong_iff_sequence_quotient :
    StronglyFrechetUrysohn X ↔ ∀ (x : X) (u : ℕ → X), Tendsto u atTop (𝓝 x) →
      Selects .four (Collapse.mk (insert x (range u)) x) :=
  pairedLimits_iff_strong.symm.trans pairedLimits_iff_sequence_quotient

/-- On a sequential Hausdorff space, it is equivalent to ask for
α₄ in all proper images, with no restriction on fibre sizes. -/
theorem strong_iff_proper :
    StronglyFrechetUrysohn X ↔ ∀ (Y : Type u) [TopologicalSpace Y] (f : X → Y),
      IsProperMap f → Surjective f → Space .four Y :=
  ⟨fun h _ _ _ hp hs ↦ (h.proper_image hp hs).alphaFour, fun h ↦
    pairedLimits_iff_strong.mp (pairedLimits_iff_proper.mpr fun Y _ f hp hs _ ↦
      h Y f hp hs)⟩

/-- In a regular countably compact sequential space, ordinary
Fréchet selection suffices for the same quotient test. -/
theorem frechet_iff_sequence_quotient [RegularSpace X] [CountablyCompactSpace X] :
    FrechetUrysohnSpace X ↔ ∀ (x : X) (u : ℕ → X), Tendsto u atTop (𝓝 x) →
      Selects .four (Collapse.mk (insert x (range u)) x) :=
  (show FrechetUrysohnSpace X ↔ StronglyFrechetUrysohn X from
    ⟨fun _ ↦ StronglyFrechetUrysohn.of_countablyCompact, fun h ↦ h.frechet⟩).trans
      strong_iff_sequence_quotient

/-- For a compact sequential Hausdorff space, the Fréchet–Urysohn
property is equivalent to α₄ in every Hausdorff continuous image. -/
theorem frechet_iff_images_four [CompactSpace X] :
    FrechetUrysohnSpace X ↔ ∀ (Y : Type u) [TopologicalSpace Y] [T2Space Y] (f : X → Y),
      Continuous f → Surjective f → Space .four Y := by
  constructor
  · intro _ Y _ _ f hf hs
    exact (StronglyFrechetUrysohn.of_countablyCompact.proper_image hf.isProperMap hs).alphaFour
  intro h
  apply frechet_iff_sequence_quotient.mpr
  intro x u ht
  let K := insert x (range u)
  have hk : IsClosed K := ht.isCompact_insert_range.isClosed
  have : T1Space (Collapse K) := Collapse.t1Space hk
  have : NormalSpace (Collapse K) := Collapse.normalSpace hk
  have : T4Space (Collapse K) := ⟨⟩
  exact (h _ (Collapse.mk K) Collapse.continuous_mk Collapse.surjective_mk).out _

end TopologyByExample.Alpha
