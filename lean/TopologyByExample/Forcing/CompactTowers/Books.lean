/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Books
public import TopologyByExample.Forcing.TightnessModels.FreeStages
import TopologyByExample.Forcing.FarRelationRows.Components

/-!
# Two bookkeeping functions beside five reserved stages

Read the two coordinates of a single entry. Both are empty at every
reserved stage. The first schedules the partition and Q-set tasks. The
second schedules the tower requests when the first has the empty value.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactTowers

open TransitiveModel ProperIteration CompactPoints BoundedQSet FarRelationRows
open PartitionForcing (small_trans small_mem small_empty small_pair)

variable {M : CTM.{u}} {b b' c : ZFSet.{u}}

/-- The two schedules leave the reserved stages free, and all pairs of
values occur at arbitrarily late unreserved stages. -/
structure Books (M : CTM.{u}) (b b' : ZFSet.{u}) : Prop where
  task : IsBookkeeping M b
  tower : TowerCoding.ServesFreeStages M b b'
  clear : ∀ β, ¬ IsFree M β → ZFSet.pair β ∅ ∈ b ∧ ZFSet.pair β ∅ ∈ b'
  late : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
    ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ IsFree M β ∧ ZFSet.pair β ∅ ∈ b ∧ ZFSet.pair β x ∈ b'

private theorem small_fst {V : Set ZFSet.{u}} [TransitiveModel V]
    (h : c ∈ PartitionForcing.Small V) : fst c ∈ PartitionForcing.Small V := by
  by_cases hp : ∃ x y, c = ZFSet.pair x y
  · obtain ⟨x, y, rfl⟩ := hp
    rw [fst_pair]
    have hs : ({x} : ZFSet.{u}) ∈ ZFSet.pair x y := ZFSet.mem_pair.mpr (.inl rfl)
    exact small_trans (small_trans h hs) (ZFSet.mem_singleton.mpr rfl)
  have he : fst c = ∅ := (ZFSet.eq_empty _).mpr fun _ h ↦
    let ⟨a, b, h', _⟩ := mem_fst.mp h
    hp ⟨a, b, h'⟩
  exact he ▸ small_empty

theorem mem_of_reserved {β : ZFSet.{u}} (hf : ¬ IsFree M β) :
    β ∈ aleph2In M.carrier := by
  by_contra hn
  have h (n : ℕ) : β ∉ offsets M n := by
    cases n <;> rw [offsets] <;> exact fun hh ↦ hn (ZFSet.mem_sep.mp hh).1
  exact hf ⟨⟨h 0, h 1, h 2⟩, h 3, h 4⟩

/-- Project a schedule of pairs onto the two coordinates. -/
theorem exists_books (hc : c ∈ M.carrier) (h : IsPointBook M c) :
    ∃ b ∈ M.carrier, ∃ b' ∈ M.carrier, Books M b b' := by
  have h2 := aleph2In_mem (M := M.carrier)
  obtain ⟨b, hb, hf, he⟩ := exists_selector_of_definable h2 small_mem
    (P := fun β x ↦ x = fst (apply c β)) (definable_fst.app (.var 1) (.apply (.const hc) (.var 0)))
    fun _ hβ ↦ ⟨_, small_fst (apply_mem_codomain h.func hβ), rfl⟩
  obtain ⟨b', hb', hf', hd', he'⟩ := mkFuncIn_mem h2 (F := fun β ↦ snd (apply c β))
    (fun _ hβ ↦ snd_mem (apply_mem hc (trans h2 hβ)))
    (definable_snd.app (.var 1) (.apply (.const hc) (.var 0)))
  have read (β) (hβ : β ∈ aleph2In M.carrier) (z) (hz : ZFSet.pair β z ∈ c) :
      ZFSet.pair β (fst z) ∈ b ∧ ZFSet.pair β (snd z) ∈ b' := by
    rw [← apply_eq_of_mem (isFunction_of_isFunc h.func) hz, ← he β hβ, ← he' β hβ]
    exact ⟨pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hβ),
      pair_apply_mem hf' (hd'.symm ▸ hβ)⟩
  have late {x y α} (hx : x ∈ PartitionForcing.Small M.carrier)
      (hy : y ∈ PartitionForcing.Small M.carrier) (hα : α ∈ aleph2In M.carrier) :
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ IsFree M β ∧ ZFSet.pair β x ∈ b ∧ ZFSet.pair β y ∈ b' := by
    obtain ⟨β, hβ, hαβ, hF, hv⟩ := h.late _ (small_pair hx hy) α hα
    exact ⟨β, hβ, hαβ, hF, by simpa only [fst_pair, snd_pair] using read β hβ _ hv⟩
  refine ⟨b, hb, b', hb', ⟨hf, fun x hx α hα ↦ ?_⟩, ⟨hf', fun y hy α hα ↦ ?_⟩, ?_,
    fun _ hy _ hα ↦ late small_empty hy hα⟩
  · obtain ⟨β, hβ, hαβ, -, hx, -⟩ := late hx small_empty hα
    exact ⟨β, hβ, hαβ, hx⟩
  · obtain ⟨β, hβ, hαβ, -, hs⟩ := late small_empty hy hα
    exact ⟨β, hβ, hαβ, hs⟩
  · intro β hF
    have hβ := mem_of_reserved hF
    have hv := read β hβ _ (h.clear β hβ hF)
    have h0 (x y : ZFSet.{u}) (he : ∅ = ZFSet.pair x y) : False :=
      ZFSet.notMem_empty _ (he.symm.subset (show ({x} : ZFSet.{u}) ∈ ZFSet.pair x y from
        ZFSet.mem_pair.mpr (.inl rfl)))
    have hf : fst (∅ : ZFSet.{u}) = ∅ := (ZFSet.eq_empty _).mpr fun _ h ↦
      let ⟨x, y, he, _⟩ := mem_fst.mp h
      h0 x y he
    have hs : snd (∅ : ZFSet.{u}) = ∅ := (ZFSet.eq_empty _).mpr fun _ h ↦
      let ⟨x, y, he, _⟩ := mem_snd.mp h
      h0 x y he
    rwa [hf, hs] at hv

end TopologyByExample.Forcing.CompactTowers
