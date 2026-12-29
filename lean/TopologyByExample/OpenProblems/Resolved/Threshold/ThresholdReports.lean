/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Threshold.ThresholdCoherent

/-!
# Guessing finite reports along a play

The report after a finite list of moves consists of finitely many labelled
ordinals. Diamond can guess all reports on a chosen play whose finite
inputs exhaust a countable initial segment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Threshold

open OrdinalCombinatorics Opit2Ch01To17 Order

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {q : ℕ}
open MovingLadders

/-- Least countable ordinal for empty reports. -/
noncomputable local instance thresholdBot : OrderBot Ω := WellFoundedLT.toOrderBot Ω

/-- Reports register finitely many lower points at a given play history. -/
abbrev Report (q : ℕ) := ∀ n : ℕ, (Fin (n+1) → Finset Ω) → Fin q → Set Ω

/-- The report along an infinite sequence of inputs. -/
def readAt (H : Report q) (u : ℕ → Finset Ω) (n : ℕ) :=
  H n (fun i ↦ u i.val)

/-- All entries in the report. -/
def reported (H : Report q) (u : ℕ → Finset Ω) (i : Fin q) :=
  ⋃ n, readAt H u n i

theorem exists_feed (a : Ω) :
    ∃ u : ℕ → Finset Ω, (∀ i, ↑(u i) ⊆ Iio a) ∧
      ∀ x < a, ∀ᶠ i in atTop, x ∈ u i := by
  classical
  rcases eq_empty_or_nonempty (Iio a) with he | hn
  · refine ⟨fun _ ↦ ∅, by simp, fun x hx ↦ ?_⟩
    exact (show x ∈ (∅ : Set Ω) from he ▸ (show x ∈ Iio a from hx)).elim
  obtain ⟨e, he⟩ := (to_countable (Iio a)).exists_eq_range hn
  refine ⟨fun i ↦ (Finset.range i).image e, ?_, ?_⟩
  · intro i x hx
    obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hx
    exact he.symm ▸ mem_range_self j
  · intro x hx
    obtain ⟨j, rfl⟩ := (show x ∈ range e from he ▸ (show x ∈ Iio a from hx))
    exact (eventually_gt_atTop j).mono fun i hi ↦
      Finset.mem_image_of_mem e (Finset.mem_range.mpr hi)

/-- Increasing finite inputs exhausting the stage. -/
def feed (a : Ω) := (exists_feed a).choose

theorem eventually_feed {a x : Ω} (hx : x < a) : ∀ᶠ n in atTop, x ∈ feed a n :=
  (exists_feed a).choose_spec.2 x hx

private theorem codes (q : ℕ) :
    Nonempty ((List (Finset Ω) × Fin q × Ω) ↪ Ω) := by
  have he : #Ω = ℵ₁ := ConeSpaces.mk_ladderIndex
  have h : ℵ₀ ≤ #Ω := he.symm ▸ aleph0_lt_aleph_one.le
  have : Infinite Ω := infinite_iff.mpr h
  change #(List (Finset Ω) × Fin q × Ω) ≤ #Ω
  rw [mk_prod, mk_prod, lift_id, lift_id, lift_id, lift_id, mk_list_eq_mk,
    mk_finset_of_infinite]
  exact mul_le_of_le h le_rfl (mul_le_of_le h (mk_le_aleph0.trans h) le_rfl)

private theorem small_id : Small (fun x : Ω ↦ x) := by
  intro a
  change (Iic a).Countable
  rw [← Iio_union_right]
  exact (to_countable _).union (countable_singleton _)

theorem guess_reports (d : DiamondSequence) (q : ℕ) :
    ∃ R : Ω → Fin q → Set Ω, ∀ H : Report q,
      (∀ n v i, (H n v i).Finite) →
      ∃ a, R a = reported H (feed a) ∧ ∀ i, R a i ⊆ Iio a := by
  classical
  obtain ⟨e⟩ := codes q
  let tag (n : ℕ) (v : Fin (n+1) → Finset Ω) (i : Fin q) (x : Ω) := e (List.ofFn v, i, x)
  let R (a : Ω) (i : Fin q) := {x : Ω | x < a ∧
    ∃ n, tag n (fun j ↦ feed a j.val) i x ∈ d.guess a}
  refine ⟨R, fun H hf ↦ ?_⟩
  let A := {y | ∃ n v i x, x ∈ H n v i ∧ tag n v i x = y}
  have hb (n : ℕ) (v : Fin (n+1) → Finset Ω) :
      ∃ b, ∀ i, ∀ x ∈ H n v i, x < b ∧ tag n v i x < b := by
    obtain ⟨b, hb⟩ := OrdinalCombinatorics.exists_bound_of_countable
      (countable_iUnion fun i ↦ (hf n v i).countable.union
        ((hf n v i).countable.image (tag n v i)))
    exact ⟨b, fun i x hx ↦
      ⟨hb (mem_iUnion.mpr ⟨i, Or.inl hx⟩), hb (mem_iUnion.mpr
        ⟨i, Or.inr (mem_image_of_mem _ hx)⟩)⟩⟩
  choose b hb using hb
  let bound : ∀ n : ℕ, (Fin n → Finset Ω) → Ω
    | 0, _ => ⊥
    | n+1, v => b n v
  obtain ⟨a, ha, hl, hc⟩ := closed_stage (d.stationary A) small_id.finsets bound
  change d.guess a = A ∩ Iio a at ha
  refine ⟨a, ?_, fun i _ h ↦ h.1⟩
  funext i
  ext x
  constructor
  · rintro ⟨_, n, h⟩
    rw [ha] at h
    obtain ⟨m, v, j, y, hy, he⟩ := h.1
    obtain ⟨hv, rfl, rfl⟩ := Prod.mk.inj (e.injective he) |>.imp_right Prod.mk.inj
    obtain rfl : m = n := by simpa using congrArg List.length hv
    obtain rfl := List.ofFn_injective hv
    exact mem_iUnion.mpr ⟨_, hy⟩
  · intro hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    let v : Fin (n+1) → Finset Ω := fun j ↦ feed a j.val
    have hc' : b n v < a := hc _ v fun j ↦
      (Finset.sup_lt_iff hl.bot_lt).mpr fun _ h ↦ (exists_feed a).choose_spec.1 j.val h
    obtain ⟨hx', ht⟩ := hb n v i x hn
    refine ⟨hx'.trans hc', n, ?_⟩
    rw [ha]
    exact ⟨⟨n, v, i, x, hn, rfl⟩, ht.trans hc'⟩

end TopologyByExample.OpenProblems.Resolved.Threshold
