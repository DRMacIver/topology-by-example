/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTraces.WordTable

/-!
# Countably many slaloms for all tuples

Take slaloms for a countable predense set of rectangles. They cover the
words everywhere except possibly at tuples with repeated or early entries.
Such tuples have fewer variables, so induction finishes the argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTraces

open TransitiveModel CaptureVertices

open PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {c : Construction V}
  {m n Y H F D γ S : ZFSet.{u}} {w : ℕ → ℕ}

/-- All internal slaloms with the given alphabet and bound. -/
def slaloms (V : Set ZFSet.{u}) [TransitiveModel V] (Y : ZFSet.{u}) (w : ℕ → ℕ) :
    ZFSet.{u} :=
  ZFSet.sep (Slim V Y w) (powersetIn V (ZFSet.prod ZFSet.omega Y))

/-- Membership in the set of slaloms. -/
theorem mem_slaloms (hy : Y ∈ V) : S ∈ slaloms V Y w ↔ Slim V Y w S :=
  ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr
    ⟨(mem_powersetIn (prod_mem omega_mem hy)).mpr ⟨h.mem, h.sub⟩, h⟩⟩

/-- The set of slaloms belongs to the model. -/
theorem slaloms_mem (hy : Y ∈ V) (hw : Width V w γ) : slaloms V Y w ∈ V :=
  sep_mem_of_definable (definable_slim hw hy) (powersetIn_mem (prod_mem omega_mem hy))

/-- On late distinct tuples a countable family suffices. -/
theorem Words.late_lists (h : Words V c.X m Y H F) (hm : m ∈ ZFSet.omega)
    (hH : Capture.Trace.Alphabet V Y H) (hw : Width V w γ)
    (hg : Grows w) (h₁ : ∀ n, 1 ≤ w n) :
    ∃ L ∈ V, L ⊆ slaloms V Y w ∧ IsCountableIn V L ∧ ∃ β ∈ aleph1In V,
      ∀ t, Late c m β t → ∃ S ∈ L, apply F t ⊆ S := by
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hm
  have hv := trans (omega_mem (M := V)) hm
  have h1 := aleph1In_mem (M := V)
  have hs := slaloms_mem hH.values hw
  have hp := c.forest.mem_power.mp (c.forest.power l).one_mem_P
  have hd := def_captured c hv h.mem
  let R p S := ∃ α ∈ aleph1In V, Captured c (zfNat l) F p S α
  have hr : Definable2 V R := by unfold R; zfdef [hd]
  have hr' : Definable1 V fun p ↦ ∃ S ∈ slaloms V Y w, R p S := by zfdef [hr]
  obtain ⟨E, he, hc, he', α, hα, hcover⟩ := cover_dense c hm hp hr' fun _ hq _ ↦ by
    obtain ⟨r, hf, hle, S, hs, h⟩ := h.rectangle hm hH hq hw hg h₁
    exact ⟨_, hf, hle, S, (mem_slaloms hH.values).mpr hs, h⟩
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

/-- Simultaneous coverage after substituting variables and countably many constants. -/
theorem Words.compressed_lists (h : Words V c.X m Y H F)
    (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega)
    (hd : D ∈ V) (hs : D ⊆ c.X) (hc : IsCountableIn V D) (hy : Y ∈ V) (hw : Width V w γ)
    (ih : ∀ G, Words V c.X n Y H G → ∃ K ∈ V, K ⊆ slaloms V Y w ∧ IsCountableIn V K ∧
      ∀ u ∈ tuples V c.X n, ∃ S ∈ K, apply G u ⊆ S) :
    ∃ L ∈ V, L ⊆ slaloms V Y w ∧ IsCountableIn V L ∧ ∀ σ ∈ patterns m n D,
      ∃ f ∈ V, Acts V c.X m n σ f ∧
        ∀ u ∈ tuples V c.X n, ∃ S ∈ L, apply F (apply f u) ⊆ S := by
  have hnv := trans (omega_mem (M := V)) hn
  have hmv := trans (omega_mem (M := V)) hm
  have ht := tuples_mem _ c.mem_X _ hnv
  have hf := h.mem
  let R (σ K : ZFSet.{u}) := ∃ f ∈ V, Acts V c.X m n σ f ∧
    ∀ u ∈ tuples V c.X n, ∃ S ∈ K, apply F (apply f u) ⊆ S
  have hr : Definable2 V R := by
    unfold R
    zfdef [def_acts c.mem_X hmv hnv, def_app, app_mem]
  obtain ⟨L, hl, hs', hc', h⟩ := witness_union (patterns_mem hm hn hd)
    (patterns_count hm hn hd hc) (slaloms_mem hy hw) hr fun σ hσ ↦ by
      obtain ⟨f, hf, he⟩ := acts_exists c.mem_X hm hn hd hs hσ
      obtain ⟨G, hg, hge⟩ := h.pull c.mem_X hmv hnv hy hσ hf he
      obtain ⟨K, hk, hks, hkc, h⟩ := ih _ hg
      refine ⟨_, hk, hks, hkc, _, hf, he, fun _ hu ↦ ?_⟩
      rw [← hge _ hu]
      exact h _ hu
  refine ⟨_, hl, hs', hc', fun _ hσ ↦ ?_⟩
  obtain ⟨K, -, hsub, f, hf, he, h⟩ := h _ hσ
  refine ⟨_, hf, he, fun _ hu ↦ ?_⟩
  obtain ⟨S, hs, h⟩ := h _ hu
  exact ⟨_, hsub hs, h⟩

/-- Countably many slaloms cover every word in every position. -/
theorem all_lists (c : Construction V) (hm : m ∈ ZFSet.omega)
    (hH : Capture.Trace.Alphabet V Y H) (hw : Width V w γ)
    (hg : Grows w) (h₁ : ∀ n, 1 ≤ w n) :
    ∀ F, Words V c.X m Y H F → ∃ L ∈ V, L ⊆ slaloms V Y w ∧ IsCountableIn V L ∧
      ∀ t ∈ tuples V c.X m, ∃ S ∈ L, apply F t ⊆ S := by
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hm
  clear hm
  induction l with
  | zero =>
    intro F h
    obtain ⟨L, hl, hs, hc, β, -, h⟩ := h.late_lists (zfNat_mem_omega 0) hH hw hg h₁
    exact ⟨_, hl, hs, hc, fun _ ht ↦ h _ ⟨ht,
      (fun _ he ↦ (ZFSet.notMem_empty _ he).elim), fun _ he ↦ (ZFSet.notMem_empty _ he).elim⟩⟩
  | succ l ih =>
    intro F h
    have hm := zfNat_mem_omega.{u} (l + 1)
    have hn := zfNat_mem_omega.{u} l
    obtain ⟨L, hl, hs, hc, β, hβ, h₀⟩ := h.late_lists hm hH hw hg h₁
    obtain ⟨K, hk, hs', hc', h'⟩ := h.compressed_lists hm hn (c.mem_old hβ)
      (c.old_sub hβ) (c.count_old hβ) hH.values hw ih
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

end TopologyByExample.Forcing.CaptureTraces
