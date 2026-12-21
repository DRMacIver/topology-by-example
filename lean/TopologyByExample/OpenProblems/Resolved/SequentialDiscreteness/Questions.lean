/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.OpenProblems.Resolved.OpenOverlap
import TopologyByExample.OpenProblems.Resolved.SmallCompactQuestions
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.OpenProblems.Resolved.SequentialDiscreteness.Tree
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Sequentially discrete spaces of cardinality continuum

If `𝔠 < 2 ^ ℵ₁`, in particular under the continuum hypothesis, every compact subset of a
sequentially discrete space of cardinality `𝔠` is finite. This answers TBE-OP-7194 and the
equivalent questions 7308, 8064, 8273 and 8485 negatively under that hypothesis. We also record
the resulting lower bound `2 ^ ℵ₁` for a space witnessing TBE-OP-7304, which remains open.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TightnessQuestions

open FrontierMined CompactHausdorff

/-- Every sequentially discrete space with an infinite compact subset has at least `2 ^ ℵ₁`
points. In particular this holds for every space witnessing TBE-OP-7304. -/
public theorem two_pow_le_of_not_anticompact {X : Type} [TopologicalSpace X]
    [SequentiallyDiscreteSpace X] (h : ¬ AnticompactSpace X) : 2 ^ ℵ₁ ≤ #X := by
  by_contra! hs
  exact h ⟨fun _ ↦ ClosedTree.finite_of_isCompact hs
    sequentiallyDiscrete_not_hasNontrivialConvergentSequence⟩

/-- TBE-OP-7194 fails if `𝔠 < 2 ^ ℵ₁`. -/
public theorem not_op7194_of_lt (h : continuum.{0} < 2 ^ aleph.{0} 1) :
    ¬ Curated100Frontier7194 := by
  rintro ⟨X, t, hc, hd, hn⟩
  exact h.not_ge (hc ▸ two_pow_le_of_not_anticompact hn)

/-- TBE-OP-7194 fails under the continuum hypothesis. -/
public theorem not_op7194_of_ch (h : continuum.{0} = aleph 1) : ¬ Curated100Frontier7194 :=
  not_op7194_of_lt (h ▸ cantor _)

/-- TBE-OP-7308 fails under the continuum hypothesis. -/
public theorem not_op7308_of_ch (h : continuum.{0} = aleph 1) : ¬ Curated100Frontier7308 :=
  mt OpenOverlap.op7308_iff_op7194.mp (not_op7194_of_ch h)

/-- TBE-OP-8064 fails under the continuum hypothesis. -/
public theorem not_op8064_of_ch (h : continuum.{0} = aleph 1) : ¬ Curated100Frontier8064 :=
  mt SmallCompactQuestions.op8064_iff_op7194.mp (not_op7194_of_ch h)

/-- TBE-OP-8273 fails under the continuum hypothesis. -/
public theorem not_op8273_of_ch (h : continuum.{0} = aleph 1) : ¬ Curated100Frontier8273 :=
  mt SmallCompactQuestions.op8273_iff_op7194.mp (not_op7194_of_ch h)

/-- TBE-OP-8485 fails under the continuum hypothesis. -/
public theorem not_op8485_of_ch (h : continuum.{0} = aleph 1) : ¬ Curated100Frontier8485 :=
  mt SmallCompactQuestions.op8485_iff_op7194.mp (not_op7194_of_ch h)

assert_standard_axioms two_pow_le_of_not_anticompact
assert_standard_axioms not_op7194_of_lt
assert_standard_axioms not_op7194_of_ch
assert_standard_axioms not_op7308_of_ch
assert_standard_axioms not_op8064_of_ch
assert_standard_axioms not_op8273_of_ch
assert_standard_axioms not_op8485_of_ch

end TopologyByExample.OpenProblems.Solutions.TightnessQuestions
