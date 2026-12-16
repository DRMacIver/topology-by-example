/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOneOmegaTwoPSpace
public import TopologyByExample.Spaces.FiniteSupportScott
import all TopologyByExample.Spaces.FiniteSupportScott
public import TopologyByExample.Theorems.RadialMore
import all TopologyByExample.Theorems.RadialMore

/-!
# Pseudoradiality tests on two spaces with exceptional points

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

open RadialMore

/-- If at most one point is nonisolated, pseudoradiality implies radiality. -/
theorem radial_of_single_exception {X : Type*} [TopologicalSpace X]
    (p : X) (ho : ∀ x, x ≠ p → IsOpen ({x} : Set X)) (h : Pseudo X) : RadialSpace X := by
  classical
  constructor
  intro A x hx
  by_contra hn
  have hxa : x ∉ A := by
    intro hm
    let S : Set X := {x}
    have : Nonempty S := ⟨⟨x, rfl⟩⟩
    let : LinearOrder S := linearOrderOfSTO WellOrderingRel
    have : WellFoundedLT S := IsWellOrder.wf (r := WellOrderingRel)
    refine hn ⟨S, inferInstance, inferInstance, inferInstance, singleton_subset_iff.mpr hm, ?_⟩
    exact tendsto_const_nhds.congr (fun i ↦ (show i.val = x from i.property).symm)
  have hxp : x = p := by
    by_contra hx'
    obtain ⟨y, he, hy⟩ := mem_closure_iff.mp hx _ (ho _ hx') rfl
    exact hxa ((show y = x from he) ▸ hy)
  subst p
  refine hxa (closure_minimal Subset.rfl (h.out A ?_) hx)
  intro S _ _ _ hs y ht
  by_cases hy : y = x
  · subst y
    exact (hn ⟨S, inferInstance, inferInstance, inferInstance, hs, ht⟩).elim
  obtain ⟨i, hi⟩ := (ht.eventually ((ho _ hy).eventually_mem rfl)).exists
  exact (show (i : X) = y from hi) ▸ hs i.property

namespace OmegaOneOmegaTwoPSpace

/-- The two-cardinal P-space has no other nonisolated point that could detect nonclosedness. -/
theorem not_pseudo : ¬Pseudo OmegaOneOmegaTwoPSpace := by
  apply mt (radial_of_single_exception pt _) not_radialSpace
  rintro (_ | ⟨a, b⟩) h
  · exact (h rfl).elim
  exact (isClopen_pair_singleton a b).isOpen

end OmegaOneOmegaTwoPSpace

namespace FiniteSupportScott

open Space

/-- The finite supports are radially closed although the full point lies in their closure. -/
theorem not_pseudo : ¬Pseudo Space := by
  intro h
  have hc : ChainClosed (range fin) := by
    intro S _ _ _ hs x ht
    cases x with
    | fin F => exact mem_range_self _
    | miss r =>
      obtain ⟨s, he⟩ := (ht.eventually ((open_miss r).eventually_mem rfl)).exists
      obtain ⟨F, hf⟩ := hs s.property
      exact Space.noConfusion (hf.trans (show s.val = miss r from he))
    | full =>
      have all (r : ℝ) : ∃ i : S, ∀ j ≥ i, r ∈ support (j : Space) :=
        eventually_atTop.mp (ht.eventually ((coordinate r).eventually_mem (mem_univ r)))
      choose i hi using all
      have count : (⋃ n : ℕ, support (i n).val).Countable := by
        apply countable_iUnion
        intro n
        obtain ⟨F, he⟩ := hs (i n).property
        rw [← he]
        exact F.countable_toSet
      obtain ⟨r, _, hr⟩ := not_subset.mp (fun hsub ↦ not_countable_univ (count.mono hsub))
      obtain ⟨F, he⟩ := hs (i r).property
      exfalso
      apply infinite_range_of_injective (Nat.cast_injective (R := ℝ))
      apply F.finite_toSet.subset
      rintro _ ⟨n, rfl⟩
      have hle : i n ≤ i r := le_of_not_ge fun hge ↦ hr (mem_iUnion.mpr ⟨n, hi r _ hge⟩)
      have hn := hi n _ hle
      rw [← he] at hn
      exact hn
  obtain ⟨F, hn⟩ := (op.mp (h.out _ hc).isOpen_compl).2 (by simp)
  exact hn (mem_range_self _)

end FiniteSupportScott

end TopologyByExample
