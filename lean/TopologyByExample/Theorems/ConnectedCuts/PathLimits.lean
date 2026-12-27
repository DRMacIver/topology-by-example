/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.PathInvariant

/-!
# Distinct limits of rooted paths have finite intersection

The two-edge identity survives coordinate limits. If the first limit
contains an edge missing from the second, every common edge must belong
to the finite root path to an endpoint of that first edge.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Filter Topology
open scoped Pointwise

variable {X I : Type*}

namespace Network

variable {d : Network X I}
variable [TopologicalSpace X]

namespace Potentials

variable (p : d.Potentials)
variable {R : Set X} {A B : Full}

/-- All coefficient limits of root paths in the selected components. -/
def traces (R : Set X) : Set Full :=
  {A | ∃ f : ℕ → X, (∀ n, f n ∈ d.selected R) ∧ PointLimit (p.path ∘ f) A}

theorem trace_selected (h : A ∈ p.traces R) : support A ⊆ d.labels R := by
  obtain ⟨f, hf, he⟩ := h
  intro x hx
  obtain ⟨n, hn⟩ := (he x).exists
  exact p.path_selected (hf n) (show p.path (f n) x ≠ 0 from hn.trans_ne hx)

theorem cross_trace (h : A ∈ p.traces R) {i j : I} (hn : i ≠ j) :
    p.cross i j A = 0 := by
  obtain ⟨f, _, he⟩ := h
  obtain ⟨n, h₁, h₂⟩ := ((he (d.tag i)).and (he (d.tag j))).exists
  have hz := p.cross_path hn (f n)
  rw [cross] at hz ⊢
  simp only [comp_apply] at h₁ h₂
  rwa [h₁, h₂] at hz

theorem common_edges (ha : A ∈ p.traces R) (hb : B ∈ p.traces R) {i : I}
    (h₁ : A (d.tag i) = 1) (h₂ : B (d.tag i) = 0) :
    support A ∩ support B ⊆ support (p.path (d.p i)) := by
  rintro y ⟨hy, hy'⟩
  obtain ⟨j, _, rfl⟩ := p.trace_selected ha hy
  have hn : i ≠ j := by
    rintro rfl
    exact hy' h₂
  have h₃ := (bit_cases _).resolve_left hy
  have h₄ := (bit_cases _).resolve_left hy'
  have he := p.cross_trace hb hn
  simp only [cross, h₂, h₄, zero_mul, one_mul, zero_add] at he
  have he' := p.cross_trace ha hn
  simp only [cross, h₁, h₃, he, one_mul, add_zero] at he'
  intro h
  exact one_ne_zero (by simpa only [show p.path (d.p i) (d.tag j) = 0 from h, add_zero] using he')

theorem traces_almost_disjoint (ha : A ∈ p.traces R) (hb : B ∈ p.traces R) (hn : A ≠ B) :
    (support A ∩ support B).Finite := by
  obtain ⟨x, hx⟩ := Function.ne_iff.mp hn
  rcases bit_cases (A x) with h | h
  · have h' := (bit_cases (B x)).resolve_left (fun hb ↦ hx (h.trans hb.symm))
    obtain ⟨i, _, rfl⟩ := p.trace_selected hb (show B x ≠ 0 from h'.trans_ne one_ne_zero)
    rw [inter_comm]
    exact (Set.Finite.subset (p.path (d.p i)).hasFiniteSupport) (p.common_edges hb ha h' h)
  have h' := (bit_cases (B x)).resolve_right (fun hb ↦ hx (h.trans hb.symm))
  obtain ⟨i, _, rfl⟩ := p.trace_selected ha (show A x ≠ 0 from h.trans_ne one_ne_zero)
  exact (Set.Finite.subset (p.path (d.p i)).hasFiniteSupport) (p.common_edges ha hb h h')

end Potentials

end Network

end TopologyByExample.ConnectedCuts.Boolean
