/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Internal.PiTests
public import TopologyByExample.Forcing.Internal.CountableHull
public import TopologyByExample.Forcing.Internal.OldParts
public import TopologyByExample.Forcing.Internal.Compacta.Shrink

/-!
# A family detecting failure of countable π-character

Compactness is applied to an old open cover in the original model.
A larger model with Choice can then thin the refinements to a small
family, keeping all the old finite covers. No assertion that the full
space stays compact is required.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {S : Space M}
  {x y U V A B : ZFSet.{u}}


namespace Space

/-- The nonempty opens of the original space. -/
def positive (S : Space M) := ZFSet.sep (fun V ↦ V ≠ ∅) S.opens

theorem positive_mem (S : Space M) : S.positive ∈ M := by
  unfold positive
  in_model

theorem mem_positive : V ∈ S.positive ↔ V ∈ S.opens ∧ V ≠ ∅ := ZFSet.mem_sep

end Space

/-- One finite cover providing avoidance for an entire countable family. -/
theorem Compact.avoid_cover (hc : Compact M S.carrier S.opens) (hh : Hausdorff S.carrier S.opens)
    (hn : ∀ x ∈ S.carrier, ¬ CountablePiCharacter M S.opens x)
    (hb : B ∈ cntSubsetsIn M S.positive) :
    ∃ F ∈ finSubsetsIn M S.opens, Covers S.carrier F ∧
      ∀ O ∈ F, ∀ V ∈ B, ∃ W ∈ S.positive, W ⊆ V ∧ ∀ y ∈ W, y ∉ O := by
  obtain ⟨hm, hs, hbc⟩ := (mem_cntSubsetsIn S.positive_mem).mp hb
  let C := ZFSet.sep (fun O ↦ ∀ V ∈ B, ∃ W ∈ S.positive, W ⊆ V ∧ ∀ y ∈ W, y ∉ O) S.opens
  have hcm : C ∈ M := by unfold C; in_model [S.positive_mem]
  have covers : Covers S.carrier C := by
    intro x hx
    have bad : ¬ (∀ U ∈ S.opens, x ∈ U → ∃ V ∈ B, V ⊆ U) := fun hb ↦ hn x hx
      ⟨B, (mem_powersetIn S.opens_mem).mpr ⟨hm, fun _ hv ↦ (Space.mem_positive.mp (hs hv)).1⟩,
        hbc, fun _ hv ↦ (Space.mem_positive.mp (hs hv)).2, hb⟩
    push Not at bad
    obtain ⟨U, hu, hxu, hU⟩ := bad
    obtain ⟨O, ho, hxo, hO⟩ := hc.shrink S.opens_mem S.topology hh hu hxu
    refine ⟨O, ZFSet.mem_sep.mpr ⟨ho, fun V hv ↦ ?_⟩, hxo⟩
    have hv' := (Space.mem_positive.mp (hs hv)).1
    have he : ∃ y ∈ V, y ∉ U := by
      by_contra! h
      exact hU V hv (fun _ hy ↦ h _ hy)
    obtain ⟨y, hy, hyu⟩ := he
    have hn' : ¬ Adherent S.opens O y := fun ha ↦ hyu (hO y (S.topology.subset hv' hy) ha)
    unfold Adherent at hn'
    push Not at hn'
    obtain ⟨W, hw, hyw, hW⟩ := hn'
    exact ⟨V ∩ W, Space.mem_positive.mpr ⟨S.topology.inter hv' hw, fun e ↦
        ZFSet.notMem_empty y (e ▸ ZFSet.mem_inter.mpr ⟨hy, hyw⟩)⟩,
      fun _ hz ↦ (ZFSet.mem_inter.mp hz).1, fun z hz hzo ↦ hW z hzo (ZFSet.mem_inter.mp hz).2⟩
  obtain ⟨F, hf, hF⟩ := hc C ((mem_powersetIn S.opens_mem).mpr ⟨hcm, ZFSet.sep_subset⟩) covers
  obtain ⟨hfs, hff⟩ := (mem_finSubsetsIn_iff hcm).mp hf
  exact ⟨F, mem_finSubsetsIn_of_finite S.opens_mem hff (fun _ ho ↦ (ZFSet.mem_sep.mp (hfs ho)).1),
    hF, fun _ ho ↦ (ZFSet.mem_sep.mp (hfs ho)).2⟩

