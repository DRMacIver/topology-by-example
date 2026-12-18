/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousMap.Bounded.Basic
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.MetricSpace.Pseudo.Pi
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic.Linarith

/-!
# Embeddings from uniform separation of closed pairs

For a fixed pair of closed sets, a positive lower bound on the distance between
their images persists under small uniform perturbations. For a countable base
one needs only the pairs formed by the closure of an inner basic neighbourhood
and the complement of an outer one. Separating these pairs gives an embedding.
Baire category therefore turns density for each pair into density of embeddings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter
open scoped BoundedContinuousFunction

namespace TopologyByExample.EuclideanRecognition

variable {X Y : Type*} [TopologicalSpace X] [MetricSpace Y]

private theorem separation_open (A B : Set X) :
    IsOpen {f : X →ᵇ Y | ∃ r : ℝ, 0 < r ∧ ∀ x ∈ A, ∀ y ∈ B, r ≤ dist (f x) (f y)} := by
  apply Metric.isOpen_iff.mpr
  rintro f ⟨r, hr, h⟩
  refine ⟨r / 4, by linarith, fun g hg ↦ ⟨r / 2, half_pos hr, ?_⟩⟩
  intro x hx y hy
  have hsmall (z : X) : dist (f z) (g z) < r / 4 :=
    (BoundedContinuousFunction.dist_coe_le_dist z).trans_lt
      ((dist_comm f g).trans_lt (Metric.mem_ball.mp hg))
  linarith [dist_triangle4_right (f x) (f y) (g x) (g y), h x hx y hy, hsmall x, hsmall y]

variable [T3Space X] [SecondCountableTopology X]

/-- Uniformly separating disjoint closed pairs one at a time suffices for
density of embeddings into a complete metric space. -/
theorem dense_embeddings [CompleteSpace Y]
    (h : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      Dense {f : X →ᵇ Y | ∃ r : ℝ, 0 < r ∧ ∀ x ∈ A, ∀ y ∈ B, r ≤ dist (f x) (f y)}) :
    Dense {f : X →ᵇ Y | IsEmbedding f} := by
  obtain ⟨B, hb, _, hbase⟩ := exists_countable_basis X
  have := hb.to_subtype
  let J := {p : B × B // closure p.1.val ⊆ p.2.val}
  let S (j : J) := {f : X →ᵇ Y | ∃ r : ℝ, 0 < r ∧
    ∀ x ∈ closure j.val.1.val, ∀ y ∈ j.val.2.valᶜ, r ≤ dist (f x) (f y)}
  have hs : Dense (⋂ j, S j) := by
    refine dense_iInter_of_isOpen (fun _ ↦ separation_open _ _) fun j ↦ ?_
    exact h _ _ isClosed_closure (hbase.isOpen j.val.2.property).isClosed_compl
      (disjoint_compl_right.mono_left j.property)
  refine hs.mono fun f hf ↦ IsInducing.isEmbedding (isInducing_iff_nhds.mpr fun x ↦ ?_)
  refine le_antisymm (map_le_iff_le_comap.mp f.continuous.continuousAt) ?_
  intro W hw
  obtain ⟨V, ⟨hv, hxv⟩, hvw⟩ := hbase.nhds_hasBasis.mem_iff.mp hw
  obtain ⟨U, hu, hxu, huv⟩ := hbase.exists_closure_subset ((hbase.isOpen hv).mem_nhds hxv)
  let j : J := ⟨(⟨U, hu⟩, ⟨V, hv⟩), huv⟩
  obtain ⟨r, hr, he⟩ := mem_iInter.mp hf j
  refine mem_comap.mpr ⟨Metric.ball (f x) r, Metric.ball_mem_nhds _ hr, fun y hy ↦ hvw ?_⟩
  by_contra hyn
  exact (he x (subset_closure hxu) y hyn).not_gt
    ((dist_comm (f x) (f y)).trans_lt (Metric.mem_ball.mp hy))

/-- The Baire category step of the Menger–Nöbeling embedding theorem. -/
theorem embedding {d : ℕ}
    (h : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      Dense {f : X →ᵇ (Fin d → ℝ) | ∃ r : ℝ, 0 < r ∧ ∀ x ∈ A, ∀ y ∈ B,
        r ≤ dist (f x) (f y)}) :
    ∃ f : X → (Fin d → ℝ), IsEmbedding f := by
  obtain ⟨f, hf⟩ := (dense_embeddings h).nonempty
  exact ⟨f, hf⟩

end TopologyByExample.EuclideanRecognition
