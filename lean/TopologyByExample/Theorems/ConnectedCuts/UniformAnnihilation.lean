/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.CosetTrace
public import TopologyByExample.Theorems.ConnectedCuts.NormHull
import Mathlib.Order.Filter.Finite

/-!
# Uniform annihilation of null sequences

Given a finite set to avoid, a single finite-dimensional subspace
annihilates every packet in a tail, identically on the chosen affine
subspace. Taking coordinate limits yields the hereditary norm condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Filter Topology
open scoped Pointwise

variable {f : ℕ → Packet} {W : Flat} {D : Set V}

/-- Uniform annihilation, relative to every infinite affine subspace. -/
theorem NullPackets.uniform_affine (hf : NullPackets f) (hw : (W : Set V).Infinite)
    (a : V) (hd : D.Finite) (h₀ : 0 ∉ D) :
    ∃ T : Window, T.val ≤ W ∧ Disjoint (T.val : Set V) D ∧
      ∀ᶠ n in atTop, ∀ x ∈ W, T.norm (f n) (a + x) = 0 := by
  obtain ⟨T, S, ht, htd, hs, he⟩ := hf.off_finite hw a hd h₀
  obtain ⟨R, hr, hi, hsep⟩ := infinite_separating hw hs
  have hp : ∀ᶠ n in atTop, ∀ x ∈ S, ∀ t ∈ T.property.toFinset,
      pairing (shift (a + x + t) (fullCode R)) (f n) = 0 :=
    hs.eventually_all.mpr fun x _ ↦ T.property.toFinset.eventually_all.mpr
      fun t _ ↦ hf _ (affine_test hi _)
  refine ⟨T, ht, htd, ?_⟩
  filter_upwards [he, hp] with n hn hn' x hx
  by_cases h : x ∈ S
  · exact trace_at_exception hr hx (hsep x h) hn (hn' x h)
  exact hn x hx h

/-- The full-space version uses one coset-sum operator on the entire tail. -/
theorem NullPackets.uniform (hf : NullPackets f) (hd : D.Finite) (h₀ : 0 ∉ D) :
    ∃ T : Window, Disjoint (T.val : Set V) D ∧ ∀ᶠ n in atTop, T.norm (f n) = 0 := by
  obtain ⟨T, _, h, ht⟩ := hf.uniform_affine infinite_full 0 hd h₀
  refine ⟨T, h, ?_⟩
  filter_upwards [ht] with n hn
  funext x
  simpa using hn x Submodule.mem_top

/-- Convergence of packets in the product of the discrete scalar spaces. -/
def PointLimit (f : ℕ → Packet) (A : Full) : Prop :=
  ∀ x, ∀ᶠ n in atTop, f n x = A x

/-- A coordinate limit of packets eventually vanishing on every test. -/
def NullLimit (A : Full) : Prop := ∃ f, NullPackets f ∧ PointLimit f A

variable {A : Full}

theorem PointLimit.norm (h : PointLimit f A) (T : Window) (x : V) :
    ∀ᶠ n in atTop, T.norm (f n) x = T.norm A x := by
  have he : ∀ᶠ n in atTop, ∀ t ∈ T.property.toFinset, f n (x + t) = A (x + t) :=
    T.property.toFinset.eventually_all.mpr fun _ _ ↦ h _
  exact he.mono fun _ hn ↦ Finset.sum_congr rfl hn

theorem NullLimit.hereditary (h : NullLimit A) (hw : (W : Set V).Infinite)
    (a : V) (hd : D.Finite) (h₀ : 0 ∉ D) :
    ∃ T : Window, T.val ≤ W ∧ Disjoint (T.val : Set V) D ∧
      ∀ x ∈ W, T.norm A (a + x) = 0 := by
  obtain ⟨f, hf, hp⟩ := h
  obtain ⟨T, ht, hd', he⟩ := hf.uniform_affine hw a hd h₀
  refine ⟨T, ht, hd', fun x hx ↦ ?_⟩
  obtain ⟨_, hn, hn'⟩ := (he.and (hp.norm T (a + x))).exists
  exact hn'.symm.trans (hn x hx)

theorem NullLimit.mem_fullHull (h : NullLimit A) : A ∈ fullHull := by
  intro D hd h₀
  obtain ⟨T, _, ht, he⟩ := h.hereditary infinite_full 0 hd h₀
  exact ⟨T, ht, funext fun x ↦ by simpa using he x Submodule.mem_top⟩

end TopologyByExample.ConnectedCuts.Boolean
