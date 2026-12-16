/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Nat.Pairing
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Topology.Compactness.SigmaCompact
public import TopologyByExample.Theorems.SelectionBasic

/-!
# `TopologyByExample.Theorems.SparseTwin066`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.GammaSelections
section _Consolidated_001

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

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.OmegaRothberger
section _Consolidated_002

/-!
# Omega selection implies the Rothberger property

Partition the input sequence into countably many infinite blocks. Finite
unions of one choice from each member of a block form an omega cover unless
one such union already covers the space. Selecting among these block covers
then supplies one choice from every original cover. Disjoint block indices
prevent incompatible choices at the same input position.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.SelectionPrinciples

universe u
variable {X : Type u} [TopologicalSpace X]

/-- A selected open family is a nontrivial open cover when it covers every point. -/
theorem isOpenCover_range_selection {𝒰 : ℕ → Set (Set X)}
    (h𝒰 : ∀ n, IsOpenCover (𝒰 n)) {U : ℕ → Set X} (hU : ∀ n, U n ∈ 𝒰 n)
    (hc : ∀ x, ∃ n, x ∈ U n) : IsOpenCover (range U) := by
  refine ⟨⟨range_nonempty U, ?_, ?_⟩, ?_⟩
  · intro x
    obtain ⟨n, hn⟩ := hc x
    exact ⟨U n, mem_range_self n, hn⟩
  · rintro ⟨n, hn⟩
    exact (h𝒰 n).not_univ (hn ▸ hU n)
  · rintro V ⟨n, rfl⟩
    exact (h𝒰 n).isOpen _ (hU n)

namespace OmegaRothberger

/-- Finite unions of single choices from one infinite block of the inputs. -/
def blockFamily (𝒰 : ℕ → Set (Set X)) (n : ℕ) : Set (Set X) :=
  {W | ∃ U : ℕ → Set X, (∀ k, U k ∈ 𝒰 (Nat.pair n k)) ∧
    ∃ F : Finset ℕ, W = ⋃ k ∈ F, U k}

/-- A block family contains a member covering any prescribed finite set. -/
theorem block_covers_finite {𝒰 : ℕ → Set (Set X)} (h𝒰 : ∀ n, IsOpenCover (𝒰 n))
    (n : ℕ) (F : Finset X) :
    ∃ W ∈ blockFamily 𝒰 n, (↑F : Set X) ⊆ W := by
  classical
  obtain ⟨e, he⟩ := exists_injective_nat F
  have hex : ∀ k, ∃ U ∈ 𝒰 (Nat.pair n k), ∀ x : F, e x = k → x.val ∈ U := by
    intro k
    by_cases hk : k ∈ range e
    · obtain ⟨x, rfl⟩ := hk
      obtain ⟨U, hU, hx⟩ := (h𝒰 (Nat.pair n (e x))).covers x.val
      refine ⟨U, hU, ?_⟩
      intro y hy
      simpa only [he hy] using hx
    · obtain ⟨U, hU⟩ := (h𝒰 (Nat.pair n k)).nonempty
      exact ⟨U, hU, fun x hx ↦ (hk ⟨x, hx⟩).elim⟩
  choose U hU hx using hex
  let J : Finset ℕ := Finset.univ.image e
  refine ⟨⋃ k ∈ J, U k, ⟨U, hU, J, rfl⟩, ?_⟩
  intro x hxF
  exact mem_iUnion₂.mpr ⟨e ⟨x, hxF⟩,
    Finset.mem_image.mpr ⟨⟨x, hxF⟩, Finset.mem_univ _, rfl⟩, hx _ ⟨x, hxF⟩ rfl⟩

/-- Every block union is open. -/
theorem isOpen_of_mem_block {𝒰 : ℕ → Set (Set X)} (h𝒰 : ∀ n, IsOpenCover (𝒰 n))
    {n : ℕ} {W : Set X} (hW : W ∈ blockFamily 𝒰 n) : IsOpen W := by
  obtain ⟨U, hU, F, rfl⟩ := hW
  exact isOpen_iUnion (fun k ↦ isOpen_iUnion (fun _ ↦ (h𝒰 _).isOpen _ (hU k)))

