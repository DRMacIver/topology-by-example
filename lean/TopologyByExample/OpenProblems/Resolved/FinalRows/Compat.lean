/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.Parts

/-!
# Amalgamation at a fixed set of active rows

When the two graphs activate the same rows, taking their union produces
no new eligible assignments for an old promise. Hence agreement of the
graphs suffices for compatibility.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FinalRows

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {Y F B F' B' L r x p q : ZFSet.{u}} {hy : Y ∈ V}

theorem active_union : Active (F ∪ F') r ↔ Active F r ∨ Active F' r := by
  constructor
  · rintro ⟨z, hz, rfl⟩
    exact (ZFSet.mem_union.mp hz).imp (fun h ↦ ⟨_, h, rfl⟩) (fun h ↦ ⟨_, h, rfl⟩)
  · exact Or.rec (fun h ↦ h.mono fun _ hz ↦ ZFSet.mem_union.mpr (.inl hz))
      (fun h ↦ h.mono fun _ hz ↦ ZFSet.mem_union.mpr (.inr hz))

theorem valid_union {H : ZFSet.{u}} (h : Valid H F B) (h' : Valid H F' B')
    (ha : ∀ r, Active F r ↔ Active F' r) : Valid H (F ∪ F') (B ∪ B') := by
  intro b hb a hm he k hk
  rcases ZFSet.mem_union.mp hb with hb | hb
  · have hh := he.mono (p := F) fun r hr ↦ (active_union.mp hr).elim id (ha r).mpr
    obtain ⟨n, hn, hkn, hh⟩ := h b hb a hm hh k hk
    exact ⟨n, hn, hkn, hh.mono fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)⟩
  · have hh := he.mono (p := F') fun r hr ↦ (active_union.mp hr).elim (ha r).mp id
    obtain ⟨n, hn, hkn, hh⟩ := h' b hb a hm hh k hk
    exact ⟨n, hn, hkn, hh.mono fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx)⟩

theorem Good.union (h : Good V Y F B) (h' : Good V Y F' B')
    (ha : ∀ r, Active F r ↔ Active F' r)
    (he : ∀ x b c, ZFSet.pair x b ∈ F → ZFSet.pair x c ∈ F' → b = c) :
    Good V Y (F ∪ F') (B ∪ B') := by
  refine ⟨union_mem h.fm h'.fm, fun _ hx ↦ (ZFSet.mem_union.mp hx).elim (h.sub ·) (h'.sub ·),
    ⟨fun z hz ↦ (ZFSet.mem_union.mp hz).elim (h.fn.1 z) (h'.fn.1 z), ?_⟩, ?_,
    union_mem h.bm h'.bm, fun _ hx ↦ (ZFSet.mem_union.mp hx).elim (h.bp ·) (h'.bp ·),
    isCountableIn_union h.bm h'.bm h.bc h'.bc, valid_union h.valid h'.valid ha⟩
  · intro x b c hb hc
    rcases ZFSet.mem_union.mp hb with hb | hb <;> rcases ZFSet.mem_union.mp hc with hc | hc
    exacts [h.fn.2 x b c hb hc, he x b c hb hc, (he x c b hc hb).symm, h'.fn.2 x b c hb hc]
  · exact dom_countable (union_mem h.fm h'.fm) (isCountableIn_union h.fm h'.fm h.countable
      h'.countable)

theorem compat (hp : p ∈ (order hy).P) (hq : q ∈ (order hy).P)
    (ha : ∀ r, Active (fst p) r ↔ Active (fst q) r)
    (he : ∀ x b c, ZFSet.pair x b ∈ fst p → ZFSet.pair x c ∈ fst q → b = c) :
    (order hy).Compat p q := by
  have h := ((good hp).union (good hq) ha he).mem hy
  refine ⟨_, h, le_iff.mpr ⟨h, hp, ?_⟩, le_iff.mpr ⟨h, hq, ?_⟩⟩
  · rw [fst_pair, snd_pair]
    exact ⟨fun _ hz ↦ ZFSet.mem_union.mpr (.inl hz), fun _ hz ↦ ZFSet.mem_union.mpr (.inl hz)⟩
  · rw [fst_pair, snd_pair]
    exact ⟨fun _ hz ↦ ZFSet.mem_union.mpr (.inr hz), fun _ hz ↦ ZFSet.mem_union.mpr (.inr hz)⟩

end TopologyByExample.Forcing.FinalRows
