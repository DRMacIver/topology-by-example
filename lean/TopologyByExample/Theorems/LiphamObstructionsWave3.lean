/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LiphamLocallyConnectedObstructions

/-!
# Wave-3 ZFC obstructions for Lipham spaces

We prove that every separable, hyperconnected (`PreirreducibleSpace`), countable dense homogeneous
space is homogeneous, and deduce that every separable, locally connected, $T_1$, nondegenerate,
biconnected, countable dense homogeneous space is homogeneous.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Every separable, hyperconnected, countable dense homogeneous space is homogeneous. -/
theorem homogeneousSpace_of_separable_preirreducible_cdh {X : Type*} [TopologicalSpace X]
    [SeparableSpace X] [PreirreducibleSpace X] [CountableDenseHomogeneousSpace X] :
    HomogeneousSpace X := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨D, hDc, hDd⟩ := SeparableSpace.exists_countable_dense (α := X)
  let orbit (p : X) : Set X := {q | ∃ h : X ≃ₜ X, h p = q}
  have horb_not_dense : ∀ p : X, ¬Dense (D \ orbit p) := by
    intro p hdp
    obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out (insert p (D \ orbit p)) (D \ orbit p)
      ((hDc.mono sdiff_subset).insert p) (hdp.mono (subset_insert _ _))
      (hDc.mono sdiff_subset) hdp
    have hmem : h p ∈ D \ orbit p := hh ▸ mem_image_of_mem h (mem_insert p _)
    exact hmem.2 ⟨h, rfl⟩
  have hex_open : ∀ p : X, ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ U ∩ D ⊆ orbit p := by
    intro p
    have hne : (closure (D \ orbit p))ᶜ.Nonempty := by
      by_contra hemp
      rw [Set.not_nonempty_iff_eq_empty, Set.compl_empty_iff] at hemp
      exact horb_not_dense p (dense_iff_closure_eq.mpr hemp)
    refine ⟨(closure (D \ orbit p))ᶜ, isClosed_closure.isOpen_compl, hne, fun z ⟨hzU, hzD⟩ ↦ ?_⟩
    by_contra hnot
    exact hzU (subset_closure ⟨hzD, hnot⟩)
  obtain ⟨U, hUo, hUne, hUsub⟩ := hex_open x
  obtain ⟨V, hVo, hVne, hVsub⟩ := hex_open y
  have hUVne : (U ∩ V).Nonempty := PreirreducibleSpace.isPreirreducible_univ U V hUo hVo
    (by simpa using hUne) (by simpa using hVne) |> fun ⟨z, _, hzU, hzV⟩ ↦ ⟨z, hzU, hzV⟩
  obtain ⟨z, hzD, hzU, hzV⟩ := hDd.exists_mem_open (hUo.inter hVo) hUVne
  obtain ⟨h₁, hh₁⟩ := hUsub ⟨hzU, hzD⟩
  obtain ⟨h₂, hh₂⟩ := hVsub ⟨hzV, hzD⟩
  exact ⟨h₁.trans h₂.symm, by simp [hh₁, ← hh₂]⟩

/-- Every separable, locally connected, $T_1$, nondegenerate, biconnected, countable dense
homogeneous space is homogeneous. -/
theorem homogeneousSpace_of_separable_locallyConnected_t1_biconnected_cdh {X : Type*}
    [TopologicalSpace X] [SeparableSpace X] [LocallyConnectedSpace X] [T1Space X] [Nontrivial X]
    [BiconnectedSpace X] [CountableDenseHomogeneousSpace X] : HomogeneousSpace X := by
  have : PreirreducibleSpace X :=
    preirreducibleSpace_of_locallyConnected_t1_nontrivial_biconnected
  exact homogeneousSpace_of_separable_preirreducible_cdh

end TopologyByExample
