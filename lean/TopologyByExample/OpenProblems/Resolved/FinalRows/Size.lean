/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.Parts
public import TopologyByExample.Forcing.Combinatorics.AxiomsCardinal
import TopologyByExample.Forcing.Cardinals.CountablePowers

/-!
# Size of the matrix forcing

Under CH, the bound by the second uncountable cardinal is stable under
products and countable subsets. Apply this first to finite patterns,
then to lists and promises, and finally to the two parts of a condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FinalRows

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {Y F B F' B' L r x p q : ZFSet.{u}} {hy : Y ∈ V}

/-- An internal set of cardinality at most the second uncountable cardinal. -/
def Bounded (V : Set ZFSet.{u}) [TransitiveModel V] (A : ZFSet.{u}) : Prop :=
  A ∈ V ∧ HasInjectionIn V A (aleph2In V)

namespace Bounded

variable {A C : ZFSet.{u}}

theorem prod (ha : Bounded V A) (hc : Bounded V C) : Bounded V (ZFSet.prod A C) :=
  ⟨prod_mem ha.1 hc.1, size_product 2 ha.1 hc.1 ha.2 hc.2⟩

theorem cnt (ha : Bounded V A) (h : CHIn V) : Bounded V (cntSubsetsIn V A) :=
  ⟨cntSubsetsIn_mem ha.1, size_countable_subsets 1 h ha.1 ha.2⟩

theorem subset (ha : Bounded V A) (hc : C ∈ V) (hs : C ⊆ A) : Bounded V C :=
  ⟨hc, hasInjectionIn_trans hc ha.1 aleph2In_mem (hasInjectionIn_of_subset hc hs) ha.2⟩

theorem omega : Bounded V ZFSet.omega :=
  ⟨omega_mem, hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 2)⟩

theorem rows : Bounded V (aleph1In V) :=
  ⟨aleph1In_mem, hasInjectionIn_of_subset aleph1In_mem
    (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)⟩

theorem bits : Bounded V (zfNat 2) :=
  omega.subset two_mem (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2))

theorem finite_patterns (hy : Bounded V Y) : Bounded V (patterns V Y) :=
  ⟨patterns_mem hy.1, hasInjectionIn_finPartialFunsIn hy.1 two_mem aleph2In_mem
    isCardinalIn_aleph2In (omega_subset_alephNatIn 2) hy.2 bits.2⟩

theorem tests (hy : Bounded V Y) (h : CHIn V) : Bounded V (lists V (patterns V Y)) :=
  ((omega.prod hy.finite_patterns).cnt h).subset (lists_mem (patterns_mem hy.1))
    ZFSet.sep_subset

theorem requirements (hy : Bounded V Y) (h : CHIn V) : Bounded V (promises V Y) :=
  (rows.cnt h).prod ((hy.tests h).cnt h)

theorem conditions_bound (hy : Bounded V Y) (h : CHIn V) : Bounded V (conditions V Y) := by
  refine ((((rows.prod hy).prod bits).cnt h).prod ((hy.requirements h).cnt h)).subset
    (conditions_mem hy.1) ?_
  intro p hp
  have hm : p ∈ (order hy.1).P := hp
  have hg := good hm
  rw [← pair_eq hm, ZFSet.pair_mem_prod]
  exact ⟨(mem_cntSubsetsIn (prod_mem (prod_mem aleph1In_mem hy.1) two_mem)).mpr
    ⟨hg.fm, hg.sub, hg.countable⟩, (mem_cntSubsetsIn (promises_mem hy.1)).mpr
      ⟨hg.bm, hg.bp, hg.bc⟩⟩

end Bounded

theorem size_of_ch (h : CHIn V) :
    HasInjectionIn V (order (prod_mem (aleph2In_mem (M := V)) omega_mem)).P (aleph2In V) := by
  have hk : Bounded V (aleph2In V) := ⟨aleph2In_mem, hasInjectionIn_refl aleph2In_mem⟩
  exact ((hk.prod Bounded.omega).conditions_bound h).2

theorem size (h : GCHIn V) :
    HasInjectionIn V (order (prod_mem (aleph2In_mem (M := V)) omega_mem)).P (aleph2In V) :=
  size_of_ch (gchIn_implies_chIn h)

end TopologyByExample.Forcing.FinalRows
