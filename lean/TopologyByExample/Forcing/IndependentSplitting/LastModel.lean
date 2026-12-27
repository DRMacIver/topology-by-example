/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.IndependentSplitting.Claim
import TopologyByExample.Forcing.FSRandom.Cichon
import TopologyByExample.Forcing.ProperModels.LimitStages

/-!
# The independent splitting principle in the last model

Each subset of `ω₁` in the last model belongs to an earlier stage. A stationary set of the last
model is stationary in this stage, and a finite set which witnesses the covering property there is
a witness in the last model. So the independent splitting principle holds in the last model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel Forcing.Book CccPrecaliber

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N'] {e h A F : ZFSet.{u}}

/-- Finite witnesses of the covering property are witnesses in larger models. -/
theorem covering_up (hN : N ⊆ N') (hO : aleph1In N' = aleph1In N)
    (hF : F ∈ finSubsetsIn N (aleph1In N))
    (h1 : ∀ β ∈ aleph1In N, ∃ T ∈ finSubsetsIn N (aleph1In N), T ⊆ A ∧
      CoversBy (aleph1In N) e h F T β) :
    F ∈ finSubsetsIn N' (aleph1In N') ∧ ∀ β ∈ aleph1In N', ∃ T ∈ finSubsetsIn N' (aleph1In N'),
      T ⊆ A ∧ CoversBy (aleph1In N') e h F T β := by
  rw [hO]
  exact ⟨fin_up hN aleph1In_mem hF, fun β hβ ↦
    let ⟨T, hT, h2⟩ := h1 β hβ; ⟨T, fin_up hN aleph1In_mem hT, h2⟩⟩

variable {M : CTM.{u}} {S : Setup M} {B : Book M} {G : Set ZFSet.{u}}

/-- The stage `ω₂` is the extension by the whole filter. -/
theorem st_top (hG : IsGeneric (B.poset B.index_top) G) :
    M.extend _ (res_gen hG B.index_top) = M.extend _ hG := by
  have key (G' : Set ZFSet.{u}) (h : G' = G) (hG' : IsGeneric (B.poset B.index_top) G') :
      M.extend _ hG' = M.extend _ hG := by
    subst h
    rfl
  exact key _ (res_self B.index_top hG) _

/-- The members of a family of at most `ℵ₁` subsets of `ω₁` in the last model belong to one limit
stage before it. -/
theorem exists_limit_stage_subset (hG : IsGeneric (B.poset B.index_top) G) {X : ZFSet.{u}}
    (hX : X ∈ St hG B.index_top) (hXO : ∀ x ∈ X, x ⊆ aleph1In M.carrier)
    (hXi : HasInjectionIn (St hG B.index_top) X (aleph1In (St hG B.index_top))) :
    ∃ (a : ZFSet.{u}) (ha : a ∈ aleph2In M.carrier), IsLim a ∧
      ∀ x ∈ X, x ∈ St hG (B.index_lt ha) := by
  have hO := aleph1In_mem (M := M.carrier)
  have hOt := ground_subset hG B.index_top hO
  obtain ⟨b, hb, h⟩ := fsIter_aleph1_subset_stage M B.mem B.func hO (hasInjectionIn_refl hO)
    (res_gen hG B.index_top) hX (fun x hx ↦ (mem_powersetIn hOt).mpr ⟨trans hX hx, hXO x hx⟩) hXi
  obtain ⟨a, ha, hba, hl⟩ := ProperIteration.exists_limit_stage hb
  refine ⟨a, ha, hl.2.2, fun w hw ↦ st_mono hG (B.index_lt ha) (B.index_lt hb) hba ?_⟩
  have key (G' : Set ZFSet.{u}) (hG' : IsGeneric (B.poset (B.index_lt hb)) G')
      (he : G' = B.res G b) (h : w ∈ (M.extend _ hG').carrier) : w ∈ St hG (B.index_lt hb) := by
    subst he
    exact h
  exact key _ _ (res_res (B := B) (G := G) B.index_top (B.index_lt hb)
    (B.index_subset (B.index_lt hb))) (h w hw)

/-- Three subsets of `ω₁` in the last model belong to one limit stage before it. -/
theorem exists_limit_stage_mem (hG : IsGeneric (B.poset B.index_top) G) {x y z : ZFSet.{u}}
    (hx : x ∈ St hG B.index_top) (hy : y ∈ St hG B.index_top) (hz : z ∈ St hG B.index_top)
    (hxO : x ⊆ aleph1In M.carrier) (hyO : y ⊆ aleph1In M.carrier) (hzO : z ⊆ aleph1In M.carrier) :
    ∃ (a : ZFSet.{u}) (ha : a ∈ aleph2In M.carrier), IsLim a ∧ x ∈ St hG (B.index_lt ha) ∧
      y ∈ St hG (B.index_lt ha) ∧ z ∈ St hG (B.index_lt ha) := by
  let X : ZFSet.{u} := insert x (insert y {z})
  have hm {w : ZFSet.{u}} : w ∈ X ↔ w = x ∨ w = y ∨ w = z := by
    simp only [X, ZFSet.mem_insert_iff, ZFSet.mem_singleton]
  have hX : X ∈ St hG B.index_top := insert_mem hx (insert_mem hy (singleton_mem hz))
  have hXf : {w | w ∈ X}.Finite := (((Set.finite_singleton z).insert y).insert x).subset
    fun w hw ↦ hm.mp hw
  obtain ⟨a, ha, hl, h⟩ := exists_limit_stage_subset hG hX (fun w hw ↦ by
      rcases hm.mp hw with rfl | rfl | rfl
      exacts [hxO, hyO, hzO])
    (hasInjectionIn_trans hX omega_mem aleph1In_mem (isCountableIn_of_finite hX hXf)
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))
  exact ⟨a, ha, hl, h x (hm.mpr (.inl rfl)), h y (hm.mpr (.inr (.inl rfl))),
    h z (hm.mpr (.inr (.inr rfl)))⟩

/-- **The independent splitting principle holds in the last model of the iteration.** -/
theorem IsBook.independentSplittingIn (hB : IsBook S B) (hCH : CHIn M.carrier)
    (hdia : DiamondIn M.carrier) (hG : IsGeneric (B.poset B.index_top) G) :
    IndependentSplittingIn (M.extend _ hG).carrier := by
  rw [← st_top hG]
  have hN := ground_subset hG B.index_top
  have hO := aleph1_st hG B.index_top
  refine ⟨S.e, hN S.e_mem, hO.symm ▸ S.indexing, dataGraph M (St hG B.index_top) S.d S.c
    (gs (G := G) B.index_top), dataGraph_mem hN (gs_mem hG B.index_top) (hN S.blocks.mem)
      (hN S.code.mem), fun s hs hsO r hr hrO h _ hh A hA hAs ↦ ?_⟩
  rw [hO] at hsO hrO hh
  have hh := (isBranchSet_dataGraph hN hs hr hsO hrO).mp hh
  obtain ⟨a, ha, hl, hsa, hra, hAa⟩ := exists_limit_stage_mem hG hs hr hA hsO hrO (hO ▸ hAs.1)
  have hi := B.index_succ ha
  have hO' := aleph1_st hG hi
  have hm := st_mono hG B.index_top hi (B.index_subset hi)
  have hc := hB.stationaryCoveringIn hG hCH hdia (succ_mem_aleph2In ha) a (ZFSet.mem_insert _ _)
    hl s hsa r hra hsO hrO
  have hc' : StationaryCoveringIn (St hG hi) S.e h := coveringIn_congr hO' (fun δ hδ n hn ↦
    (isDataSet_dataSet δ hδ n hn).trans (hh δ hδ n hn).symm) hc
  have h1 : aleph1In (St hG B.index_top) = aleph1In (St hG hi) := hO.trans hO'.symm
  obtain ⟨F, hF, h2⟩ := hc' A (st_mono hG hi (B.index_lt ha)
    (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hAa) (isStationaryIn_down hm h1 hAs (fun _ h ↦ h)
      (h1 ▸ hAs.1))
  exact ⟨F, covering_up hm h1 hF h2⟩

end TopologyByExample.IndependentSplitting
