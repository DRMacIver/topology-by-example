/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.Resolved.CpRealWitness
import TopologyByExample.OpenProblems.Resolved.CpRealFusion
import TopologyByExample.OpenProblems.Resolved.CpRealBoxes
import Mathlib.Order.Interval.Set.IsoIoo
import Mathlib.Tactic.Linarith

/-!
# Countable additivity of realcompactness in Cₚ(X) (TBE-OP-1887)

We use a variant of the coordinate argument in F. Casarrubias-Segura,
Topology Proceedings 24 (1999), Proposition 2.3 and Lemma 2.4. A slice
fixes a countable set of coordinates and puts a uniform bound on the
distance from a continuous centre.

If Cₚ(X) fails to be realcompact, take a discontinuous function agreeing
with continuous functions on each countable set. In any slice, subtract
a continuous interpolant on its fixed coordinates, compress into a small
interval and add the centre. This preserves discontinuity and countable
interpolation. Hence a realcompact piece cannot meet all the prescribed
countable restrictions in the slice. Freeze a missed restriction, shrink
the uniform ball and iterate. Uniform convergence produces a continuous
function outside every piece.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.CpReal

variable {X : Type} [TopologicalSpace X] [T35Space X]

private theorem step (A : Set (CpSpace X)) (hA : RealcompactSpace A)
    (v : X → ℝ) (hv : ¬ Continuous v)
    (hext : ∀ D : Set X, D.Countable → ∃ f : CpSpace X, ∀ x ∈ D, f.val x = v x)
    (g : CpSpace X) (r : ℝ) (hr : 0 < r) (E : Set X) (hE : E.Countable) :
    ∃ (f : CpSpace X) (s : ℝ) (D : Set X), s < r ∧
      (∀ x, |f.val x - g.val x| ≤ s) ∧ (∀ x ∈ E, f.val x = g.val x) ∧ D.Countable ∧
      ∀ u ∈ A, (∀ x, |u.val x - g.val x| ≤ r) →
        (∀ x ∈ E, u.val x = g.val x) → ¬ (∀ x ∈ D, u.val x = f.val x) := by
  by_contra hno
  obtain ⟨b, hb⟩ := hext E hE
  let j := (orderIsoIooNegOneOne ℝ).toHomeomorph
  let k : ℝ → ℝ := Subtype.val ∘ j
  have hk : IsEmbedding k := IsEmbedding.subtypeVal.comp j.isEmbedding
  have hbound (t : ℝ) : |k t| ≤ 1 := (abs_lt.mpr (j t).property).le
  let a := r / 4
  have ha : 0 < a := by dsimp [a]; linarith
  let T (u : X → ℝ) (x : X) := g.val x + a * (k (u x - b.val x) - k 0)
  have ht : Continuous (T v) := by
    refine recover A hA g r hr E ?_ (T v) ?_
    · intro f s D hs hf he hc
      by_contra bad
      exact hno ⟨f, s, D, hs, hf, he, hc, fun u hu h₁ h₂ h₃ ↦ bad ⟨u, hu, h₁, h₂, h₃⟩⟩
    · intro D hc
      obtain ⟨u, hu⟩ := hext _ (hE.union hc)
      have hc' : Continuous (T u.val) := g.property.add (continuous_const.mul
        ((hk.continuous.comp (u.property.sub b.property)).sub continuous_const))
      refine ⟨⟨_, hc'⟩, a * 2, by dsimp [a]; linarith, fun x ↦ ?_, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
      · change |T u.val x - g.val x| ≤ _
        simp only [T, add_sub_cancel_left, abs_mul, abs_of_pos ha]
        apply mul_le_mul_of_nonneg_left _ ha.le
        exact (abs_sub (k (u.val x - b.val x)) (k 0)).trans
          (by linarith [hbound (u.val x - b.val x), hbound 0])
      · change T u.val x = _
        simp only [T, hu x (Or.inl hx), hb x hx, sub_self, mul_zero, add_zero]
      · change T u.val x = _
        simp only [T, hu x (Or.inr hx)]
  have hdiff : Continuous (fun x ↦ v x - b.val x) := by
    refine hk.isInducing.continuous_iff.mpr ?_
    have he : k ∘ (fun x ↦ v x - b.val x) =
        fun x ↦ (T v x - g.val x) / a + k 0 := by
      funext x
      simp only [Function.comp_apply, T, add_sub_cancel_left, mul_div_cancel_left₀ _ ha.ne',
        sub_add_cancel]
    rw [he]
    exact ((ht.sub g.property).div_const a).add continuous_const
  have hcont : Continuous (fun x ↦ v x - b.val x + b.val x) := hdiff.add b.property
  exact hv (by simpa only [sub_add_cancel] using hcont)

/-- The answer to Tkachuk, volume 2, Problem 4.7.7 is affirmative in ZFC. -/
public theorem op1887 : TkachukCpOpenProblems.CpCountableUnionRealcompactIsRealcompact := by
  intro X _ Y hX hY hA
  by_contra hn
  obtain ⟨v, hv, hext⟩ := witness hn
  obtain ⟨f, hf⟩ := fuse Y fun n ↦ step (Y n) (hA n) v hv hext
  obtain ⟨n, hn⟩ := mem_iUnion.mp (show f ∈ ⋃ n, Y n by rw [hY]; exact mem_univ _)
  exact hf n hn

end TopologyByExample.OpenProblems.Resolved.CpReal
