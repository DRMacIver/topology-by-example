/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Unions
import TopologyByExample.Forcing.SplittingLimit.Limits
import TopologyByExample.Forcing.Cardinals.CountableCovers

/-!
# The level at a countable limit

Take every coherent branch at a limit. Compactness gives extensions of all
earlier points. Two branches differ at an earlier level, so only countably
many points at any one earlier level can have several extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {k L a b c H t x : ZFSet.{u}}

theorem Frame.lift_fork (h : Frame V a H) (hc : c ∈ insert a a) (hl : b ⊆ c)
    (hf : Fork (apply H c) b t) : Fork (apply H a) b t := by
  obtain ⟨x, hx, y, hy, he, he', hn⟩ := hf
  obtain ⟨z, hz, hz'⟩ := h.project hc hx
  obtain ⟨w, hw, hw'⟩ := h.project hc hy
  exact ⟨z, hz, w, hw, (cut_eq hz' hl).trans he, (cut_eq hw' hl).trans he',
    fun heq ↦ hn (hz'.symm.trans (heq ▸ hw'))⟩

/-- All paths through the previous levels, computed in the model. -/
def topPaths (V : Set ZFSet.{u}) [TransitiveModel V] (k H : ZFSet.{u}) :=
  ZFSet.sep (fun x ↦ ∀ a ∈ k, x ∩ a ∈ apply H a) (powersetIn V k)

theorem mem_topPaths :
    x ∈ topPaths V k H ↔ x ∈ powersetIn V k ∧ ∀ a ∈ k, x ∩ a ∈ apply H a :=
  ZFSet.mem_sep

theorem topPaths_mem (hk : k ∈ V) (hm : H ∈ V) : topPaths V k H ∈ V :=
  sep_mem_of_definable (by zfdef) (powersetIn_mem hk)

theorem topPaths_sub (hk : k ∈ V) (hx : x ∈ topPaths V k H) : x ⊆ k :=
  ((mem_powersetIn hk).mp (mem_topPaths.mp hx).1).2

namespace Chain

variable (h : Chain V k L)

include h

theorem closed_topPaths : Closed V k (topPaths V k (diagonal V k L)) := by
  refine ⟨fun _ hx ↦ (mem_topPaths.mp hx).1, fun x hx hh ↦ mem_topPaths.mpr
    ⟨hx, fun a ha ↦ ?_⟩⟩
  have hm := trans h.km ha
  have hm' := ((mem_powersetIn h.km).mp hx).1
  exact (h.closed a ha).2 _
    ((mem_powersetIn hm).mpr ⟨inter_mem hm' hm, zfInter_subset_right⟩)
    (projected_adh hm h.km (h.ord.subset_of_mem ha) hh
      (fun _ hy ↦ (mem_topPaths.mp hy).2 _ ha))

theorem extend_path (ha : a ∈ k) (hx : x ∈ apply (diagonal V k L) a) :
    ∃ y ∈ topPaths V k (diagonal V k L), y ∩ a = x := by
  obtain ⟨y, hy, he, ht⟩ := branchExists h.km h.ord h.dm h.closed h.down h.onto ha hx
  exact ⟨y, mem_topPaths.mpr ⟨hy, ht⟩, he⟩

theorem earlier_fork (hs : ∀ i ∈ k, insert i i ∈ k) (ha : a ∈ k) (hb : b ∈ k)
    (hf : Fork (topPaths V k (diagonal V k L)) b t) :
    ∃ c ∈ k, a ⊆ c ∧ b ⊆ c ∧ Fork (apply (diagonal V k L) c) b t := by
  obtain ⟨x, hx, y, hy, he, he', hn⟩ := hf
  obtain ⟨i, hi, hd⟩ := exists_coordinate (topPaths_sub h.km hx) (topPaths_sub h.km hy) hn
  obtain ⟨d, hd', ha', hb'⟩ := h.common ha hb
  obtain ⟨c, hc, hl, hi'⟩ := h.common hd' (hs i hi)
  have hbc : b ⊆ c := fun _ hm ↦ hl (hb' hm)
  refine ⟨c, hc, fun _ hm ↦ hl (ha' hm), hbc, _, (mem_topPaths.mp hx).2 c hc,
    _, (mem_topPaths.mp hy).2 c hc, (cut_cut hbc).trans he, (cut_cut hbc).trans he', ?_⟩
  intro heq
  apply hd
  have hm := hi' (last i)
  have he'' := ZFSet.ext_iff.mp heq i
  simpa only [ZFSet.mem_inter, and_iff_left hm] using he''

private theorem past_count (hb : b ∈ k) (ha : a ∈ k) :
    IsCountableIn V (ZFSet.sep (fun x ↦ b ⊆ a ∧ Fork (apply (diagonal V k L) a) b x)
      (apply (diagonal V k L) b)) := by
  have hm := trans h.km hb
  have ha' := trans h.km ha
  have hh := h.dm
  by_cases hl : b ⊆ a
  · have hs := before_last (mem_up_to (h.ord.mem ha) (h.ord.mem hb) hl)
    have hf := h.frame ha
    refine isCountableIn_of_subset
      (sep_mem_of_definable (by zfdef) (apply_mem hh hm))
      (forked_mem hf.mem hf.am hm) ?_ (hf.forks b hs)
    intro x hx
    obtain ⟨hx', _, ht⟩ := ZFSet.mem_sep.mp hx
    rw [h.same ha hb hs] at hx'
    rw [h.at_index ha] at ht
    exact mem_forked.mpr ⟨hx', hf.lift_fork (own_level a) hl ht⟩
  have he : ZFSet.sep (fun x ↦ b ⊆ a ∧ Fork (apply (diagonal V k L) a) b x)
      (apply (diagonal V k L) b) = ∅ := by
    ext x
    exact iff_of_false (fun hx ↦ hl (ZFSet.mem_sep.mp hx).2.1) (ZFSet.notMem_empty _)
  rw [he]
  exact isCountableIn_empty

theorem forks_count (hs : ∀ i ∈ k, insert i i ∈ k) (hc : IsCountableIn V k)
    (hb : b ∈ k) :
    IsCountableIn V (ZFSet.sep (Fork (topPaths V k (diagonal V k L)) b)
      (apply (diagonal V k L) b)) := by
  have hm := trans h.km hb
  have hh := h.dm
  have hk := h.km
  have hp := topPaths_mem hk hh
  have he := apply_mem hh hm
  let P := fun a x ↦ b ⊆ a ∧ Fork (apply (diagonal V k L) a) b x
  have hd : Definable2 V P := by unfold P; zfdef
  have hg := isCountableIn_biUnion hk he hc hd (fun a ha ↦ h.past_count hb ha)
  refine isCountableIn_of_subset (sep_mem_of_definable (by zfdef) he)
    (sep_mem_of_definable (by zfdef [hd]) he) ?_ hg
  intro x hx
  obtain ⟨hx', hf⟩ := ZFSet.mem_sep.mp hx
  obtain ⟨c, hc', _, hl, ht⟩ := h.earlier_fork hs hb hb hf
  exact ZFSet.mem_sep.mpr ⟨hx', c, hc', hl, ht⟩

end Chain

end TopologyByExample.Forcing.SplittingLimit.Build