variable {N : Set ZFSet.{u}} [TransitiveModel N]

theorem Compact.avoid_small (hc : Compact M S.carrier S.opens) (hh : Hausdorff S.carrier S.opens)
    (hn : ∀ x ∈ S.carrier, ¬ CountablePiCharacter M S.opens x) (e : Agreement M N)
    (hb : B ∈ cntSubsetsIn N S.positive) :
    ∃ Y ∈ powersetIn N S.positive, Small N Y ∧ Avoids S.carrier S.opens B Y := by
  obtain ⟨hm, hs, hbc⟩ := (mem_cntSubsetsIn (e.subset S.positive_mem)).mp hb
  have hbm := e.naturals.recover_subset hm S.positive_mem hs hbc
  obtain ⟨F, hf, hF, ha⟩ := hc.avoid_cover (S := S) hh hn
    ((mem_cntSubsetsIn S.positive_mem).mpr ⟨hbm, hs, (e.countable hbm).mp hbc⟩)
  have hfm := e.subset (trans (finSubsetsIn_mem S.opens_mem) hf)
  have hfs := small_of_countable hfm
    (isCountableIn_of_finite hfm (finite_of_mem_finSubsetsIn S.opens_mem hf))
  obtain ⟨Y, hy, hys, h⟩ := (hfs.prod (small_of_countable hm hbc) hfm hm).witnesses
    (prod_mem hfm hm) (e.subset S.positive_mem)
    (P := fun p W ↦ W ⊆ pairRight p ∧ ∀ y ∈ W, y ∉ pairLeft p) (by zfdef)
  refine ⟨Y, hy, hys, fun x hx ↦ ?_⟩
  obtain ⟨O, ho, hxo⟩ := hF x hx
  refine ⟨O, subset_of_mem_finSubsetsIn S.opens_mem hf ho, hxo, fun V hv ↦ ?_⟩
  have hh := h (ZFSet.pair O V) (ZFSet.pair_mem_prod.mpr ⟨ho, hv⟩)
  rw [pairLeft_pair, pairRight_pair] at hh
  exact hh (ha O ho V hv)

theorem Compact.avoid_hull (hc : Compact M S.carrier S.opens) (hh : Hausdorff S.carrier S.opens)
    (hn : ∀ x ∈ S.carrier, ¬ CountablePiCharacter M S.opens x) (e : Agreement M N)
    (hx : S.carrier ≠ ∅) :
    ∃ Y ∈ powersetIn N S.positive, S.carrier ∈ Y ∧ Small N Y ∧
      ∀ B ∈ cntSubsetsIn N Y, Avoids S.carrier (S.extend e.subset).opens B Y := by
  have hm := e.subset S.carrier_mem
  have ho := e.subset S.opens_mem
  have hp := e.subset S.positive_mem
  have hX : S.carrier ∈ S.positive := Space.mem_positive.mpr ⟨S.topology.univ_open, hx⟩
  obtain ⟨Y, hy, hsub, hys, h⟩ := (small_of_countable (singleton_mem hm)
    (isCountableIn_singleton hm)).countable_hull hp ((mem_powersetIn hp).mpr
      ⟨singleton_mem hm, fun _ hh ↦ (ZFSet.mem_singleton.mp hh).symm ▸ hX⟩)
    (H := Avoids S.carrier S.opens) (fun h hs ↦ h.mono hs)
    (fun _ hb ↦ hc.avoid_small (S := S) hh hn e hb) (by unfold Avoids; zfdef)
  refine ⟨Y, hy, hsub (ZFSet.mem_singleton.mpr rfl), hys, fun B hb x hx ↦ ?_⟩
  obtain ⟨O, ho, h'⟩ := h B hb x hx
  exact ⟨O, S.opens_subset e.subset ho, h'⟩

end TopologyByExample.Forcing.Internal
