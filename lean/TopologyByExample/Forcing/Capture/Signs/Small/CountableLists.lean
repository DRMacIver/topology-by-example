/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.CountableAnswers
public import TopologyByExample.Forcing.Capture.Frame.Traces.Lists

/-!
# Pointwise covers by slaloms on countable alphabets

As for the bounded-alphabet argument, first cover late tuples with
distinct entries, then compress all remaining tuples to shorter ones.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

namespace Origin

open TransitiveModel PartitionForcing CaptureTraces CaptureVertices

variable {V : Set ZFSet.{u}} [TransitiveModel V] {c : Construction V}
  {S X B m n Y H F p j γ : ZFSet.{u}} {l : ℕ} {w : ℕ → ℕ}

/-- On late distinct tuples a countable family suffices. -/
theorem late_lists (h : Words V c.X m Y H F) (hm : m ∈ ZFSet.omega)
    (hy : Y ∈ V) (hyc : IsCountableIn V Y) (hw : Width V w γ)
    (hg : Grows w) (h₁ : ∀ n, 1 ≤ w n) :
    ∃ L ∈ V, L ⊆ slaloms V Y w ∧ IsCountableIn V L ∧ ∃ β ∈ aleph1In V,
      ∀ t, Late c m β t → ∃ S ∈ L, apply F t ⊆ S := by
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hm
  have hv := trans (omega_mem (M := V)) hm
  have h1 := aleph1In_mem (M := V)
  have hs := slaloms_mem hy hw
  have hp := c.forest.mem_power.mp (c.forest.power l).one_mem_P
  have hd := def_captured c hv h.mem
  let R p S := ∃ α ∈ aleph1In V, Captured c (zfNat l) F p S α
  have hr : Definable2 V R := by unfold R; zfdef [hd]
  have hr' : Definable1 V fun p ↦ ∃ S ∈ slaloms V Y w, R p S := by zfdef [hr]
  obtain ⟨E, he, hc, he', α, hα, hcover⟩ := cover_dense c hm hp hr' fun _ hq _ ↦ by
    obtain ⟨r, hf, hle, S, hs, h⟩ := rectangle h hm hy hyc hq hw hg h₁
    exact ⟨_, hf, hle, S, (mem_slaloms hy).mpr hs, h⟩
  obtain ⟨f, hf, hff, h⟩ := exists_selector_of_definable he hs hr fun _ hd ↦ (he' _ hd).2
  have hi : Definable2 V fun d ξ ↦ Captured c (zfNat l) F d (apply f d) ξ := by
    zfdef [hd, def_app, app_mem]
  obtain ⟨β, hβ, hb⟩ := bound_requests he hc hi h
  obtain ⟨δ, hδ, h₁, h₂⟩ := higher hα hβ
  refine ⟨_, ran_mem hf, ?_, countable_range he hc hf hff, _, hδ, fun t ht ↦ ?_⟩
  · intro S hS
    obtain ⟨_, he⟩ := mem_ran.mp hS
    exact (ZFSet.pair_mem_prod.mp (hff.1 he)).2
  obtain ⟨d, hd, ho⟩ := hcover _ (ht.earlier (sub_stage hδ h₁)) (on_full c l t)
  obtain ⟨ξ, hξ, h⟩ := hb _ hd
  exact ⟨_, mem_ran.mpr ⟨_, graph hff hd⟩,
    h _ (ht.earlier (sub_stage hδ (sub_stage hδ h₂ hξ))) ho⟩

/-- Countably many slaloms cover every word in every position. -/
theorem all_lists (c : Construction V) (hm : m ∈ ZFSet.omega)
    (hy : Y ∈ V) (hyc : IsCountableIn V Y) (hw : Width V w γ)
    (hg : Grows w) (h₁ : ∀ n, 1 ≤ w n) :
    ∀ F, Words V c.X m Y H F → ∃ L ∈ V, L ⊆ slaloms V Y w ∧ IsCountableIn V L ∧
      ∀ t ∈ tuples V c.X m, ∃ S ∈ L, apply F t ⊆ S := by
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hm
  clear hm
  induction l with
  | zero =>
    intro F h
    obtain ⟨L, hl, hs, hc, β, -, h⟩ := late_lists h (zfNat_mem_omega 0) hy hyc hw hg h₁
    exact ⟨_, hl, hs, hc, fun _ ht ↦ h _ ⟨ht,
      (fun _ he ↦ (ZFSet.notMem_empty _ he).elim), fun _ he ↦ (ZFSet.notMem_empty _ he).elim⟩⟩
  | succ l ih =>
    intro F h
    have hm := zfNat_mem_omega.{u} (l + 1)
    have hn := zfNat_mem_omega.{u} l
    obtain ⟨L, hl, hs, hc, β, hβ, h₀⟩ := late_lists h hm hy hyc hw hg h₁
    obtain ⟨K, hk, hs', hc', h'⟩ := h.compressed_lists hm hn (c.mem_old hβ)
      (c.old_sub hβ) (c.count_old hβ) hy hw ih
    refine ⟨_, union_mem hl hk, fun _ he ↦ (ZFSet.mem_union.mp he).elim (fun h ↦ hs h)
      (fun h ↦ hs' h), isCountableIn_union hl hk hc hc', fun t ht ↦ ?_⟩
    by_cases hgood : Distinct (zfNat (l + 1)) t ∧ Avoids (zfNat (l + 1)) t (c.old β)
    · obtain ⟨S, hs, h⟩ := h₀ t ⟨ht, hgood⟩
      exact ⟨_, ZFSet.mem_union.mpr (.inl hs), h⟩
    obtain ⟨σ, hσ, u, hu, he, -⟩ := compress c.mem_X hn ht hgood
    obtain ⟨f, -, hp, hh⟩ := h' σ hσ
    obtain ⟨S, hs, hS⟩ := hh _ hu
    rw [hp.eq c.mem_X hm hu ht he] at hS
    exact ⟨_, ZFSet.mem_union.mpr (.inr hs), hS⟩

end Origin

end TopologyByExample.Forcing.CaptureSmall
