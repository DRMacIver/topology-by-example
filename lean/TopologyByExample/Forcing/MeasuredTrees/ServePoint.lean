/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.SectionTest
import Mathlib.Tactic.FieldSimp

/-!
# Serving points from a dense set on a large closed domain

On a closed domain of measure arbitrarily close to one, finitely many
bits of a point determine a member of a prescribed dense set in the
submodel. It makes the section as large a fraction as desired whenever
its initial mass exceeds a fixed positive threshold. The rectangle
argument applies to the residual mass with this lower bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess
open Forcing.TrivialMiller Filter Topology

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N D : ZFSet.{u}}
  {M : CTM.{u}} {hV : M.carrier ⊆ V}
  {W : Str → Str → Prop} {m : Str → ℝ}

/-- Sections at the designated point have a fixed positive lower bound. -/
@[expose] def PositiveAt (W : Str → Str → Prop) (m : Str → ℝ) (y : ℕ → Bool) :=
  ∃ δ > 0, ∀ n, δ ≤ seen W m (seg y n)

/-- On a domain of arbitrarily high measure every cone on a fixed level admits
a condition serving all the relevant points of the cone. -/
theorem serving_domain (h : ArithModel V θ N) (hp : (measured hV).P ∈ N)
    (hl : (measured hV).le ∈ N) (hd : D ∈ N) (hs : D ⊆ (measured hV).P)
    (hdense : ∀ m ∈ masses (reals N), 0 < m [] → ∃ d ∈ D, d ∈ N ∧ tree d ⊆ supp m)
    (hw : Ar (reals N) fun p : Str × Str ↦ W p.1 p.2) (hc : Closed₂ W)
    (hm : m ∈ masses (reals N)) (hm0 : 0 < m [])
    {a b : ℕ × ℕ} (ha : 0 < rat a) (hb : rat b < 1)
    {F : ZFSet.{u} → ZFSet.{u} → Prop} (hF : ∀ i j, BDef N fun ρ ↦ F (ρ i) (ρ j))
    (ef : ∀ q ∈ (measured hV).P, ∀ d ∈ (measured hV).P, F q d ↔
      (∃ i, ∀ v ∈ tree q, v.length = i → ¬ rat a ≤ seen W m v) ∨
      ∀ v ∈ tree q, rat b * mass d [] ≤ seen W (mass d) v)
    {c : ℝ} (h0 : 0 ≤ c) (h1 : c < 1) :
    ∃ p ∈ (measured hV).P, c < mass p [] ∧ mass p ≤ uniform ∧
      ∃ L, ∀ t ∈ tree p, t.length = L → ∃ q ∈ (measured hV).P, BelowAt p t q ∧
        ∃ d ∈ D, (measured hV).Le d (cond m) ∧ F q d := by
  have hA := h.arithClosed
  have hne := h.nonempty
  have hmN := cond_mem_submodel h hm
  let D' := ZFSet.sep (fun d ↦ ZFSet.pair d (cond m) ∈ (measured hV).le) D
  have hd' : D' ∈ N := sep_mem_model h.model hd (by bdef hne)
  have hd'P : D' ⊆ (measured hV).P := fun _ hd ↦ hs (ZFSet.mem_sep.mp hd).1
  let C := {v | rat a ≤ seen W m v}
  let E := ZFSet.sep (fun q ↦ ∃ d ∈ D', F q d) (measured hV).P
  have he : E ∈ N := sep_mem_model h.model hp (by bdef hne [hF _ _])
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
          (cone_le hm.1.toIsMass))) (sub_pos.mpr hb) with hz | ⟨_, ⟨d, hd, hn, rfl⟩, hdm,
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
      have hrP := cond_mem_measured hV (masses_submodel h hr) h0
      refine ⟨_, hr, h0, fun _ ↦ (restrict_le hl.1.toIsMass.cone).trans
        (cone_le hl.1.toIsMass), ZFSet.mem_sep.mpr ⟨hrP, d, hd,
          (ef _ hrP _ (hd'P hd)).mpr (.inr ?_)⟩⟩
      rw [tree_cond hr.1 h0]
      exact fun _ hv ↦ by simpa [seen] using h1 _ hv
    obtain ⟨v, hv, hv'⟩ := Set.not_subset.mp hs'
    have hr := (family_masses hA).cone_mem _ hl v hv
    have h0 : 0 < cone l v [] := cone_nil.symm ▸ hv
    obtain ⟨d, hd, _, ht⟩ := hdense _ hm hm0
    have hdm := (measured_le hV).mpr ⟨hs hd, cond_mem_measured hV (masses_submodel h hm) hm0,
      by rw [tree_cond hm.1 hm0]; exact ht⟩
    have hrP := cond_mem_measured hV (masses_submodel h hr) h0
    refine ⟨_, hr, h0, fun _ ↦ cone_le hl.1.toIsMass, ZFSet.mem_sep.mpr ⟨hrP, d,
      ZFSet.mem_sep.mpr ⟨hd, hdm⟩, (ef _ hrP _ (hs hd)).mpr (.inl ⟨v.length, ?_⟩)⟩⟩
    rw [tree_cond hr.1 h0]
    intro s hs he
    rcases comparable_of_cone hs with h | h
    · rwa [← h.eq_of_length he.symm]
    rwa [h.eq_of_length he]
  obtain ⟨p, hp, _, hpc, hpu, L, hL⟩ := exists_partitioned_support h hp he ZFSet.sep_subset
    hden h0 h1
  refine ⟨_, hp, hpc, hpu, L, fun t ht he ↦ ?_⟩
  obtain ⟨q, hq, _, hu⟩ := hL t ht he
  obtain ⟨hq, d, hd, hf⟩ := ZFSet.mem_sep.mp hq
  obtain ⟨hd, hdm⟩ := ZFSet.mem_sep.mp hd
  exact ⟨q, hq, hu, d, hd, hdm, hf⟩

end TopologyByExample.MeasuredTrees
