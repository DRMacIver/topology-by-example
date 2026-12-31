/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Covering dimension from observations detecting closed sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CoveringDimLe

noncomputable section

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A finite open cover pulls back from a single image whenever
each closed set can eventually be detected on the images. -/
theorem of_observations {l : Filter ι} [l.NeBot] {f : ι → X → Y} {n : ℕ}
    (hc : ∀ i, Continuous (f i))
    (hd : ∀ A : Set X, IsClosed A → ∀ᶠ i in l, A = f i ⁻¹' closure (f i '' A))
    (hb : ∀ᶠ i in l, CoveringDimLe (range (f i)) n) : CoveringDimLe X n := by
  intro m U hu he
  have hs : ∀ᶠ i in l, ∀ j, (U j)ᶜ = f i ⁻¹' closure (f i '' (U j)ᶜ) :=
    eventually_all.mpr fun j ↦ hd _ (hu j).isClosed_compl
  obtain ⟨i, hi, hi'⟩ := (hs.and hb).exists
  let g := Set.rangeFactorization (f i)
  have hg : Continuous g := (hc i).subtype_mk _
  let W (j : Fin m) := {y : range (f i) | y.val ∉ closure (f i '' (U j)ᶜ)}
  have ho (j : Fin m) : IsOpen (W j) := isClosed_closure.isOpen_compl.preimage continuous_subtypeVal
  have hw (x : X) (j : Fin m) : g x ∈ W j ↔ x ∈ U j := by
    change x ∈ (f i ⁻¹' closure (f i '' (U j)ᶜ))ᶜ ↔ _
    rw [← hi, compl_compl]
  have hcov : (⋃ j, W j) = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨x, rfl⟩ := rangeFactorization_surjective y
    obtain ⟨j, hj⟩ := mem_iUnion.mp (show x ∈ ⋃ j, U j by rw [he]; exact mem_univ x)
    exact mem_iUnion.mpr ⟨j, (hw x j).mpr hj⟩
  obtain ⟨V, hv, hvw, hev, hcard⟩ := hi' m W ho hcov
  exact ⟨fun j ↦ g ⁻¹' V j, fun j ↦ (hv j).preimage hg,
    fun j x hx ↦ (hw x j).mp (hvw j hx), by rw [← preimage_iUnion, hev, preimage_univ],
    fun x ↦ hcard (g x)⟩

/-- If a continuous map detects closure at all points of a subset,
any embedded piece of the image lifting there embeds back into that subset. -/
theorem lift {T : Type*} [TopologicalSpace T] {f : X → Y} {U : Set X}
    (hf : Continuous f)
    (hd : ∀ x ∈ U, ∀ A : Set X, f x ∈ closure (f '' A) → x ∈ closure A)
    {g : T → X} (hg : ∀ y, g y ∈ U)
    (he : IsEmbedding (f ∘ g)) : IsEmbedding (fun y ↦ (⟨g y, hg y⟩ : U)) := by
  have hc : Continuous g := by
    rw [continuous_iff_isClosed]
    intro A hA
    have : g ⁻¹' A = (f ∘ g) ⁻¹' closure (f '' A) := by
      refine Subset.antisymm (fun x hx ↦ subset_closure ⟨g x, hx, rfl⟩) ?_
      exact fun x hx ↦ hA.closure_eq.subset (hd _ (hg x) A hx)
    rw [this]
    exact isClosed_closure.preimage he.continuous
  exact IsEmbedding.subtypeVal.of_comp_iff.mp (IsEmbedding.of_comp hc hf he)

end

end TopologyByExample.CoveringDimLe
