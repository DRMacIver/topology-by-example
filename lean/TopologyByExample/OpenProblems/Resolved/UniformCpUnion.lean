/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniformCpPerfect
import Mathlib.Order.Interval.Set.IsoIoo
import Mathlib.Topology.Algebra.GroupWithZero

/-!
# Perfect normality under a two-piece cover

If the first piece is uniformly dense, apply the uniform density theorem.
Otherwise the second piece contains a uniform ball. Compressing the range
of each function into an interval and translating embeds the whole function
space into that ball.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.UniformCpPerfect

open TkachukCpOpenProblems

/-- A piece complementary to a set that fails uniform density contains an
embedded copy of the whole pointwise function space. -/
theorem copy {X : Type} [TopologicalSpace X] {A B : Set (CpSpace X)} (h : A ∪ B = univ)
    (hn : ¬IsUniformlyDenseInCp A) : ∃ q : CpSpace X → B, IsInducing q := by
  obtain ⟨g, hg⟩ := not_forall.mp hn
  have hex : ∃ r : ℝ, 0 < r ∧ ∀ f : CpSpace X, (∀ x, |f.val x - g.val x| < r) → f ∈ B := by
    by_contra! bad
    have step (n : ℕ) : ∃ f ∈ A, ∀ x, |f.val x - g.val x| < 1 / (n + 1 : ℝ) := by
      obtain ⟨f, hf, hfb⟩ := bad _ (Nat.one_div_pos_of_nat (n := n) (α := ℝ))
      exact ⟨f, Or.resolve_right (show f ∈ A ∪ B from h.symm ▸ mem_univ f) hfb, hf⟩
    choose f hf hu using step
    refine hg ⟨f, hf, fun ε hε ↦ ?_⟩
    obtain ⟨N, hN⟩ := eventually_atTop.mp
      ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually_lt_const hε)
    exact ⟨N, fun n hn x ↦ (hu n x).trans (hN n hn)⟩
  obtain ⟨r, hr, hb⟩ := hex
  let e := (orderIsoIooNegOneOne ℝ).toHomeomorph
  let k (x : X) (t : ℝ) := r * (e t : ℝ) + g.val x
  have hk (x : X) : IsEmbedding (k x) :=
    (Homeomorph.addRight (g.val x)).isEmbedding.comp
      ((Homeomorph.mulLeft₀ r hr.ne').isEmbedding.comp (IsEmbedding.subtypeVal.comp e.isEmbedding))
  let v (f : CpSpace X) : CpSpace X :=
    ⟨fun x ↦ k x (f.val x), (continuous_const.mul
      (continuous_subtypeVal.comp (e.continuous.comp f.property))).add g.property⟩
  have hv (f : CpSpace X) : v f ∈ B := by
    refine hb _ fun x ↦ ?_
    change |r * (e (f.val x) : ℝ) + g.val x - g.val x| < r
    rw [add_sub_cancel_right, abs_mul, abs_of_pos hr]
    exact mul_lt_of_lt_one_right hr (abs_lt.mpr (e (f.val x)).property)
  let q (f : CpSpace X) : B := ⟨v f, hv f⟩
  have hi : IsInducing (Subtype.val : CpSpace X → X → ℝ) := ⟨rfl⟩
  have hj : IsInducing (fun y : B ↦ y.val.val) := hi.comp IsInducing.subtypeVal
  refine ⟨q, hj.of_comp_iff.mp ?_⟩
  exact (IsEmbedding.piMap hk).isInducing.comp hi

/-- TBE-OP-3208, Tkachuk's Problem 4.7.4. -/
theorem cover : CpUnionTwoPerfectlyNormalIsPerfectlyNormal := by
  intro X _ A B ht h ha hb
  by_cases hd : IsUniformlyDenseInCp A
  · exact perfect X A ht hd ha
  obtain ⟨q, hq⟩ := copy h hd
  exact hq.perfectlyNormalSpace

/-- TBE-OP-3527, the compact case of the same question. -/
theorem compact_cover : CompactCpUnionTwoPerfectlyNormalIsPerfectlyNormal :=
  fun X _ A B ht _ _ ↦ cover X A B ht

end TopologyByExample.OpenProblems.Resolved.UniformCpPerfect
