/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Axioms.Independence.Diamond
public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.Spaces.CompactHausdorffFedorchuk
public import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.OpenProblems.Solutions.TbeOp4634.CardinalFunctions

/-!
# TBE-OP-4634: compact hereditarily separable spaces of uncountable character

TBE-OP-4634 asks for a compact Hausdorff hereditarily separable space `X` with
`t(X) ≤ ℵ₀ < χ(X)`. Since a hereditarily separable space is countably tight, this asks for a
compact Hausdorff hereditarily separable space that is not first countable. The answer depends
on set theory, and this file packages a `SplitByConsistentHypotheses` certificate with positive
hypothesis Jensen's diamond principle `◊` and negative hypothesis Martin's axiom for `ℵ₁`.

* Under `◊`, Fedorchuk's compactum (1975) is compact Hausdorff, hereditarily separable,
  countably tight and not first countable (`of_diamond`).
* Under `MA(ℵ₁)`, every compact Hausdorff hereditarily separable space is perfectly normal
  (Szentmiklóssy, 1980), and a countably compact perfectly normal space is first countable, so no
  such space exists (`not_of_maAlephOne`). The tightness clause is not used.
* Both hypotheses are certified consistent with ZFC, as set-theoretic sentences faithful to the
  Lean propositions when read in the ambient universe `ZFSet.{0}` (`split`).

What the certificate licenses is exactly this: the statement holds under `◊` and fails under
`MA(ℵ₁)`, and each of the two hypotheses is certified consistent with ZFC. It is **not** a proof
that any set-theoretic sentence expressing the statement is independent of ZFC: the two
implications are theorems of Lean's type theory about Lean's one universe, not derivations in
ZFC. Nor does it show that Lean leaves the statement undecided, since a sentence true in a
countable transitive model can fail in `ZFSet.{0}`.

Both halves are existing library theorems (Fedorchuk's compactum and Szentmiklóssy's theorem);
no paper was read in writing this file.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4634

open TopologyByExample.Forcing TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-4634 holds under `◊`: Fedorchuk's compactum is compact Hausdorff, hereditarily
separable, countably tight and not first countable. -/
theorem of_diamond (h : OrdinalCombinatorics.Diamond) :
    PolytopeChStrictTightnessLtCharacterHereditarilySeparable :=
  ⟨Fedorchuk.Space h, inferInstance, inferInstance, inferInstance, inferInstance,
    topTightness_le_aleph0_iff.2 (Fedorchuk.countablyTightSpace h),
    aleph0_lt_topCharacter_iff.2 (Fedorchuk.not_firstCountableTopology h)⟩

/-- TBE-OP-4634 fails under `MA(ℵ₁)`: a compact Hausdorff hereditarily separable space is then
perfectly normal (Szentmiklóssy), and a countably compact perfectly normal space is first
countable, so its character is countable. -/
theorem not_of_maAlephOne (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ PolytopeChStrictTightnessLtCharacterHereditarilySeparable := by
  rintro ⟨X, _, _, _, _, -, hχ⟩
  have := CompactHausdorff.maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal (X := X) hMA
  exact aleph0_lt_topCharacter_iff.1 hχ
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

/-- TBE-OP-4634 (a compact Hausdorff hereditarily separable space of countable tightness and
uncountable character) holds under `◊` and fails under `MA(ℵ₁)`; both hypotheses are certified
consistent with ZFC as sentences faithful at the ambient universe. This is not a proof that the
statement is independent of ZFC, nor that Lean leaves it undecided. -/
def split :
    SplitByConsistentHypotheses PolytopeChStrictTightnessLtCharacterHereditarilySeparable where
  pos := OrdinalCombinatorics.Diamond
  neg := SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)
  posConsistent := diamondIndependentOfZFC.toConsistentWithZFC
  negConsistent := martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC
  of_pos := of_diamond
  not_of_neg := not_of_maAlephOne

end TopologyByExample.OpenProblems.Solutions.TbeOp4634
