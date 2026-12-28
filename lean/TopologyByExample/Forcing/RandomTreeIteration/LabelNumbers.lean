/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTreeIteration.LabelBook
public import TopologyByExample.Forcing.RandomTreeIteration.QSet
import TopologyByExample.Forcing.PartitionForcing.Cardinals
import TopologyByExample.Forcing.SouslinFree.Catch

/-!
# Cardinal numbers from labelled catching

Keeping the labelled tests for long runs keeps the bounding and splitting numbers
small. Without clustered stages we can also keep the cones of finite strings.
The Cohen reals then still form a nonmeagre set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M₀ M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
  {d : EscapeData.{u}} {n : Bool}

/-- A book keeping the spined families with labels preserves the long runs. -/
theorem Book.LabelledSteps.small (hB : B.LabelledSteps d n) (h : CohenExtension M₀ M d)
    (hG : IsGeneric (B.poset B.index_top) G) :
    BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend _ hG).carrier :=
  h.small_of_catching hG fun _ hr _ hE hEI hs ↦
    hB.catches h hG (prod_mem omega_mem omega_mem) h.isCountableIn_questions hr hE hEI
      (fun _ ↦ hs)

/-- An escaping sequence catches the cones with labels. We may use a family of
cones belonging to the ground model. -/
theorem EscapeData.Escapes.exists_labelled_cones {N : Set ZFSet.{u}} [TransitiveModel N]
    (hd : d.In N) (h : d.Escapes N) :
    ∃ E ∈ N, E ⊆ cones ∧ CatchesLabelled d.W d.Z d.F (segments d.W d.l) E N := by
  have hB := rndBinSeqs_mem (M := N)
  let E := ZFSet.sep (fun e ↦ ∃ s ∈ rndBinSeqs, ∀ t ∈ rndBinSeqs, s ⊆ t → t ∈ e)
    (powersetIn N rndBinSeqs)
  have hE : E ∈ N := sep_mem_of_definable (by tvdef) (powersetIn_mem hB)
  refine ⟨E, hE, fun _ he ↦ ZFSet.mem_sep.mpr
    ⟨ZFSet.mem_powerset.mpr ((mem_powersetIn hB).mp (ZFSet.mem_sep.mp he).1).2,
      (ZFSet.mem_sep.mp he).2⟩, fun _ hY hYs hu ↦ ?_⟩
  obtain ⟨b, y, hy, s, hs, hdense⟩ := h.exists_dense hd hY hYs hu
  have hsN := trans hB hs
  have he : ZFSet.sep (s ⊆ ·) rndBinSeqs ∈ N := sep_mem_of_definable (by tvdef) hB
  refine ⟨b, y, hy, _, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hB).mpr ⟨he, ZFSet.sep_subset⟩,
    s, hs, fun t ht hst ↦ ZFSet.mem_sep.mpr ⟨ht, hst⟩⟩, fun U hU ha t ht ↦ ?_⟩
  obtain ⟨ht, hst⟩ := ZFSet.mem_sep.mp ht
  obtain ⟨ξ, x, y', hξ, hx, htx, ha'⟩ := hdense U hU ha t ht hst
  exact ⟨ξ, y', hξ, mem_segments.mpr ⟨(ZFSet.pair_mem_prod.mp (hYs hξ)).1, ht, x, hx, htx⟩, ha'⟩

/-- A book with just linked colourings and countable traces keeps a small nonmeagre set. -/
theorem Book.LabelledSteps.smallUniformity (hB : B.LabelledSteps d false)
    (h : CohenExtension M₀ M d) (hG : IsGeneric (B.poset B.index_top) G) :
    MeagreUniformityEqAleph1In (M.extend _ hG).carrier := by
  have hd := h.data
  have hm : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hw := (ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG).trans
    h.index.symm
  obtain ⟨E, hE, hEc, hc⟩ := h.escapes.exists_labelled_cones hd
  have hk := hB.catches h hG rndBinSeqs_mem
    (h.isCountableIn_prod_finite rndBinSeqs_mem isCountableIn_rndBinSeqs)
    (segments_mem hd.W hd.l) hE (fun _ he ↦ subset_of_mem_cones (hEc he))
    (fun hn ↦ (Bool.false_ne_true hn).elim) (h.index ▸ hc)
  rw [← h.index] at hk
  refine Catches.meagreUniformityEqAleph1In (hm hd.l) ?_ ?_
  · rw [hw]
    exact isFunc_mono hd.func (h.points.symm ▸ PartitionForcing.cantorRealsIn_mono hm)
  · rw [hw]
    intro Y hY hYs hu
    obtain ⟨e, he, he'⟩ := hk.catches h.zero_label h.zero_finite Y hY hYs hu
    exact ⟨e, hEc he, he'⟩

end TopologyByExample.Forcing
