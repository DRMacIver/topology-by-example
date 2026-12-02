/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SelectionBasic
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Order.Filter.AtTopBot.Basic

/-!
# Point-cofinite selections and sigma compactness

A sequence of proper sets which eventually contains every point determines
an actual gamma-cover family. Its range must be infinite: every finite set
of points is eventually covered together, and a finite omega cover would
contain the whole space. Increasing compact exhaustions then give the
Hurewicz property of sigma-compact spaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.SelectionPrinciples

universe u
variable {X : Type u}

/-- An eventually covering sequence of proper sets has an omega-cover range. -/
theorem isOmegaCover_range_of_eventually (U : ℕ → Set X) (hp : ∀ n, U n ≠ univ)
    (hc : ∀ x, ∀ᶠ n in atTop, x ∈ U n) : IsOmegaCover (range U) := by
  classical
  refine ⟨⟨range_nonempty U, ?_, ?_⟩, ?_⟩
  · intro x
    obtain ⟨n, hn⟩ := (hc x).exists
    exact ⟨U n, mem_range_self n, hn⟩
  · rintro ⟨n, hn⟩
    exact hp n hn
  · intro F
    have hf : ∀ᶠ n in atTop, ∀ x ∈ F, x ∈ U n :=
      F.eventually_all.mpr (fun x _ ↦ hc x)
    obtain ⟨n, hn⟩ := hf.exists
    exact ⟨U n, mem_range_self n, hn⟩

/-- Eventual pointwise coverage yields a gamma family even if the sequence has repetitions. -/
theorem isGammaCover_range_of_eventually (U : ℕ → Set X) (hp : ∀ n, U n ≠ univ)
    (hc : ∀ x, ∀ᶠ n in atTop, x ∈ U n) : IsGammaCover (range U) := by
  classical
  have ho := isOmegaCover_range_of_eventually U hp hc
  refine ⟨ho.toIsCover, ho.infinite, ?_⟩
  intro x
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hc x)
  apply ((finite_Iio N).image U).subset
  rintro V ⟨⟨n, rfl⟩, hx⟩
  exact ⟨n, lt_of_not_ge (fun hn ↦ hx (hN n hn)), rfl⟩

variable [TopologicalSpace X]

/-- Finite unions selected from an open cover are open. -/
theorem isOpen_sUnion_selection {𝒰 : Set (Set X)} (h𝒰 : IsOpenCover 𝒰)
    {F : Finset (Set X)} (hF : (↑F : Set (Set X)) ⊆ 𝒰) :
    IsOpen (⋃₀ (↑F : Set (Set X))) := isOpen_sUnion (fun U hU ↦ h𝒰.isOpen U (hF hU))

/-- Eventually covering finite unions give the Hurewicz output with no finite-subcover loophole. -/
theorem gammaCovers_of_eventual_finite_selections
    {𝒰 : ℕ → Set (Set X)} (h𝒰 : ∀ n, IsOpenCover (𝒰 n))
    (hn : ∀ n, NoFiniteSubcover (𝒰 n)) (F : ℕ → Finset (Set X))
    (hF : ∀ n, (↑(F n) : Set (Set X)) ⊆ 𝒰 n)
    (hc : ∀ x, ∀ᶠ n in atTop, x ∈ ⋃₀ (↑(F n) : Set (Set X))) :
    range (fun n ↦ ⋃₀ (↑(F n) : Set (Set X))) ∈ gammaCovers X := by
  have hg := isGammaCover_range_of_eventually _ (fun n ↦ hn n (F n) (hF n)) hc
  refine ⟨⟨hg.toIsCover, ?_⟩, hg⟩
  rintro U ⟨n, rfl⟩
  exact isOpen_sUnion_selection (h𝒰 n) (hF n)

/-- Sigma-compact spaces have the Hurewicz covering property. -/
theorem hurewicz_of_sigmaCompact [SigmaCompactSpace X] : Hurewicz X := by
  classical
  intro 𝒰 h𝒰 hn
  obtain ⟨K, hK, hcov⟩ := SigmaCompactSpace.exists_compact_covering (X := X)
  let L : ℕ → Set X := fun n ↦ ⋃ k ∈ Finset.range (n + 1), K k
  have hL (n : ℕ) : IsCompact (L n) :=
    (Finset.range (n + 1)).finite_toSet.isCompact_biUnion (fun k _ ↦ hK k)
  have he : ∀ n, ∃ F : Finset (𝒰 n), L n ⊆ ⋃ U ∈ F, (U : Set X) := by
    intro n
    apply (hL n).elim_finite_subcover (fun U : 𝒰 n ↦ U.val)
      (fun U ↦ (h𝒰 n).isOpen _ U.property)
    intro x _
    obtain ⟨U, hU, hx⟩ := (h𝒰 n).covers x
    exact mem_iUnion.mpr ⟨⟨U, hU⟩, hx⟩
  choose F hF using he
  let G : ℕ → Finset (Set X) := fun n ↦ (F n).image Subtype.val
  have hG : ∀ n, (↑(G n) : Set (Set X)) ⊆ 𝒰 n := by
    intro n U hU
    obtain ⟨V, _, rfl⟩ := Finset.mem_image.mp hU
    exact V.property
  refine ⟨G, hG, gammaCovers_of_eventual_finite_selections h𝒰 hn G hG ?_⟩
  intro x
  obtain ⟨k, hx⟩ := mem_iUnion.mp (hcov.symm ▸ mem_univ x)
  filter_upwards [eventually_ge_atTop k] with n hkn
  have hxL : x ∈ L n := mem_iUnion₂.mpr
    ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hkn), hx⟩
  obtain ⟨U, hU, hxU⟩ := mem_iUnion₂.mp (hF n hxL)
  exact ⟨U.val, Finset.mem_image.mpr ⟨U, hU, rfl⟩, hxU⟩

/-- Compact spaces in particular have the Hurewicz property. -/
theorem hurewicz_of_compact [CompactSpace X] : Hurewicz X := hurewicz_of_sigmaCompact

end TopologyByExample.SelectionPrinciples
