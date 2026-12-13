/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Implications
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.OpenProblems.Solutions.StationaryBaire.BaireStationary
public import TopologyByExample.OpenProblems.Solutions.StationaryBaire.Product

/-!
# TBE-OP-4934: the countable power of a Baire space need not be Baire

Problem TBE-OP-4934 (`FrontierMined.TransferCountablePowerBaire`) asks whether `ℕ → X` is a
Baire space whenever `X` is. The answer is no, in ZFC.

J. van Mill and R. Pol, *The Baire category theorem in products of linear spaces and topological
groups*, Topology Appl. 22 (1986), 267–282 (read), record in their introduction that the question
whether a product of two Baire spaces is Baire was answered in the negative by P. E. Cohen using
forcing, that work of J. C. Oxtoby and M. R. Krom gives two such spaces under the Continuum
Hypothesis, and that W. G. Fleissner and K. Kunen, *Barely Baire spaces*, Fund. Math. 101 (1978),
229–240, obtained direct constructions and in addition constructed a single Baire space whose square
is not Baire. Since the square of a space is an open continuous image of its countable power, this
answers the question. The Fleissner–Kunen paper itself was not read; the argument below, through
stationary subsets of `ω₁`, was worked out by the agents and is not claimed as new.

## The proof

* Ulam's partition gives a stationary set `S ⊆ ω₁` whose complement is also stationary
  (`FirstCountableCorsonNonEberlein.exists_ulam_partition`, already in the library).
* For a stationary `S`, the space of sequences in the discrete `ω₁` whose supremum lies in `S`
  is a Baire space (`StationaryBaire.baireSpace_supSpace`).
* For disjoint unbounded `S` and `T`, the product of the two sequence spaces is not Baire. So
  the countable power of their disjoint sum is not Baire (`StationaryBaire.not_baireSpace_pi_sum`).
* The disjoint sum is Baire (`baireSpace_sum_iff`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4934

open StationaryBaire FirstCountableCorsonNonEberlein

/-- There is a Baire space `X : Type` whose countable power `ℕ → X` is not a Baire space: the
negation of `FrontierMined.TransferCountablePowerBaire`. -/
theorem disproved : ¬ FrontierMined.TransferCountablePowerBaire := by
  intro h
  obtain ⟨B, A, hB, hA, hdisj, -⟩ := exists_ulam_partition
  have hBc : FirstCountableCorsonNonEberlein.IsStationary Bᶜ := fun C hC ↦
    (hA 0 C hC).mono (inter_subset_inter_right _ fun _ hx ↦ disjoint_left.1 (hdisj 0).symm hx)
  have hX : BaireSpace (SupSpace B ⊕ SupSpace Bᶜ) :=
    baireSpace_sum_iff.2 ⟨baireSpace_supSpace hB, baireSpace_supSpace hBc⟩
  exact not_baireSpace_pi_sum (unbounded_of_isStationary hB) (unbounded_of_isStationary hBc)
    disjoint_compl_right (h _ hX)

end TopologyByExample.OpenProblems.Solutions.TbeOp4934
