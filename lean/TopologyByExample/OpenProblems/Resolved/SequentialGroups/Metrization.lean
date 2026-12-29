/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FrechetGroups.Metric
public import TopologyByExample.OpenProblems.Resolved.SequentialGroups.Quotient
public import TopologyByExample.Cardinals.StandardDominatingOne
import Mathlib.Topology.Algebra.IsUniformGroup.Defs
import Mathlib.Topology.UniformSpace.Uniformizable

/-!
# Metrization of separable countably compact sequential groups

As long as a countable family of continuous functions and its translates fail
to separate points, choose a new function separating some indistinguishable pair.
If this continues for ω₁ steps, the quotient for the whole family has a square
containing a right-separated sequence of length ω₁. A large bounding number and
Malykhin's principle together force this quotient to be second countable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology Filter TopologicalSpace Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

/-- A second countable space admits no right-separated sequence of length ω₁. -/
public theorem no_right_separated {X : Type} [TopologicalSpace X] [SecondCountableTopology X]
    (p : OmegaOne → X) (U : OmegaOne → Set X) (ho : ∀ i, IsOpen (U i))
    (hp : ∀ i, p i ∈ U i) (h : ∀ i j, i < j → p j ∉ U i) : False := by
  obtain ⟨B, hB, -, hb⟩ := exists_countable_basis X
  choose V hv hpv hsub using fun i ↦ hb.exists_subset_of_mem_open (hp i) (ho i)
  have hi : Injective V := by
    intro i j e
    rcases lt_trichotomy i j with hl | he | hl
    · exact (h i j hl (hsub i (e.symm ▸ hpv j))).elim
    · exact he
    · exact (h j i hl (hsub j (e ▸ hpv i))).elim
  exact not_countable_univ ((hB.preimage hi).mono fun i _ ↦ hv i)

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]

/-- Separate pairs successively while preserving agreement on all earlier translates. -/
public theorem exists_pair_sequence
    (h : ∀ (i : OmegaOne) (f : Iio i → C(G, ℝ)),
      ∃ x y, x ≠ y ∧ ∀ (j : Iio i) (a b : G), f j (a * x * b) = f j (a * y * b)) :
    ∃ (f : OmegaOne → C(G, ℝ)) (x y : OmegaOne → G), (∀ i, f i (x i) ≠ f i (y i)) ∧
      ∀ i j, i < j → f i (x j) = f i (y j) := by
  have : CompletelyRegularSpace G :=
    CompletelyRegularSpace.of_exists_uniformSpace ⟨IsTopologicalGroup.rightUniformSpace G, rfl⟩
  have : T35Space G := ⟨⟩
  have step (i : OmegaOne) (f : ∀ j, j < i → C(G, ℝ)) :
      ∃ g : C(G, ℝ), ∃ x y, g x ≠ g y ∧ ∀ j, ∀ hji : j < i, f j hji x = f j hji y := by
    obtain ⟨x, y, hxy, he⟩ := h i fun j ↦ f j j.property
    obtain ⟨g, hg, hn⟩ := separatesPoints_continuous_of_t35Space hxy
    refine ⟨⟨g, hg⟩, x, y, hn, fun j hji ↦ ?_⟩
    simpa using he ⟨j, hji⟩ 1 1
  choose F hF using step
  let f : OmegaOne → C(G, ℝ) := WellFoundedLT.fix F
  have aux (i : OmegaOne) : ∃ x y, f i x ≠ f i y ∧ ∀ j, j < i → f j x = f j y := by
    rw [show f i = F i (fun j _ ↦ f j) from WellFoundedLT.fix_eq F i]
    exact hF i _
  choose x y hxy he using aux
  exact ⟨f, x, y, hxy, fun i j h ↦ he j i h⟩

/-- Under Malykhin's principle and `ℵ₁ < 𝔟`, every separable countably compact
sequential Hausdorff group is metrizable. -/
public theorem Malykhin.metrizable_of_sequential (hm : Malykhin)
    (hb : ℵ₁ < CardinalCharacteristics.boundingNumber) [SeparableSpace G]
    [SequentialSpace G] [CountablyCompactSpace G] : MetrizableSpace G := by
  by_contra hn
  have step (i : OmegaOne) (f : Iio i → C(G, ℝ)) :
      ∃ x y, x ≠ y ∧ ∀ (j : Iio i) (a b : G), f j (a * x * b) = f j (a * y * b) := by
    by_contra! h
    have : Countable (Iio i) := (OmegaOne.countable_Iio i).to_subtype
    have : FrechetUrysohnSpace G := frechet_of_translates hb
      (mk_le_aleph0.trans aleph0_lt_aleph_one.le) f fun x y he ↦ by
        by_contra hxy
        obtain ⟨j, a, b, hj⟩ := h x y hxy
        exact hj (he j a b)
    exact hn hm.metrizable_of_separable
  obtain ⟨f, x, y, hxy, he⟩ := exists_pair_sequence step
  obtain ⟨N, hN, hc, g, hg, hs⟩ := exists_separating_quotient f
  let q : G → G ⧸ N := QuotientGroup.mk
  have hq : IsQuotientMap q := QuotientGroup.isQuotientMap_mk N
  have : SeparableSpace (G ⧸ N) := hq.separableSpace
  have : SequentialSpace (G ⧸ N) := hq.sequentialSpace
  have : CountablyCompactSpace (G ⧸ N) := by
    refine ⟨?_⟩
    rw [← hq.surjective.range_eq, ← image_univ]
    exact CountablyCompactSpace.isCountablyCompact_univ.image hq.continuous
  have : FrechetUrysohnSpace (G ⧸ N) :=
    frechet_of_translates hb Cardinals.Standard.mk_omegaOne.le g hs
  have : MetrizableSpace (G ⧸ N) := hm.metrizable_of_separable
  have : SecondCountableTopology (G ⧸ N) := by
    let _ := pseudoMetrizableSpaceUniformity (G ⧸ N)
    have := pseudoMetrizableSpaceUniformity_countably_generated (G ⧸ N)
    exact UniformSpace.secondCountable_of_separable (G ⧸ N)
  refine no_right_separated (fun i ↦ (q (x i), q (y i)))
    (fun i ↦ {p | g i p.1 ≠ g i p.2}) (fun i ↦ ?_) (fun i ↦ ?_) (fun i j hij ↦ ?_)
  · exact (isClosed_eq ((g i).continuous.comp continuous_fst)
      ((g i).continuous.comp continuous_snd)).isOpen_compl
  · simpa only [Set.mem_ofPred_eq, q, hg] using hxy i
  · simpa only [Set.mem_ofPred_eq, q, hg, not_not] using he i j hij

end TopologyByExample.OpenProblems.Resolved.FrechetGroups
