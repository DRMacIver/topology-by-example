/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceAdd
public import Mathlib.Order.Filter.Cofinite

/-!
# Selecting integers with prescribed ultrafilter decisions

Push a free ultrafilter forward by a countable approximation and
follow successively more of its decisions in a subsequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Set Filter MooreTraces
open scoped Filter

variable {X I : Type} {B : I → Set X} {A : I → Set ℕ} {D : Set I}

theorem select [Nonempty X] (h : Represents B A D) (hc : D.Countable)
    {S : Set ℕ} (hs : S.Infinite) :
    ∃ (r : ℕ → ℕ) (p : Ultrafilter X), StrictMono r ∧ (∀ k, r k ∈ S) ∧
      ∀ i ∈ D, ∀ᶠ k in atTop, r k ∈ A i ↔ B i ∈ p := by
  have hnb : NeBot (atTop ⊓ 𝓟 S) := frequently_mem_iff_neBot.mp
    ((Nat.frequently_atTop_iff_infinite (p := fun n ↦ n ∈ S)).mpr hs)
  obtain ⟨q, hq⟩ := exists_ultrafilter_iff.mpr hnb
  have hq' : (q : Filter ℕ) ≤ atTop := hq.trans inf_le_left
  have hS : ∀ᶠ n in (q : Filter ℕ), n ∈ S := le_principal_iff.mp (hq.trans inf_le_right)
  obtain ⟨g, hg⟩ := h.approximation hc
  let p := q.map g
  have hd (i : I) (hi : i ∈ D) : ∀ᶠ n in (q : Filter ℕ), n ∈ A i ↔ B i ∈ p := by
    filter_upwards [(hg i hi).filter_mono hq', decides_set q (g ⁻¹' B i)] with n hn hd'
    exact hn.trans hd'
  obtain ⟨T, hm, ht, he⟩ := exhaust hc
  have aux (k m : ℕ) : ∃ n ≥ m, n ∈ S ∧ ∀ i ∈ T k, n ∈ A i ↔ B i ∈ p := by
    have hd' : ∀ᶠ n in (q : Filter ℕ), ∀ i ∈ T k, n ∈ A i ↔ B i ∈ p :=
      (ht k).2.eventually_all.mpr fun i hi ↦ hd i ((ht k).1 hi)
    exact (((eventually_ge_atTop m).filter_mono hq').and (hS.and hd')).exists
  obtain ⟨r, hr, hp⟩ := increasing_choice aux
  refine ⟨r, p, hr, fun k ↦ (hp k).1, fun i hi ↦ ?_⟩
  obtain ⟨k, hk⟩ := he i hi
  exact (eventually_ge_atTop k).mono fun l hl ↦ (hp l).2 i (hm hl hk)

end TopologyByExample.EscapingTraces
