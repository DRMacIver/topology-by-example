/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NarrowSplitting.Names
public import TopologyByExample.Forcing.NarrowSplitting.Rows
public import TopologyByExample.Forcing.NarrowColumns.Witness
public import TopologyByExample.Forcing.SmallSplitting.PairRow
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A splitting family from one initial segment

Close a stage under the choice of simultaneous splitters. The quotient has
few traces, so the infinite reals at this stage split every infinite real
in the full extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Frame

open TransitiveModel _root_.TopologyByExample.Forcing.SplittingColumns

variable {M : CTM.{u}} (I : Frame M.carrier) {book : ZFSet.{u}}
  (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book)
  {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G)

/-- Reflect simultaneous splitting down to a single stage of the iteration. -/
theorem small_splitting (hW : I.W = aleph1In M.carrier)
    (hL : I.L = aleph3In M.carrier)
    (hg : HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier))
    (hcc : ∀ α, ∀ hα : α ∈ insert I.L I.L, HasCCC M.carrier (I.poset book hb hbf α hα))
    (hs : Tall.SplitsSmall (M.extend _ hG).carrier) :
    SplittingNumberLeAleph2In (M.extend _ hG).carrier := by
  let W := M.extend _ hG
  have hMW : M.carrier ⊆ W.carrier := subset_genericExtension _ hG.one_mem
  have hc := hcc _ (ZFSet.mem_insert I.L I.L)
  have h1 := aleph1In_mem (M := M.carrier)
  have h1W := ccc_aleph1In_eq M _ hc hG
  have hw : ZFSet.omega.{u} ∈ W.carrier := omega_mem
  obtain ⟨j, hj, hji⟩ :=
    hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In
  have hex (x) (hx : x ∈ powersetIn W.carrier (aleph1In M.carrier)) :
      ∃ X ∈ powersetIn W.carrier (aleph1In M.carrier),
        SplitsRows (aleph1In W.carrier) (powersetIn W.carrier ZFSet.omega) j x X := by
    obtain ⟨X, hX⟩ := exists_splitsRows hs (hMW hj) ((mem_powersetIn (hMW h1)).mp hx).1
    obtain ⟨hXm, hXs⟩ := (mem_powersetIn hw).mp hX.1
    exact ⟨X, (mem_powersetIn (hMW h1)).mpr ⟨hXm,
      fun _ hn ↦ omega_subset_aleph1In (hXs hn)⟩, hX⟩
  obtain ⟨α, hα, hchoice⟩ := I.exists_reflecting_stage hb hbf hG hW hL hg hcc
    (definable_splitsRows (hMW hj)) hex
  have hJ := I.isGeneric_stage hb hbf hα hG
  let N := M.extend _ hJ
  have hMN : M.carrier ⊆ N.carrier := subset_genericExtension _ hJ.one_mem
  have hNW := I.stage_subset_final hb hbf hα hG
  have hcα := hcc _ (ZFSet.mem_insert_of_mem I.L hα)
  have h1N := ccc_aleph1In_eq M _ hcα hJ
  obtain ⟨Q, H, hH, hccc, htr, hsub⟩ := I.exists_stage_quotient hb hbf hG hW hcc hα
  let F := ZFSet.sep IsInfiniteSubOmega (powersetIn N.carrier ZFSet.omega)
  have hF : F ∈ W.carrier :=
    sep_mem_of_definable (by unfold IsInfiniteSubOmega; zfdef) (hNW (powersetIn_mem omega_mem))
  refine ⟨F, hF, fun _ hf ↦ (ZFSet.mem_sep.mp hf).2, ?_, fun A hA hi ↦ ?_⟩
  · rw [ccc_aleph2In_eq M _ hc hG]
    refine hasInjectionIn_trans hF (hNW (powersetIn_mem (hMN h1))) (hMW aleph2In_mem) ?_ ?_
    · refine hasInjectionIn_of_subset hF fun X hX ↦ ?_
      obtain ⟨hXn, hXs⟩ := (mem_powersetIn omega_mem).mp (ZFSet.mem_sep.mp hX).1
      exact (mem_powersetIn (hMN h1)).mpr ⟨hXn, fun _ hn ↦ omega_subset_aleph1In (hXs hn)⟩
    obtain ⟨f, hfm, hfi⟩ := stage_power_le_aleph2 hW hL hg hα hcα hJ
    exact ⟨f, hNW hfm, hfi⟩
  obtain ⟨D, hD, hDs, hd, tests⟩ :=
    htr.split_tests hccc hH (hsub ((mem_powersetIn hw).mp hA).1) hi
  have hjiN : IsInjection (ZFSet.prod (aleph1In N.carrier) (aleph1In N.carrier))
      (aleph1In N.carrier) j := by rw [h1N]; exact hji
  obtain ⟨x, hx, hxs, hrows⟩ := SplittingColumns.exists_rows (hMN hj) hjiN hD hd
  rw [h1N] at hxs hrows
  obtain ⟨X, hX, hXF, hXE⟩ := hchoice x ((mem_powersetIn (hMN h1)).mpr ⟨hx, hxs⟩)
  have hXn := ((mem_powersetIn (hMN h1)).mp hX).1
  have hXs := ((mem_powersetIn hw).mp hXF).2
  have hsplit : IsInfiniteSubOmega (A ∩ X) ∧ IsInfiniteSubOmega (A \ X) := by
    refine tests X hXn fun E hE ↦ hXE E ?_ ?_
    · obtain ⟨hen, hes⟩ := (mem_powersetIn omega_mem).mp (hDs hE)
      exact (mem_powersetIn hw).mpr ⟨hNW hen, hes⟩
    · rw [h1W]
      exact hrows E hE
  refine ⟨X, ZFSet.mem_sep.mpr ⟨(mem_powersetIn omega_mem).mpr ⟨hXn, hXs⟩,
    hXs, fun m hm ↦ ?_⟩, hsplit⟩
  obtain ⟨n, hn, hmn⟩ := hsplit.1.2 m hm
  exact ⟨n, (ZFSet.mem_inter.mp hn).2, hmn⟩

end TopologyByExample.Forcing.Frame

assert_standard_axioms TopologyByExample.Forcing.Frame.small_splitting
