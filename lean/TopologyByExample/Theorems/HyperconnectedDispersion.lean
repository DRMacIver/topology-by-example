/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableDispersionSet
import Mathlib.Tactic.TypeStar

/-!
# Hyperconnected spaces with a countable dispersion set are separable

Every hyperconnected (`PreirreducibleSpace`) topological space `X` admitting a countable
dispersion set `D` is separable: if `D` is dense then `D` witnesses separability; otherwise
`U = (closure D)ᶜ` is a nonempty open subset of `Dᶜ`, hence preconnected (being open in a
preirreducible space), hence a singleton `{u₀}` since `Dᶜ` is totally disconnected, and any
nonempty open singleton in a preirreducible space is dense.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Every hyperconnected (`PreirreducibleSpace`) topological space with a countable dispersion set
is separable. -/
theorem separable_of_preirreducible_hasCountableDispersionSet {X : Type*} [TopologicalSpace X]
    [PreirreducibleSpace X] (hDisp : HasCountableDispersionSet X) : SeparableSpace X := by
  obtain ⟨D, hDcnt, hDtd⟩ := hDisp
  by_cases hDdense : Dense D
  · exact ⟨⟨D, hDcnt, hDdense⟩⟩
  · have hne : ((closure D)ᶜ : Set X).Nonempty := by
      by_contra h
      rw [Set.not_nonempty_iff_eq_empty, compl_empty_iff] at h
      exact hDdense (dense_iff_closure_eq.2 h)
    let U : Set X := (closure D)ᶜ
    have hUopen : IsOpen U := isClosed_closure.isOpen_compl
    have hUsub : U ⊆ Dᶜ := compl_subset_compl.2 subset_closure
    have hUpreconn : IsPreconnected U := by
      intro A B hA hB _ ⟨a, haU, haA⟩ ⟨b, hbU, hbB⟩
      have hinter := PreirreducibleSpace.isPreirreducible_univ (U ∩ A) (U ∩ B)
        (hUopen.inter hA) (hUopen.inter hB) ⟨a, trivial, haU, haA⟩ ⟨b, trivial, hbU, hbB⟩
      obtain ⟨c, -, ⟨hcU, hcA⟩, ⟨_, hcB⟩⟩ := hinter
      exact ⟨c, hcU, hcA, hcB⟩
    have hUsubsing : U.Subsingleton := hDtd U hUsub hUpreconn
    obtain ⟨u₀, hu₀⟩ := hne
    have hUeq : U = {u₀} := hUsubsing.eq_singleton_of_mem hu₀
    refine ⟨⟨{u₀}, countable_singleton u₀, ?_⟩⟩
    intro x
    rw [mem_closure_iff]
    intro V hV hxV
    have hinter := PreirreducibleSpace.isPreirreducible_univ V U hV hUopen
      ⟨x, trivial, hxV⟩ ⟨u₀, trivial, hu₀⟩
    obtain ⟨y, -, hyV, hyU⟩ := hinter
    rw [hUeq] at hyU
    exact ⟨y, hyV, hyU⟩

end TopologyByExample
