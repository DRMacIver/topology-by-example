/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Build.Match
public import TopologyByExample.Forcing.LabelCovers.Build.Repeat

/-!
# Agreement in both directions

Choose one tuple where every stable record recurs on both sides.
At each accuracy the recurring record gives the small errors needed to
obtain exact agreement on arbitrary finite families of late labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Build

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H J n f : ZFSet.{u}}

theorem Marks.both (h : Marks V H) (hn : n ∈ ZFSet.omega) (hJ : J ∈ V)
    (hs : J ⊆ aleph1In V) (hu : IsCofinalAleph1In V J) (hm : f ∈ V)
    (hf : ZFSet.IsFunc J (funsIn V n (labels V)) f) :
    ∃ i ∈ J, Approx V H n f (J ∩ i) (apply f i) ∧
      Approx V H n f (J \ insert i i) (apply f i) := by
  have hnm := trans (M := V) omega_mem hn
  have hnf : IsFiniteIn V n := by
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
    exact isFiniteIn_zfNat _
  have hp := funsIn_mem hnm blocks_mem
  have hc := isCountableIn_funsIn_of_isFiniteIn hnm blocks_mem hnf blocks_count
  obtain ⟨i, hi, hh⟩ := repeat_records hJ hs hu (prod_mem omega_mem hp)
    (isCountableIn_prod omega_mem hp isCountableIn_omega hc)
    (R := fun z i ↦ ∃ k ∈ ZFSet.omega, ∃ s ∈ funsIn V n (blocks V),
      z = ZFSet.pair k s ∧ Pattern V n k (apply f i) s)
    (by zfdef [def_pattern hnm])
  have him := trans hJ hi
  have hb := apply_mem hm him
  have both (k) (hk : k ∈ ZFSet.omega) :
      (∃ j ∈ J ∩ i, Near V n k (apply f i) (apply f j)) ∧
        ∃ j ∈ J \ insert i i, Near V n k (apply f i) (apply f j) := by
    obtain ⟨s, hsm, he⟩ := pattern_exists hnm (apply_mem_codomain hf hi) hk
    obtain ⟨⟨j, hj, k', _, s', _, he', hu'⟩, l, hl, k'', _, s'', _, he'', hu''⟩ :=
      hh _ (ZFSet.pair_mem_prod.mpr ⟨hk, hsm⟩) ⟨k, hk, s, hsm, rfl, he⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he''
    exact ⟨⟨j, hj, he.near hu' hk⟩, l, hl, he.near hu'' hk⟩
  exact ⟨i, hi, h.approx hm hb hn (inter_mem hJ him)
    (fun _ hx ↦ hs (ZFSet.mem_inter.mp hx).1) (fun k hk ↦ (both k hk).1),
    h.approx hm hb hn (sdiff_mem hJ (insert_mem him him))
      (fun _ hx ↦ hs (ZFSet.mem_sdiff.mp hx).1) (fun k hk ↦ (both k hk).2)⟩

theorem Marks.dense (h : Marks V H) (hn : n ∈ ZFSet.omega) : Dense V (labels V) H n := by
  constructor
  · intro J hJ hs hu f hm hf
    obtain ⟨i, hi, hh, _⟩ := h.both hn hJ hs hu hm hf
    exact ⟨i, hi, hh⟩
  intro J hJ hs hu f hm hf
  obtain ⟨i, hi, _, hh⟩ := h.both hn hJ hs hu hm hf
  exact ⟨i, hi, hh⟩

end TopologyByExample.Forcing.LabelCovers.Build
