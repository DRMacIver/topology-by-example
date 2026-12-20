/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcSizeBounds
public import TopologyByExample.Theorems.ArcSizeTree
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Cardinal spectra with arbitrary bounds on a dispersion set

For every infinite bound μ the largest size is two raised to the number
of sequences in μ. With unique sequential limits the largest size is the
number of sequences itself. All intermediate sizes down to the continuum
are attained with a closed discrete subset of the whole cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.ArcSize

variable {μ κ : Cardinal.{0}}

/-- A dispersion set pulls back through a continuous injection.
This is the arbitrary cardinal form of Deklan Webster's countable result. -/
theorem pullback {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : Function.Injective f) (hc : Continuous f)
    {D : Set Y} (hd : IsTotallyDisconnected Dᶜ) :
    IsTotallyDisconnected (f ⁻¹' D)ᶜ := by
  intro s hs h x hx y hy
  apply hf
  exact hd (f '' s) (image_subset_iff.mpr hs) (h.image f hc.continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)

private theorem reduce {X L : Type} [TopologicalSpace X] [ArcConnectedSpace X]
    [TopologicalSpace L] [DiscreteTopology L] (h : ∃ D : Set X, #D ≤ μ ∧
      IsTotallyDisconnected Dᶜ) {f : L → X} (hf : IsClosedEmbedding f)
    (lo : 𝔠 ≤ κ) (hi : κ ≤ #L) :
    ∃ S : Set X, ArcConnectedSpace S ∧ #S = κ ∧
      (∃ D : Set S, #D ≤ μ ∧ IsTotallyDisconnected Dᶜ) ∧
      ∃ (Y : Type) (_ : TopologicalSpace Y), DiscreteTopology Y ∧ #Y = κ ∧
        ∃ g : Y → S, IsClosedEmbedding g := by
  obtain ⟨T, ht⟩ := le_mk_iff_exists_set.mp hi
  have he := hf.comp (isClosed_discrete T).isClosedEmbedding_subtypeVal
  obtain ⟨S, hs, hsize, g, hg, -⟩ :=
    ArcConnectedSpace.exists_closed_hull he (lo.trans_eq ht.symm)
  obtain ⟨D, hc, hd⟩ := h
  refine ⟨S, hs, hsize.trans ht, ⟨Subtype.val ⁻¹' D, ?_, ?_⟩,
    T, inferInstance, inferInstance, ht, g, hg⟩
  · exact (mk_preimage_of_injective _ _ Subtype.val_injective).trans hc
  · exact pullback Subtype.val_injective continuous_subtypeVal hd

private def allFunctions (A : Type) [Nonempty A] : Directions A ((ℕ → A) → A) where
  permits x b := x (fun n ↦ b (n + 1)) = b 0
  cover b := ⟨fun _ ↦ b 0, rfl⟩
  live x := by
    obtain ⟨a⟩ := ‹Nonempty A›
    let b : ℕ → A := fun _ ↦ a
    exact ⟨(Nat.casesOn · (x b) b), rfl⟩
  separates x y he := by
    obtain ⟨b, hb⟩ := Function.ne_iff.mp he
    exact ⟨(Nat.casesOn · (x b) b), rfl, hb.symm⟩

/-- Every admissible cardinality under an infinite bound on the dispersion set
is realised with a closed discrete subset of full size. -/
theorem exists_full (hμ : ℵ₀ ≤ μ) (lo : 𝔠 ≤ κ) (hi : κ ≤ 2 ^ (μ ^ ℵ₀)) :
    ∃ (X : Type) (_ : TopologicalSpace X), ArcConnectedSpace X ∧ #X = κ ∧
      (∃ D : Set X, #D ≤ μ ∧ IsTotallyDisconnected Dᶜ) ∧
      ∃ (Y : Type) (_ : TopologicalSpace Y), DiscreteTopology Y ∧ #Y = κ ∧
        ∃ g : Y → X, IsClosedEmbedding g := by
  let A := μ.out
  have hA : #A = μ := mk_out _
  have : Infinite A := aleph0_le_mk_iff.mp (hμ.trans_eq hA.symm)
  let L := (ℕ → A) → A
  let : TopologicalSpace L := ⊥
  have : DiscreteTopology L := ⟨rfl⟩
  have hW : #A ≤ #(ℕ → A) := mk_le_of_injective
    (f := fun x _ ↦ x) (fun _ _ h ↦ congrFun h 0)
  have hL : #L = 2 ^ (μ ^ ℵ₀) := by
    change #((ℕ → A) → A) = _
    rw [mk_arrow, lift_id, lift_id,
      power_eq_two_power ((aleph0_le_mk A).trans hW)
        (ofNat_le_aleph0.trans (aleph0_le_mk A)) hW]
    simp [hA]
  obtain ⟨X, t, ha, hd, ⟨f, hf⟩, -⟩ := (allFunctions A).realize
  rw [hA] at hd
  obtain ⟨S, hs, hsize, hD, hE⟩ := reduce hd hf lo (hi.trans_eq hL.symm)
  exact ⟨S, inferInstance, hs, hsize, hD, hE⟩

private def singletonWords (A : Type) : Directions A (ℕ → A) where
  permits x b := b = x
  cover b := ⟨b, rfl⟩
  live x := ⟨x, rfl⟩
  separates x _ he := ⟨x, rfl, he⟩

/-- In the unique-limit range the witnesses can even be Hausdorff and
arc-connected, with closed discrete subsets of full size. -/
theorem exists_hausdorff (hμ : ℵ₀ ≤ μ) (lo : 𝔠 ≤ κ) (hi : κ ≤ μ ^ ℵ₀) :
    ∃ (X : Type) (_ : TopologicalSpace X), T2Space X ∧ ArcConnectedSpace X ∧ #X = κ ∧
      (∃ D : Set X, #D ≤ μ ∧ IsTotallyDisconnected Dᶜ) ∧
      ∃ (Y : Type) (_ : TopologicalSpace Y), DiscreteTopology Y ∧ #Y = κ ∧
        ∃ g : Y → X, IsClosedEmbedding g := by
  let A := μ.out
  have hA : #A = μ := mk_out _
  have : Infinite A := aleph0_le_mk_iff.mp (hμ.trans_eq hA.symm)
  let : TopologicalSpace (ℕ → A) := ⊥
  have : DiscreteTopology (ℕ → A) := ⟨rfl⟩
  have hL : #(ℕ → A) = μ ^ ℵ₀ := by simp [hA]
  obtain ⟨X, t, ha, hd, ⟨f, hf⟩, hh⟩ := (singletonWords A).realize
  have : T2Space X := hh ⟨id, Function.injective_id, fun _ _ h ↦ h⟩
  rw [hA] at hd
  obtain ⟨S, hs, hsize, hD, hE⟩ := reduce hd hf lo (hi.trans_eq hL.symm)
  exact ⟨S, inferInstance, inferInstance, hs, hsize, hD, hE⟩

/-- The exact arc-connected spectrum for an arbitrary infinite dispersion bound. -/
theorem spectrum (hμ : ℵ₀ ≤ μ) (κ : Cardinal.{0}) :
    (∃ (X : Type) (_ : TopologicalSpace X), Nontrivial X ∧ ArcConnectedSpace X ∧ #X = κ ∧
      ∃ D : Set X, #D ≤ μ ∧ IsTotallyDisconnected Dᶜ) ↔
    𝔠 ≤ κ ∧ κ ≤ 2 ^ (μ ^ ℵ₀) := by
  constructor
  · rintro ⟨X, _, hn, ha, rfl, D, hc, hd⟩
    exact ⟨ArcConnectedSpace.continuum_le, (bound hd).trans
      (power_le_power_left two_ne_zero (power_le_power_right hc))⟩
  · rintro ⟨lo, hi⟩
    obtain ⟨X, t, ha, hX, hd, -⟩ := exists_full hμ lo hi
    have : Infinite X := aleph0_le_mk_iff.mp (aleph0_le_continuum.trans (lo.trans_eq hX.symm))
    exact ⟨X, t, inferInstance, ha, hX, hd⟩

/-- The exact path-connected spectrum with unique sequential limits for
an arbitrary infinite dispersion bound. -/
theorem path_spectrum (hμ : ℵ₀ ≤ μ) (κ : Cardinal.{0}) :
    (∃ (X : Type) (_ : TopologicalSpace X), Nontrivial X ∧ PathPreconnectedSpace X ∧
      UniqueSequentialLimitsSpace X ∧ #X = κ ∧
      ∃ D : Set X, #D ≤ μ ∧ IsTotallyDisconnected Dᶜ) ↔
    𝔠 ≤ κ ∧ κ ≤ μ ^ ℵ₀ := by
  constructor
  · rintro ⟨X, _, hn, ha, hu, rfl, D, hc, hd⟩
    have h := path_bounds hd
    exact ⟨h.1, h.2.trans (power_le_power_right hc)⟩
  · rintro ⟨lo, hi⟩
    obtain ⟨X, t, ht, ha, hX, hd, -⟩ := exists_hausdorff hμ lo hi
    have : Infinite X := aleph0_le_mk_iff.mp (aleph0_le_continuum.trans (lo.trans_eq hX.symm))
    exact ⟨X, t, inferInstance, inferInstance, ⟨fun h k ↦ tendsto_nhds_unique h k⟩, hX, hd⟩

end TopologyByExample.ArcSize
