/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Space
public import TopologyByExample.Forcing.Cardinals.CountableSubsets
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Hereditary separability from tightness along the fibres

For a subset `D` of the terminal paths, choose a height at each path in the remainder.
The corresponding fibre either misses `D` or lies in the closure of a countable part
of `D`. Countably many fibres suffice apart from a subspace with a countable base.
Both selections are made in the transitive model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

namespace Space

variable {T : Space.{u}} {V : Set ZFSet.{u}} [TransitiveModel V]
  {I D E x : ZFSet.{u}}

/-- Adherence is monotone in the set. -/
theorem Adh.mono (h : T.Adh D x) (hd : D ⊆ E) : T.Adh E x := by
  intro b hb hxb
  obtain ⟨y, hy, hyb⟩ := h b hb hxb
  exact ⟨y, hd hy, hyb⟩

/-- Adherence to a set implies adherence to every dense subset. -/
theorem Adh.of_dense (h : T.Adh D x) (hd : ∀ y ∈ D, T.Adh E y) : T.Adh E x := by
  intro b hb hxb
  obtain ⟨y, hy, hyb⟩ := h b hb hxb
  exact hd y hy b hb hyb

/-- Choose one countable witness per index and take their union in the model. -/
theorem collect (hI : I ∈ V) (hc : IsCountableIn V I) (hD : D ∈ V)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hp : Definable2 V P)
    (hex : ∀ i ∈ I, ∃ e ∈ cntSubsetsIn V D, P i e) :
    ∃ d ∈ V, d ⊆ D ∧ IsCountableIn V d ∧ ∀ i ∈ I, ∃ e, e ⊆ d ∧ P i e := by
  obtain ⟨f, hf, hfun, hs⟩ := exists_selector_of_definable hI (cntSubsetsIn_mem hD) hp hex
  have hr (e) (he : e ∈ ran f) : e ⊆ D ∧ IsCountableIn V e := by
    obtain ⟨i, h⟩ := mem_ran.mp he
    exact ((mem_cntSubsetsIn hD).mp (ZFSet.pair_mem_prod.mp (hfun.1 h)).2).2
  refine ⟨_, sUnion_mem (ran_mem hf), ?_,
    isCountableIn_sUnion_of_isCountableIn (ran_mem hf) (isCountableIn_ran hI hc hf hfun)
      (fun e he ↦ (hr e he).2), fun i hi ↦ ⟨_, ?_, hs i hi⟩⟩
  · intro x hx
    obtain ⟨e, he, hx⟩ := ZFSet.mem_sUnion.mp hx
    exact (hr e he).1 hx
  · intro x hx
    have hdi : i ∈ dom f := (dom_eq_of_isFunc hfun).symm ▸ hi
    exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr
      ⟨i, pair_apply_mem (isFunction_of_isFunc hfun) hdi⟩, hx⟩

private theorem fibre (h : T.Good V) (hc : T.Close V) (hD : D ∈ V) (hd : D ⊆ T.X)
    (p : ZFSet.{u}) (hp : p ∈ T.R) :
    ∃ a ∈ aleph1In V, ∃ d ∈ cntSubsetsIn V D, ∀ x ∈ D, T.At p a x → T.Adh d x := by
  by_cases ht : ∀ a ∈ aleph1In V, ∃ x ∈ D, T.At p a x
  · obtain ⟨d, hm, hs, hdc, hdp⟩ := hc D hD hd p hp ht
    obtain ⟨a, ha, hfull⟩ := h.sat d hm (fun _ h ↦ hd (hs h)) hdc p hp hdp
    exact ⟨a, ha, d, (mem_cntSubsetsIn hD).mpr ⟨hm, hs, hdc⟩, fun x hx ↦ hfull x (hd hx)⟩
  push Not at ht
  obtain ⟨a, ha, hmiss⟩ := ht
  exact ⟨a, ha, ∅, (mem_cntSubsetsIn hD).mpr
    ⟨empty_mem V, ZFSet.empty_subset _, isCountableIn_empty⟩,
    fun x hx he ↦ (hmiss x hx he).elim⟩

