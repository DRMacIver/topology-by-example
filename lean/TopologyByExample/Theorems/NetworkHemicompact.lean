/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CoverPairs
public import TopologyByExample.Theorems.Networks
import all TopologyByExample.Theorems.WCompactCovers
import Mathlib.Tactic.TypeStar

/-!
# Hemicompactness from a k-network and k-Menger selections

Every decreasing sequence of subsets eventually inside each open superset
of a fixed compact set must have a compactly bounded member. Apply this to
the finite intersections of finite unions from a countable k-network.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X]

private theorem compact_blocks {K : Set X} (hk : IsCompact K) {D : ℕ → Set X}
    (hf : ∀ n, (D n).Finite)
    (he : ∀ U : Set X, IsOpen U → K ⊆ U → ∀ᶠ n in atTop, D n ⊆ U) :
    IsCompact (K ∪ ⋃ n, D n) := by
  classical
  refine isCompact_of_finite_subcover fun W hw hc ↦ ?_
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover W hw (subset_union_left.trans hc)
  obtain ⟨N, hN⟩ := eventually_atTop.mp (he _ (isOpen_biUnion fun i _ ↦ hw i) hs)
  have hfin := (finite_Iio N).biUnion fun n _ ↦ hf n
  obtain ⟨t, ht⟩ := hfin.isCompact.elim_finite_subcover W hw
    ((iUnion₂_subset fun n _ ↦ subset_iUnion D n).trans (subset_union_right.trans hc))
  refine ⟨s ∪ t, ?_⟩
  rw [Finset.set_biUnion_union]
  refine union_subset (hs.trans subset_union_left) (iUnion_subset fun n ↦ ?_)
  rcases lt_or_ge n N with h | h
  · exact (subset_iUnion₂ (s := fun n _ ↦ D n) n h).trans (ht.trans subset_union_right)
  exact (hN n h).trans subset_union_left

/-- In a k-Menger space, if every choice of finite subsets has compactly
bounded union, one of the original sets is compactly bounded. -/
theorem compact_bound_of_finite_blocks (h : Wins .compact .fin .sequence X)
    (A : ℕ → Set X) (hb : ∀ D : ℕ → Set X, (∀ n, (D n).Finite) → (∀ n, D n ⊆ A n) →
      ∃ K : Set X, IsCompact K ∧ (⋃ n, D n) ⊆ K) :
    ∃ n, ∃ C : Set X, IsCompact C ∧ A n ⊆ C := by
  by_contra! hn
  have hes (n : ℕ) : Escapes (A n) := hn n
  have : Nonempty X := by
    obtain ⟨x, -⟩ := not_subset.mp (hes 0 _ isCompact_empty)
    exact ⟨x⟩
  let V (n : ℕ) := (fun y ↦ (closure ({y} : Set X))ᶜ) '' A n
  have hv (n : ℕ) : Legal .compact (V n) := legal_of_escapes (hes n)
  obtain ⟨F, -, hw⟩ := h.out
  obtain ⟨hf, hcov⟩ := hw V hv
  choose! y hy heq using fun n w (hw : w ∈ F V n) ↦
    show ∃ y ∈ A n, (closure ({y} : Set X))ᶜ = w from (hf n).1 hw
  obtain ⟨K, hc, hK⟩ := hb (fun n ↦ y n '' F V n)
    (fun n ↦ (show (F V n).Finite from (hf n).2).image _)
    (fun n ↦ image_subset_iff.mpr fun w hw ↦ hy n w hw)
  obtain ⟨w, hw, hsub⟩ := hcov _ hc
  obtain ⟨n, hn⟩ := mem_iUnion.mp hw
  have hyw := hsub (hK (mem_iUnion.mpr ⟨n, mem_image_of_mem (y n) hn⟩))
  exact (show y n w ∈ (closure ({y n w} : Set X))ᶜ from (heq _ _ hn).symm ▸ hyw)
    (subset_closure rfl)

