/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Register
public import TopologyByExample.Forcing.SplittingLimit.Build.Exclusions

/-!
# Activating requests for families of perfect sets

In a perfect lift, a single whole fibre inside a cylinder gives a relatively open
set of such witnesses. We can thus discard every projection of any finite list of
active records. We allow a different family at each index, for use with the tails
of a sequence of registered sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {a b H Q R J A D Y z n j C U F B : ZFSet.{u}}

/-- Codes from the register whose ranks are no higher than b. -/
def Family (J b A : ZFSet.{u}) : Prop := ∀ j ∈ A, j ∈ J ∧ fst j ⊆ b

/-- Available subsets of level b for the family A. -/
def sources (V : Set ZFSet.{u}) [TransitiveModel V] (H b A : ZFSet.{u}) :=
  ZFSet.sep (fun D ↦ ∃ j ∈ A, D = lift H b j) (levels V)

/-- Request sets from the given sequence of families. -/
def familyRequest (V : Set ZFSet.{u}) [TransitiveModel V] (H b Y : ZFSet.{u})
    (G : ZFSet.{u} → ZFSet.{u}) :=
  pack b b Y (series V (fun n ↦ sources V H b (G n)))

theorem mem_sources : D ∈ sources V H b A ↔
    D ∈ levels V ∧ ∃ j ∈ A, D = lift H b j := ZFSet.mem_sep

theorem sources_mem (hh : H ∈ V) (hb : b ∈ V) (ha : A ∈ V) : sources V H b A ∈ V :=
  sep_mem_of_definable (by zfdef) levels_mem

theorem sources_power (hh : H ∈ V) (hb : b ∈ V) (ha : A ∈ V) :
    sources V H b A ∈ powersetIn V (levels V) :=
  (mem_powersetIn levels_mem).mpr ⟨sources_mem hh hb ha, ZFSet.sep_subset⟩

theorem lift_source (h : Frame V a H) (hb : b ∈ insert a a)
    (ha : A ∈ V) (hj : j ∈ A) : lift H b j ∈ sources V H b A :=
  mem_sources.mpr ⟨h.bound hb (lift_mem h.mem (h.at_mem hb) (trans ha hj)) ZFSet.sep_subset,
    j, hj, rfl⟩

theorem family_block {G : ZFSet.{u} → ZFSet.{u}} (hh : H ∈ V) (hb : b ∈ V)
    (hn : n ∈ ZFSet.omega) (ha : G n ∈ V) :
    block (focus (familyRequest V H b Y G) z) n = sources V H b (G n) := by
  rw [block, book_focus, familyRequest, book_pack]
  exact series_apply hn (sources_power hh hb ha)

private theorem lift_choices (h : Working V a H Q R) (hr : Register V a H Q J)
    (hb : b ∈ insert a a) (hj : j ∈ J) (hl : fst j ⊆ b) (hz : z ∈ apply H b)
    (hu : U ∈ basic V a) (hi : Within H b a (lift H b j) z U)
    (hf : F ∈ finSubsetsIn V R) (hc : B ∈ pool V b) :
    ∃ d ∈ lift H b j, d ≠ z ∧ d ∉ B ∧ d ∉ exclusion V b F ∧ Inside (apply H a) b d U := by
  have hw := h.frame
  have hm := hw.at_mem hb
  obtain ⟨d, hd, _, he⟩ := hi
  obtain ⟨W, hW, hh, hW'⟩ := hw.shrink hb (mem_lift.mp hd).1 hu he
  have hev := trans (finSubsetsIn_mem h.act.mem) hf
  have ht := exclusion_mem hm hev
  have hfm := trans (pool_mem hm) hc
  have hx := trans (hw.level hb) hz
  obtain ⟨hs, hff⟩ := (mem_finSubsetsIn_iff h.act.mem).mp hf
  have hce := exclusion_count hm hev (isCountableIn_of_finite hev hff)
    (fun _ hr ↦ h.act.sound _ (hs hr))
  have hcb := isCountableIn_of_finite hfm (pool_finite hm hc)
  obtain ⟨x, hx, hhx, ho⟩ := (hr.lifted h hj hb hl).exists_outside hm
    (lift_mem hw.mem hm (trans hr.mem hj)) hW ⟨_, hd, hh⟩
    (insert_mem hx (union_mem hfm ht))
    (isCountableIn_insert hx (union_mem hfm ht) (isCountableIn_union hfm ht hcb hce))
  simp only [ZFSet.mem_insert_iff, ZFSet.mem_union, not_or] at ho
  exact ⟨x, hx, ho.1, ho.2.1, ho.2.2,
    fun y hy he ↦ hW' y hy (Inside.of_hits hhx _ (basic_support hm hW) y hy he)⟩

