/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.LastModel
import TopologyByExample.Forcing.TowerQSet.Splitting

/-!
# The splitting number of the last model

At the stage after a limit stage the iteration uses the Laver-Prikry poset of an ultrafilter. The
values of its generic function are not split by any set of the preceding model. So the splitting
number of the last model is not `ℵ₁`. We impose no condition on the other successor stages.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel Forcing.Book Forcing.Tower Forcing.Avoid

variable {M : CTM.{u}} {S : Setup M} {B : Book M} {G : Set ZFSet.{u}}

/-- For a relation `A` which contains all pairs, the condition on functions is trivial. -/
private theorem IsUltraBase.good {N : Set ZFSet.{u}} {O U : ZFSet.{u}}
    (hU : IsUltraBase N U) (hO : ∃ ξ, ξ ∈ O) : Tower.Good N (ZFSet.prod O ZFSet.omega) O U where
  nonempty := hU.nonempty
  infinite D hD := ⟨(hU.infinite D hD).1, fun m hm ↦
    let ⟨j, hj, hmj⟩ := (hU.infinite D hD).2 m hm
    ⟨j, (hU.infinite D hD).1 hj, hmj, hj⟩⟩
  directed := hU.directed
  decides := hU.decides
  tame h _ hf := by
    obtain ⟨D, hD⟩ := hU.nonempty
    obtain ⟨ξ, hξ⟩ := hO
    refine ⟨D, hD, .inr ⟨ξ, hξ, fun k hk ↦ ?_⟩⟩
    obtain ⟨j, hj, -⟩ := hf.2 k ((hU.infinite D hD).1 hk)
    have hj' := (ZFSet.pair_mem_prod.mp (hf.1 hj)).2
    exact ⟨j, hj', hj, ZFSet.pair_mem_prod.mpr ⟨hξ, hj'⟩⟩

/-- The stage after the next one contains an infinite set which no set of a limit stage splits. -/
private theorem exists_unsplit (hB : LimitPairs S B) (hCH : CHIn M.carrier)
    (hdia : DiamondIn M.carrier) (hG : IsGeneric (B.poset B.index_top) G) {a : ZFSet.{u}}
    (ha : a ∈ aleph2In M.carrier) (hl : IsLim a) :
    ∃ x ∈ St hG B.index_top, x ⊆ ZFSet.omega ∧ Hechler.Often (· ∈ x) ∧
      ∀ X ∈ St hG (B.index_lt ha), ∃ c ∈ ZFSet.omega.{u}, (∀ k ∈ x, k ∉ X → k ∈ c) ∨
        ∀ k ∈ x, k ∈ X → k ∈ c := by
  have hb := succ_mem_aleph2In ha
  have hbi := B.index_lt hb
  have hO := aleph1_st hG hbi
  have hN := ground_subset hG hbi
  obtain ⟨hg, U, hU, hu, k, hk, hcp⟩ := hB.exists_copy hG hCH hdia ha hl
  have hbase := hu.ultra
  have hX := isGenExt_succ hG hb hg
  obtain ⟨H, hH, hHm⟩ := exists_filter_succ hG hb
  have hgood := hbase.good (O := aleph1In M.carrier)
    ⟨_, omega_subset_aleph1In ZFSet.omega_zero⟩
  have hO1 := hN (aleph1In_mem (M := M.carrier))
  have hHO : H ⊆ aleph1In M.carrier := fun ξ hξ ↦ hX.subset ξ ((hHm ξ).mp hξ)
  have hdir : ∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ B.rel hb (B.res G (insert a a)) ∧
      ZFSet.pair ζ η ∈ B.rel hb (B.res G (insert a a)) := fun ξ hξ η hη ↦
    let ⟨ζ, hζ, h⟩ := hX.directed ξ ((hHm ξ).mp hξ) η ((hHm η).mp hη)
    ⟨ζ, (hHm ζ).mpr hζ, h⟩
  have hgen : ∀ D ∈ St hG hbi, (∀ ξ ∈ aleph1In M.carrier, ∃ η ∈ D, η ∈ aleph1In M.carrier ∧
      ZFSet.pair η ξ ∈ B.rel hb (B.res G (insert a a))) → ∃ ξ ∈ H, ξ ∈ D := fun D hD h ↦
    let ⟨ξ, hξ, h⟩ := hX.meets D hD h
    ⟨ξ, (hHm ξ).mpr hξ, h⟩
  have htop := st_mono hG B.index_top (B.index_succ hb) (B.index_subset (B.index_succ hb))
  refine ⟨values (dual (St hG hbi) U) k H, htop (values_mem (hX.subset_model (dual_mem hU))
    (hX.subset_model hk) hH), ZFSet.sep_subset, often_values hcp hU hgood hO1 hk hgen,
      fun X hXa ↦ ?_⟩
  obtain ⟨D, hD, h⟩ := hbase.decides X (st_mono hG hbi (B.index_lt ha)
    (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hXa)
  obtain ⟨c, hc, h1⟩ := values_almost_subset hcp hU hgood hO1 hk hHO hdir hgen hD
  refine ⟨c, hc, h.imp (fun h j hj hjX ↦ h1 j hj fun h2 ↦ hjX (h j h2)) fun h j hj hjX ↦
    h1 j hj fun h2 ↦ h j h2 hjX⟩

/-- **The splitting number of the last model is not `ℵ₁`.** -/
theorem LimitPairs.not_splittingNumberEqAleph1In (hB : LimitPairs S B) (hCH : CHIn M.carrier)
    (hdia : DiamondIn M.carrier) (hG : IsGeneric (B.poset B.index_top) G) :
    ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier := by
  rw [← st_top hG]
  rintro ⟨F, hF, hFs, hFi, hFu⟩
  obtain ⟨a, ha, hl, hFa⟩ := exists_limit_stage_subset hG hF (fun x hx ↦
    (hFs x hx).1.trans omega_subset_aleph1In) hFi
  obtain ⟨x, hx, hxs, hxo, hxc⟩ := exists_unsplit hB hCH hdia hG ha hl
  obtain ⟨X, hX, h1, h2⟩ := hFu x ((mem_powersetIn omega_mem).mpr ⟨hx, hxs⟩)
    ⟨hxs, fun m hm ↦ let ⟨j, _, hmj, hj⟩ := hxo m hm; ⟨j, hj, hmj⟩⟩
  obtain ⟨c, hc, h | h⟩ := hxc X (hFa X hX)
  · obtain ⟨j, hj, hcj⟩ := h2.2 c hc
    obtain ⟨hj, hjX⟩ := ZFSet.mem_sdiff.mp hj
    exact ZFSet.mem_asymm hcj (h j hj hjX)
  · obtain ⟨j, hj, hcj⟩ := h1.2 c hc
    obtain ⟨hj, hjX⟩ := ZFSet.mem_inter.mp hj
    exact ZFSet.mem_asymm hcj (h j hj hjX)

theorem IsBook.not_splittingNumberEqAleph1In (hB : IsBook S B) (hCH : CHIn M.carrier)
    (hdia : DiamondIn M.carrier) (hG : IsGeneric (B.poset B.index_top) G) :
    ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier :=
  hB.limitPairs.not_splittingNumberEqAleph1In hCH hdia hG

end TopologyByExample.IndependentSplitting
