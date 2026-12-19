/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Counting open sets by hereditary separability

Each closed set is the ambient closure of a countable set of points.
It suffices to count sequences in any set meeting each class of
topologically indistinguishable points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.HereditarilySeparableSpace

universe u
variable {X : Type u} [TopologicalSpace X] [h : HereditarilySeparableSpace X]

/-- It suffices to have at most continuum many representatives of the classes
of indistinguishable points to bound the number of open sets. -/
theorem opens_of_representatives {D : Set X} (hD : #D ≤ 𝔠)
    (hd : ∀ x : X, ∃ y ∈ D, Inseparable x y) : #{U : Set X | IsOpen U} ≤ 𝔠 := by
  let f (s : ℕ → D) := (closure (range fun i ↦ (s i).val))ᶜ
  have hs : #(ℕ → D) ≤ 𝔠 := by
    rw [mk_arrow, lift_uzero, mk_nat, lift_aleph0]
    exact (power_le_power_right hD).trans_eq continuum_power_aleph0
  refine le_trans (b := #(insert univ (range f) : Set (Set X))) (mk_le_mk_of_subset ?_)
    (mk_insert_le.trans (add_le_of_le aleph0_le_continuum (mk_range_le.trans hs)
      (one_le_aleph0.trans aleph0_le_continuum)))
  intro U hu
  have ho : IsOpen U := hu
  by_cases he : U = univ
  · exact Or.inl he
  have := h.out Uᶜ
  obtain ⟨A, ha, hh⟩ := exists_countable_dense (Uᶜ : Set X)
  have hn : A.Nonempty := by
    obtain ⟨x, hx⟩ := nonempty_compl.mpr he
    exact closure_nonempty_iff.mp ⟨⟨x, hx⟩, hh _⟩
  obtain ⟨s, rfl⟩ := ha.exists_eq_range hn
  choose y hy hi using fun i ↦ hd (s i).val
  let t (i : ℕ) : D := ⟨y i, hy i⟩
  refine Or.inr ⟨t, ?_⟩
  have hc : closure (range y) = Uᶜ := by
    refine Subset.antisymm (closure_minimal (range_subset_iff.mpr fun i ↦
      ((hi i).mem_closed_iff ho.isClosed_compl).mp (s i).property) ho.isClosed_compl) ?_
    intro x hx
    apply mem_closure_iff.mpr
    intro V hv hvx
    obtain ⟨_, hw, i, rfl⟩ := mem_closure_iff.mp (hh ⟨x, hx⟩) _
      (hv.preimage continuous_subtypeVal) hvx
    exact ⟨y i, ((hi i).mem_open_iff hv).mp hw, mem_range_self _⟩
  change (closure (range y))ᶜ = U
  rw [hc, compl_compl]

/-- A hereditarily separable space of cardinality at most the continuum
has weight at most the continuum. -/
theorem weight_of_cardinality (hc : #X ≤ 𝔠) : WeightAtMostContinuum X := by
  refine ⟨{U : Set X | IsOpen U}, isTopologicalBasis_of_isOpen_of_nhds
    (fun _ hu ↦ hu) (fun _ U hx hu ↦ ⟨U, hu, hx, Subset.rfl⟩), ?_⟩
  exact opens_of_representatives (D := univ) (by rwa [mk_univ])
    (fun x ↦ ⟨x, mem_univ _, .refl _⟩)

end TopologyByExample.HereditarilySeparableSpace
