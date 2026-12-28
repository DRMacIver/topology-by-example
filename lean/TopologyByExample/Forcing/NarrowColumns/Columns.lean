/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Small
public import TopologyByExample.Forcing.NarrowColumns.Codes
public import TopologyByExample.Forcing.NarrowColumns.Stage
public import TopologyByExample.Forcing.NarrowColumns.Witness

/-!
# Splitting columns in the narrow iteration

At a stage closed under the choice of pseudointersections for coded families,
every pair of names is tested by a single real from that stage. Under `2^ℵ₁ ≤ ℵ₂` this
gives at most `ℵ₂` tests for each filter and dense family. The same bound
survives a final Souslin tree forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace SplittingColumns

/-- Simultaneous refinements are enough. The filter itself need not be present
at the stage where the tests live. -/
theorem testsIn_of_refinements {N W : CTM.{u}} (hNW : N.carrier ⊆ W.carrier)
    {F K : ZFSet.{u}} (hF : F ∈ W.carrier) (hf : FreeFilterIn W.carrier F)
    (href : ∀ D ∈ N.carrier, HasInjectionIn N.carrier D (aleph1In N.carrier) →
      ∃ T ∈ N.carrier, T ∈ K ∧ IsInfiniteSubOmega T ∧
        ∀ E ∈ D, E ∈ F → AlmostSubset T E)
    {Q : ForcingPoset N.carrier} {H : Set ZFSet.{u}} (hH : IsGeneric Q H)
    (hcc : HasCCC N.carrier Q) (ht : FewTraces N.carrier Q)
    (hsub : W.carrier ⊆ (N.extend _ hH).carrier) :
    TestsIn W.carrier F K (powersetIn N.carrier ZFSet.omega) := by
  intro A hA B hB hBw hBC
  have hR := powersetIn_mem (M := N.carrier) omega_mem
  obtain ⟨D, hD, hDR, hDc, hDA⟩ :=
    ht.exists_tests hcc hH hR (hsub (trans hF hA)) (hf.sub hA)
      fun _ hx hxs _ ↦ (mem_powersetIn omega_mem).mpr ⟨hx, hxs⟩
  obtain ⟨E, hE, hER, hEc, hEB⟩ := ht.exists_tests hcc hH hR (hsub hB) hBw
    fun _ hx hxs _ ↦ (mem_powersetIn omega_mem).mpr ⟨hx, hxs⟩
  obtain ⟨T, hTN, hT, hTi, hTD⟩ := href _ (union_mem hD hE)
    (hasInjectionIn_union_aleph1 hD hE hDc hEc)
  refine ⟨T, hT, hDA T hTN hTi (fun x hx hAx ↦ ?_), hEB T hTN hTi (fun x hx hBx ↦ ?_)⟩
  · exact hTD _ (ZFSet.mem_union.mpr (.inl hx))
      (hf.superset hA (hNW (trans hD hx)) ((mem_powersetIn omega_mem).mp (hDR hx)).2 hAx)
  · exact hTD _ (ZFSet.mem_union.mpr (.inr hx)) (hBC x (hER hx) hBx)

end SplittingColumns

namespace FSFrame

open _root_.TopologyByExample.Forcing.SplittingColumns

variable {M : CTM.{u}} (I : FSFrame M.carrier) {book : ZFSet.{u}}
  (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book)
  {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G)

