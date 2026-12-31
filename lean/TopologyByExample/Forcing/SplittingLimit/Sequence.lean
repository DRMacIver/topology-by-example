/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Capture
import TopologyByExample.Forcing.Model.Elements

/-!
# Accumulation of sequences of distinct branches

For an injective sequence the point test supplies a whole fibre of accumulation points.
The projection to the height of the good model is still injective on the sequence.
Discarding finitely many terms therefore makes no difference to the test.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {U x a f H J : ZFSet.{u}}

theorem refine_away (ha : a ∈ V) (hx : x ⊆ a) (hU : U ∈ basic V a) (hh : Hits x U)
    {S : Set ZFSet.{u}} (hs : S.Finite) (he : ∀ y ∈ S, y ⊆ a) :
    ∃ W ∈ basic V a, Hits x W ∧ (∀ z, Hits z W → Hits z U) ∧
      ∀ y ∈ S, Hits y W → y = x := by
  induction S, hs using Set.Finite.induction_on with
  | empty => exact ⟨U, hU, hh, fun _ h ↦ h, fun _ h ↦ h.elim⟩
  | @insert y S _ _ ih =>
    obtain ⟨W, hW, hw, hu, hyn⟩ := ih fun z hz ↦ he z (.inr hz)
    by_cases h : x = y
    · exact ⟨W, hW, hw, hu, fun z hz hh ↦ hz.elim (fun h' ↦ h'.trans h.symm)
        fun hz ↦ hyn z hz hh⟩
    obtain ⟨A, hA, hv, hn, hm⟩ := exists_refine_ne ha hx (he y (.inl rfl)) h hW hw
    exact ⟨A, hA, hv, fun z hz ↦ hu z (hm z hz), fun z hz hh ↦
      hz.elim (fun e ↦ (hn (e ▸ hh)).elim) fun hz ↦ hyn z hz (hm z hh)⟩

