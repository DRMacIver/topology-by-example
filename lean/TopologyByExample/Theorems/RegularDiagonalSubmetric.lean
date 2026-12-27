/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RegularDiagonalCompact
public import TopologyByExample.Theorems.Submetrizable

/-!
# A regular diagonal from a metric image

A continuous injection into a metric space pulls back small distance
tests. Their closed versions still separate every pair of distinct points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RegularDiagonals

open Set Topology TopologicalSpace

variable {X : Type*} [τ : TopologicalSpace X]

theorem of_injection {Y : Type*} [TopologicalSpace Y] [MetrizableSpace Y]
    {f : X → Y} (hf : Continuous f) (hi : Function.Injective f) :
    ∃ U : ℕ → Set (X × X), (∀ n, IsOpen (U n) ∧ diagonal X ⊆ U n) ∧
      (⋂ n, closure (U n)) = diagonal X := by
  let := metrizableSpaceMetric Y
  let d (p : X × X) := dist (f p.1) (f p.2)
  have hc : Continuous d := (hf.comp continuous_fst).dist (hf.comp continuous_snd)
  let U (n : ℕ) := {p | d p < 1 / ((n : ℝ) + 1)}
  have hs (n : ℕ) : diagonal X ⊆ U n := by
    rintro ⟨x, y⟩ h
    change x = y at h
    subst y
    change dist (f x) (f x) < _
    rw [dist_self]
    positivity
  refine ⟨U, fun n ↦ ⟨isOpen_lt hc continuous_const, hs n⟩, Subset.antisymm ?_
    (subset_iInter fun n ↦ (hs n).trans subset_closure)⟩
  intro p hp
  by_contra h
  have hd : 0 < d p := dist_pos.mpr (fun he ↦ h (hi he))
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hd
  have hcl : closure (U n) ⊆ {q | d q ≤ 1 / ((n : ℝ) + 1)} :=
    closure_minimal (fun q hq ↦ (show d q < 1 / ((n : ℝ) + 1) from hq).le)
      (isClosed_le hc continuous_const)
  exact hn.not_ge (hcl (mem_iInter.mp hp n))

theorem of_submetrizable [h : SubmetrizableSpace X] :
    ∃ U : ℕ → Set (X × X), (∀ n, IsOpen (U n) ∧ diagonal X ⊆ U n) ∧
      (⋂ n, closure (U n)) = diagonal X := by
  obtain ⟨t, ht, hm⟩ := h.exists_metrizable_le
  exact @of_injection X τ X t hm id (@continuous_id_of_le X τ t ht) Function.injective_id

theorem compact_of_submetrizable [CompletelyRegularSpace X] [PseudocompactSpace X]
    [SubmetrizableSpace X] : CompactSpace X :=
  compact_of_pseudocompact of_submetrizable

end TopologyByExample.RegularDiagonals