/-- If no block union covers the whole space, the block family is an open omega cover. -/
theorem block_isOmega {𝒰 : ℕ → Set (Set X)} (h𝒰 : ∀ n, IsOpenCover (𝒰 n))
    (n : ℕ) (hn : univ ∉ blockFamily 𝒰 n) : blockFamily 𝒰 n ∈ omegaCovers X := by
  have hc : IsCover (blockFamily 𝒰 n) := by
    refine ⟨?_, ?_, hn⟩
    · obtain ⟨W, hW, _⟩ := block_covers_finite h𝒰 n ∅
      exact ⟨W, hW⟩
    · intro x
      obtain ⟨W, hW, hx⟩ := block_covers_finite h𝒰 n {x}
      exact ⟨W, hW, hx (Finset.mem_singleton_self x)⟩
  exact ⟨⟨hc, fun _ h ↦ isOpen_of_mem_block h𝒰 h⟩,
    ⟨hc, block_covers_finite h𝒰 n⟩⟩

/-- Choice functions on all blocks combine into one choice function on the original sequence. -/
theorem exists_selection_of_blocks {𝒰 : ℕ → Set (Set X)}
    (h𝒰 : ∀ n, IsOpenCover (𝒰 n)) (U : ℕ → ℕ → Set X)
    (hU : ∀ n k, U n k ∈ 𝒰 (Nat.pair n k))
    (hc : ∀ x, ∃ n k, x ∈ U n k) :
    ∃ V : ℕ → Set X, (∀ n, V n ∈ 𝒰 n) ∧ range V ∈ openCovers X := by
  let V : ℕ → Set X := fun m ↦ U (Nat.unpair m).1 (Nat.unpair m).2
  have hV : ∀ m, V m ∈ 𝒰 m := by
    intro m
    simpa only [Nat.pair_unpair] using hU (Nat.unpair m).1 (Nat.unpair m).2
  refine ⟨V, hV, isOpenCover_range_selection h𝒰 hV ?_⟩
  intro x
  obtain ⟨n, k, hx⟩ := hc x
  exact ⟨Nat.pair n k, by simpa only [V, Nat.unpair_pair] using hx⟩

/-- A single block covering the whole space already solves the original selection problem. -/
theorem exists_selection_of_univ_block {𝒰 : ℕ → Set (Set X)}
    (h𝒰 : ∀ n, IsOpenCover (𝒰 n)) {n : ℕ} (hn : univ ∈ blockFamily 𝒰 n) :
    ∃ V : ℕ → Set X, (∀ n, V n ∈ 𝒰 n) ∧ range V ∈ openCovers X := by
  classical
  obtain ⟨U, hU, F, hc⟩ := hn
  choose D hD using fun m ↦ (h𝒰 m).nonempty
  let W : ℕ → ℕ → Set X := fun i k ↦ if i = n then U k else D (Nat.pair i k)
  apply exists_selection_of_blocks h𝒰 W
  · intro i k
    by_cases hi : i = n
    · simpa [W, hi] using hU k
    · simpa [W, hi] using hD (Nat.pair i k)
  · intro x
    have hx : x ∈ ⋃ k ∈ F, U k := hc ▸ mem_univ x
    obtain ⟨k, _, hxk⟩ := mem_iUnion₂.mp hx
    exact ⟨n, k, by simpa [W] using hxk⟩

end OmegaRothberger

/-- Single omega-to-omega selection implies the Rothberger property. -/
theorem rothberger_of_sOne_omega_omega
    (h : SOne (omegaCovers X) (omegaCovers X)) : Rothberger X := by
  classical
  intro 𝒰 h𝒰
  by_cases hex : ∃ n, univ ∈ OmegaRothberger.blockFamily 𝒰 n
  · obtain ⟨n, hn⟩ := hex
    exact OmegaRothberger.exists_selection_of_univ_block h𝒰 hn
  · have hn : ∀ n, univ ∉ OmegaRothberger.blockFamily 𝒰 n := by simpa using hex
    obtain ⟨W, hW, hc⟩ := h (OmegaRothberger.blockFamily 𝒰)
      (fun n ↦ OmegaRothberger.block_isOmega h𝒰 n (hn n))
    choose U hU F hF using hW
    apply OmegaRothberger.exists_selection_of_blocks h𝒰 U hU
    intro x
    obtain ⟨V, ⟨n, rfl⟩, hx⟩ := hc.1.covers x
    rw [hF n] at hx
    obtain ⟨k, _, hxk⟩ := mem_iUnion₂.mp hx
    exact ⟨n, k, hxk⟩

/-- The Gerlits–Nagy gamma property implies the Rothberger property. -/
theorem GerlitsNagy.rothberger (h : GerlitsNagy X) : Rothberger X :=
  rothberger_of_sOne_omega_omega h.sOne_omega_omega

end TopologyByExample.SelectionPrinciples

end
end _Consolidated_002