private theorem one_plate (h : Working V a H Q R) (hr : Register V a H Q J)
    (hb : b ∈ insert a a) (hs : Family J b A) (hz : z ∈ apply H b)
    (ha : Adh V b (combined H b A) z) (hp : PreLower V H b a A (forked H a b))
    (hc : C ∈ finSubsetsIn V (basic V a)) (ht : ∀ U ∈ C, Meets (apply H a) b z U) :
    ∃ j ∈ A, ∀ U ∈ C, Within H b a (lift H b j) z U := by
  by_cases hf : Fork (apply H a) b z
  · exact hp z (mem_forked.mpr ⟨hz, hf⟩) ha C hc ht
  obtain ⟨W, hw, hh, hw'⟩ := h.frame.common_unsplit hb hf hc ht
  obtain ⟨x, hx, hx'⟩ := ha _ hw hh
  obtain ⟨_, j, hj, hm⟩ := mem_combined.mp hx
  have hv := h.frame.at_mem hb
  have hz' := trans (h.frame.level hb) hz
  obtain ⟨hj', hl⟩ := hs _ hj
  obtain ⟨d, hd, hg, he⟩ := (hr.lifted h hj' hb hl).exists_outside hv
    (lift_mem h.frame.mem hv (trans hr.mem hj')) hw ⟨x, hm, hx'⟩
    (singleton_mem hz') (isCountableIn_singleton hz')
  exact ⟨j, hj, fun U hu ↦ ⟨d, hd, fun h ↦ he (ZFSet.mem_singleton.mpr h), fun y hy hcut ↦
    hw' U hu y hy (Inside.of_hits hg _ (basic_support hv hw) y hy hcut)⟩⟩

theorem family_fresh {G : ZFSet.{u} → ZFSet.{u}} (h : Working V a H Q R)
    (hr : Register V a H Q J) (hb : b ∈ insert a a) (hy : Y ⊆ apply H b)
    (ha : ∀ n ∈ ZFSet.omega, G n ∈ V)
    (hs : ∀ n ∈ ZFSet.omega, Family J b (G n))
    (hh : ∀ n ∈ ZFSet.omega, ∀ z ∈ Y, Adh V b (combined H b (G n)) z)
    (hp : ∀ n ∈ ZFSet.omega, PreLower V H b a (G n) (forked H a b)) :
    Fresh V a H R (familyRequest V H b Y G) := by
  refine ⟨?_, fun z hz n hn F hf C hc ht ↦ ?_⟩
  · simp only [Form, familyRequest, low_pack, high_pack, pin_pack, book_pack]
    exact ⟨trivial, series_subset V _, hb, hb, fun _ h ↦ h, hy, .inl trivial⟩
  rw [familyRequest, pin_pack] at hz
  have hz' := cut_self (h.frame.subset hb (hy hz))
  rw [family_block h.frame.mem (h.frame.at_mem hb) hn (ha n hn)]
  simp only [familyRequest, low_focus, high_focus, pin_focus, centre_focus, low_pack,
    high_pack, hz'] at ht ⊢
  obtain ⟨j, hj, hj'⟩ := one_plate h hr hb (hs n hn) (hy hz) (hh n hn z hz)
    (hp n hn) hc ht
  obtain ⟨hjm, hl⟩ := hs n hn _ hj
  refine ⟨_, lift_source h.frame hb (ha n hn) hj, h.frame.visible hb ZFSet.sep_subset,
    fun U hu B hB ↦ ?_⟩
  obtain ⟨d, hd, hn, ho, he, hi⟩ := lift_choices h hr hb hjm hl (hy hz)
    (subset_of_mem_finSubsetsIn (basic_mem h.frame.am) hc hu) (hj' U hu) hf hB
  refine ⟨d, hd, hn, ho, ?_, hi⟩
  apply free_of_not_mem (V := V)
  · rw [low_focus, low_pack]
    exact (h.frame.closed _ hb).1 (mem_lift.mp hd).1
  rwa [low_focus, low_pack]

end TopologyByExample.Forcing.SplittingLimit.Build
