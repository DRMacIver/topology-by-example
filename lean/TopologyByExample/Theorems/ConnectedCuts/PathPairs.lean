/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.TwinEdges

/-!
# Indistinguishable edges for limits of arbitrary finite paths

Decompose a path into the sum of two root paths. A subsequence on which
the first path converges also makes the second converge if the path sums
already converge. Thus the two-edge argument for thin null limits applies
to arbitrary nonempty families of nonempty null path limits.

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

/-- A limit of the parity packets between two moving endpoints. -/
def PathLimit (R : Set X) (A : Full) : Prop :=
  ∃ u v : ℕ → X, (∀ n, u n ∈ d.selected R ∧ v n ∈ d.selected R) ∧
    PointLimit (fun n ↦ p.path (u n) + p.path (v n)) A

theorem thin_path_limit (h : p.PathLimit R A) : Thin (p.traces R) A := by
  obtain ⟨u, v, hm, he⟩ := h
  obtain ⟨B, s, hs, hb⟩ := exists_pointLimit (p.path ∘ u)
  have h₁ : B ∈ p.traces R := ⟨u ∘ s, fun _ ↦ (hm _).1, hb⟩
  have h₂ : A + B ∈ p.traces R := by
    refine ⟨v ∘ s, fun _ ↦ (hm _).2, fun x ↦ ?_⟩
    filter_upwards [hb x, hs.tendsto_atTop.eventually (he x)] with n hn hn'
    simp only [comp_apply, Finsupp.add_apply] at hn hn' ⊢
    rw [Pi.add_apply, ← hn, ← hn', add_right_comm, ZModModule.add_self, zero_add]
  have hh := (p.thin h₂).add (p.thin h₁)
  rwa [add_assoc, ZModModule.add_self, add_zero] at hh

theorem twins_of_path_limits {H : Set Full} (he : H.Nonempty)
    (hp : ∀ A ∈ H, p.PathLimit R A) (hn : ∀ A ∈ H, NullLimit A)
    (hz : ∀ A ∈ H, A ≠ 0) :
    ∃ i j : I, i ≠ j ∧ d.p i ∈ d.selected R ∧ d.p j ∈ d.selected R ∧
      ∀ A ∈ H, A (d.tag i) = A (d.tag j) := by
  obtain ⟨A, ha⟩ := he
  obtain ⟨_, ⟨i, hi, rfl⟩, _, ⟨j, hj, rfl⟩, hne, hh⟩ :=
    twin_edges (P := p.traces R) (S := d.labels R) (fun _ h ↦ p.trace_selected h)
      (fun _ h ↦ p.thin_path_limit (hp _ h)) hn ha (hz _ ha)
  exact ⟨i, j, fun h ↦ hne (congrArg d.tag h), hi, hj, hh⟩

end Potentials

end Network

end TopologyByExample.ConnectedCuts.Boolean
