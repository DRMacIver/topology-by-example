/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Extension

/-!
# Absoluteness of the instructions and trace tests

Every test on a fixed trace uses only ground levels. The witnesses for lower limits are
sequences of entries from the register. No new such sequences appear in an extension adding
no countable subsets of old sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Extension

open TransitiveModel PPointLimit

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] (e : Extension V W)
  {H J K T a b R Z B g D f C A : ZFSet.{u}}

include e

theorem spread (ha : a ∈ V) : Spread W H a D ↔ Spread V H a D := by
  unfold Spread Derived
  rw [e.one, e.basic_eq ha]
  refine forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦ forall₂_congr fun b hb ↦ ?_
  rw [e.basic_eq (trans aleph1In_mem hb)]

theorem lower (ha : a ∈ V) (hA : A ∈ V) : Lower W H a A ↔ Lower V H a A := by
  unfold Lower Adh
  rw [e.one, e.basic_eq ha, e.sequences hA]
  refine forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦ exists_congr fun _ ↦
    and_congr_right fun _ ↦ forall₂_congr fun b hb ↦ ?_
  rw [e.basic_eq (trans aleph1In_mem hb)]

theorem answer (hJ : J ∈ V) (ha : a ∈ V) (hR : R ∈ V) :
    Answer W H J a R ↔ Answer V H J a R :=
  forall₂_congr fun _ hi ↦ and_congr (e.spread ha)
    (e.lower ha (plates_mem hJ ha hR (trans ha hi)))

theorem tested (hJ : J ∈ V) (ha : a ∈ V) (hg : g ∈ V) (hR : R ∈ V) :
    Tested W H J a g R ↔ Tested V H J a g R :=
  and_congr (e.spread ha) (e.lower ha (readPlates_mem hJ ha hg hR))

theorem good (hJ : J ∈ V) (hK : K ∈ V) (hg : g ∈ V) :
    Good W H J K g ↔ Good V H J K g := by
  unfold Good Model.height
  rw [e.one]
  exact forall₂_congr fun _ hR ↦ e.tested hJ (inter_mem hK aleph1In_mem) hg (trans hK hR)

theorem ready (ha : a ∈ V) (hb : b ∈ V) : Ready W H J a b R Z B ↔ Ready V H J a b R Z B := by
  unfold Ready PreSpread Derived PreLower Adh
  rw [e.basic_eq ha, e.basic_eq hb, e.finite (basic_mem hb)]

theorem accumulates : Accumulates W H a R ↔ Accumulates V H a R := by
  unfold Accumulates
  rw [e.one]
  refine exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
    exists_congr fun _ ↦ and_congr_right fun _ ↦ forall₂_congr fun _ hc ↦ ?_
  rw [e.basic_eq (trans aleph1In_mem hc)]

theorem recurrent : Recurrent W H f ↔ Recurrent V H f := by
  unfold Recurrent
  rw [e.one, e.sequences omega_mem]
  refine exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
    exists_congr fun _ ↦ and_congr_right fun _ ↦ exists_congr fun _ ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦ forall₂_congr fun _ hc ↦ ?_
  rw [e.basic_eq (trans aleph1In_mem hc)]

theorem paths_eq : paths W C = paths V C := by
  unfold paths
  rw [e.sequences omega_mem]

theorem codes_eq (ha : a ∈ aleph1In V) : codes W a = codes V a := by
  have hav := trans aleph1In_mem ha
  have hc := isCountableIn_of_mem_aleph1In ha
  have ht := isCountableIn_prod hav (prod_mem hav hav) hc (isCountableIn_prod hav hav hc hc)
  unfold codes
  rw [e.power (prod_mem omega_mem omega_mem)
    (isCountableIn_prod omega_mem omega_mem isCountableIn_omega isCountableIn_omega),
    e.power (prod_mem omega_mem (triples_mem hav))
      (isCountableIn_prod omega_mem (triples_mem hav) isCountableIn_omega ht)]

theorem exclusions (ha : a ∈ aleph1In V) (h : Exclusions V H a Z B) : Exclusions W H a Z B :=
  ⟨e.sub h.1, h.2.1, e.countable h.2.2.1, e.sub h.2.2.2.1, e.countable h.2.2.2.2.1,
    fun Q hQ ↦ ⟨(e.closed ha).mpr (h.2.2.2.2.2 Q hQ).1,
      e.countable (h.2.2.2.2.2 Q hQ).2⟩⟩

/-- All the instructions remain valid. -/
theorem instructions (ht : T ∈ V) (hj : J ∈ V) (h : Instructions V T H J) :
    Instructions W T H J where
  fixed := by
    rw [e.one]
    intro a ha hs
    have hav := trans aleph1In_mem ha
    exact (e.answer hj hav (apply_mem ht hav)).mpr (h.fixed a ha hs)
  select := by
    rw [e.one]
    intro a ha hs
    rw [e.codes_eq ha]
    intro C hC
    obtain ⟨b, hb, hab, Z, B, hE, hh⟩ := h.select a ha hs C hC
    have hav := trans aleph1In_mem ha
    have hcv := trans (codes_mem hav) hC
    refine ⟨b, hb, hab, Z, B, e.exclusions ha hE, ?_⟩
    rw [e.paths_eq]
    rintro ⟨r, hr, hy⟩
    obtain ⟨r', hr', hy'⟩ := hh ⟨_, hr, (e.ready hav (trans aleph1In_mem hb)).mp hy⟩
    exact ⟨r', hr', (e.answer hj hav (output_mem hav hcv (trans (paths_mem hcv) hr'))).mpr hy'⟩
  avoid := by
    rw [e.one]
    intro a ha hs
    rw [e.codes_eq ha]
    intro C hC
    obtain ⟨Z, hz, hc, hh⟩ := h.avoid a ha hs C hC
    refine ⟨Z, e.sub hz, e.countable hc, ?_⟩
    rw [e.paths_eq]
    intro hy
    obtain ⟨r, hr, he⟩ := hh hy
    exact ⟨r, hr, e.accumulates.mpr he⟩
  recur := by
    rw [e.sequences hj]
    exact fun f hf ↦ e.recurrent.mpr (h.recur f hf)

end TopologyByExample.Forcing.SplittingLimit.Extension
