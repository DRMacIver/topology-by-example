/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.SectionTest
import Mathlib.Tactic.FieldSimp

/-!
# Serving a random point from a dense set

A positive section at a random point can be made as large a fraction as
desired by a member of a prescribed dense set in the submodel. We apply
the rectangle argument to the residual mass on a closed set with a fixed
positive lower bound on the section.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess
open Forcing.TrivialMiller Filter Topology

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N D : ZFSet.{u}}
  {M : CTM.{u}} {hV : M.carrier ⊆ V}
  {W : Str → Str → Prop} {m : Str → ℝ} {y : ℕ → Bool} {ε : ℝ}

/-- Sections at the designated point have a fixed positive lower bound. -/
@[expose] def PositiveAt (W : Str → Str → Prop) (m : Str → ℝ) (y : ℕ → Bool) :=
  ∃ δ > 0, ∀ n, δ ≤ seen W m (seg y n)

theorem exists_serving (h : ArithModel V θ N) (hp : (measured hV).P ∈ N)
    (hd : D ∈ N) (hs : D ⊆ (measured hV).P)
    (hdense : ∀ m ∈ masses (reals N), 0 < m [] → ∃ d ∈ D, d ∈ N ∧ tree d ⊆ supp m)
    (hy : ∀ F : Set Str, (Ar (reals N) fun s ↦ s ∈ F) → weight F ≠ ⊤ → Passes y F)
    (hw : Ar (reals N) fun p : Str × Str ↦ W p.1 p.2) (hc : Closed₂ W)
    (hm : m ∈ masses (reals N)) (hgood : PositiveAt W m y) (hε : 0 < ε)
    (hle : (measured hV).le ∈ N) :
    ∃ d ∈ D, d ∈ N ∧ tree d ⊆ supp m ∧ ∀ i,
      (1 - ε) * mass d [] ≤ seen W (mass d) (seg y i) := by
  have hA := h.arithClosed
  have hne := h.nonempty
  obtain ⟨δ, hδ, hh⟩ := hgood
  obtain ⟨a, ha, ha'⟩ := exists_rat le_rfl hδ
  have hm0 := ((ha.trans ha').trans_le (hh 0)).trans_le (sec_le hm.1.toIsMass)
  have hmN := cond_mem_submodel h hm
  let D' := ZFSet.sep (fun d ↦ ZFSet.pair d (cond m) ∈ (measured hV).le) D
  have hd' : D' ∈ N := sep_mem_model h.model hd (by bdef hne)
  have hd'P : D' ⊆ (measured hV).P := fun _ hd ↦ hs (ZFSet.mem_sep.mp hd).1
  obtain ⟨b, hb, hb'⟩ := exists_rat (le_max_left 0 (1 - ε))
    (max_lt zero_lt_one (sub_lt_self _ hε))
  let k := Nat.pair b.1 b.2
  have hk : rat (Nat.unpair k) = rat b := by simp [k]
  let C := {v | rat a ≤ seen W m v}
  have hC := ArR.le hA ((ArR.rat hA).comp hA (f := fun _ : Str ↦ a) (.const a))
    (ar_seen hA hw hm.2)
  obtain ⟨E, he, hes, hE⟩ := exists_test h hp hd' hd'P (k := k) (C := C)
    (by rw [hk]; exact (le_max_left _ _).trans_lt hb) hw hC
  have hden (l) (hl : l ∈ masses (reals N)) (hl0 : 0 < l []) :
      ∃ r ∈ masses (reals N), 0 < r [] ∧ r ≤ l ∧ ∃ q ∈ E, supp r ⊆ tree q := by
    suffices ∃ r ∈ masses (reals N), ∃ h0 : 0 < r [], r ≤ l ∧ cond.{u} r ∈ E by
      obtain ⟨r, hr, h0, hrl, hrE⟩ := this
      exact ⟨r, hr, h0, hrl, _, hrE, by rw [tree_cond hr.1 h0]⟩
    by_cases hs' : supp l ⊆ C
    · let A := {r | ∃ d ∈ D', d ∈ N ∧ r = mass d}
      have hhalf : 1 - (1 - rat b) / 2 = rat (b.1 + b.2 + 1, 2 * b.2 + 1) := by
        simp only [rat]
        push_cast
        field_simp
        ring
      rcases exists_served (D := A) hc hm.1.toIsMass hl.1.toIsMass (fun u s h0 ↦ by
        have hm' := restrict_mem hA (m := cone m u) ⟨hm.1.cone, hm.2.cone hA⟩
          (closed_large hc hl.1.toIsMass (u := u) (s := s)) (ar_large hA hw hl.2 hhalf)
        obtain ⟨d, hd, hn, ht⟩ := hdense _ hm' h0
        have hdc := ((mem_measured hV).mp (hs hd)).2
        refine ⟨_, ⟨d, ZFSet.mem_sep.mpr ⟨hd, ?_⟩, hn, rfl⟩, hdc.nearlyFair.toIsMass,
          hdc.pos, ht⟩
        refine (measured_le hV).mpr ⟨hs hd, cond_mem_measured hV (masses_submodel h hm) hm0, ?_⟩
        rw [tree_cond hm.1 hm0]
        exact fun _ h' ↦ lt_of_lt_of_le (ht h') ((restrict_le hm.1.toIsMass.cone).trans
          (cone_le hm.1.toIsMass))) (sub_pos.mpr hb') with hz | ⟨_, ⟨d, hd, hn, rfl⟩, hdm,
            -, -, u, s, h0, h1⟩
      · have h2 : rat a * l [] ≤ 0 := by
          refine ge_of_tendsto' hz fun n ↦ ?_
          rw [← mass₂_flip, ← hl.1.sumAt_eq (s := []) (k := n), ← sumAt_mul]
          refine sumAt_le fun v _ hv ↦ ?_
          rw [mul_comm]
          by_cases hv' : 0 < l v
          · refine mul_le_mul_of_nonneg_left ?_ hv'.le
            have h3 : rat a ≤ seen W m v := hs' hv'
            simpa [seen, hv] using h3
          rw [le_antisymm (not_lt.mp hv') (hl.1.nonneg _), zero_mul, zero_mul]
        exact ((mul_pos ha hl0).not_ge h2).elim
      have hdM := mass_mem_submodel h hn ((mem_measured hV).mp (hd'P hd)).2
      have hflip := hw.comp hA (f := fun p : Str × Str ↦ (p.2, p.1)) (by arith hA)
      have hr := restrict_mem hA (m := cone l s) ⟨hl.1.cone, hl.2.cone hA⟩
        (closed_large hc.flip hdm (u := s) (s := u))
        (ar_large hA (W := fun v t ↦ W t v) hflip hdM.2 (sub_sub_cancel 1 (rat b)))
      refine ⟨_, hr, h0, fun _ ↦ (restrict_le hl.1.toIsMass.cone).trans
        (cone_le hl.1.toIsMass), (hE _ (cond_mem_measured hV (masses_submodel h hr) h0)
          (cond_mem_submodel h hr)).mpr (.inr ⟨d, hd, hn, ?_⟩)⟩
      rw [tree_cond hr.1 h0, hk]
      exact fun _ hv ↦ by simpa [seen] using h1 _ hv
    obtain ⟨v, hv, hv'⟩ := Set.not_subset.mp hs'
    have hr := (family_masses hA).cone_mem _ hl v hv
    have h0 : 0 < cone l v [] := cone_nil.symm ▸ hv
    refine ⟨_, hr, h0, fun _ ↦ cone_le hl.1.toIsMass, (hE _
      (cond_mem_measured hV (masses_submodel h hr) h0)
      (cond_mem_submodel h hr)).mpr (.inl ⟨v.length, ?_⟩)⟩
    rw [tree_cond hr.1 h0]
    intro s hs he
    rcases comparable_of_cone hs with h | h
    · rwa [← h.eq_of_length he.symm]
    rwa [h.eq_of_length he]
  obtain ⟨q, hq, hqn, hq'⟩ := exists_support h hp he hes hden hy
  rcases (hE _ (hes hq) hqn).mp hq with ⟨i, hi⟩ | ⟨d, hd, hn, h1⟩
  · exact (hi _ (hq' i) (length_seg _ _) (ha'.le.trans (hh i))).elim
  obtain ⟨hd, hd'⟩ := ZFSet.mem_sep.mp hd
  have ht := ((measured_le hV).mp hd').2.2
  rw [tree_cond hm.1 hm0] at ht
  refine ⟨_, hd, hn, ht, fun i ↦ ?_⟩
  rw [hk] at h1
  exact (mul_le_mul_of_nonneg_right ((le_max_right _ _).trans hb.le)
    ((mem_measured hV).mp (hs hd)).2.pos.le).trans (h1 _ (hq' i))

end TopologyByExample.MeasuredTrees
