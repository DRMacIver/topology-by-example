/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Brouwer
import TopologyByExample.OpenProblems.Resolved.Helpers.DimensionGap
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.OpenProblems.Resolved.Basic
import TopologyByExample.OpenProblems.Resolved.ThinCuts
import Mathlib.Tactic

/-!
# The Dimensionsgrad of the square

A closed set which meets all continua between two disjoint closed subsets of the square is a
partition between them. So the Dimensionsgrad of the square is not one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology unitInterval

namespace TopologyByExample.OpenProblems.Resolved.Brouwer

open ClosedUnions Solutions.TbeOp1242

theorem not_dg_two_square : ¬Dg 2 (univ : Set (I × I)) := by
  intro h
  rw [dg_two_iff] at h
  have h1 : Cut 2 (univ : Set (I × I)) := by
    intro A B hA hB hAB
    obtain ⟨C, hC, hCA, hCB, hC1, hcut⟩ := h A B hA hB hAB
    let W : Set (I × I) := {p | ∃ K, IsCompact K ∧ IsPreconnected K ∧ Disjoint K C ∧
      (K ∩ A).Nonempty ∧ p ∈ K}
    have hWC : Disjoint W C := disjoint_left.2 fun p ⟨K, _, _, hK, _, hp⟩ hpC ↦
      hK.le_bot ⟨hp, hpC⟩
    have hAW : A ⊆ W := fun p hp ↦ ⟨{p}, isCompact_singleton, isPreconnected_singleton,
      disjoint_singleton_left.2 fun h' ↦ hCA.le_bot ⟨h', hp⟩, ⟨p, rfl, hp⟩, rfl⟩
    have hWB : Disjoint W B := disjoint_left.2 fun p ⟨K, hK, hKp, hKC, hKA, hp⟩ hpB ↦ by
      obtain ⟨x, hx, hxC⟩ := hcut K hK hKp hKA ⟨p, hp, hpB⟩
      exact hKC.le_bot ⟨hx, hxC⟩
    have hloc (p : I × I) (hp : p ∉ C) : ∃ S ∈ 𝓝 p, IsCompact S ∧ IsPreconnected S ∧
        Disjoint S C := by
      obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1 (hC.isOpen_compl.mem_nhds hp)
      obtain ⟨a, b, -, h2, h3⟩ := exists_Icc_mem_subset_of_mem_nhds hu
      obtain ⟨c, d, -, h4, h5⟩ := exists_Icc_mem_subset_of_mem_nhds hv
      refine ⟨Icc a b ×ˢ Icc c d, prod_mem_nhds h2 h4, isCompact_Icc.prod isCompact_Icc,
        isPreconnected_Icc.prod isPreconnected_Icc, disjoint_left.2 fun x hx hxC ↦ ?_⟩
      exact huv ⟨h3 hx.1, h5 hx.2⟩ hxC
    have step {p p' : I × I} {S : Set (I × I)} (hS : IsCompact S) (hSp : IsPreconnected S)
        (hSC : Disjoint S C) (hp : p ∈ S) (hp' : p' ∈ S) (hW : p ∈ W) : p' ∈ W := by
      obtain ⟨K, hK, hKp, hKC, ⟨x, hx, hxA⟩, hpK⟩ := hW
      exact ⟨K ∪ S, hK.union hS, hKp.union _ hpK hp hSp, hKC.union_left hSC, ⟨x, .inl hx, hxA⟩,
        .inr hp'⟩
    have hWo : IsOpen W := isOpen_iff_mem_nhds.2 fun p hp ↦ by
      obtain ⟨S, hS, h2, h3, h4⟩ := hloc p fun h' ↦ hWC.le_bot ⟨hp, h'⟩
      filter_upwards [hS] with x hx
      exact step h2 h3 h4 (mem_of_mem_nhds hS) hx hp
    have hVo : IsOpen (W ∪ C)ᶜ := isOpen_iff_mem_nhds.2 fun p hp ↦ by
      obtain ⟨S, hS, h2, h3, h4⟩ := hloc p fun h' ↦ hp (.inr h')
      filter_upwards [hS] with x hx
      rintro (hxW | hxC)
      · exact hp (.inl (step h2 h3 h4 hx (mem_of_mem_nhds hS) hxW))
      · exact h4.le_bot ⟨hx, hxC⟩
    refine ⟨W ∪ C, Wᶜ, isOpen_compl_iff.1 hVo, hWo.isClosed_compl, fun p _ ↦ ?_,
      hWB.union_left hCB, disjoint_left.2 fun p hp hpA ↦ hp (hAW hpA), hC1.mono ?_⟩
    · exact (em (p ∈ W)).imp .inl id
    · rintro p ⟨-, hp | hp, hp'⟩
      · exact (hp' hp).elim
      · exact hp
  have h2 : LargeInductiveDimLe 1 (I × I) :=
    (largeInductiveDimLe_congr (Homeomorph.Set.univ _)).1 ((cut_succ_iff isClosed_univ).1 h1)
  refine DimBasic.not_coveringDimLe_one_of_square (f := fun p : Fin 2 → I ↦ (p 0, p 1))
    (by fun_prop) (fun p p' hp ↦ ?_) (DimensionGap.coveringDimLe_of_largeInductiveDimLe h2)
  funext i
  fin_cases i
  · exact (Prod.ext_iff.1 hp).1
  · exact (Prod.ext_iff.1 hp).2

end TopologyByExample.OpenProblems.Resolved.Brouwer
