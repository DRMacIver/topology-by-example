/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPatchLadders
public import TopologyByExample.Spaces.OrdinalPatchRecursion

/-!
# Compatible rows

Sequential compactness in a countable product makes the entries converge
simultaneously. At each eligible stage we keep the limits below the apex.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OrdinalPatches.Construction

open Set Filter Topology

variable {F G : Rows} {a : OmegaOne} {S : Set OmegaOne} {r : Row a}

theorem Possible.congr (h : Possible F a S) (he : ∀ b < a, F b = G b) :
    Possible G a S := by
  obtain ⟨L, hl, I, hi, hI⟩ := h
  refine ⟨L, hl, I, hi, fun i h ↦ (hI i h).mono fun n hn ↦ ?_⟩
  rwa [← he _ (L.below n)]

theorem Compatible.congr (he : ∀ b < a, F b = G b) (h : Compatible F a S r) :
    Compatible G a S r := by
  intro hp
  obtain ⟨M, hm⟩ := h (hp.congr fun b hb ↦ (he b hb).symm)
  have hseq (i) : (fun n ↦ (G (M.ladder.seq n)).val i) =
      fun n ↦ (F (M.ladder.seq n)).val i := by
    funext n
    rw [he _ (M.ladder.below n)]
  refine ⟨⟨M.ladder, M.limit, M.le, M.retains,
    fun i ↦ (hseq i).symm ▸ M.conv i, ?_⟩, hm⟩
  intro n i hi ht
  rw [← he _ (M.ladder.below (n + 1))]
  exact M.jump n i hi ht

theorem exists_compatible (F : Rows) (a : OmegaOne) (S : Set OmegaOne) :
    ∃ r, Compatible F a S r := by
  by_cases hp : Possible F a S
  case neg => exact ⟨defaultRow a, fun h ↦ (hp h).elim⟩
  obtain ⟨L, hl, I, hi, hI⟩ := hp
  obtain ⟨t, hle, k, hk, ht⟩ := subsequence F L
  have ht' : {i | t i = a}.Infinite := by
    refine hi.mono fun i h ↦ tendsto_nhds_unique (ht i) ?_
    exact (L.tends.comp hk.tendsto_atTop).congr'
      ((hk.tendsto_atTop.eventually (hI i h)).mono fun _ hn ↦ hn.symm)
  obtain ⟨r, hr⟩ := Row.fill a t hle ht'
  obtain ⟨m, hm, hm'⟩ := rapid F (L.thin k hk) t ht
  refine ⟨r, fun _ ↦ ⟨⟨(L.thin k hk).thin m hm, t, hle, hr,
    fun i ↦ (ht i).comp hm.tendsto_atTop, hm'⟩, ?_⟩⟩
  rintro _ ⟨n, rfl⟩
  exact hl (mem_range_self (k (m n)))

theorem rows (D : OmegaOne → Set OmegaOne) :
    ∃ F : Rows, ∀ a, Compatible F a (D a) (F a) :=
  recursion defaultRow (fun F a r ↦ Compatible F a (D a) r) Compatible.congr
    fun F a _ ↦ exists_compatible F a (D a)

end TopologyByExample.OrdinalPatches.Construction
