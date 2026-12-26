/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Select
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Projection

/-!
# Amalgamation at agreeing guides

A common extension obtained by choosing a meet at each coordinate
can retain every entry where the two conditions were identical. In
particular a common prefix can be fixed throughout.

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

/-- The union of two agreeing guides is a guide in the same pattern order. -/
theorem Valid.guide_union_mem (hp : C.Valid i p) (hq : C.Valid i q)
    (h : Agree (guide p C.indices) (guide q C.indices)) (hi : i ∈ V) :
    guide p C.indices ∪ guide q C.indices ∈ (C.sys.poset hi).P := by
  refine System.mem_poset.mpr ⟨C.sys.union hp.pattern hq.pattern h, ?_⟩
  intro j hj
  obtain ⟨n, hn⟩ := mem_dom.mp hj
  exact (ZFSet.mem_union.mp hn).elim
    (fun h ↦ hp.bound (hp.dom_eq ▸ mem_dom.mpr ⟨n, h⟩))
    (fun h ↦ hq.bound (hq.dom_eq ▸ mem_dom.mpr ⟨n, h⟩))

namespace Iter

variable (I : C.Iter f i)
include I

/-- For two conditions with the same guide choose a common extension with this guide,
preserving all entries where the conditions were identical. -/
theorem meet_same (hp : C.Valid i p) (hq : C.Valid i q)
    (hg : guide p C.indices = guide q C.indices) :
    ∃ r, I.poset.Le r p ∧ I.poset.Le r q ∧ guide r C.indices = guide p C.indices ∧
      ∀ j ∈ dom r, apply p j = apply q j → apply r j = apply p j := by
  let R (j e : ZFSet.{u}) := (apply p j = apply q j → e = apply p j) ∧
    ∀ u ∈ C.pool j, Test f j u e (apply p j) ∧ Test f j u e (apply q j)
  have hpm := hp.mem
  have hqm := hq.mem
  have hfm := I.book
  have hR : Definable2 V R := by
    unfold R Test
    zfdef [C.pool_def, C.pool_internal, apply_def (V := V), apply_internal (V := V)]
  have h : ∀ j n, ZFSet.pair j n ∈ guide p C.indices → ∃ ξ ∈ aleph1In V, R j (ZFSet.pair n ξ) := by
    intro j n hn
    have hj : j ∈ dom p := hp.dom_eq ▸ mem_dom.mpr ⟨n, hn⟩
    have hn' := hg ▸ hn
    have hj' : j ∈ dom q := hq.dom_eq ▸ mem_dom.mpr ⟨n, hn'⟩
    obtain ⟨ξ, hξ, he⟩ := (hp.guide_iff hj).mp hn
    obtain ⟨η, hη, he'⟩ := (hq.guide_iff hj').mp hn'
    have L := I.laws j (hp.bound hj)
    by_cases heq : apply p j = apply q j
    · refine ⟨ξ, hξ, fun _ ↦ he.symm, fun u hu ↦ ?_⟩
      rw [← he, ← heq]
      have hr := L.refl (mem_pool.mp hu) (hp.entry hj)
      exact ⟨hr, hr⟩
    obtain ⟨ζ, hζ, hm⟩ := L.meet (pair_mem_guide.mp hn).1 hξ hη
    refine ⟨ζ, hζ, fun h ↦ (heq h).elim, ?_⟩
    rw [he, he']
    exact hm
  obtain ⟨r, hr, hgr, hR'⟩ := C.select (hp.guide_mem I.mem) hR h
  have h₁ : dom r = dom p := by rw [← hr.dom_eq, hgr, hp.dom_eq]
  have h₂ : dom r = dom q := by rw [← hr.dom_eq, hgr, hg, hq.dom_eq]
  refine ⟨r, I.le_iff.mpr ⟨hr, hp, fun _ hj ↦ h₁.symm ▸ hj, ?_⟩,
    I.le_iff.mpr ⟨hr, hq, fun _ hj ↦ h₂.symm ▸ hj, ?_⟩, hgr, fun j hj ↦ (hR' j hj).1⟩
  · intro j hj
    exact ((hR' j (h₁.symm ▸ hj)).2 _ (mem_pool.mpr (hr.cut (trans I.mem (hp.bound hj))))).1
  · intro j hj
    exact ((hR' j (h₂.symm ▸ hj)).2 _ (mem_pool.mpr (hr.cut (trans I.mem (hq.bound hj))))).2

/-- Take a common extension preserving any common restriction, with guide the union. -/
theorem meet_cut (hp : C.Valid i p) (hq : C.Valid i q)
    (ha : Agree (guide p C.indices) (guide q C.indices))
    (hc : restrict p j = restrict q j) :
    ∃ r, I.poset.Le r p ∧ I.poset.Le r q ∧
      guide r C.indices = guide p C.indices ∪ guide q C.indices ∧
      restrict r j = restrict p j := by
  have hg := hp.guide_union_mem hq ha I.mem
  obtain ⟨p', hp', he, hsub⟩ := hp.enlarge hg fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  obtain ⟨q', hq', he', hsub'⟩ := hq.enlarge hg fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  obtain ⟨r, h₁, h₂, hr, h⟩ := I.meet_same hp' hq' (he.trans he'.symm)
  have hr' := I.mem_iff.mp h₁.mem_left
  have hg' := hr.trans he
  have hf (k a : ZFSet.{u}) (hk : k ∈ j) (hka : ZFSet.pair k a ∈ p) : apply r k = a := by
    have hka' : ZFSet.pair k a ∈ q :=
      (pair_mem_restrict.mp (show ZFSet.pair k a ∈ restrict q j by
        rw [← hc]; exact pair_mem_restrict.mpr ⟨hka, hk⟩)).1
    have hkr := (I.le_iff.mp h₁).2.2.1 (mem_dom.mpr ⟨a, hsub hka⟩)
    have hpa := apply_eq_of_mem hp'.fn (hsub hka)
    have hqa := apply_eq_of_mem hq'.fn (hsub' hka')
    exact (h k hkr (hpa.trans hqa.symm)).trans hpa
  refine ⟨r, I.poset.le_trans h₁ (I.le_of_subset hp' hp hsub),
    I.poset.le_trans h₂ (I.le_of_subset hq' hq hsub'), hg', ?_⟩
  ext z
  constructor
  · intro hz
    obtain ⟨hz, k, hk, a, rfl⟩ := mem_restrict.mp hz
    have hkr := mem_dom.mpr ⟨a, hz⟩
    rw [← hr'.dom_eq, hg'] at hkr
    obtain ⟨n, hn⟩ := mem_dom.mp hkr
    have hkp : k ∈ dom p := by
      rcases ZFSet.mem_union.mp hn with hkp | hkq
      · exact hp.dom_eq ▸ mem_dom.mpr ⟨n, hkp⟩
      obtain ⟨b, hb⟩ := mem_dom.mp (show k ∈ dom q from hq.dom_eq ▸ mem_dom.mpr ⟨n, hkq⟩)
      exact mem_dom.mpr ⟨_, (pair_mem_restrict.mp (show ZFSet.pair k b ∈ restrict p j by
        rw [hc]; exact pair_mem_restrict.mpr ⟨hb, hk⟩)).1⟩
    obtain ⟨b, hb⟩ := mem_dom.mp hkp
    have hab := (apply_eq_of_mem hr'.fn hz).symm.trans (hf k b hk hb)
    exact pair_mem_restrict.mpr ⟨hab.symm ▸ hb, hk⟩
  intro hz
  obtain ⟨hz, k, hk, a, rfl⟩ := mem_restrict.mp hz
  have hkr := (I.le_iff.mp h₁).2.2.1 (mem_dom.mpr ⟨a, hsub hz⟩)
  exact pair_mem_restrict.mpr ⟨hf k a hk hz ▸ pair_apply_mem hr'.fn hkr, hk⟩

/-- Compatibility follows from agreement of guides. -/
theorem compat_of_agree (hp : C.Valid i p) (hq : C.Valid i q)
    (ha : Agree (guide p C.indices) (guide q C.indices)) : I.poset.Compat p q := by
  have he : restrict p ∅ = restrict q ∅ := by
    ext z
    simp [mem_restrict]
  obtain ⟨r, h₁, h₂, -, -⟩ := I.meet_cut hp hq ha he
  exact ⟨r, h₁.mem_left, h₁, h₂⟩

end Iter

end Plan

end TopologyByExample.Forcing.CaptureIteration
