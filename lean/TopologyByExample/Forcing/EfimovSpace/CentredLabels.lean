/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovSpace.Narrow
public import TopologyByExample.Forcing.RandomTreeIteration.LabelBook
import TopologyByExample.Forcing.EfimovSpace.Cohen
import TopologyByExample.Forcing.IndependentSplitting.StageBook
import TopologyByExample.Forcing.Iteration.FiniteSupport.CentredStages
import TopologyByExample.Forcing.MartinAxiom.CentredColours

/-!
# Centred stages preserving labelled catching

The stages for the Q-set, the Cohen stages and the narrow stages are σ-centred.
This gives both the local sorting needed by the splitting construction and
preservation of an old Souslin tree if we omit the non-centred sorted orders.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample

open Forcing Forcing.TransitiveModel Forcing.Book IndependentSplitting

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {S : Setup M} {d : EscapeData.{u}}
  {β L F : ZFSet.{u}} {n : Bool}

/-- The usual σ-centredness of an iterand suffices for the local condition on
the branch construction. -/
theorem IndependentSplitting.centredAt_of_sigmaCentred
    (hG : IsGeneric (B.poset B.index_top) G) (hβ : β ∈ aleph2In M.carrier) (hg : B.Good β)
    (hc : IsSigmaCentredIn (St hG (B.index_lt hβ))
      (fsStagePoset M B.mem B.func (B.index_lt hβ) (name_mem hβ) hg.1 (res_gen hG _))) :
    CentredAt hG hβ := by
  let N := St hG (B.index_lt hβ)
  let W := aleph1In M.carrier
  have hW : W ∈ N := ground_subset hG _ aleph1In_mem
  obtain ⟨c, hcm, hcf, hl⟩ := isSigmaCentredIn_iff_exists_colouring.mp hc
  refine ⟨ZFSet.pairSep (fun k p ↦ ZFSet.pair p k ∈ c) ZFSet.omega W,
    pairSep_mem (by tvdef) omega_mem hW, fun p hp ↦ ?_, fun k hk p hp q hq hpk hqk ↦ ?_⟩
  · obtain ⟨k, h, -⟩ := hcf.2 p hp
    have hk := (ZFSet.pair_mem_prod.mp (hcf.1 h)).2
    exact ⟨k, hk, pair_mem_pairSep.mpr ⟨hk, hp, h⟩⟩
  · have hf : ({p, q} : ZFSet.{u}) ∈ finSubsetsIn N W := by
      rw [mem_finSubsetsIn_iff hW]
      simp only [ZFSet.subset_def, ZFSet.mem_insert_iff, ZFSet.mem_singleton]
      exact ⟨fun _ h ↦ h.elim (fun he ↦ he.symm ▸ hp) (fun he ↦ he.symm ▸ hq),
        (Set.finite_singleton q).insert p⟩
    obtain ⟨z, hz, h⟩ := hl k hk _ hf fun x hx ↦ by
      rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
      · exact (pair_mem_pairSep.mp hpk).2.2
      obtain rfl := ZFSet.mem_singleton.mp hx
      exact (pair_mem_pairSep.mp hqk).2.2
    exact ⟨z, hz, h p (by simp), h q (by simp)⟩

namespace Forcing.Book

/-- A stage that is both σ-centred and suitable for labelled catching. -/
structure CentredLabels (B : Book M) (d : EscapeData.{u}) (n : Bool)
    (hβ : β ∈ aleph2In M.carrier) : Prop where
  good : B.Good β
  centred : ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
    IsSigmaCentredIn (M.extend _ hK).carrier
      (fsStagePoset M B.mem B.func (B.index_lt hβ) (name_mem hβ) good.1 hK)
  labels : ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
    LabelledStep (M.extend _ hK).carrier d n (aleph1In M.carrier) (B.rel hβ K)

namespace CentredLabels

/-- Nice orders with linked colourings are σ-centred and keep labels. -/
theorem of_nice (hW : d.W = aleph1In M.carrier) (hβ : β ∈ aleph2In M.carrier)
    (h : ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
      Nice d (finSubsetsIn M.carrier (aleph1In M.carrier)) F False (M.extend _ hK).carrier
        (B.rel hβ K)) : B.CentredLabels d n hβ := by
  refine ⟨good_of_nice hW (B.index_lt hβ) (name_mem hβ) h, ?_, ?_⟩
  all_goals
    intro K hK
    obtain ⟨c, hc, e, he, -, h⟩ := h K hK
    obtain ⟨hl, hcol⟩ := h.resolve_right fun h ↦ h.1
  · have hcf := hl.colour
    rw [hW] at hcf hcol
    exact isSigmaCentredIn_of_colours (M := M.carrier) _ aleph1In_mem hc hcf hcol
  · exact .inr (.inl ⟨c, hc, e, he, hl⟩)

/-- The clustered colouring of the narrow forcing also witnesses centredness. -/
theorem of_narrow (hL : L ∈ M.carrier) (hβ : β ∈ aleph2In M.carrier)
    (h : Narrow.rule L B F (apply B.f β) β hβ) : B.CentredLabels d true hβ := by
  obtain ⟨hg, h⟩ := Narrow.good_of_isCopy hL hβ h
  refine ⟨hg, ?_, ?_⟩
  all_goals
    intro K hK
    obtain ⟨c, hc, hcl, hcol⟩ := h K hK
  · have h1 := aleph1In_mem (M := M.carrier)
    exact isSigmaCentredIn_of_colours _ h1 hc hcl.func fun k _ A hA hAk ↦
      hcol {ξ | ξ ∈ A} ((mem_finSubsetsIn_iff h1).mp hA).2 k hAk
  · exact .inr (.inr ⟨rfl, c, hc, hcl⟩)

/-- A coded Cohen order has countable traces. -/
theorem of_cohen (hβ : β ∈ aleph2In M.carrier)
    (h : ∀ K, IsGeneric (B.poset (B.index_lt hβ)) K → IsCohenOrder M S.c (B.rel hβ K)) :
    B.CentredLabels d n hβ := by
  obtain ⟨hg, hc⟩ := fsIter_good_of_sigmaCentred M B.mem B.func hβ fun K hK ↦ by
    have ha : IsStage S (M.extend _ hK).carrier (genericSet (B.poset (B.index_lt hβ)) K) ∅
        (B.rel hβ K) := .inl ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, h K hK⟩
    obtain ⟨hr, ht, htr⟩ := ha.preorder (rel_subset B hβ K)
    obtain ⟨_, _, hcent⟩ := ha.exists_centring (subset_genericExtension _ hK.one_mem)
      (genericSet_mem_genericExtension _ hK.toIsFilter)
    exact ⟨_, rfl, hr, ht, fun x _ y _ z _ ↦ htr x y z, fun _ ↦ hcent.isSigmaCentredIn⟩
  exact ⟨hg, hc, fun K hK ↦ .inl (EfimovSpace.countableTraces_cohen (h K hK))⟩

end CentredLabels

end Forcing.Book

end TopologyByExample
