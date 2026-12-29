/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteHitting.Family
import TopologyByExample.Forcing.FiniteHitting.Reflect
import TopologyByExample.Forcing.IndependentSplitting.LastModel
import TopologyByExample.Forcing.IndependentSplitting.StageBook

/-!
# Small hitting families after a finite support iteration

Start over CH. At some early stage every sequence of infinite subsets of
`ω` there is caught by a member of the given family which already belongs
to that stage. The intersection of the family with the reals of this
stage is small. The preservation theorem shows that it is still a
hitting family in the final model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.FiniteHitting

open Forcing Forcing.TransitiveModel

open IndependentSplitting Forcing.RowHitting Forcing.ProperPreservation

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {H : ZFSet.{u}}
  (hG : IsGeneric (B.poset B.index_top) G)

private theorem exists_catching_stage (hCH : CHIn M.carrier)
    (hH : H ∈ St hG B.index_top) (hi : ∀ X ∈ H, IsInfiniteSubOmega X)
    (hh : CatchesRows (St hG B.index_top) ZFSet.omega tailRows H) :
    ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
      CatchesRows (St hG (B.index_lt hα)) ZFSet.omega tailRows
        (H ∩ powersetIn (St hG (B.index_lt hα)) ZFSet.omega) := by
  have hw := omega_mem (M := M.carrier)
  have hI := prod_mem hw hw
  have hc := isCountableIn_prod hw hw isCountableIn_omega isCountableIn_omega
  let P (D X) := Sequence ZFSet.omega tailRows D → X ∈ H ∧ MeetsAll ZFSet.omega D X
  have hd : Definable2 (St hG B.index_top) P := by
    have he := tailRows_mem (V := St hG B.index_top)
    unfold P Sequence MeetsAll
    zfdef
  have he : ∀ D ∈ St hG B.index_top, D ⊆ ZFSet.prod ZFSet.omega ZFSet.omega →
      ∃ X ∈ St hG B.index_top, X ⊆ ZFSet.omega ∧ P D X := by
    intro D hD _
    by_cases hs : Sequence ZFSet.omega tailRows D
    · obtain ⟨X, hX, hm⟩ := hh D hD hs
      exact ⟨X, trans hH hX, (hi X hX).1, fun _ ↦ ⟨hX, hm⟩⟩
    · exact ⟨∅, empty_mem _, ZFSet.empty_subset _, fun h ↦ (hs h).elim⟩
  obtain ⟨α, hα, -, h⟩ := exists_closed_stage hG hCH hI hc hd he aleph1In_mem_aleph2In
  refine ⟨α, hα, fun D hD hs ↦ ?_⟩
  obtain ⟨X, hX, hXω, hm⟩ := h _ (inter_mem hD (ground_subset hG _ hI))
    fun _ hz ↦ (ZFSet.mem_inter.mp hz).2
  obtain ⟨hXH, hit⟩ := hm fun n hn m hm ↦ by
    obtain ⟨i, hi, hmi, hni⟩ := hs n hn m hm
    exact ⟨i, hi, hmi, ZFSet.mem_inter.mpr ⟨hni, ZFSet.pair_mem_prod.mpr ⟨hn, hi⟩⟩⟩
  refine ⟨X, ZFSet.mem_inter.mpr ⟨hXH, (mem_powersetIn omega_mem).mpr ⟨hX, hXω⟩⟩,
    fun n hn ↦ ?_⟩
  obtain ⟨i, hi, hni, hiX⟩ := hit n hn
  exact ⟨i, hi, (ZFSet.mem_inter.mp hni).1, hiX⟩

/-- A finite support iteration of length `ω₂` over CH, with countably many
tests at each step, gives small `ω`-hitting subfamilies. -/
theorem smallHittingIn (hCH : CHIn M.carrier) (ht : StepTests hG) :
    SmallHittingIn (M.extend _ hG).carrier := by
  rw [← st_top hG]
  intro H hH hi hh
  obtain ⟨α, hα, hk⟩ := exists_catching_stage hG hCH hH hi (omegaHittingIn_iff_catchesRows.mp hh)
  have hsub := st_mono hG B.index_top (B.index_lt hα) (B.index_subset (B.index_lt hα))
  have hK := inter_mem hH (hsub (powersetIn_mem omega_mem))
  refine ⟨_, hK, fun _ h ↦ (ZFSet.mem_inter.mp h).1, small_of_early hG ht (B.index_lt hα)
    (chIn_stage hCH B hα (res_gen hG _)) hK (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hk⟩

end TopologyByExample.FiniteHitting
