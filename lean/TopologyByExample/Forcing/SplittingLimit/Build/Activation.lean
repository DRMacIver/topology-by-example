/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Losses

/-!
# Activating countably many requests together

Choose and add the rows in a single step, retaining the previous rows. The new records
supply the given requests. This formulation also specifies where every new record came
from, so one may track which centres already have more than one lift.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {a K R T S : ZFSet.{u}}

/-- No auxiliary data are stored in the record code or in its sequence of blocks. -/
def Encoded (r : ZFSet.{u}) : Prop :=
  r = pack (low r) (high r) (pin r) (book r) ∧
  ∀ p ∈ book r, ∃ n ∈ ZFSet.omega, p = ZFSet.pair n (block r n)

theorem Plan.Run.encoded {B : Plan V} {f t : ZFSet.{u}} (h : B.Run f) (ht : t ∈ B.T) :
    Encoded (B.newRow f t) := by
  refine ⟨by simp [newRow], fun p hp ↦ ?_⟩
  rw [newRow, book_pack] at hp
  obtain ⟨n, hn, E, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hp).1
  have he := (ZFSet.mem_sep.mp hp).2
  rw [fst_pair, snd_pair] at he
  exact ⟨n, hn, by rw [h.block_eq ht hn, he]⟩

/-- The old records plus records for the new tasks, with no other additions. -/
structure Adds (R T S : ZFSet.{u}) : Prop where
  old : R ⊆ S
  serves : ∀ t ∈ T, ∃ r ∈ S, Supplies r t
  source : ∀ r ∈ S, r ∈ R ∨ ∃ t ∈ T, Supplies r t
  encoded : ∀ r ∈ S, r ∈ R ∨ Encoded r

/-- Countably many well-supplied tasks can all be activated at once. -/
theorem Active.activate (h : Active V a K R) (ha : a ∈ V) (hc : IsCountableIn V a)
    (hK : K ∈ V) (hT : T ∈ V) (htc : IsCountableIn V T)
    (ht : ∀ t ∈ T, Target a t) (hs : ∀ t ∈ T, Stock V a K R t) :
    ∃ S, Active V a K S ∧ Adds R T S := by
  obtain ⟨e, he, ie⟩ := isCountableIn_prod hT omega_mem htc isCountableIn_omega
  obtain ⟨g, hg, ig⟩ := h.count
  obtain ⟨l, hl, il⟩ := basic_countable ha hc
  let B : Plan V := ⟨a, K, R, T, e, g, l, ha, hc, hK, hT, htc, he, hg, hl,
    ie, ig, il, h, ht, hs⟩
  obtain ⟨f, hf⟩ := B.exists_run
  obtain ⟨A, hA, hac, ha'⟩ := countable_image B.tm B.tc (B.new_definable hf.1)
    (fun _ hm ↦ B.new_mem hf.1 (trans B.tm hm))
  have hm : ∀ r, r ∈ R ∪ A ↔ r ∈ R ∨ ∃ t ∈ B.T, r = B.newRow f t :=
    fun r ↦ ZFSet.mem_union.trans (or_congr Iff.rfl (ha' r))
  refine ⟨R ∪ A, ⟨union_mem h.mem hA, isCountableIn_union h.mem hA h.count hac, ?_, ?_, ?_⟩,
    ⟨fun _ hr ↦ ZFSet.mem_union.mpr (.inl hr), fun t ht ↦
      ⟨_, (hm _).mpr (.inr ⟨t, ht, rfl⟩), hf.supplies ht⟩, ?_, ?_⟩⟩
  · intro r hr
    rcases (hm _).mp hr with hr | ⟨_, ht, rfl⟩
    · exact h.sound _ hr
    exact hf.sound ht
  · intro r hr
    rcases (hm _).mp hr with hr | ⟨_, ht, rfl⟩
    · exact h.grows _ hr
    exact hf.grows ht
  · intro r hr q hq
    rcases (hm _).mp hr with hr | ⟨_, ht, rfl⟩ <;>
      rcases (hm _).mp hq with hq | ⟨_, hu, rfl⟩
    · exact h.sparse _ hr _ hq
    · exact hf.old_new hr hu
    · exact hf.new_old ht hq
    exact hf.new_new ht hu
  · intro r hr
    rcases (hm _).mp hr with hr | ⟨t, ht, rfl⟩
    · exact .inl hr
    exact .inr ⟨t, ht, hf.supplies ht⟩
  intro r hr
  rcases (hm _).mp hr with hr | ⟨t, ht, rfl⟩
  · exact .inl hr
  exact .inr (hf.encoded ht)

end TopologyByExample.Forcing.SplittingLimit.Build
