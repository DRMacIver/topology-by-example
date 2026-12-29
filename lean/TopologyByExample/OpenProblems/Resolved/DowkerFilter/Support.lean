/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DowkerFilter.Poset
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Supports of names for small blocks

A nice name for a subset of a ground set of size at most ℵ₁ uses
at most ℵ₁ coordinates. A fresh partial map can be combined with a
generic condition together with the witness for membership of a record.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowkerFilter.Internal

open TransitiveModel

open FarRelationRows

variable {M G : Set ZFSet.{u}} [TransitiveModel M]
  {K f X p q w E a B S d t y : ZFSet.{u}} {hk : K ∈ M}

/-- An exceptional set of coordinates supporting all the antichains in `f`. -/
theorem support (hc : HasAleph2CC M (poset hk)) (hx : X ∈ M) (hs : SmallIn M X)
    (hf : f ∈ M) (hff : ZFSet.IsFunc X (antichainsIn M (poset hk)) f) :
    ∃ E ∈ M, E ⊆ K ∧ SmallIn M E ∧
      ∀ a ∈ X, ∀ w ∈ apply f a, w ∈ (poset hk).P ∧ dom w ⊆ E := by
  have hr := ran_mem hf
  have ha : ∀ A ∈ ran f, A ∈ M ∧ (poset hk).IsAntichain A := by
    intro A hA
    obtain ⟨a, h⟩ := mem_ran.mp hA
    exact (mem_antichainsIn (poset hk)).mp (ZFSet.pair_mem_prod.mp (hff.1 h)).2
  have hq := sUnion_mem hr
  have ht := hasInjectionIn_sUnion_of_aleph1 hr (smallIn_ran hs hx hf hff)
    fun A hA ↦ hc A (ha A hA).1 (ha A hA).2
  have hp : ZFSet.sUnion (ran f) ⊆ (poset hk).P := by
    intro w hw
    obtain ⟨A, hA, hw⟩ := ZFSet.mem_sUnion.mp hw
    exact (ha A hA).2.1 hw
  refine ⟨dom (ZFSet.sUnion (ZFSet.sUnion (ran f))), dom_mem (sUnion_mem hq), ?_,
    hasInjectionIn_dom_sUnion aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In hq ht ?_,
    fun a ha' w hw ↦ ?_⟩
  · intro x hx
    obtain ⟨b, hb⟩ := mem_dom.mp hx
    obtain ⟨w, hw, hb⟩ := ZFSet.mem_sUnion.mp hb
    exact (ZFSet.pair_mem_prod.mp (((mem_poset hk).mp (hp hw)).2.1 hb)).1
  · intro w hw
    obtain ⟨hm, -, -, hd⟩ := (mem_poset hk).mp (hp hw)
    exact smallIn_of_isCountableIn (dom_mem hm) hd
  · have hw' := ZFSet.mem_sUnion.mpr ⟨_, apply_mem_ran_of_isFunc hff ha', hw⟩
    refine ⟨hp hw', fun x hx ↦ ?_⟩
    obtain ⟨b, hb⟩ := mem_dom.mp hx
    exact mem_dom.mpr ⟨b, ZFSet.mem_sUnion.mpr ⟨w, hw', hb⟩⟩

/-- The generic conditions need only be united, so that no additional
coordinates in the domain of the fresh partial function are touched. -/
theorem combine (hg : IsGeneric (poset hk) G) (hp : p ∈ G) (hw : w ∈ G)
    (hq : q ∈ (poset hk).P) (he : dom w ⊆ E) (hf : Avoids q E (dom p)) :
    ∃ r ∈ (poset hk).P, (poset hk).Le r p ∧ w ⊆ r ∧ q ⊆ r := by
  have hu := union_mem_poset hg hp hw
  have hh : (poset hk).Compat (p ∪ w) q := by
    refine compat_of_partial_functions omega_mem isCardinalIn_omega subset_rfl
      (mem_poset hk) (le_iff hk) hu hq fun x b b' hb hb' ↦ ?_
    obtain ⟨hne, hnp⟩ := hf x (mem_dom.mpr ⟨b', hb'⟩)
    rcases ZFSet.mem_union.mp hb with h | h
    · exact (hnp (mem_dom.mpr ⟨b, h⟩)).elim
    · exact (hne (he (mem_dom.mpr ⟨b, h⟩))).elim
  obtain ⟨r, hr, hu', hq'⟩ := hh
  have h := ((le_iff hk).mp hu').2.2
  exact ⟨r, hr, (le_iff hk).mpr ⟨hr, hg.subset hp, fun _ hz ↦ h (ZFSet.mem_union.mpr (.inl hz))⟩,
    fun _ hz ↦ h (ZFSet.mem_union.mpr (.inr hz)), ((le_iff hk).mp hq').2.2⟩

theorem Ready.mono (h : Ready p a B y) (hs : p ⊆ q) : Ready q a B y :=
  ⟨fun l hl ↦ ⟨hs (h.1 l hl).1, hs (h.1 l hl).2⟩,
    fun l hl ↦ ⟨hs (h.2 l hl).1, hs (h.2 l hl).2⟩⟩

/-- A condition containing a witness for membership of a record, and
realizing the requested relations with that record. -/
def Hit (X f S B d t p : ZFSet.{u}) : Prop :=
  ∃ a ∈ X, ∃ w ∈ apply f a, w ⊆ p ∧ ∃ y ∈ S, Allow t d y ∧ Ready p a B y

theorem hit_definable (hx : X ∈ M) (hf : f ∈ M) (hs : S ∈ M)
    (hb : B ∈ M) (hd : d ∈ M) (_ht : t ∈ M) : Definable1 M (Hit X f S B d t) := by
  have h₀ : zfNat.{u} 0 ∈ M := zfNat_mem 0
  have h₁ : zfNat.{u} 1 ∈ M := zfNat_mem 1
  unfold Hit Allow Ready Fires
  zfdef [definable_fst (V := M), definable_snd (V := M)] <;>
    first | exact fun _ h ↦ fst_mem h | exact fun _ h ↦ snd_mem h

end TopologyByExample.Forcing.DowkerFilter.Internal
