/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NarrowColumns.Shadows
public import TopologyByExample.Forcing.NarrowColumns.Tree

/-!
# Reflection criterion for splitting columns

A free filter and a dense family are tested by the reals of an intermediate
model if their restrictions belong to that model, the latter remains dense,
the tower number is large there, and pairs of reals are obtained by ccc
forcing with few traces. The criterion also gives splitting columns after
forcing with a Souslin tree. The large tower number is needed only in the
intermediate model, before forcing with the tree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingColumns

open TransitiveModel

variable {W : CTM.{u}}

/-- The reals of a model form a test family if the filter and dense family
reflect to it and every pair of reals is added by an order with few traces. -/
theorem testsIn_of_reflection {N : CTM.{u}} (hNW : N.carrier ⊆ W.carrier)
    (ht : ¬ TowerNumberEqAleph1In N.carrier) {F K F' K' : ZFSet.{u}} (hF : F ∈ W.carrier)
    (hf : FreeFilterIn W.carrier F) (hF' : F' ∈ N.carrier)
    (htrace : ∀ x, x ∈ F' ↔ x ∈ F ∧ x ∈ N.carrier)
    (hK' : K' ∈ N.carrier) (hsub : K' ⊆ K) (hd : DenseFamilyIn N.carrier K')
    (hreal : ∀ A ∈ powersetIn W.carrier ZFSet.omega, ∀ B ∈ powersetIn W.carrier ZFSet.omega,
      ∃ (Q : ForcingPoset N.carrier) (H : Set ZFSet.{u}) (hH : IsGeneric Q H),
        HasCCC N.carrier Q ∧ FewTraces N.carrier Q ∧
        A ∈ (N.extend Q hH).carrier ∧ B ∈ (N.extend Q hH).carrier) :
    TestsIn W.carrier F K (powersetIn N.carrier ZFSet.omega) := by
  intro A hA B hB hBw hBC
  obtain ⟨Q, H, hH, hcc, htr, hAQ, hBQ⟩ := hreal A
    ((mem_powersetIn omega_mem).mpr ⟨trans hF hA, hf.sub hA⟩) B
    ((mem_powersetIn omega_mem).mpr ⟨hB, hBw⟩)
  obtain ⟨T, hT, h⟩ := htr.exists_meetsBoth hcc hH ht hF' (hf.trace hF hNW htrace) hd hK'
    hAQ (hf.sub hA)
    (fun E hE hEw hAE ↦ (htrace _).mpr ⟨hf.superset hA (hNW hE) hEw hAE, hE⟩)
    hBQ hBw (fun E hE hEw hBE ↦ (htrace _).mpr
      ⟨hBC E ((mem_powersetIn omega_mem).mpr ⟨hE, hEw⟩) hBE, hE⟩)
  exact ⟨T, hsub hT, h⟩

/-- Reflection to models with at most `ℵ₂` reals, large tower number and
extensions by orders with few traces. -/
@[expose] def ReflectsTests (W : CTM.{u}) : Prop :=
  ∀ F ∈ W.carrier, ∀ K ∈ W.carrier, FreeFilterIn W.carrier F →
    K ⊆ powersetIn W.carrier ZFSet.omega → DenseFamilyIn W.carrier K →
    ∃ N : CTM.{u}, N.carrier ⊆ W.carrier ∧ ¬ TowerNumberEqAleph1In N.carrier ∧
      HasInjectionIn W.carrier (powersetIn N.carrier ZFSet.omega) (aleph2In W.carrier) ∧
      (∃ F' ∈ N.carrier, ∀ x, x ∈ F' ↔ x ∈ F ∧ x ∈ N.carrier) ∧
      (∃ K' ∈ N.carrier, K' ⊆ K ∧ DenseFamilyIn N.carrier K') ∧
      ∀ A ∈ powersetIn W.carrier ZFSet.omega, ∀ B ∈ powersetIn W.carrier ZFSet.omega,
        ∃ (Q : ForcingPoset N.carrier) (H : Set ZFSet.{u}) (hH : IsGeneric Q H),
          HasCCC N.carrier Q ∧ FewTraces N.carrier Q ∧
          A ∈ (N.extend Q hH).carrier ∧ B ∈ (N.extend Q hH).carrier

/-- Reflection supplies a family of at most `ℵ₂` tests. -/
theorem ReflectsTests.boundedTestsIn (h : ReflectsTests W) :
    BoundedTestsIn W.carrier (aleph2In W.carrier) := by
  intro F hF K hK hf hk hd
  obtain ⟨N, hNW, ht, hs, ⟨F', hF', htrace⟩, ⟨K', hK', hsub, hd'⟩, hreal⟩ :=
    h F hF K hK hf hk hd
  refine ⟨_, hNW (powersetIn_mem omega_mem), fun x hx ↦ ?_, hs,
    testsIn_of_reflection hNW ht hF hf hF' htrace hK' hsub hd' hreal⟩
  obtain ⟨hx, hxw⟩ := (mem_powersetIn omega_mem).mp hx
  exact (mem_powersetIn omega_mem).mpr ⟨hNW hx, hxw⟩

/-- Reflection and the cardinal hypotheses suffice for splitting columns. -/
theorem ReflectsTests.splittingColumnsIn (h : ReflectsTests W)
    (hc : ContinuumEqAleph3In W.carrier) (hp : PowerAleph2LeContinuumIn W.carrier) :
    SplittingColumnsIn W.carrier :=
  h.boundedTestsIn.splittingColumnsIn aleph2In_mem hc.1 hc.2 hp

/-- The same hypotheses before the last tree suffice for splitting columns afterwards. -/
theorem ReflectsTests.souslin (h : ReflectsTests W)
    (hc : ContinuumEqAleph3In W.carrier) (hp : PowerAleph2LeContinuumIn W.carrier)
    {S : ZFSet.{u}} (hS : S ∈ W.carrier) (hT : IsBinarySouslinTreeIn W.carrier S)
    {G : Set ZFSet.{u}} (hG : IsGeneric (b3SouslinTreePoset S hS hT) G) :
    SplittingColumnsIn (W.extend (b3SouslinTreePoset S hS hT) hG).carrier :=
  splittingColumnsIn_souslin_aleph3 h.boundedTestsIn hc hp hS hT hG

end TopologyByExample.Forcing.SplittingColumns

assert_standard_axioms TopologyByExample.Forcing.SplittingColumns.ReflectsTests.souslin
