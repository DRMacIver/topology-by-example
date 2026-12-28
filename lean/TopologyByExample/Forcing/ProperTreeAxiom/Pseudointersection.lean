/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperTreeAxiom.Souslin
public import TopologyByExample.Forcing.SmallSplitting.MartinCardinals

/-!
# Pseudo-intersections of `ℵ₁` sets

Let `T` be a ccc poset. Martin's axiom at `ℵ₁` for the posets whose product with `T` is ccc implies
that `ℵ₁` sets of natural numbers have an infinite pseudo-intersection if all intersections of
finitely many of them are infinite. The proper forcing axiom for posets which keep a Souslin tree
implies this form of Martin's axiom for the tree.

* `MartinAxiomFor.exists_pseudointersection`.
* `ProperTreeAxiomIn.martinAxiomFor`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CoherentTree

section Martin

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Martin's axiom at `ℵ₁` for the posets whose product with a ccc poset is ccc gives an infinite
pseudo-intersection for `ℵ₁` sets of natural numbers with infinite finite intersections. -/
theorem CoherentTree.MartinAxiomFor.exists_pseudointersection {T' : ForcingPoset M}
    (hT' : HasCCC M T') (hMA : MartinAxiomFor M T') {T : ZFSet.{u}} (hTM : T ∈ M)
    (hT : ZFSet.IsFunc (aleph1In M) (powersetIn M ZFSet.omega) T)
    (hfin : ∀ F : Set ZFSet.{u}, F.Finite → (∀ α ∈ F, α ∈ aleph1In M) → ∀ k ∈ ZFSet.omega,
      ∃ n ∈ ZFSet.omega, k ∈ n ∧ ∀ α ∈ F, n ∈ apply T α) :
    ∃ S ∈ M, IsInfiniteSubOmega S ∧ ∀ α ∈ aleph1In M, AlmostSubset S (apply T α) := by
  have h1 := aleph1In_mem (M := M)
  obtain ⟨S, hS, hSi, h⟩ := exists_pseudointersection_of_sigmaCentred h1 isCardinalIn_aleph1In
    omega_subset_aleph1In (hMA.sigmaCentred hT') (ran_mem hTM)
    (hasInjectionIn_ran_of_func h1 hTM hT)
    (hasSFIPIn_ran hT ⟨_, omega_subset_aleph1In ZFSet.omega_zero⟩ hfin)
  exact ⟨S, trans (powersetIn_mem omega_mem) hS, hSi, fun α hα ↦ h _ (mem_ran.mpr ⟨α,
    pair_apply_mem (isFunction_of_isFunc hT) ((dom_eq_of_isFunc hT).symm ▸ hα)⟩)⟩

end Martin

/-- The proper forcing axiom for the posets which keep a Souslin tree implies Martin's axiom at `ℵ₁`
for the posets whose product with the tree is ccc. -/
theorem ProperTreeAxiomIn.martinAxiomFor {N : CTM.{u}} {W : ZFSet.{u}}
    (h : ProperTreeAxiomIn W N.carrier) :
    MartinAxiomFor N.carrier (souslinTreePoset W h.1 h.2.1) := by
  have hT := souslinTreePoset_hasCCC W h.1 h.2.1
  intro Q hQ _
  refine h.hasFiltersIn Q (isProperIn_of_hasCCC Q fun A hA ha ↦ ?_) fun H hH ↦
    prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree N Q h.1 h.2.1 hQ hH
  obtain ⟨G, hG, -⟩ := exists_generic N _ (souslinTreePoset W h.1 h.2.1).one_mem_P
  exact isCountableIn_of_subset_model (N' := (N.extend _ hG).carrier)
    (subset_genericExtension _ hG.one_mem)
    (proper_preserves_aleph1 N _ (isProperIn_of_hasCCC _ hT) hG) hA
    (thinIn_of_prod_hasCCC hT hQ hG A (subset_genericExtension _ hG.one_mem hA) ha.1 ha.2)

end TopologyByExample.Forcing
