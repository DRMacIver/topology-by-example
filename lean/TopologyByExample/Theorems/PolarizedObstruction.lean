/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolarizedBase
public import TopologyByExample.Theorems.PolarizedHits
public import TopologyByExample.Theorems.PolarizedBands
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# An ultrafilter obstruction to polarized partitions

When the membership tests on a free base are open, the corresponding
ω-cover cannot be split by its indices.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.PolarizedCovers

open CoverGames

variable {X : Type*} [TopologicalSpace X] {p : Ultrafilter ℕ} {B : Set (Set ℕ)}

/-- If an open membership test is available at every index of a free base,
the single-member blocks fail to split. -/
theorem FreeBase.not_splits (h : FreeBase p B) (g : X → Set ℕ) (he : range g = B)
    (ho : ∀ n, IsOpen {x | n ∈ g x}) : ¬ Splits X := by
  let U (n) := {x | n ∈ g x}
  have hw : Legal .omega (⋃ n, ({U n} : Set (Set X))) := by
    apply legal_of
    · intro u hu
      obtain ⟨n, rfl⟩ := mem_iUnion.mp hu
      exact ho n
    · intro hu
      obtain ⟨n, hn⟩ := mem_iUnion.mp hu
      obtain ⟨b, hb, hs⟩ := h.refine _ (h.free (finite_singleton n).compl_mem_cofinite)
      obtain ⟨x, rfl⟩ := he.symm.subset hb
      have hx : x ∈ U n := (show univ = U n from hn).subset (mem_univ x)
      exact hs hx rfl
    · intro F hF
      change F.Finite at hF
      have hp : ∀ᶠ n in p, ∀ x ∈ F, n ∈ g x :=
        hF.eventually_all.mpr fun x _ ↦ h.large _ (he.subset (mem_range_self x))
      obtain ⟨n, hn⟩ := hp.exists
      exact ⟨U n, mem_iUnion.mpr ⟨n, rfl⟩, fun _ hx ↦ hn _ hx⟩
  have large (I : Set ℕ) (hi : Covers .omega (⋃ n ∈ I, ({U n} : Set (Set X)))) :
      I ∈ p := by
    apply h.mem
    intro b hb
    obtain ⟨x, rfl⟩ := he.symm.subset hb
    obtain ⟨u, hu, hs⟩ := hi {x} (finite_singleton x)
    obtain ⟨n, hn, rfl⟩ := mem_iUnion₂.mp hu
    exact ⟨n, hn, hs (mem_singleton x)⟩
  intro hs
  obtain ⟨I, hi, hj⟩ := hs _ (fun n ↦ finite_singleton (U n)) hw
  exact Ultrafilter.compl_notMem_iff.mpr (large I hi) (large Iᶜ hj)

/-- A space supporting a free ultrafilter base with open membership tests
fails the polarized partition relation. -/
theorem FreeBase.not_polarized (h : FreeBase p B) (g : X → Set ℕ) (he : range g = B)
    (ho : ∀ n, IsOpen {x | n ∈ g x}) : ¬ Polarized X :=
  fun h' ↦ h.not_splits g he ho h'.splits

end TopologyByExample.PolarizedCovers