private theorem old_test (hr : Rich V H J) (h : System V H J) (hf : f ∈ V)
    (hi : IsInjection ZFSet.omega (branches V H) f) :
    ∃ a ∈ aleph1In V, ∃ D, Spread V H a D ∧
      (∀ t, t ∈ D ↔ ∃ n ∈ ZFSet.omega, apply f n ∩ a = t) ∧
      ∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, apply f n ∩ a = apply f m ∩ a → n = m := by
  let R := ZFSet.pairSep (fun i k ↦ (i ∈ ZFSet.omega ∧ k ∈ apply f i) ∨
    (i ∉ ZFSet.omega ∧ k ∈ apply f ∅)) (aleph1In V) (aleph1In V)
  have ho := aleph1In_mem (M := V)
  have hR : R ∈ V := pairSep_mem (by zfdef) ho ho
  have hb := branches_mem h.mem
  obtain ⟨θ, K, hm, hl, hg⟩ := hr [R, f, branches V H] (by simp [hf, hR, hb])
  let a := Model.height V K
  have ha : a ∈ aleph1In V := hm.height_mem
  have hfK := hl f (by simp)
  have hs : ZFSet.omega ⊆ a := subset_height hm hfK
  have hm' (n) (hn : n ∈ ZFSet.omega) :=
    apply_in hm hfK hi.1 (hl _ (by simp)) (ZFSet.mem_inter.mp (hs hn)).1 hn
  have hs' (n) (hn : n ∈ ZFSet.omega) := branch_sub (apply_mem_codomain hi.1 hn)
  refine ⟨a, ha, _, (hg.matrix hm (hl R (by simp))).1, ?_, fun n hn m hm'₀ he ↦
    hi.apply_inj hn hm'₀ (cut_inj hm (hm' n hn) (hm' m hm'₀) (hs' n hn) (hs' m hm'₀) he)⟩
  have hrow (n) (hn : n ∈ ZFSet.omega) :
      readRow a {∅} (ZFSet.prod {∅} R) n = apply f n ∩ a := by
    refine row_matrix ha ?_
    intro k hk
    simp only [R, pair_mem_pairSep, omega_subset_aleph1In (M := V) hn, hk, hn, true_and,
      not_true_eq_false, false_and, or_false]
  intro t
  rw [mem_readPoints]
  constructor
  · rintro ⟨_, n, hn, rfl⟩
    by_cases hw : n ∈ ZFSet.omega
    · exact ⟨n, hw, (hrow n hw).symm⟩
    refine ⟨∅, ZFSet.omega_zero, Eq.symm (row_matrix ha ?_)⟩
    intro k hk
    have hn' := (ZFSet.mem_inter.mp hn).2
    simp only [R, pair_mem_pairSep, hn', hk, hw, true_and, not_false_eq_true, false_and, false_or]
  rintro ⟨n, hn, rfl⟩
  exact ⟨branch_at (apply_mem_codomain hi.1 hn) ha, _, hs hn, hrow n hn⟩

/-- A designated set all of whose points are accumulation points of the sequence. -/
theorem Rich.sequence (hr : Rich V H J) (h : System V H J) (hf : f ∈ V)
    (hi : IsInjection ZFSet.omega (branches V H) f) :
    ∃ j ∈ J, ∀ U ∈ basic V (aleph1In V), Meets V H j U →
      ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ∈ m ∧ Hits (apply f m) U := by
  obtain ⟨a, ha, D, hs, he, hinj⟩ := old_test hr h hf hi
  obtain ⟨x, hx, hx'⟩ := h.closed_branches.cluster aleph1In_mem (branches_mem h.mem) hf hi.1
  have hd : Derived V a D (x ∩ a) := by
    intro U hU hu
    have ht := basic_support (trans aleph1In_mem ha) hU
    have hh := hx' U (basic_of_level ha hU) ((inter_hits ht).mp hu)
    obtain ⟨n, hn, _, hn'⟩ := hh _ ZFSet.omega_zero
    by_cases hne : apply f n ∩ a = x ∩ a
    · obtain ⟨m, hm, hnm, hm'⟩ := hh n hn
      refine ⟨_, (he _).mpr ⟨m, hm, rfl⟩, ?_, (inter_hits ht).mpr hm'⟩
      intro hme
      exact (ZFSet.rank_lt_of_mem hnm).ne
        (congrArg ZFSet.rank (hinj n hn m hm (hne.trans hme.symm)))
    exact ⟨_, (he _).mpr ⟨n, hn, rfl⟩, hne, (inter_hits ht).mpr hn'⟩
  obtain ⟨j, hj, hp⟩ := h.plate_in_fibre ha (branch_at hx ha)
  refine ⟨j, hj, ?_⟩
  rintro U hU ⟨y, hy, hu⟩ n hn
  obtain ⟨hy, hey⟩ := mem_fibre.mp (hp hy)
  have hs' := finite_of_mem_omega (ZFSet.omega_succ hn)
  obtain ⟨W, hW, hw, hw', hW'⟩ := refine_away aleph1In_mem (branch_sub hy) hU hu
    (hs'.image (apply f)) (by
      rintro _ ⟨k, hk, rfl⟩
      exact branch_sub (apply_mem_codomain hi.1 (isOrdinal_omega.isTransitive _
        (ZFSet.omega_succ hn) hk)))
  obtain ⟨t, ht, hnt, hw''⟩ := hs.fibre ha hy (hey ▸ hd) hW hw
  obtain ⟨m, hm, hmt⟩ := (he t).mp ht
  have hmw := hw'' _ (apply_mem_codomain hi.1 hm) hmt
  refine ⟨m, hm, ?_, hw' _ hmw⟩
  by_contra hnm
  have hmn : m ∈ insert n n := ZFSet.mem_insert_iff.mpr
    (((isOrdinal_omega.mem hm).mem_trichotomous (isOrdinal_omega.mem hn)).imp
      (fun h ↦ Or.inr h) (fun h ↦ Or.inl (h.resolve_right hnm)) |>.elim id id)
  exact hnt (hmt.symm.trans (congrArg (· ∩ a) (hW' _ ⟨m, hmn, rfl⟩ hmw)))

end TopologyByExample.Forcing.SplittingLimit
