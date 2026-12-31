/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ContinuumPartition.WeakCompact
public import TopologyByExample.Forcing.Definability.Choice

/-!
# Simultaneous homogeneity for countably many tests on triples

Colour each triple by the set of tests that it passes. There are fewer
than κ possible colours by the strong limit property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ U X : ZFSet.{u}}

/-- An increasing triple from U. -/
structure IncreasingTriple (U i j k : ZFSet.{u}) : Prop where
  first : i ∈ U
  second : j ∈ U
  third : k ∈ U
  left : i ∈ j
  right : j ∈ k

/-- All countably many tests have fixed truth values on the increasing
triples of one cofinal subset. -/
theorem IsWeaklyCompactIn.tests (w : IsWeaklyCompactIn M κ)
    (hx : X ∈ M) (hc : IsCountableIn M X)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hr : Definable2 M R) :
    ∃ U ∈ M, StrictlyCofinalIn κ U ∧
      ∀ i j k a b c, IncreasingTriple U i j k → IncreasingTriple U a b c →
        ∀ x ∈ X, R (pair i (pair j k)) x ↔ R (pair a (pair b c)) x := by
  have ht := prod_mem w.mem (prod_mem w.mem w.mem)
  have hP := powersetIn_mem hx
  have hd : Definable2 M fun t C ↦ ∀ x ∈ X, x ∈ C ↔ R t x := by zfdef [hr]
  obtain ⟨f, hf, hff, hsel⟩ := exists_selector_of_definable ht hP hd fun t h ↦ by
    have hm := trans ht h
    refine ⟨ZFSet.sep (R t) X, (mem_powersetIn hx).mpr
      ⟨sep_mem_of_definable (by zfdef [hr]) hx, sep_subset⟩, fun x h ↦ ?_⟩
    exact ⟨fun h ↦ (mem_sep.mp h).2, fun hu ↦ mem_sep.mpr ⟨h, hu⟩⟩
  obtain ⟨U, hu, hco, C, -, h⟩ := w.homogeneous _ hP
    (w.small_powerset hx ⟨omega, w.uncountable, hc⟩) f hf hff
  have he {i j k} (hg : IncreasingTriple U i j k) (x) (hX : x ∈ X) :
      x ∈ C ↔ R (pair i (pair j k)) x := by
    have h₀ := hsel _ (pair_mem_prod.mpr ⟨hco.1 hg.first,
      pair_mem_prod.mpr ⟨hco.1 hg.second, hco.1 hg.third⟩⟩) x hX
    rw [h i hg.first j hg.second k hg.third hg.left hg.right] at h₀
    exact h₀
  exact ⟨U, hu, hco, fun _ _ _ _ _ _ g g' x hX ↦ (he g x hX).symm.trans (he g' x hX)⟩

end TopologyByExample.Forcing
