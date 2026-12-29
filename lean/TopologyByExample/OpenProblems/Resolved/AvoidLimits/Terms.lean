/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.AvoidLimits.Streams
public import TopologyByExample.Theorems.PLimitClosure
import Mathlib.Tactic

/-!
# Deciding iterated ultrafilter limits measurably

For every well-founded term and every measurable stream of indices,
a measurable refinement determines the value of the term at each
parameter for every free ultrafilter containing the refined set.
At a limit node refine once for each child, then thin the diagonal
to force convergence of the resulting measurable values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.AvoidLimits

open Set Filter Topology
open Cardinal hiding univ

open PLimitClosure

variable {X L : Type} [MeasurableSpace X]

/-- The value of a term with leaves labelled by functions. -/
def value (f : L → X → Circle) : Term L → Ultrafilter ℕ → X → Circle
  | .base i, _, x => f i x
  | .lim t, p, x => limUnder (p : Filter ℕ) fun n ↦ value f (t n) p x

/-- Measurable determination on a suitable refinement of each stream. -/
def Decides (w : Ultrafilter ℕ → X → Circle) : Prop :=
  ∀ A : Stream X, ∃ (B : Stream X) (u : X → Circle), Measurable u ∧
    (∀ x, B.carrier x ⊆ A.carrier x) ∧
    ∀ (x : X) (p : Ultrafilter ℕ), (p : Filter ℕ) ≤ cofinite → B.carrier x ∈ p → w p x = u x

theorem decides {f : L → X → Circle} (hf : ∀ i, Measurable (f i)) (t : Term L) :
    Decides (value f t) := by
  induction t with
  | base i => exact fun A ↦ ⟨A, f i, hf i, fun _ ↦ Subset.rfl, fun _ _ _ _ ↦ rfl⟩
  | lim t ih =>
    intro A
    unfold Decides at ih
    choose b v hv hb hd using ih
    let a : ℕ → Stream X := Nat.rec A b
    have ha (x : X) : Antitone (fun n ↦ (a n).carrier x) :=
      antitone_nat_of_succ_le fun n ↦ hb n (a n) x
    let D := Stream.diagonal a
    obtain ⟨B, u, hu, hB, hl⟩ := D.converge (fun n ↦ v n (a n)) (fun n ↦ hv n (a n))
    refine ⟨B, u, hu, fun x ↦ (hB x).trans ?_, fun x p hp hm ↦ ?_⟩
    · rintro _ ⟨n, rfl⟩
      exact ha x (Nat.zero_le n) (mem_range_self _)
    have hm' : D.carrier x ∈ p := mem_of_superset hm (hB x)
    have hchild (k : ℕ) : value f (t k) p x = v k (a k) x := by
      apply hd k (a k) x p hp
      change (a (k + 1)).carrier x ∈ (p : Filter ℕ)
      exact Stream.transfer hp hm' (P := fun i ↦ i ∈ (a (k + 1)).carrier x)
        ((eventually_ge_atTop (k + 1)).mono fun n hn ↦ ha x hn (mem_range_self _))
    have h : Tendsto (fun n ↦ value f (t n) p x) (p : Filter ℕ) (𝓝 (u x)) := by
      refine tendsto_def.2 fun V hV ↦ Stream.transfer hp hm (P := fun n ↦ value f (t n) p x ∈ V) ?_
      exact ((hl x).eventually hV).mono fun n hn ↦ by rw [hchild]; exact hn
    exact h.limUnder_eq

end TopologyByExample.OpenProblems.Resolved.AvoidLimits
