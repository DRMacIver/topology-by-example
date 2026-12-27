/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Traces.Compression
public import TopologyByExample.Forcing.Capture.Frame.Traces.Represent
public import TopologyByExample.Forcing.Capture.Frame.Traces.Words

/-!
# From co-thin coverage to all tuples

Suppose countably many witnesses cover the values of a Borel word
on the distinct tuples avoiding a countable exceptional set. Substituting
constants and identifying repeated entries handles all other tuples by
induction on arity. The argument works for any definable relation on a
word and a proposed witness, including both exact and eventual inclusion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTraces

open TransitiveModel CaptureVertices

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X m n Y H F D A : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Combine the countable covers for all substitutions of smaller arity. -/
theorem Words.compressed_cover (h : Words V X m Y H F) (hx : X ∈ V)
    (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega)
    (hd : D ∈ V) (hs : D ⊆ X) (hc : IsCountableIn V D) (hy : Y ∈ V)
    (ha : A ∈ V) (hr : Definable2 V R)
    (ih : ∀ G, Words V X n Y H G → ∃ K ∈ V, K ⊆ A ∧ IsCountableIn V K ∧
      ∀ u ∈ tuples V X n, ∃ S ∈ K, R (apply G u) S) :
    ∃ L ∈ V, L ⊆ A ∧ IsCountableIn V L ∧ ∀ σ ∈ patterns m n D,
      ∃ f ∈ V, Acts V X m n σ f ∧
        ∀ u ∈ tuples V X n, ∃ S ∈ L, R (apply F (apply f u)) S := by
  have hnv := trans (omega_mem (M := V)) hn
  have hmv := trans (omega_mem (M := V)) hm
  have ht := tuples_mem _ hx _ hnv
  have hf := h.mem
  let P (σ K : ZFSet.{u}) := ∃ f ∈ V, Acts V X m n σ f ∧
    ∀ u ∈ tuples V X n, ∃ S ∈ K, R (apply F (apply f u)) S
  have hp : Definable2 V P := by
    unfold P
    zfdef [def_acts hx hmv hnv, def_app, app_mem, hr]
  obtain ⟨L, hl, hs', hc', h⟩ := witness_union (patterns_mem hm hn hd)
    (patterns_count hm hn hd hc) ha hp fun σ hσ ↦ by
      obtain ⟨f, hf, he⟩ := acts_exists hx hm hn hd hs hσ
      obtain ⟨G, hg, hge⟩ := h.pull hx hmv hnv hy hσ hf he
      obtain ⟨K, hk, hks, hkc, h⟩ := ih _ hg
      refine ⟨_, hk, hks, hkc, _, hf, he, fun _ hu ↦ ?_⟩
      rw [← hge _ hu]
      exact h _ hu
  refine ⟨_, hl, hs', hc', fun _ hσ ↦ ?_⟩
  obtain ⟨K, -, hsub, f, hf, he, h⟩ := h _ hσ
  refine ⟨_, hf, he, fun _ hu ↦ ?_⟩
  obtain ⟨S, hs, h⟩ := h _ hu
  exact ⟨_, hsub hs, h⟩

/-- A countable cover modulo the exceptional ideal, available at every
arity, gives a countable cover with no exceptions. -/
theorem cover_of_late (hx : X ∈ V) (hy : Y ∈ V) (ha : A ∈ V) (hr : Definable2 V R)
    (late : ∀ m ∈ ZFSet.omega.{u}, ∀ F, Words V X m Y H F →
      ∃ L ∈ V, L ⊆ A ∧ IsCountableIn V L ∧ ∃ D ∈ V, D ⊆ X ∧ IsCountableIn V D ∧
        ∀ t ∈ tuples V X m, Distinct m t → Avoids m t D → ∃ S ∈ L, R (apply F t) S)
    (hm : m ∈ ZFSet.omega) :
    ∀ F, Words V X m Y H F → ∃ L ∈ V, L ⊆ A ∧ IsCountableIn V L ∧
      ∀ t ∈ tuples V X m, ∃ S ∈ L, R (apply F t) S := by
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hm
  clear hm
  induction l with
  | zero =>
    intro F h
    obtain ⟨L, hl, hs, hc, D, -, -, -, h⟩ := late _ (zfNat_mem_omega 0) _ h
    exact ⟨_, hl, hs, hc, fun _ ht ↦ h _ ht (fun _ he ↦ (ZFSet.notMem_empty _ he).elim)
      (fun _ he ↦ (ZFSet.notMem_empty _ he).elim)⟩
  | succ l ih =>
    intro F h
    have hm := zfNat_mem_omega.{u} (l + 1)
    have hn := zfNat_mem_omega.{u} l
    obtain ⟨L, hl, hs, hc, D, hd, hdx, hdc, h₀⟩ := late _ hm _ h
    obtain ⟨K, hk, hs', hc', h'⟩ := h.compressed_cover hx hm hn hd hdx hdc hy ha hr ih
    refine ⟨_, union_mem hl hk, fun _ he ↦ (ZFSet.mem_union.mp he).elim (fun h ↦ hs h)
      (fun h ↦ hs' h), isCountableIn_union hl hk hc hc', fun t ht ↦ ?_⟩
    by_cases hgood : Distinct (zfNat (l + 1)) t ∧ Avoids (zfNat (l + 1)) t D
    · obtain ⟨S, hs, h⟩ := h₀ t ht hgood.1 hgood.2
      exact ⟨_, ZFSet.mem_union.mpr (.inl hs), h⟩
    obtain ⟨σ, hσ, u, hu, he, -⟩ := compress hx hn ht hgood
    obtain ⟨f, -, hp, hh⟩ := h' σ hσ
    obtain ⟨S, hs, hS⟩ := hh _ hu
    rw [hp.eq hx hm hu ht he] at hS
    exact ⟨_, ZFSet.mem_union.mpr (.inr hs), hS⟩

end TopologyByExample.Forcing.CaptureTraces
