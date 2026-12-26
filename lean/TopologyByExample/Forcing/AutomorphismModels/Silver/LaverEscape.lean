/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TrivialInPowerRows.Escape
public import TopologyByExample.Forcing.Proper.Laver
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.LaverHitting.Master

/-!
# Laver forcing keeps escapes

Let the rows of a relation on the natural numbers have at most two members, and let a Laver tree
force a named set to meet all rows. By pure decision, for each row some tree with the same stem
forces a member of the row into the named set. So for a tree in a countable elementary submodel the
set of the numbers which are forced in by some tree with the same stem belongs to the submodel and
meets all rows. Hence it contains a member of each set `H` which meets all such sets of the
submodel, and the submodel contains a tree which forces this member in. The fusion for Laver trees
treats all names and all dense sets in the submodel at once. So Laver forcing preserves the rows
given by two injections with disjoint ranges.

The fusion argument is the one written by Codex (OpenAI's AI model) for the sets which meet all
infinite sets of the submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LaverHitting

open TransitiveModel RowHitting
open TrivialInPowerRows (Digits KeepsEscape)

variable {M : Set ZFSet.{u}} [TransitiveModel M] {θ N T s D H e j : ZFSet.{u}}

/-- Pure decision for a row with two members. -/
private theorem exists_color {c₀ c₁ : ZFSet.{u}} (hc : Digits c₀ c₁) (hD : D ∈ M)
    (hDt : SetTable (laverPoset M) (c₀ ∪ c₁) D) (hT : IsLaverTree M T) (hs : IsLaverStem T s)
    (hj : j ∈ ZFSet.omega) : ∃ i ∈ ZFSet.omega, ZFSet.pair j i ∈ c₀ ∪ c₁ ∧
      LaverHasColor M T (column (laverPoset M) D i) s := by
  obtain ⟨i₀, h0, hu0⟩ := hc.zero.1.2 j hj
  obtain ⟨i₁, h1, hu1⟩ := hc.one.1.2 j hj
  have hi0 := (ZFSet.pair_mem_prod.mp (hc.zero.1.1 h0)).2
  have hi1 := (ZFSet.pair_mem_prod.mp (hc.one.1.1 h1)).2
  obtain ⟨S, hS, hSs, b, h⟩ := laver_pure_predense hT hs
    (fun b : Bool ↦ column (laverPoset M) D (cond b i₁ i₀)) (fun b ↦ column_mem _ hD (by
      cases b
      exacts [TransitiveModel.trans omega_mem hi0, TransitiveModel.trans omega_mem hi1]))
    fun R hR ↦ by
      obtain ⟨i, -, hji, a, ha, haR, hai⟩ := hDt R hR.mem_left j hj
      have hc' := (ForcingPoset.Compat.of_le haR).symm
      rcases ZFSet.mem_union.mp hji with h | h
      · exact ⟨false, a, ZFSet.mem_sep.mpr ⟨ha, hu0 _ h ▸ hai⟩, hc'⟩
      · exact ⟨true, a, ZFSet.mem_sep.mpr ⟨ha, hu1 _ h ▸ hai⟩, hc'⟩
  cases b
  · exact ⟨i₀, hi0, ZFSet.mem_union.mpr (.inl h0), S, hS, hSs, h⟩
  · exact ⟨i₁, hi1, ZFSet.mem_union.mpr (.inr h1), S, hS, hSs, h⟩

/-- For each tree and each table in the submodel some pure extension in the submodel forces a member
of `H` into the named set. -/
private theorem Context.row (C : Context M θ N) {c₀ c₁ : ZFSet.{u}} (hc : Digits c₀ c₁)
    (hit : ∀ W ∈ N, MeetsSet (c₀ ∪ c₁) W → ∃ i ∈ W, i ∈ H) (hD : D ∈ N)
    (hDt : SetTable (laverPoset M) (c₀ ∪ c₁) D) (ht : T ∈ N) (hT : IsLaverTree M T)
    (hs : IsLaverStem T s) : Good M (ready M N (choices (laverPoset M) D H)) T s := by
  have hsN := C.node_mem hT ht hs.1
  obtain ⟨i, hi, hiH⟩ := hit _ (C.stem_test ht hsN hD) ⟨ZFSet.sep_subset, fun j hj ↦ by
    obtain ⟨i, hi, hji, h⟩ := exists_color hc (C.trans hD) hDt hT hs hj
    exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, h⟩, hji⟩⟩
  obtain ⟨hi, h⟩ := ZFSet.mem_sep.mp hi
  obtain ⟨S, hSN, hS, hSs, hp⟩ := C.color_witness ht hsN hD hi h
  refine ⟨S, hS, hSs, Supported.of_mem (ZFSet.mem_sep.mpr ⟨hSN, fun R hR ↦ ?_⟩)⟩
  obtain ⟨a, ha, h⟩ := hp R hR
  exact ⟨a, ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp ha).1, i, hiH, (ZFSet.mem_sep.mp ha).2⟩, h⟩

