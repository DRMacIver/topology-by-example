/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.NowhereDenseRefinementProperties
public import TopologyByExample.Theorems.NodecCategory
import Mathlib.Tactic.TypeStar

/-!
# Category and Gδ sets in the α-topology

The refinement retains the Baire property and is almost P just when
the original topology is both Baire and almost P.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.NowhereDenseRefinement

variable {X : Type*} [TopologicalSpace X]

/-- A meagre set is still meagre, and conversely. -/
theorem meagre_iff {A : Set X} : IsMeagre (forget ⁻¹' A) ↔ IsMeagre A := by
  constructor
  · intro h
    obtain ⟨S, hn, hc, hs⟩ := isMeagre_iff_countable_union_isNowhereDense.mp h
    refine (isMeagre_biUnion hc (f := fun V ↦ forget.symm ⁻¹' V)
      (fun V hv ↦ ((nowhereDense_iff (A := forget.symm ⁻¹' V)).mp (hn V hv)).isMeagre)).mono ?_
    intro x hx
    obtain ⟨V, hv, hxv⟩ := mem_sUnion.mp (hs (a := forget.symm x) hx)
    exact mem_iUnion₂.mpr ⟨V, hv, hxv⟩
  intro h
  obtain ⟨S, hn, hc, hs⟩ := isMeagre_iff_countable_union_isNowhereDense.mp h
  refine (isMeagre_biUnion hc (f := fun V ↦ forget ⁻¹' V)
    (fun V hv ↦ (nowhereDense_iff.mpr (hn V hv)).isMeagre)).mono ?_
  intro x hx
  obtain ⟨V, hv, hxv⟩ := mem_sUnion.mp (hs hx)
  exact mem_iUnion₂.mpr ⟨V, hv, hxv⟩

/-- The second category property is unchanged. -/
theorem secondCategory_iff : (¬ IsMeagre (univ : Set (NowhereDenseRefinement X))) ↔
    ¬ IsMeagre (univ : Set X) :=
  not_congr (meagre_iff (A := univ))

/-- The Baire property is unchanged. -/
theorem baire_iff : BaireSpace (NowhereDenseRefinement X) ↔ BaireSpace X := by
  constructor
  · intro h
    refine ⟨fun F ho hd ↦ ?_⟩
    apply dense_iff.mp
    rw [preimage_iInter]
    exact dense_iInter_of_isOpen (fun n ↦ (ho n).preimage continuous_forget)
      (fun n ↦ dense_iff.mpr (hd n))
  intro h
  refine ⟨fun F ho hd ↦ ?_⟩
  let G n := interior (forget.symm ⁻¹' F n)
  have hg : Dense (⋂ n, G n) := dense_iInter_of_isOpen
    (fun _ ↦ isOpen_interior) fun n ↦ dense_interior (A := forget.symm ⁻¹' F n) (ho n) (hd n)
  refine (dense_iff.mpr hg).mono ?_
  intro x hx
  exact mem_iInter.mpr fun n ↦ interior_subset (s := forget.symm ⁻¹' F n)
    (mem_iInter.mp (show forget x ∈ ⋂ n, G n from hx) n)

/-- The Volterra property reflects to the original topology. -/
theorem volterra (h : VolterraSpace (NowhereDenseRefinement X)) : VolterraSpace X :=
  fun _ _ da ga db gb ↦ dense_iff.mp (h _ _ (dense_iff.mpr da)
    (ga.preimage continuous_forget) (dense_iff.mpr db) (gb.preimage continuous_forget))

/-- Weak Volterra after refinement is equivalent to second category or irresolvability. -/
theorem weaklyVolterra_iff : WeaklyVolterraSpace (NowhereDenseRefinement X) ↔
    ¬ IsMeagre (univ : Set X) ∨ ¬ ResolvableSpace X := by
  rw [nodec.weaklyVolterra_iff, secondCategory_iff, resolvable_iff]

/-- The refinement is almost P exactly when the original space is almost P and Baire. -/
theorem almostP_iff : AlmostPSpace (NowhereDenseRefinement X) ↔ AlmostPSpace X ∧ BaireSpace X := by
  constructor
  · intro h
    refine ⟨fun A ha hn ↦ ?_, baire_iff.mp (nodec.baire_of_almostP h)⟩
    have hi := h _ (ha.preimage continuous_forget) (hn.preimage forget.surjective)
    have ho := interior_nonempty isOpen_interior hi
    have hs : forget.symm ⁻¹' interior (forget ⁻¹' A) ⊆ A := preimage_mono interior_subset
    exact ho.mono (interior_mono hs)
  rintro ⟨hp, hb⟩ A ha hn
  obtain ⟨F, ho, rfl⟩ := ha.eq_iInter_nat
  choose U E hu he heq using fun n ↦
    (isOpen_iff_diff (A := forget.symm ⁻¹' F n)).mp (ho n)
  let D n := (closure (E n))ᶜ
  have hd : Dense (⋂ n, D n) := dense_iInter_of_isOpen
    (fun _ ↦ isClosed_closure.isOpen_compl)
    (fun n ↦ interior_eq_empty_iff_dense_compl.mp (he n))
  have hdi := hp.dense_interior (IsGδ.iInter_of_isOpen
    (fun _ ↦ isClosed_closure.isOpen_compl)) hd
  have hu' : (⋂ n, U n).Nonempty := by
    obtain ⟨x, hx⟩ := hn
    exact ⟨forget x, mem_iInter.mpr fun n ↦ ((heq n).le (mem_iInter.mp hx n)).1⟩
  obtain ⟨x, hx, hy⟩ := hdi.inter_open_nonempty _ isOpen_interior
    (hp _ (IsGδ.iInter_of_isOpen hu) hu')
  let V := interior (⋂ n, U n) ∩ interior (⋂ n, D n)
  have hs : forget ⁻¹' V ⊆ ⋂ n, F n := by
    intro y hy
    refine mem_iInter.mpr fun n ↦ (heq n).ge ?_
    exact ⟨mem_iInter.mp (interior_subset hy.1) n,
      fun h ↦ mem_iInter.mp (interior_subset hy.2) n (subset_closure h)⟩
  exact ⟨forget.symm x, interior_maximal hs
    ((isOpen_interior.inter isOpen_interior).preimage continuous_forget) ⟨hx, hy⟩⟩

end TopologyByExample.NowhereDenseRefinement
