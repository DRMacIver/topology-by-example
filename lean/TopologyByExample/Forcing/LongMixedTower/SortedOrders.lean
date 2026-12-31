/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.EfimovSpace.Iteration
public import TopologyByExample.Forcing.LongMixedTower.WideMixed
public import TopologyByExample.Forcing.Sorted.TreeWitness
import TopologyByExample.Forcing.IndependentSplitting.Ideals
import TopologyByExample.Forcing.Iteration.FiniteSupport.BoundedCCC
import TopologyByExample.Forcing.Sorted.Encoding

/-!
# Sorted orders in a wide mixed iteration

Accept an order on `ω₁` only when it admits a sorting. A generic for the order extended
to `ω₂` can be projected to the original set of labels. The extension thus has a sorted
presentation, and countable traces on the original order suffice for preservation of covers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel HechlerSouslin IndependentSplitting Sorted

/-- Require a sorting witness for orders and use the avoiding order also for empty proposals. -/
@[expose] def Admission.sorted : Admission.{u} where
  hechler := false
  accepts N t o R := SomeSet AdmitsSort N (FSBook.env R o t)
  formula := pureFormula_admitsSort.ex
  admissible := fun ⟨_, _, h⟩ ↦ h.1
  witness := by
    intro N _ t R h
    have ha : Admissible N t (aleph1In N) R := by
      obtain ⟨_, _, h⟩ := h
      exact h.1
    obtain ⟨C, Cl, Bd, hs⟩ := isSorted_of_withSort (withSort_of_admitsSort h)
    obtain ⟨Y, hY, hYs, hc⟩ := hs.exists_sortCode
    have hcode : AdmitsSort N (envCons Y (FSBook.env R (aleph1In N) t)) :=
      ⟨ha, _, omega_mem_aleph1In, rfl, ∅, ZFSet.omega_zero, rfl, hc⟩
    exact ⟨Y, hY, hYs, fun _ hs hYK ↦ ⟨Y, hYK, hcode.anti hs⟩⟩

namespace LongMixedTower

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
  {W O R : ZFSet.{u}} {H : Set ZFSet.{u}}

/-- The graph of the retraction of the wide set of labels onto the smaller one. -/
theorem exists_retraction (hW : W ∈ N) (hO : O ∈ N) :
    ∃ c ∈ N, ∀ ξ ∈ W, ∀ i ∈ O, ZFSet.pair ξ i ∈ c ↔ i = ret O ξ := by
  have h0 := empty_mem N
  refine ⟨ZFSet.pairSep (fun ξ i ↦ i = ξ ∨ (ξ ∉ O ∧ i = ∅)) W O,
    pairSep_mem (by tvdef) hW hO, fun ξ hξ i hi ↦ pair_mem_pairSep.trans ?_⟩
  by_cases h : ξ ∈ O
  · simp [hξ, hi, h, ret_of_mem h]
  · simp only [hξ, hi, true_and, h, not_false_eq_true, ret, ite_eq_right]
    exact or_iff_right fun he ↦ h (he ▸ hi)

/-- Projection to the unpadded order gives a generic filter for the same extension. -/
theorem unpad (hO : O ∈ N) (h0 : ∅ ∈ O) (hOW : O ⊆ W) (hR : R ∈ N)
    (hX : IsGenExt N N' W (pad O R W) H) (hH : ∃ X ∈ N', ∀ p, p ∈ X ↔ p ∈ H) :
    ∃ H', IsGenExt N N' O R H' ∧ ∃ X ∈ N', ∀ p, p ∈ X ↔ p ∈ H' := by
  obtain ⟨c, hc, hm⟩ := exists_retraction hX.P_mem hO
  refine ⟨_, hX.of_copy hO hR hc
    (fun ξ hξ ↦ ⟨_, ret_mem h0, (hm _ hξ _ (ret_mem h0)).mpr rfl⟩)
    (fun q hq ↦ ⟨q, hOW hq, (hm _ (hOW hq) _ hq).mpr (ret_of_mem hq).symm⟩)
    (fun ξ hξ η hη p hp q hq h1 h2 ↦ ?_), ?_⟩
  · rw [(hm _ hξ _ hp).mp h1, (hm _ hη _ hq).mp h2, pair_mem_pad h0,
      and_iff_right hξ, and_iff_right hη]
  · obtain ⟨X, hX', hXm⟩ := hH
    have hc' := hX.subset_model hc
    exact ⟨ZFSet.sep (fun q ↦ ∃ ξ ∈ X, ZFSet.pair ξ q ∈ c) O,
      sep_mem_of_definable (by tvdef) (hX.subset_model hO), fun p ↦ ZFSet.mem_sep.trans
        (and_congr_right fun _ ↦ exists_congr fun ξ ↦ and_congr_left fun _ ↦ hXm ξ)⟩