private theorem collect_setTables (Q : ForcingPoset M) (he : e ∈ M) (hn : N ∈ M)
    (hc : IsCountableIn M N) (hh : H ∈ M) : ∃ A ∈ M, IsCountableIn M A ∧
      ∀ E, E ∈ A ↔ ∃ D ∈ N, SetTable Q e D ∧ E = choices Q D H := by
  have hP := Q.P_mem
  have hL := Q.le_mem
  have hd : Definable1 M (SetTable Q e) := by
    unfold SetTable ForcingPoset.Le
    zfdef
  refine collect hn hc (powersetIn_mem hP) hd (fun D ↦ choices Q D H)
    (fun D hd _ ↦ (mem_powersetIn hP).mpr
      ⟨choices_mem Q (TransitiveModel.trans hn hd) hh, ZFSet.sep_subset⟩) ?_
    (fun _ he ↦ ((mem_powersetIn hP).mp he).2)
  have h : Definable2 M (fun D E ↦ ∀ a ∈ Q.P, a ∈ E ↔ ∃ i ∈ H, ZFSet.pair a i ∈ D) := by zfdef
  exact h.of_iff fun _ _ ↦ forall_congr' fun _ ↦ imp_congr_right fun ha ↦
    iff_congr Iff.rfl ⟨fun h ↦ ZFSet.mem_sep.mpr ⟨ha, h⟩, fun h ↦ (ZFSet.mem_sep.mp h).2⟩

/-- **Laver forcing keeps escapes.** -/
theorem laverPoset_keepsEscape : KeepsEscape M (laverPoset M) := by
  intro c₀ c₁ hc θ N H T hθ hr h1 _ hN hP hle he _ hH hit hT hTP
  have hω := hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h1
  have C : Context M θ N := ⟨hθ, hr, hω, hN, hP, hle⟩
  obtain ⟨A, hA, hAc, hAi⟩ := collect_dense (laverPoset M) hN.1 hN.2.1
  obtain ⟨B, hB, hBc, hBi⟩ := collect_setTables (laverPoset M) (C.trans he) hN.1 hN.2.1 hH
  obtain ⟨S, hS, h⟩ := fusion (mem_laverP.mp hTP) hT hN.1 C.cones (union_mem hA hB)
    (isCountableIn_union hA hB hAc hBc) fun E hE W hW hWt w hw ↦ by
      rcases ZFSet.mem_union.mp hE with hE | hE
      · obtain ⟨D, hD, ⟨-, hd⟩, rfl⟩ := (hAi _).mp hE
        exact C.dense hD hd hW hWt hw
      · obtain ⟨D, hD, hDt, rfl⟩ := (hBi _).mp hE
        exact C.row hc hit hD hDt hW hWt hw
  exact ⟨S, hS, ⟨hS.mem_left, fun D hD hs hd ↦ h _
    (ZFSet.mem_union.mpr (.inl ((hAi _).mpr ⟨D, hD, ⟨hs, hd⟩, rfl⟩)))⟩,
    fun D hD hDt ↦ h _ (ZFSet.mem_union.mpr (.inr ((hBi _).mpr ⟨D, hD, hDt, rfl⟩)))⟩

assert_standard_axioms laverPoset_keepsEscape

end TopologyByExample.Forcing.LaverHitting
