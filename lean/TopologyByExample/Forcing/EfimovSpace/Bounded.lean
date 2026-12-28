/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ColumnCover.Supports
public import TopologyByExample.Forcing.EfimovSpace.Separate
public import TopologyByExample.Forcing.EfimovTree.Refl
import TopologyByExample.Forcing.EfimovTree.CofinalTests
import TopologyByExample.Forcing.EfimovTree.Initials
import TopologyByExample.Forcing.Preservation.CCCClubs
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# The stationary family property bounds the missed rows

If stationarily many levels fail to separate a fixed branch from points leaving it
at unboundedly many places, restrict to levels with one value of the branch. The
family of initial segments avoids the other side on an unbounded family of singleton
tests. Its refinement must split its tests at the length of each node. At some length
the tests have arbitrarily high levels, contradicting avoidance of the other side.

The bound also applies at every earlier stage of the iteration, since the forcing
preserves stationary sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Book CccPrecaliber IndependentSplitting Runs EfimovTree

variable {M : CTM.{u}} {U : BookFrame M} {B : Book M U} [Book.Ccc B] {G : Set ZFSet.{u}}
  {I d c s C α S : ZFSet.{u}}
  (hG : IsGeneric (B.poset B.index_top) G)

/-- A stationary set at any stage of the book remains stationary in the final model. -/
theorem Book.stationary_top (hα : B.Index α) (hS : IsStationaryIn (St hG hα) S) :
    IsStationaryIn (St hG B.index_top) S := by
  have h1 := aleph1_st hG hα
  have h2 := aleph1_st hG B.index_top
  refine ⟨(h1.trans h2.symm) ▸ hS.1, fun D hD hDc ↦ ?_⟩
  obtain ⟨K, hK, hKc, hKD⟩ := ccc_club_contains_ground_club M (B.poset B.index_top)
    (B.hasCCC B.index_top) (res_gen hG B.index_top) hD hDc
  obtain ⟨x, hx, hxK⟩ := hS.2 K (ground_subset hG hα hK) ((isClubIn_congr h1).mpr hKc)
  exact ⟨x, hx, hKD hxK⟩

theorem BoundedMisses.stage {W : ZFSet.{u}} (h : BoundedMisses (St hG B.index_top) W)
    (hα : B.Index α) : BoundedMisses (St hG hα) W := by
  intro S hS hSs
  have h' := h S (st_mono hG B.index_top hα (B.index_subset hα) hS)
    (stationary_top hG hα hSs)
  rwa [aleph1_st hG hα, ← aleph1_st hG B.index_top]

namespace EfimovSpace

