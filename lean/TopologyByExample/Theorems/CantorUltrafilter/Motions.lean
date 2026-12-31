/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterRudinDowker
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Permutations preserving a large part of the open summand

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CantorUltrafilter

open UltrafilterClosedExtension

variable {R : Type*} [TopologicalSpace R] {u : Ultrafilter ℕ}

/-- Continuity follows from continuity on the closed copy and fixing
some large set of natural numbers pointwise. -/
theorem continuous_of_fixed
    {f : UltrafilterClosedExtension R u → UltrafilterClosedExtension R u}
    (hc : Continuous (f ∘ inl)) (hf : {n | f (inr n) = inr n} ∈ u) : Continuous f := by
  apply continuous_def.mpr
  intro U hu
  rcases U.eq_empty_or_nonempty with h | h
  · rw [h, preimage_empty]
    exact isOpen_empty
  refine isOpen_iff.mpr (.inr ⟨hu.preimage hc, ?_⟩)
  refine mem_of_superset (inter_mem hf (preimage_inr_mem_of_isOpen hu h)) ?_
  rintro n ⟨he, hn⟩
  change f (inr n) ∈ U
  rwa [he]

variable [DiscreteTopology R]

/-- With a discrete closed part, any permutation fixing a large set
is a homeomorphism. -/
def permute (e : Equiv.Perm (UltrafilterClosedExtension R u))
    (he : {n | e (inr n) = inr n} ∈ u) :
    UltrafilterClosedExtension R u ≃ₜ UltrafilterClosedExtension R u where
  toEquiv := e
  continuous_toFun := continuous_of_fixed continuous_of_discreteTopology he
  continuous_invFun := continuous_of_fixed continuous_of_discreteTopology
    (mem_of_superset he fun _ h ↦ e.symm_apply_eq.mpr h.symm)

variable (hu : (u : Filter ℕ) ≤ cofinite)

include hu

open Classical in
/-- Transpositions are supported in the pair being interchanged. -/
theorem transposition (a b : UltrafilterClosedExtension R u) :
    ∃ e : UltrafilterClosedExtension R u ≃ₜ UltrafilterClosedExtension R u,
      e a = b ∧ ∀ x, x ≠ a → x ≠ b → e x = x := by
  have h : {n | Equiv.swap a b (inr n) = inr n} ∈ u := by
    apply hu
    apply mem_cofinite.mpr
    refine (((finite_singleton b).insert a).preimage inr_injective.injOn).subset ?_
    intro n hn
    exact by_contra fun h ↦ hn (Equiv.swap_apply_of_ne_of_ne
      (fun e ↦ h (.inl e)) (fun e ↦ h (.inr e)))
  exact ⟨permute _ h, Equiv.swap_apply_left _ _, fun _ ↦ Equiv.swap_apply_of_ne_of_ne⟩

theorem homogeneous : HomogeneousSpace (UltrafilterClosedExtension R u) := by
  constructor
  intro x y
  obtain ⟨e, he, -⟩ := transposition hu x y
  exact ⟨e, he⟩

theorem supported : StronglyLocallyHomogeneousSpace (UltrafilterClosedExtension R u) := by
  constructor
  intro x U ho hx
  refine ⟨U, ho, hx, Subset.rfl, fun a ha b hb ↦ ?_⟩
  obtain ⟨e, he, hf⟩ := transposition hu a b
  exact ⟨e, he, fun z hz ↦ hf z (fun h ↦ hz (h.symm ▸ ha)) (fun h ↦ hz (h.symm ▸ hb))⟩

end TopologyByExample.CantorUltrafilter