/-- If a sequence of sets is eventually inside every open superset of a fixed
compact set, some member is contained in a compact set. -/
theorem compact_bound_of_eventually_subset (h : Wins .compact .fin .sequence X)
    {K : Set X} (hk : IsCompact K) (A : ℕ → Set X)
    (he : ∀ U : Set X, IsOpen U → K ⊆ U → ∀ᶠ n in atTop, A n ⊆ U) :
    ∃ n, ∃ C : Set X, IsCompact C ∧ A n ⊆ C := by
  refine compact_bound_of_finite_blocks h A fun D hf hs ↦
    ⟨K ∪ ⋃ n, D n, compact_blocks hk hf ?_, subset_union_right⟩
  exact fun U ho hU ↦ (he U ho hU).mono fun n hn ↦ (hs n).trans hn

/-- Finite unions and intersections of a countable k-network give a countable
family cofinal among compact sets after replacing bounded sets by compact bounds. -/
theorem hemi_of_countableKNetwork [CountableKNetwork X] (h : Wins .compact .fin .sequence X) :
    CompactTests.Hemicompact X := by
  obtain ⟨N, hN, hn⟩ := CountableKNetwork.out (X := X)
  let B : Set (Set X) := sUnion '' {s | s.Finite ∧ s ⊆ N}
  have hb : B.Countable := (countable_ofPred_finite_subset hN).image _
  let T := {s : Set (Set X) | (s.Finite ∧ s ⊆ B) ∧ ∃ C : Set X, IsCompact C ∧ ⋂₀ s ⊆ C}
  have ht : T.Countable := (countable_ofPred_finite_subset hb).mono fun _ hs ↦ hs.1
  have cofinal (K : Set X) (hk : IsCompact K) : ∃ s ∈ T, K ⊆ ⋂₀ s := by
    let D := {b ∈ B | K ⊆ b}
    have refine_open (U : Set X) (hu : IsOpen U) (hs : K ⊆ U) : ∃ b ∈ D, b ⊆ U := by
      obtain ⟨s, hsub, hfin, hcov, hU⟩ := hn K hk U hu hs
      exact ⟨⋃₀ s, ⟨mem_image_of_mem _ ⟨hfin, hsub⟩, hcov⟩, hU⟩
    obtain ⟨b, hb', -⟩ := refine_open univ isOpen_univ (subset_univ _)
    obtain ⟨f, hf⟩ := (hb.mono (show D ⊆ B from sep_subset ..)).exists_eq_range ⟨b, hb'⟩
    let s (n : ℕ) := f '' Iic n
    have hsub (n) : s n ⊆ D := hf.symm ▸ image_subset_range _ _
    have he (U : Set X) (hu : IsOpen U) (hs : K ⊆ U) :
        ∀ᶠ n in atTop, ⋂₀ s n ⊆ U := by
      obtain ⟨b, hb', hbu⟩ := refine_open U hu hs
      obtain ⟨i, rfl⟩ := show b ∈ range f from hf ▸ hb'
      exact (eventually_ge_atTop i).mono fun n hle ↦
        (sInter_subset_of_mem (mem_image_of_mem f hle)).trans hbu
    obtain ⟨n, C, hc, hs⟩ := compact_bound_of_eventually_subset h hk _ he
    exact ⟨s n, ⟨⟨(finite_Iic n).image f, (hsub n).trans (sep_subset ..)⟩, C, hc, hs⟩,
      subset_sInter fun _ h ↦ (hsub n h).2⟩
  obtain ⟨s, hs, -⟩ := cofinal ∅ isCompact_empty
  obtain ⟨f, hf⟩ := ht.exists_eq_range ⟨s, hs⟩
  choose C hc hs using fun n ↦ (show f n ∈ T from hf.symm ▸ mem_range_self n).2
  refine ⟨C, hc, fun K hk ↦ ?_⟩
  obtain ⟨s, hst, hks⟩ := cofinal K hk
  obtain ⟨n, rfl⟩ := show s ∈ range f from hf ▸ hst
  exact ⟨n, hks.trans (hs n)⟩

/-- In a k-Menger space a σ-locally finite k-network suffices for hemicompactness. -/
theorem hemi_of_sigmaLocallyFiniteKNetwork [SigmaLocallyFiniteKNetwork X]
    (h : Wins .compact .fin .sequence X) : CompactTests.Hemicompact X := by
  have := menger_lindelof h.point_finite
  have := SigmaLocallyFiniteKNetwork.countable_of_lindelof (X := X)
  exact hemi_of_countableKNetwork h

end TopologyByExample.CoverGames
