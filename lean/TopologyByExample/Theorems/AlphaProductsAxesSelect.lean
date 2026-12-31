/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsAxesPoint
public import TopologyByExample.Theorems.AlphaProductsStrongLimits
import all TopologyByExample.Theorems.AlphaProductsStrongLimits
import all TopologyByExample.Spaces.LeafBundle013

/-!
# Convergence on the coordinate axes

Every coordinate of the selected tuples converges, or is eventually
nonzero and converges along each block of sufficient height. In the
countable power this gives an iterated limit. For finite powers a
single sufficiently high block will work.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Axes

open TopologyByExample.Alpha.Matrix Crossed
open PowerMatrices (Near)

variable {I : Type} {P : Supports I} {x : ℕ → Point P}

/-- Read a point of the countable power as a matrix of cells. -/
def cells (x : ℕ → Point P) : Tuple := fun k b ↦ (x k).val b

/-- Convergence either directly or along every sufficiently high block. -/
def Settles (x : ℕ → Point P) (u : ℕ → ℕ → Point P) : Prop :=
  ∀ k b, Tendsto (fun n ↦ (u n k).val b) atTop (𝓝 ((x k).val b)) ∨
    ((∀ᶠ n in atTop, (u n k).val b ≠ origin) ∧ ∀ a, b ≤ a →
      Tendsto (fun t ↦ (u (Nat.pair a t) k).val b) atTop (𝓝 ((x k).val b)))

private theorem feasible (H : Complete P) {s : ℕ × ℕ → ℕ → Point P}
    (hs : ∀ n, x ∈ closure (range fun m ↦ s (n, m))) :
    Possible P (cells x) (cells ∘ s) := by
  intro n T
  have h : ∀ᶠ y in 𝓝 x, ∀ t ∈ T,
      Near (t.2.elim (tagged P (!t.1.2)) (fun d ↦ {d}))
        (encode (cells x) t.1) (encode (cells y) t.1) := by
    refine (Finset.eventually_all T).mpr ?_
    rintro ⟨⟨i, _ | _⟩, t⟩ _
    · let a := Nat.unpair i
      have hp : Continuous fun y : ℕ → Point P ↦ (y a.1).val a.2 :=
        (continuous_cell P a.2).comp (continuous_apply a.1)
      exact hp.continuousAt.preimage_mem_nhds (H.request ((x a.1).val a.2) t)
    exact Eventually.of_forall fun _ ↦ .inl rfl
  obtain ⟨_, hy, m, rfl⟩ := mem_closure_iff_nhds.mp (hs n) _ h
  exact ⟨m, hy⟩

private theorem approach {b : ℕ} {x : Side P b} {u : ℕ → Side P b} {A : Set D}
    (ht : ∀ d, ∀ᶠ n in atTop, Near {d} x (u n)) (ha : Old P b A)
    (hu : ∀ᶠ n in atTop, u n ∈ A) : Tendsto u atTop (𝓝 x) := by
  refine tendsto_nhds.mpr fun U hU hx ↦ ?_
  by_cases he : x = origin
  · have ho : (origin : Side P b) ∈ U := by rw [← he]; exact hx
    exact Strong.finite_exceptions ht hx (hU ho _ (old_pass P ha)) hu
  exact (ht origin).mono fun n hn ↦
    show u n ∈ U from (hn.resolve_right fun h ↦ he h.1).symm ▸ hx

/-- From each array with a common closure point select in strictly
increasing rows, with convergence at all sufficiently high blocks
in each coordinate. -/
theorem select (H : Complete P) {s : ℕ × ℕ → ℕ → Point P}
    (hs : ∀ n, x ∈ closure (range fun m ↦ s (n, m))) :
    ∃ v : ℕ → ℕ × ℕ, StrictMono (fun n ↦ (v n).1) ∧ Settles x (s ∘ v) := by
  obtain ⟨i, v, hv, ht, hm⟩ := H.resolve _ _ (feasible H hs)
  refine ⟨v, hv, fun k b ↦ ?_⟩
  rcases hm k b with ⟨A, ha, hu⟩ | ⟨hn, hu⟩
  · exact .inl (approach (ht k b) ha hu)
  refine .inr ⟨hn, fun a h ↦ ?_⟩
  have ha : Old P b (P (a, i)) := .inr (.inr ⟨(a, i), h, rfl⟩)
  exact approach (fun d ↦ (Strong.tends a).eventually (ht k b d)) ha (hu a)

/-- The iterated cofinite filter works simultaneously on all coordinates. -/
theorem Settles.limit {u : ℕ → ℕ → Point P} (h : Settles x u) :
    Tendsto u Strong.blocks (𝓝 x) := by
  refine tendsto_pi_nhds.mpr fun k ↦ tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr fun b ↦ ?_)
  rcases h k b with ht | ⟨-, ht⟩
  · exact ht.mono_left Strong.le_atTop
  refine tendsto_def.mpr fun U hu ↦ ?_
  change ∀ᶠ a in atTop, ∀ᶠ t in atTop, (u (Nat.pair a t) k).val b ∈ U
  exact (eventually_ge_atTop b).mono fun a ha ↦ tendsto_def.mp (ht a ha) _ hu

end TopologyByExample.Alpha.Axes