/-- A countably traced preorder on the countable ordinals preserves column covers. -/
theorem columns_of_traces (hX : IsGenExt N N' (aleph1In N) R H)
    (hR : R ⊆ ZFSet.prod (aleph1In N) (aleph1In N))
    (hb : BoundedPreorder N (aleph1In N) R) (ht : CountableTraces (aleph1In N) R) :
    PreservesColumns N N' := by
  let Q : ForcingPoset N := ⟨_, R, ∅, aleph1In_mem, hX.R_mem, empty_mem _,
    omega_subset_aleph1In ZFSet.omega_zero, hR, hb.refl, fun _ _ _ h h' ↦
      let ⟨ha, hb'⟩ := ZFSet.pair_mem_prod.mp (hR h)
      hb.trans _ ha _ hb' _ (ZFSet.pair_mem_prod.mp (hR h')).2 h h', hb.top⟩
  have hQ : HasCCC N Q := fun A hA h ↦ hb.relCCC A hA h.1 h.2
  refine HasOrdinalTraceCovers.preservesColumns ?_ hX.subset_model hX.aleph1_eq
  intro α hα x hx
  obtain ⟨Y, hY, hmono, hm⟩ := hX.table x hx
  exact hQ.exists_trace_cover rfl ht hX.subset hX.directed hX.meets (trans aleph1In_mem hα)
    (isCountableIn_of_mem_aleph1In hα) hY hmono fun i hi ↦ hm i (mem_aleph1_trans hi hα)

/-- At every stage we get both a sorted presentation and preservation of the old column covers. -/
theorem step_of_sorted {B t S : ZFSet.{u}} (hs : Mixed N (aleph1In N) B t S W R .sorted)
    (hB : B ∈ N) (hS : S ∈ N) (hSs : S ⊆ ZFSet.prod (aleph1In N) (aleph1In N))
    (hW : aleph1In N ⊆ W) (hX : IsGenExt N N' W R H)
    (hH : ∃ X ∈ N', ∀ p, p ∈ X ↔ p ∈ H) :
    (∃ P L H', IsGenExt N N' P L H' ∧ (∃ X ∈ N', ∀ p, p ∈ X ↔ p ∈ H') ∧
      ∃ C Cl Bd, IsSorted N P L C Cl Bd) ∧ PreservesColumns N N' := by
  rcases hs with ⟨h, -⟩ | ⟨-, hsort, rfl⟩ | ⟨-, -, e, he, hc⟩
  · exact False.elim h
  · have ha := Admission.sorted.admissible hsort
    obtain ⟨K, hK, hK'⟩ := unpad aleph1In_mem (omega_subset_aleph1In ZFSet.omega_zero)
      hW hS hX hH
    exact ⟨⟨_, _, K, hK, hK', isSorted_of_withSort (withSort_of_admitsSort hsort)⟩,
      columns_of_traces hK hSs ha.toBoundedPreorder ha.traces⟩
  · have hF := isAssignments_small (proposalRows_mem hB hS) hS
    obtain ⟨c, hc', ht, hl⟩ := (hc.isCentring hF.mem Avoid.empty_small
      (fun _ h _ h' ↦ Avoid.union_small h h') hX.P_mem he).exists_map hX.P_mem
    obtain ⟨K, hK, hK'⟩ := hX.laver_copy hH hF hc he
    exact ⟨⟨_, _, _, hX, hH, exists_isSorted_of_linked hc' ht hl⟩,
      preservesColumns_laver hF hK hK'⟩

end LongMixedTower

end TopologyByExample.Forcing