/-- The separation matrix of each branch has only boundedly many rows missing
any stationary set. -/
theorem boundedMisses_sepMatrix (hM : IsNodeModel hG I d c) (hs : s ∈ St hG B.index_top)
    (hC : Along M (aleph1In M.carrier) I d c (gs (G := G) B.index_top) s C)
    (hW : sepMatrix (aleph1In M.carrier) C s ∈ St hG B.index_top) :
    BoundedMisses (St hG B.index_top) (sepMatrix (aleph1In M.carrier) C s) := by
  intro S hS hSs
  let O := aleph1In M.carrier
  let W := sepMatrix O C s
  have h1 := aleph1_st hG B.index_top
  have hN := ground_subset hG B.index_top
  have hO := aleph1In_mem (M := M.carrier)
  have hO' := hN hO
  have hF := hN (finSubsetsIn_mem hO)
  rw [h1]
  by_contra! hmiss
  let 𝒦 := ZFSet.sep (fun L ↦ ∃ q ∈ O, L = {q} ∧ ¬ MeetsColumn W q S) (finSubsetsIn M.carrier O)
  have hK : 𝒦 ∈ St hG B.index_top := by
    unfold 𝒦 O W MeetsColumn
    exact sep_mem_of_definable (by tvdef [DefTerm.singleton]) hF
  have hu : Sorted.IsUnbounded M.carrier 𝒦 := by
    refine ⟨ZFSet.sep_subset, fun β hβ ↦ ?_⟩
    obtain ⟨q, hq, h, hqβ⟩ := hmiss β hβ
    refine ⟨{q}, ZFSet.mem_sep.mpr ⟨singleton_mem_finSubsetsIn hO hq, q, hq, rfl, h⟩,
      fun z hz ↦ ?_⟩
    exact (ZFSet.mem_singleton.mp hz).symm ▸ hqβ
  obtain ⟨i, hi, A, hA, hAs, hAS, hside⟩ := exists_stationary_side hS hSs hs
  obtain ⟨φ, hφ, hdom, hm⟩ := exists_initial_family h1 hA (h1 ▸ hAs.1) hs
  have hbad : Bad I d c O ∅ 𝒦 ∅ i φ hG := by
    refine ⟨⟨.inr zero_mem_aleph1, ZFSet.empty_subset _, .inr ⟨rfl, rfl, hu⟩⟩, hK,
      fun T hT _ hTs ↦ ⟨T, hT, fun _ h ↦ h, hTs, fun _ _ _ _ _ _ _ h ↦
        (ZFSet.notMem_empty _ h).elim⟩,
      fun _ _ _ _ _ _ _ _ _ _ h ↦ (ZFSet.notMem_empty _ h.2.1).elim, fun x t a ht L hL hLx ↦ ?_⟩
    have hx := hdom ▸ mem_dom_of_member ht
    obtain ⟨rfl, rfl⟩ := hφ.member_unique (hm x hx) ht
    obtain ⟨-, q, hq, rfl, hqS⟩ := ZFSet.mem_sep.mp hL
    have hq' : q ∈ ({q} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
    have hqx := hLx hq'
    have hxO : x ∈ aleph1In M.carrier := h1 ▸ hAs.1 hx
    have he : ZFSet.pair x q ∈ C ↔ x ∈ s := by
      by_contra hn
      exact hqS ⟨x, hAS hx, mem_sepMatrix.mpr ⟨hq, hxO, .inr ⟨hqx, hn⟩⟩⟩
    have hi' : ∅ ∈ i ↔ x ∉ s := by
      rw [← hside x hx]
      rcases mem_two.mp hi with rfl | rfl <;> simp [zero_ne_one]
    exact ⟨q, hq', fun C' hC' _ _ _ _ h ↦ by
      have h' := Along.congr hM.num hC hC' hxO (ZFSet.mem_insert _ _) hqx
      exact iff_not_self (he.symm.trans (h'.trans (h.trans hi')))⟩
  have h₀ : (∅ : ZFSet.{u}) ∈ ZFSet.omega := zfNat_mem_omega 0
  obtain ⟨A', K, H, hR⟩ := exists_isRefinement hG hM hφ (hdom.symm ▸ hAs) h₀ hbad
  have hu' := (hR.tests.cases.resolve_left fun h ↦ h.1 rfl).2.2
  obtain ⟨x, hx, hhigh⟩ := hM.num.exists_high hu' h1 hR.tests_mem hR.stationary
  have hxO : x ∈ aleph1In M.carrier := h1 ▸ hR.stationary.1 hx
  have hmx := hm x (hdom ▸ hR.subset hx)
  have hsplit := (hR.good x hx _ _ hmx x (ZFSet.mem_insert _ _) (fun _ h _ ↦ h)).resolve_left
    (not_covered_initial hG hφ (hdom.symm ▸ hm) hxO)
  rw [inter_eq_self zfInter_subset_right] at hsplit
  obtain ⟨C', -, hC'⟩ := exists_along hN h1 (hN hM.num_mem) (gs_mem hG B.index_top)
    (hN hM.blocks.mem) (hN hM.code_mem) (inter_mem hs (hN (trans hO hxO)))
  obtain ⟨L, hL, htest⟩ := hsplit C' hC' (fun k hk ↦ by
    obtain ⟨L, hL, hLx, h⟩ := hhigh C' (s ∩ x) k hk
    exact ⟨L, hR.places x hx L hL hLx, h⟩) (∅ ∈ i) ∅ h₀
  obtain ⟨q, hq, havoid⟩ := hR.avoids x hx _ _ hmx L hL
  obtain ⟨⟨n, hn, -, hl⟩, he⟩ := htest q hq
  exact havoid C' hC' n hn hl (fun _ h ↦ (ZFSet.notMem_empty _ h).elim) he

end EfimovSpace

end TopologyByExample.Forcing
