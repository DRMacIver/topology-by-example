/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Triangle.Schedule
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Capturing a neighborhood assignment

A countable descent decides a neighborhood for each row that appears. At the
limit all the chosen neighborhoods still lie inside the current square.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Triangle

open ZFSet TransitiveModel

open CoverRows (left right left_pair right_pair left_mem right_mem EqOn line line_mem mem_line
  prm K km pieces pieces_mem pieces_bound mem_pieces)

variable {M : Set ZFSet.{u}} [TransitiveModel M]

open CoverRows (stage slot timetable)

variable {p τ : ZFSet.{u}}

theorem run (hp : p ∈ pool M) (ht : τ ∈ M)
    (h : ∀ q ∈ pool M, Extends M q p → Reaches M τ q) :
    ∃ q, (poset M).Le q p ∧ Ready M τ q := by
  obtain ⟨G, hg, hlist⟩ := list_rows (M := M)
  obtain ⟨H, hh, htable⟩ := timetable (M := M)
  obtain ⟨f, hf, hr⟩ := exists_ord_seq_of_step omega_mem isOrdinal_omega (pool_mem M) hp
    (move_def ht (obj hp) hg hh) fun _ hn _ _ ↦ next_move hp h G H hn
  obtain ⟨hf, hff⟩ := (mem_funsIn omega_mem (pool_mem M)).mp hf
  have hchain : Chain M f := by
    refine ⟨hf, hff, fun n ↦ ?_⟩
    have hx : zfNat.{u} n ∈ zfNat (n + 1) := mem_insert _ _
    have e := (hr _ (zfNat_mem_omega (n + 1))).2.1 _ hx
    rw [apply_restrict (isFunction_of_isFunc hff)
      ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega n) hx] at e
    exact le_iff.mpr ⟨apply_mem_codomain hff (zfNat_mem_omega _),
      apply_mem_codomain hff (zfNat_mem_omega _), e⟩
  obtain ⟨q, _, he, hc⟩ := hchain.limit
  have h0 := le_iff.mpr ⟨hchain.in_pool 0, hp, (hr _ omega_zero).1⟩
  refine ⟨q, (he 0).trans h0, fun s hs ↦ ?_⟩
  obtain ⟨k, hk⟩ := hc _ hs
  have hG := hlist _ (hchain.in_pool k)
  obtain ⟨j, hj, he'⟩ := hG.2 s hk
  obtain ⟨n, hn, hkn, he₁, he₂⟩ := htable _ (zfNat_mem_omega k) _ hj
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp hn
  have hh' := (hr _ (zfNat_mem_omega a)).2.2
  unfold ask at hh'
  rw [he₁, he₂, apply_restrict (isFunction_of_isFunc hff)
    ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega k) hkn,
    apply_eq_of_mem (isFunction_of_isFunc hG.1) he'] at hh'
  exact (hh' hkn hk).mono (he a)

theorem capture {G : Set ZFSet.{u}} (hg : IsGeneric (poset M) G) (ht : τ ∈ M)
    (h : ∀ p ∈ G, Reaches M τ p) : ∃ p ∈ G, Ready M τ p := by
  obtain ⟨p, hp, he⟩ := hg.meets_of_refinements
    (F := fun p ↦ Ready M τ p ∨ ¬ Reaches M τ p) ((ready_def ht).or (reaches_def ht).not) (by
      intro p hp
      by_cases hh : ∀ q ∈ pool M, Extends M q p → Reaches M τ q
      · obtain ⟨q, hl, hc⟩ := run (hg.subset hp) ht hh
        exact ⟨q, hl.mem_left, hl, .inl hc⟩
      push Not at hh
      obtain ⟨q, hq, he, hn⟩ := hh
      exact ⟨q, hq, le_iff.mpr ⟨hq, hg.subset hp, he⟩, .inr hn⟩)
  exact ⟨p, hp, he.resolve_right (fun hn ↦ hn (h p hp))⟩

end TopologyByExample.Forcing.Triangle
