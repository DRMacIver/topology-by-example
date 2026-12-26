/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpDevelopable

/-!
# Strong and strict Fréchet–Urysohn selection

Strong selection concerns decreasing sequences of sets. Strict selection
allows arbitrary sequences of sets. Both properties pull back along inducing
maps and pass to open continuous images.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample

/-- A common closure point of a decreasing sequence of sets is the limit of
a sequence choosing one point from each set in order. -/
@[expose] def StronglyFrechetUrysohn (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ (A : ℕ → Set X) (x : X), Antitone A → (∀ n, x ∈ closure (A n)) →
    ∃ a : ℕ → X, (∀ n, a n ∈ A n) ∧ Tendsto a atTop (𝓝 x)

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Strict Fréchet selection applies in particular to decreasing rows. -/
theorem StrictlyFrechetUrysohn.strong (h : StrictlyFrechetUrysohn X) :
    StronglyFrechetUrysohn X := fun A x _ ↦ h A x

/-- Constant rows recover the Fréchet–Urysohn property. -/
theorem StronglyFrechetUrysohn.frechet (h : StronglyFrechetUrysohn X) :
    FrechetUrysohnSpace X :=
  ⟨fun A x hx ↦ h (fun _ ↦ A) x antitone_const fun _ ↦ hx⟩

/-- A decreasing neighbourhood basis lets us choose points from arbitrary rows. -/
theorem StrictlyFrechetUrysohn.of_firstCountable [FirstCountableTopology X] :
    StrictlyFrechetUrysohn X := by
  intro A x hx
  obtain ⟨V, hV⟩ := (𝓝 x).exists_antitone_basis
  choose a ha hm using fun n ↦ mem_closure_iff_nhds.mp (hx n) _ (hV.mem n)
  refine ⟨a, hm, hV.toHasBasis.tendsto_right_iff.mpr fun n _ ↦ ?_⟩
  exact (eventually_ge_atTop n).mono fun i hi ↦ hV.antitone hi (ha i)

/-- Strong selection passes to induced topologies, in particular to subspaces. -/
theorem StronglyFrechetUrysohn.inducing (h : StronglyFrechetUrysohn Y)
    {f : X → Y} (hf : IsInducing f) : StronglyFrechetUrysohn X := by
  intro A x hd hx
  obtain ⟨b, hb, ht⟩ := h (fun n ↦ f '' A n) (f x) (fun _ _ he ↦ image_mono (hd he))
    fun n ↦ image_closure_subset_closure_image hf.continuous (mem_image_of_mem f (hx n))
  choose a ha he using hb
  refine ⟨a, ha, hf.tendsto_nhds_iff.mpr ?_⟩
  rwa [show f ∘ a = b from funext he]

/-- An open map lets us solve a strong selection problem at a point of its image. -/
theorem StronglyFrechetUrysohn.at_open_image (h : StronglyFrechetUrysohn X)
    {f : X → Y} (hf : Continuous f) (ho : IsOpenMap f) (A : ℕ → Set Y)
    (x : X) (hd : Antitone A) (hy : ∀ n, f x ∈ closure (A n)) :
    ∃ a : ℕ → Y, (∀ n, a n ∈ A n) ∧ Tendsto a atTop (𝓝 (f x)) := by
  obtain ⟨a, ha, ht⟩ := h (fun n ↦ f ⁻¹' A n) x (fun _ _ he ↦ preimage_mono (hd he))
    fun n ↦ ho.preimage_closure_subset_closure_preimage (hy n)
  exact ⟨f ∘ a, ha, (hf.tendsto x).comp ht⟩

/-- An open map lets us solve a strict selection problem at a point of its image. -/
theorem StrictlyFrechetUrysohn.at_open_image (h : StrictlyFrechetUrysohn X)
    {f : X → Y} (hf : Continuous f) (ho : IsOpenMap f) (A : ℕ → Set Y)
    (x : X) (hy : ∀ n, f x ∈ closure (A n)) :
    ∃ a : ℕ → Y, (∀ n, a n ∈ A n) ∧ Tendsto a atTop (𝓝 (f x)) := by
  obtain ⟨a, ha, ht⟩ := h (fun n ↦ f ⁻¹' A n) x
    fun n ↦ ho.preimage_closure_subset_closure_preimage (hy n)
  exact ⟨f ∘ a, ha, (hf.tendsto x).comp ht⟩

/-- Strong selection passes to open continuous images. -/
theorem StronglyFrechetUrysohn.open_image (h : StronglyFrechetUrysohn X)
    {f : X → Y} (hf : Continuous f) (ho : IsOpenMap f) (hs : Surjective f) :
    StronglyFrechetUrysohn Y := by
  intro A y
  obtain ⟨x, rfl⟩ := hs y
  exact h.at_open_image hf ho A x

/-- Strict selection passes to open continuous images. -/
theorem StrictlyFrechetUrysohn.open_image (h : StrictlyFrechetUrysohn X)
    {f : X → Y} (hf : Continuous f) (ho : IsOpenMap f) (hs : Surjective f) :
    StrictlyFrechetUrysohn Y := by
  intro A y
  obtain ⟨x, rfl⟩ := hs y
  exact h.at_open_image hf ho A x

/-- Strong selection is invariant under homeomorphisms. -/
theorem StronglyFrechetUrysohn.invariant (e : X ≃ₜ Y) :
    StronglyFrechetUrysohn X ↔ StronglyFrechetUrysohn Y :=
  ⟨fun h ↦ h.inducing e.symm.isInducing, fun h ↦ h.inducing e.isInducing⟩

/-- Strict selection is invariant under homeomorphisms. -/
theorem StrictlyFrechetUrysohn.invariant (e : X ≃ₜ Y) :
    StrictlyFrechetUrysohn X ↔ StrictlyFrechetUrysohn Y :=
  ⟨fun h ↦ h.inducing e.symm.isInducing, fun h ↦ h.inducing e.isInducing⟩

open SeparationQuotient

/-- The Kolmogorov quotient preserves and reflects strong selection. -/
theorem StronglyFrechetUrysohn.quotient_iff :
    StronglyFrechetUrysohn (SeparationQuotient X) ↔ StronglyFrechetUrysohn X :=
  ⟨fun h ↦ h.inducing isInducing_mk,
    fun h ↦ h.open_image continuous_mk isOpenMap_mk surjective_mk⟩

/-- The Kolmogorov quotient preserves and reflects strict selection. -/
theorem StrictlyFrechetUrysohn.quotient_iff :
    StrictlyFrechetUrysohn (SeparationQuotient X) ↔ StrictlyFrechetUrysohn X :=
  ⟨fun h ↦ h.inducing isInducing_mk,
    fun h ↦ h.open_image continuous_mk isOpenMap_mk surjective_mk⟩

/-- A nonempty second factor embeds the first. -/
theorem StronglyFrechetUrysohn.factor [Nonempty Y] (h : StronglyFrechetUrysohn (X × Y)) :
    StronglyFrechetUrysohn X :=
  h.inducing (isInducing_prodMkLeft (Classical.arbitrary Y))

/-- Strict selection reflects from a product with a nonempty factor. -/
theorem StrictlyFrechetUrysohn.factor [Nonempty Y] (h : StrictlyFrechetUrysohn (X × Y)) :
    StrictlyFrechetUrysohn X :=
  h.inducing (isInducing_prodMkLeft (Classical.arbitrary Y))

private theorem diagonal_inducing : IsInducing (fun x : X ↦ fun _ : ℕ ↦ x) :=
  IsInducing.of_comp (continuous_pi fun _ ↦ continuous_id) (continuous_apply 0) .id

/-- The diagonal reflects strong selection from the countable power. -/
theorem StronglyFrechetUrysohn.of_countable_power (h : StronglyFrechetUrysohn (ℕ → X)) :
    StronglyFrechetUrysohn X :=
  h.inducing diagonal_inducing

/-- The diagonal reflects strict selection from the countable power. -/
theorem StrictlyFrechetUrysohn.of_countable_power (h : StrictlyFrechetUrysohn (ℕ → X)) :
    StrictlyFrechetUrysohn X :=
  h.inducing diagonal_inducing

private theorem inducing_constants [Nonempty X] :
    IsInducing (fun y : Y ↦ (⟨ContinuousMap.const X y⟩ : PointwiseFunctionSpace X Y)) :=
  IsInducing.of_comp (continuous_induced_rng.mpr (continuous_pi fun _ ↦ continuous_id))
    (PointwiseFunctionSpace.continuous_eval (Classical.arbitrary X)) .id

/-- On a nonempty domain the constant functions reflect strong selection. -/
theorem StronglyFrechetUrysohn.target [Nonempty X]
    (h : StronglyFrechetUrysohn (PointwiseFunctionSpace X Y)) : StronglyFrechetUrysohn Y :=
  h.inducing inducing_constants

/-- On a nonempty domain the constant functions reflect strict selection. -/
theorem StrictlyFrechetUrysohn.target [Nonempty X]
    (h : StrictlyFrechetUrysohn (PointwiseFunctionSpace X Y)) : StrictlyFrechetUrysohn Y :=
  h.inducing inducing_constants

end TopologyByExample