private theorem hit_open (hI : I ∈ V) (hc : IsCountableIn V I) (hD : D ∈ V) :
    ∃ d ∈ V, d ⊆ D ∧ IsCountableIn V d ∧
      ∀ b ∈ I, (∃ x ∈ D, x ∈ b) → ∃ x ∈ d, x ∈ b := by
  have hp : Definable2 V fun b e ↦ (∃ x ∈ D, x ∈ b) → ∃ x ∈ e, x ∈ b := by zfdef
  have hex (b) (_ : b ∈ I) :
      ∃ e ∈ cntSubsetsIn V D, (∃ x ∈ D, x ∈ b) → ∃ x ∈ e, x ∈ b := by
    by_cases hb : ∃ x ∈ D, x ∈ b
    · obtain ⟨x, hx, hxb⟩ := hb
      exact ⟨{x}, (mem_cntSubsetsIn hD).mpr ⟨singleton_mem (trans hD hx),
        fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hx, isCountableIn_singleton (trans hD hx)⟩,
        fun _ ↦ ⟨x, ZFSet.mem_singleton.mpr rfl, hxb⟩⟩
    exact ⟨∅, (mem_cntSubsetsIn hD).mpr ⟨empty_mem V, ZFSet.empty_subset _, isCountableIn_empty⟩,
      fun h ↦ (hb h).elim⟩
  obtain ⟨d, hm, hs, hdc, hh⟩ := collect hI hc hD hp hex
  refine ⟨d, hm, hs, hdc, fun b hb h ↦ ?_⟩
  obtain ⟨e, he, hhit⟩ := hh b hb
  obtain ⟨x, hx, hxb⟩ := hhit h
  exact ⟨x, he hx, hxb⟩

/-- The fibre condition implies hereditary separability of the terminal paths. -/
theorem hs_of_close (h : T.Good V) (hc : T.Close V) : T.HS V := by
  intro D hD hd
  have ht := h.tails_mem
  have hb := h.b_mem
  have hcd := cntSubsetsIn_mem hD
  have hp : Definable2 V fun p a ↦ ∃ d ∈ cntSubsetsIn V D,
      ∀ x ∈ D, T.At p a x → T.Adh d x := by
    unfold At Adh
    zfdef
  obtain ⟨f, hf, hfun, hs⟩ :=
    exists_selector_of_definable h.r_mem aleph1In_mem hp (fibre h hc hD hd)
  obtain ⟨E, hE, hEr, hEc, C, hC, _, hCc, hcover⟩ := h.cut f hf hfun
  have hp' : Definable2 V fun p d ↦ ∀ x ∈ D, T.At p (apply f p) x → T.Adh d x := by
    unfold At Adh
    zfdef
  obtain ⟨d, hm, hsd, hc1, ht⟩ := collect hE hEc hD hp' fun p he ↦ hs p (hEr he)
  obtain ⟨d', hm', hsd', hc2, hh⟩ := hit_open hC hCc hD
  refine ⟨_, union_mem hm hm', fun _ hy ↦ (ZFSet.mem_union.mp hy).elim
    (fun h ↦ hsd h) (fun h ↦ hsd' h), isCountableIn_union hm hm' hc1 hc2, fun x hx ↦ ?_⟩
  rcases hcover x (hd hx) with ⟨p, he, ha⟩ | hu
  · obtain ⟨e, he', he''⟩ := ht p he
    exact (he'' x hx ha).mono fun _ hy ↦ ZFSet.mem_union.mpr (.inl (he' hy))
  · intro b hb hxb
    obtain ⟨c, hci, hxc, hcb⟩ := hu b hb hxb
    obtain ⟨y, hy, hyc⟩ := hh c hci ⟨x, hx, hxc⟩
    exact ⟨y, ZFSet.mem_union.mpr (.inr hy), hcb hyc⟩

/-- Every point in the closure of a set of terminal paths is already in the closure of
a countable part of that set. -/
theorem tight_of_close (h : T.Good V) (hc : T.Close V) {p : ZFSet.{u}}
    (hD : D ∈ V) (hd : D ⊆ T.X) (hp : T.Adh D p) :
    ∃ d ∈ V, d ⊆ D ∧ IsCountableIn V d ∧ T.Adh d p := by
  obtain ⟨d, hm, hsub, hdc, hden⟩ := hs_of_close h hc D hD hd
  exact ⟨d, hm, hsub, hdc, hp.of_dense hden⟩

end Space

end TopologyByExample.Forcing.Tracked
