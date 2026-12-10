/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module
public import TopologyByExample.OpenProblems.Solutions.TbeOp4406.Sufficient
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics

/-!
# TBE-OP-4406: locally compact generators of the real Σ-product, and the dominating number

TBE-OP-4406 is the locally compact instance of Open Problem 4.6.8 of Arhangel'skii and
Tkachenko, *Topological Groups and Related Structures* (Sec. 4.6, p. 272): for an index set `I`
of cardinality `ℵ₁`, does the `Σ`-product `Σ` of `I` copies of `ℝ` (the functions `I → ℝ` with
countable support, with the product topology) contain a locally compact subspace that
algebraically generates it? The printed 4.6.8 asks the reader to consider analogues of Problems
4.6.5–4.6.7 for the `Σ`-product; the catalogue records this instance, the analogue of the locally
compact case of 4.6.5, as a question open in ZFC.

As formalized, the statement is equivalent to `𝔡 = ℵ₁`, where `𝔡` is the dominating number
(`iff_dominatingNumber`), so it has no answer in ZFC: it holds under CH and fails whenever
`𝔡 > ℵ₁`, for instance after adding `ℵ₂` Cohen reals.

* Necessity (`TbeOp4406.Necessary`). A locally compact subspace `A` of weight at most `ℵ₁` is
  covered by at most `ℵ₁` basic open sets with compact closure, each bounded in every coordinate.
  Absolute values of integer combinations of members of `A` are bounded by finite sums of these
  bounds; reading them off on countably many coordinates gives a pointwise dominating family of
  size at most `ℵ₁`.
* Sufficiency (`TbeOp4406.Boxes`, `TbeOp4406.Sufficient`). A dominating family of size `ℵ₁`
  covers `Σ` by `ℵ₁` compact boxes supported on countable initial segments of `I ≃ ω₁`. The
  coordinates are relabelled by three colours; for each box and colour, a compact cell varies the
  coordinates of that colour within the box and fixes the others, with two marker coordinates
  set to `1`. The markers make each cell relatively open in the union of the cells, so the union
  is locally compact, and every point of a box is the sum of three differences of members of the
  cells.

Through the library's certificate for `𝔡 = ℵ₁`, the statement is expressed, in the ambient
universe `ZFSet.{0}`, by a sentence of set theory that holds in one countable transitive model of
ZFC and fails in another (`independentOfZFC`). What is certified is precisely this: the
cardinal-characteristic sentence for `𝔡 = ℵ₁`, which in `ZFSet.{0}` is equivalent to `𝔡 = ℵ₁`,
is independent of ZFC; and `iff_dominatingNumber` is a theorem of Lean's type theory linking
the topological statement to `𝔡 = ℵ₁`. No first-order encoding of the topological statement
itself is given, and the equivalence is not a derivation in ZFC (see
`TopologyByExample.Forcing.Bridge.Basic`).

The related instance TBE-OP-4407 (locally compact summands) is likewise equivalent to `𝔡 = ℵ₁`
(`TbeOp4407.iff_dominatingNumber_eq`); the two developments are independent. No published source
recording this equivalence was found, and it is not claimed as new. The equivalence and its Lean
proof were written by an AI model (OpenAI's Codex, GPT-6.2 Astra), and were checked by Claude
agents and by Lean; they have not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4406

open ArhangelskiiTkachenkoGroups1
open CardinalCharacteristics

private theorem smallDom_iff : SmallDom ↔ CardinalCharacteristics.dominatingNumber = ℵ₁ := by
  classical
  constructor
  · rintro ⟨b, hb⟩
    have dom : IsDominating (range b) := by
      intro g
      obtain ⟨j, hj⟩ := hb g
      exact ⟨_, ⟨j, rfl⟩, Eventually.of_forall hj⟩
    exact ((dom.dominatingNumber_le.trans mk_range_le).trans (mk_out _).le).antisymm
      aleph_one_le_dominatingNumber
  · intro hd
    obtain ⟨F, hF, hsize⟩ := exists_dominating_cardinal_eq
    have size : #(F × ℕ) = #Index := by
      simp only [mk_prod, lift_id, mk_nat, hsize, hd, Index, mk_out]
      exact mul_eq_left aleph0_lt_aleph_one.le aleph0_lt_aleph_one.le aleph0_ne_zero
    let e := (Cardinal.eq.mp size).some
    let b (j : Index) (n : ℕ) := max ((e.symm j).1.val n) (e.symm j).2
    refine ⟨b, fun g ↦ ?_⟩
    obtain ⟨f, hf, hg⟩ := hF g
    obtain ⟨N, hN⟩ := eventually_atTop.mp hg
    let M := (Finset.range N).sup g
    let j := e (⟨f, hf⟩, M)
    refine ⟨j, fun n ↦ ?_⟩
    simp only [b, j, Equiv.symm_apply_apply]
    rcases lt_or_ge n N with h | h
    · exact (Finset.le_sup (f := g) (Finset.mem_range.mpr h)).trans (le_max_right ..)
    · exact (hN n h).trans (le_max_left ..)

/-- The generator assertion holds exactly when the dominating number is ℵ₁. -/
theorem iff_dominatingNumber :
    At468SigmaProductRealsOmegaOneLocallyCompactGeneratingSubspace ↔
      CardinalCharacteristics.dominatingNumber = ℵ₁ :=
  characterization.trans smallDom_iff

/-- TBE-OP-4406 is expressed, in the ambient universe `ZFSet.{0}`, by a sentence of set theory (the
library's sentence for `𝔡 = ℵ₁`) that holds in one countable transitive model of ZFC and fails in
another. This certifies the independence of that sentence; the link to the topological statement
is the Lean equivalence `iff_dominatingNumber`. -/
def independentOfZFC :
    Forcing.IndependentOfZFC At468SigmaProductRealsOmegaOneLocallyCompactGeneratingSubspace :=
  Forcing.dominatingNumberEqAleph1IndependentOfZFC.congr iff_dominatingNumber.symm

end TopologyByExample.OpenProblems.Solutions.TbeOp4406
