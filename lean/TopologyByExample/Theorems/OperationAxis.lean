/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Basic
import Mathlib.Order.Filter.AtTopBot.Finset
import Mathlib.Tactic.TypeStar

/-!
# A coordinate axis on which an idempotent operation is the identity

Suppose all continuous idempotent binary operations on a nontrivial
T₁ space are projections. For an operation of arbitrary arity, continuity
at a constant vector supplies a finite set of coordinates on which the
common input value determines the output when the other inputs are equal.
Split off one coordinate at a time and apply the binary hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Filter Topology

namespace TopologyByExample

/-- For every choice of a base point there is one coordinate on whose
axis a continuous idempotent operation is the identity, provided all its
continuous idempotent binary operations are projections. -/
theorem exists_identity_axis {X I : Type*} [TopologicalSpace X] [T1Space X] [Nontrivial X]
    (hproj : ∀ g : X × X → X, Continuous g → (∀ x, g (x, x) = x) →
      (∀ x y, g (x, y) = x) ∨ (∀ x y, g (x, y) = y))
    {f : (I → X) → X} (hf : Continuous f) (hid : ∀ x, f (fun _ => x) = x) (p : X) :
    ∃ i : I, ∀ t : I → X, (∀ j, j ≠ i → t j = p) → f t = t i := by
  classical
  obtain ⟨q, hq⟩ := exists_ne p
  let v (s : Finset I) (x y : X) (i : I) := if i ∈ s then x else y
  have hv : Tendsto (fun s => v s q p) atTop (𝓝 (fun _ => q : I → X)) := by
    apply tendsto_pi_nhds.mpr
    intro i
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_ge_atTop ({i} : Finset I)] with s hs
    exact (ite_eq_left (show i ∈ s from hs (Finset.mem_singleton_self i))).symm
  obtain ⟨s, hs⟩ := ((hf.continuousAt.tendsto.comp hv).eventually_ne
    (show f (fun _ => q) ≠ p by rwa [hid])).exists
  let g (z : X × X) := f (v s z.1 z.2)
  have hg : Continuous g := by
    apply hf.comp
    apply continuous_pi
    intro i
    by_cases h : i ∈ s
    · simpa only [v, h, ↓reduceIte] using (continuous_fst (X := X) (Y := X))
    simpa only [v, h, ↓reduceIte] using (continuous_snd (X := X) (Y := X))
  have hg' (x) : g (x, x) = x := by simpa [g, v] using hid x
  have win : ∀ x, f (v s x p) = x := fun x =>
    ((hproj g hg hg').resolve_right fun h => hs (h q p)) x p
  clear hs g hg hg'
  induction s using Finset.induction_on with
  | empty => exact (hq (by simpa [v, hid] using (win q).symm)).elim
  | @insert i s hi ih =>
    let k (z : X × X) := f (fun j => if j = i then z.1 else v s z.2 p j)
    have hk : Continuous k := by
      apply hf.comp
      apply continuous_pi
      intro j
      by_cases he : j = i
      · simpa only [he, ↓reduceIte] using (continuous_fst (X := X) (Y := X))
      by_cases hm : j ∈ s
      · simpa only [v, he, hm, ↓reduceIte] using (continuous_snd (X := X) (Y := X))
      simpa only [v, he, hm, ↓reduceIte] using (continuous_const (X := X × X) (y := p))
    have hk' (x) : k (x, x) = x := by
      refine Eq.trans (congrArg f (funext fun j => ?_)) (win x)
      by_cases h : j = i <;> simp [v, h]
    rcases hproj k hk hk' with h | h
    · refine ⟨i, fun t ht => Eq.trans (congrArg f (funext fun j => ?_)) (h (t i) p)⟩
      by_cases he : j = i
      · simp [he]
      simp [he, v, ht j he]
    · apply ih
      intro x
      refine Eq.trans (congrArg f (funext fun j => ?_)) (h p x)
      by_cases he : j = i <;> simp [v, he, hi]

end TopologyByExample