/-- Every free filter and dense family admits at most `ℵ₂` tests in a ccc
iteration of length `ω₃` with iterands on `ω₁`, if the tower number is large. -/
theorem boundedTestsIn (hW : I.W = aleph1In M.carrier)
    (hL : I.L = aleph3In M.carrier)
    (hg : HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier))
    (hcc : ∀ α, ∀ hα : α ∈ insert I.L I.L, HasCCC M.carrier (I.poset book hb hbf α hα))
    (ht : ¬ TowerNumberEqAleph1In (M.extend _ hG).carrier) :
    BoundedTestsIn (M.extend _ hG).carrier (aleph2In (M.extend _ hG).carrier) := by
  intro F hF K hK hf _ hd
  let W := M.extend _ hG
  have hMW : M.carrier ⊆ W.carrier := subset_genericExtension _ hG.one_mem
  have hc := hcc _ (ZFSet.mem_insert I.L I.L)
  have h1 := aleph1In_mem (M := M.carrier)
  have h1W := ccc_aleph1In_eq M _ hc hG
  obtain ⟨j, hj, hji⟩ :=
    hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In
  have hex (x) (hx : x ∈ powersetIn W.carrier (aleph1In M.carrier)) :
      ∃ T ∈ powersetIn W.carrier (aleph1In M.carrier), Refines (aleph1In W.carrier) F K j x T := by
    obtain ⟨T, hT⟩ := exists_refines hF hf hd ht (hMW hj) ((mem_powersetIn (hMW h1)).mp hx).1
    exact ⟨T, (mem_powersetIn (hMW h1)).mpr ⟨trans hK hT.1,
      fun _ hn ↦ omega_subset_aleph1In (hT.2.1.1 hn)⟩, hT⟩
  obtain ⟨α, hα, hchoice⟩ := I.exists_reflecting_stage hb hbf hG hW hL hg hcc
    (definable_refines hF hK (hMW hj)) hex
  have hJ := I.isGeneric_stage hb hbf hα hG
  let N := M.extend _ hJ
  have hMN : M.carrier ⊆ N.carrier := subset_genericExtension _ hJ.one_mem
  have hNW := I.stage_subset_final hb hbf hα hG
  have hcα := hcc _ (ZFSet.mem_insert_of_mem I.L hα)
  have h1N := ccc_aleph1In_eq M _ hcα hJ
  obtain ⟨Q, H, hH, hccc, htr, hsub⟩ := I.exists_stage_quotient hb hbf hG hW hcc hα
  refine ⟨_, hNW (powersetIn_mem omega_mem), fun x hx ↦ ?_, ?_,
    testsIn_of_refinements hNW hF hf ?_ hH hccc htr hsub⟩
  · obtain ⟨hxN, hxs⟩ := (mem_powersetIn omega_mem).mp hx
    exact (mem_powersetIn omega_mem).mpr ⟨hNW hxN, hxs⟩
  · rw [ccc_aleph2In_eq M _ hc hG]
    refine hasInjectionIn_trans (hNW (powersetIn_mem omega_mem)) (hNW (powersetIn_mem (hMN h1)))
      (hMW aleph2In_mem) ?_ ?_
    · exact hasInjectionIn_of_subset (hNW (powersetIn_mem omega_mem)) fun x hx ↦ by
        obtain ⟨hxm, hxs⟩ := (mem_powersetIn omega_mem).mp hx
        exact (mem_powersetIn (hMN h1)).mpr ⟨hxm, fun _ hn ↦ omega_subset_aleph1In (hxs hn)⟩
    obtain ⟨f, hfm, hfi⟩ := stage_power_le_aleph2 hW hL hg hα hcα hJ
    exact ⟨f, hNW hfm, hfi⟩
  · intro D hD hi
    have hjiN : IsInjection (ZFSet.prod (aleph1In N.carrier) (aleph1In N.carrier))
        (aleph1In N.carrier) j := by rw [h1N]; exact hji
    obtain ⟨x, hx, hxs, hrows⟩ := exists_rows (hMN hj) hjiN hD hi
    rw [h1N] at hxs hrows
    obtain ⟨T, hTN, hT, hTi, hTE⟩ := hchoice x ((mem_powersetIn (hMN h1)).mpr ⟨hx, hxs⟩)
    refine ⟨T, ((mem_powersetIn (hMN h1)).mp hTN).1, hT, hTi, fun E hE hEF ↦ hTE E hEF ?_⟩
    rw [h1W]
    exact hrows E hE

end FSFrame

end TopologyByExample.Forcing

assert_standard_axioms TopologyByExample.Forcing.FSFrame.boundedTestsIn
