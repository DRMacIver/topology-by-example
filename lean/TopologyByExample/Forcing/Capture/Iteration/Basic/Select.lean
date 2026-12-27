/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Pool
public import TopologyByExample.Forcing.Internal.Selector

/-!
# Choice of entries with a prescribed guide

A ground-model selector chooses tags independently at the coordinates
of the guide. This yields, for example, extensions with any prescribed
enlargement of the original guide.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
variable {i j k f g p q r e e' e'' n ξ η : ZFSet.{u}}

open CapturePatterns

/-- Build a condition with the prescribed guide, subject to a definable relation at each entry. -/
theorem select (C : Plan V wide) {hi : i ∈ V} (hg : g ∈ (C.sys.poset hi).P)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R)
    (h : ∀ j n, ZFSet.pair j n ∈ g → ∃ ξ ∈ aleph1In V, R j (ZFSet.pair n ξ)) :
    ∃ p, C.Valid i p ∧ guide p C.indices = g ∧ ∀ j ∈ dom p, R j (apply p j) := by
  obtain ⟨hg, hsub⟩ := System.mem_poset.mp hg
  have hgm := C.sys.internal hg
  have hgf := C.sys.function hg
  let S (j e : ZFSet.{u}) :=
    R j e ∧ ∃ n ∈ C.indices, ∃ ξ ∈ aleph1In V, ZFSet.pair j n ∈ g ∧ e = ZFSet.pair n ξ
  have hom := C.indices_mem
  have hα : aleph1In V ∈ V := aleph1In_mem
  have hS : Definable2 V S := by
    unfold S
    zfdef [hR]
  have he : ∀ j ∈ dom g, ∃ e ∈ entries V wide, S j e := by
    intro j hj
    obtain ⟨n, hn⟩ := mem_dom.mp hj
    obtain ⟨ξ, hξ, h'⟩ := h j n hn
    have hω := C.sys.value hg hn
    exact ⟨_, mem_entries.mpr ⟨hω, hξ⟩, h', n, hω, ξ, hξ, hn, rfl⟩
  obtain ⟨p, hpm, hf, hgood⟩ := exists_selector_of_definable (dom_mem hgm) (entries_mem wide) hS he
  have hd := dom_eq_of_isFunc hf
  have hp := isFunction_of_isFunc hf
  have hguide : guide p C.indices = g := by
    ext z
    constructor
    · intro hz
      obtain ⟨j, hj, n, -, rfl, ξ, hξ⟩ := ZFSet.mem_pairSep.mp hz
      obtain ⟨m, -, η, -, hm, heq⟩ := (hgood j (hd ▸ hj)).2
      have hn := (ZFSet.pair_inj.mp ((apply_eq_of_mem hp hξ).symm.trans heq)).1
      exact hn.symm ▸ hm
    intro hz
    obtain ⟨j, n, rfl⟩ := hgf.1 _ hz
    have hj := mem_dom.mpr ⟨n, hz⟩
    obtain ⟨m, hm, η, -, hm', heq⟩ := (hgood j hj).2
    have hnm := hgf.2 j n m hz hm'
    subst m
    exact pair_mem_guide.mpr ⟨hm, η, heq ▸ pair_apply_mem hp (hd.symm ▸ hj)⟩
  refine ⟨p, ⟨hpm, ?_, hp, by rw [hd]; exact hsub, by rw [hguide]; exact hg⟩, hguide,
    fun j hj ↦ (hgood j (hd ▸ hj)).1⟩
  intro z hz
  obtain ⟨j, hj, e, he, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨C.sys.dom_subset hg hj, he⟩

/-- Enlarge the guide to any extending pattern while leaving all old entries unchanged. -/
theorem Valid.enlarge (hp : C.Valid i p) {hi : i ∈ V} (hg : g ∈ (C.sys.poset hi).P)
    (h : guide p C.indices ⊆ g) : ∃ q, C.Valid i q ∧ guide q C.indices = g ∧ p ⊆ q := by
  let R (j e : ZFSet.{u}) := j ∈ dom p → e = apply p j
  have hpm := hp.mem
  have hR : Definable2 V R := by
    unfold R
    zfdef [apply_def (V := V), apply_internal (V := V)]
  have H : ∀ j n, ZFSet.pair j n ∈ g → ∃ ξ ∈ aleph1In V, R j (ZFSet.pair n ξ) := by
    intro j n hn
    by_cases hj : j ∈ dom p
    · obtain ⟨m, -, ξ, hξ, hm, heq⟩ := hp.parts hj
      have he := (C.sys.function (System.mem_poset.mp hg).1).2 j m n (h hm) hn
      subst m
      exact ⟨ξ, hξ, fun _ ↦ heq.symm⟩
    exact ⟨_, omega_subset_aleph1In (zfNat_mem_omega 0), fun hj' ↦ (hj hj').elim⟩
  obtain ⟨q, hq, he, hR'⟩ := C.select hg hR H
  refine ⟨q, hq, he, fun z hz ↦ ?_⟩
  obtain ⟨j, e, rfl⟩ := hp.fn.1 _ hz
  have hj := mem_dom.mpr ⟨e, hz⟩
  have hj' : j ∈ dom q := by
    rw [← hq.dom_eq, he]
    obtain ⟨n, -, _, -, hn, -⟩ := hp.parts hj
    exact mem_dom.mpr ⟨n, h hn⟩
  rw [← apply_eq_of_mem hp.fn hz, ← hR' j hj' hj]
  exact pair_apply_mem hq.fn hj'

end Plan

end TopologyByExample.Forcing.CaptureIteration
