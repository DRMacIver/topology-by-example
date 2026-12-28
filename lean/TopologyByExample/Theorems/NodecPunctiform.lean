/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecFundamental
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Sober

/-!
# Compact connected subsets of quasi-sober R₀ nodec spaces

Each open hyperconnected subspace is closed and indiscrete.
A compact set avoiding all these subspaces consists of only
finitely many closed points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X] [QuasiSober X]

/-- In a quasi-sober R₀ nodec space a compact connected subset consists
of topologically indistinguishable points. -/
theorem compact_inseparable [R0Space X] (h : NodecSpace X) {K : Set X} (hk : IsCompact K)
    (hp : IsPreconnected K) {x y : X} (hx : x ∈ K) (hy : y ∈ K) : Inseparable x y := by
  by_cases ho : (K ∩ hyperconnectedPart X).Nonempty
  · obtain ⟨z, hz, V, hv, hzv, hi⟩ := ho
    have hir : IsIrreducible V := ⟨⟨z, hzv⟩, hi⟩
    have hs {u : X} (hu : u ∈ closure V) : Inseparable hir.genericPoint u :=
      (specializes_iff_mem_closure.mpr (hir.genericPoint_closure_eq.symm.subset hu)).inseparable
    have hc : IsClosed V := isClosed_of_closure_subset fun u hu ↦
      (inseparable_iff_forall_isOpen.mp ((hs (subset_closure hzv)).symm.trans (hs hu)) V hv).mp hzv
    have hsub := hp.subset_left_of_subset_union hv hc.isOpen_compl disjoint_compl_right
      (by simp) ⟨z, hz, hzv⟩
    exact (hs (subset_closure (hsub hx))).symm.trans (hs (subset_closure (hsub hy)))
  have hout : K ⊆ (hyperconnectedPart X)ᶜ := fun z hz hv ↦ ho ⟨z, hz, hv⟩
  have hf := (h.finite_outside_part hk).subset (show K ⊆ _ from fun z hz ↦ ⟨hz, hout hz⟩)
  have closed (D : Set X) (hd : D ⊆ K) : IsClosed D := by
    simpa using (hf.subset hd).isClosed_biUnion (f := fun z ↦ ({z} : Set X))
      fun _ hz ↦ h.singleton_closed (hout (hd hz))
  have hc := closed (K \ {x}) sdiff_subset
  suffices y = x by rw [this]
  by_contra hn
  obtain ⟨z, hz, hzx, hzy⟩ := hp _ _ (h.singleton_closed (hout hx)).isOpen_compl
    hc.isOpen_compl (fun z _ ↦ or_iff_not_imp_left.mpr fun h he ↦ h he.2)
    ⟨y, hy, hn⟩ ⟨x, hx, fun h ↦ h.2 rfl⟩
  exact hzy ⟨hz, hzx⟩

/-- Quasi-sober T₁ nodec spaces are punctiform. -/
theorem punctiform [T1Space X] (h : NodecSpace X) : PunctiformSpace X where
  out _ hk hp _ hx _ hy := (h.compact_inseparable hk hp hx hy).eq

/-- Fundamental groups of quasi-sober R₀ nodec spaces are finite,
indeed trivial. -/
theorem finite_pi1_of_quasiSober [R0Space X] (h : NodecSpace X) :
    FiniteFundamentalGroupSpace X := by
  refine ⟨fun x ↦ ?_⟩
  have h1 (a : FundamentalGroup X x) : a = 1 := by
    obtain ⟨p, hp⟩ := Path.Homotopic.Quotient.mk_surjective a.toPath
    apply CategoryTheory.End.ext
    refine hp.symm.trans (Path.Homotopic.Quotient.eq.mpr
      (h.parallel_in_part x p (Path.refl x) (fun t ↦ ?_) (fun _ ↦ mem_insert _ _)))
    refine or_iff_not_imp_right.mpr fun hn ↦ ?_
    have hi := h.compact_inseparable (isCompact_range p.continuous)
      (isPreconnected_range p.continuous) ⟨0, p.source⟩ (mem_range_self t)
    exact ((inseparable_iff_forall_isClosed.mp hi _ (h.singleton_closed hn)).mpr rfl :
      x = p t).symm
  have : Subsingleton (FundamentalGroup X x) := ⟨fun a b ↦ (h1 a).trans (h1 b).symm⟩
  infer_instance

end TopologyByExample.NodecSpace
