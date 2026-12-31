/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Unions
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Combinatorics.Club

/-!
# Extending a labelled branch

A countable condition has a bound on all the ranks and labels in
use. A fresh record above this bound can be added on any branch.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I W p i v z a δ : ZFSet.{u}} {hI : I ∈ V}

/-- The ranks of all tags are below the ordinal `W`. -/
@[expose] def Ranked (I W : ZFSet.{u}) : Prop := ∀ i ∈ I, ∀ z ∈ i, fst z ∈ W

theorem mark_parts (hv : v ∈ marks I W) :
    fst v ∈ ZFSet.sUnion I ∧ snd v ∈ W ∧ v = ZFSet.pair (fst v) (snd v) := by
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hv
  simp only [fst_pair, snd_pair, hx, hy, and_self]

/-- A simultaneous strict bound on all the ranks and labels. -/
theorem bound (h : Ranked I (aleph1In V)) (hp : p ∈ (prep hI).P) :
    ∃ γ ∈ aleph1In V, ∀ a ∈ p, snd (snd a) ∈ γ ∧ ord (snd a) ∈ γ := by
  obtain ⟨hm, hs, hc, -⟩ := mem_prep.mp hp
  obtain ⟨γ, hg, hb⟩ := exists_countable_bound hm hc
    (R := fun a d ↦ snd (snd a) ∈ d ∧ ord (snd a) ∈ d) (by
      unfold ord
      zfdef [definable_fst (V := V), definable_snd (V := V)] <;>
        first | exact fun _ h ↦ fst_mem h | exact fun _ h ↦ snd_mem h)
    fun a ha ↦ by
      obtain ⟨hi, hv, hz, -⟩ := parts (hs ha)
      exact exists_mem_aleph1In_above (mark_parts hv).2.1 (h _ hi _ hz)
  refine ⟨_, hg, fun a ha ↦ ?_⟩
  obtain ⟨d, hd, hy, hx⟩ := hb a ha
  exact ⟨mem_aleph1In_trans hg hy hd, mem_aleph1In_trans hg hx hd⟩

private theorem insert_high (hp : p ∈ (prep hI).P) (ha : a ∈ records I (aleph1In V))
    (hy : ∀ b ∈ p, snd (snd b) ∈ snd (snd a)) (hx : ∀ b ∈ p, ord (snd b) ∈ ord (snd a)) :
    (prep hI).Le (insert a p) p := by
  obtain ⟨hm, hs, hc, hh⟩ := mem_prep.mp hp
  have ham := trans (records_mem hI aleph1In_mem) ha
  have he : Extends I (insert a p) p := by
    refine ⟨fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun i hi ↦
      ⟨i, hi, fun _ ↦ rfl, fun b hb hbi ho ↦ ?_⟩⟩
    rcases ZFSet.mem_insert_iff.mp hb with rfl | hb
    · obtain ⟨c, hc, h | h⟩ := ho
      · exact (ZFSet.mem_asymm h (hy c hc)).elim
      exact (ZFSet.mem_irrefl _ (h ▸ hy c hc)).elim
    rwa [← hbi, ← (parts (hs hb)).2.2.2]
  refine prep_le.mpr ⟨mem_prep.mpr ⟨insert_mem ham hm, fun _ h ↦
    (ZFSet.mem_insert_iff.mp h).elim (fun e ↦ e.symm ▸ ha) (fun h ↦ hs h),
    isCountableIn_insert ham hm hc, ?_⟩, hp, he⟩
  intro b hb c hc
  rcases ZFSet.mem_insert_iff.mp hb with rfl | hb' <;>
    rcases ZFSet.mem_insert_iff.mp hc with rfl | hc
  · refine ⟨fun _ h ↦ (ZFSet.mem_irrefl _ h).elim, fun _ ↦ ⟨rfl, fun x h e _ ↦ ?_⟩⟩
    rw [← e]
    have hm : x ∈ records I (aleph1In V) :=
      (ZFSet.mem_insert_iff.mp h).elim (fun e ↦ e.symm ▸ ha) (fun h ↦ hs h)
    rwa [← (parts hm).2.2.2]
  · exact ⟨fun _ h ↦ (ZFSet.mem_asymm h (hy _ hc)).elim,
      fun e ↦ (ZFSet.mem_irrefl _ (e ▸ hy _ hc)).elim⟩
  · exact ⟨fun _ _ ↦ hx _ hb', fun e ↦ (ZFSet.mem_irrefl _ (e ▸ hy _ hb')).elim⟩
  have h := hh b hb' c hc
  refine ⟨h.1, fun e ↦ ⟨(h.2 e).1, fun d hd h₁ h₂ ↦ ?_⟩⟩
  rcases ZFSet.mem_insert_iff.mp hd with rfl | hd
  · exact (ZFSet.mem_asymm h₂ (hy b hb')).elim
  exact ZFSet.mem_insert_of_mem _ ((h.2 e).2 d hd h₁ h₂)

/-- A new tag above the cut can be given its rank as label. -/
theorem extend (hp : p ∈ (prep hI).P) (hi : i ∈ I) (hz : z ∈ i)
    (hw : fst z ∈ aleph1In V) (hb : ∀ a ∈ p, snd (snd a) ∈ δ ∧ ord (snd a) ∈ δ)
    (hd : δ ∈ fst z) : ∃ q, (prep hI).Le q p ∧ ZFSet.pair i (ZFSet.pair z (fst z)) ∈ q := by
  have hr : ZFSet.pair i (ZFSet.pair z (fst z)) ∈ records I (aleph1In V) :=
    pair_mem_records.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sUnion.mpr ⟨_, hi, hz⟩, hw⟩,
      by rwa [fst_pair]⟩
  refine ⟨_, insert_high hp hr (fun a ha ↦ ?_) (fun a ha ↦ ?_), ZFSet.mem_insert _ _⟩
  · simpa only [snd_pair] using mem_aleph1In_trans hw (hb a ha).1 hd
  simpa only [snd_pair, ord, fst_pair] using mem_aleph1In_trans hw (hb a ha).2 hd

end TopologyByExample.Forcing.FreeBranches
