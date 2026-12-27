/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.OpenProblems.Resolved.BanachAdFamilies
import TopologyByExample.Axioms.LeafBundle001
import TopologyByExample.Theorems.BanachCK.PsiMartin

/-!
# The original Martin's axiom questions for small almost disjoint families

Transfer the function-space isomorphisms to the arbitrary compactifications
in TBE-OP-3417 and TBE-OP-3418. In the countable case use the finite rank
classification to include finite families, even the empty family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Solutions.SmallAdFamilies

open Set TopologicalSpace Cardinal RecentProgress3Part2 BanachCK PsiSpace

/-- Identify the one-point compactification in the catalogue hypotheses. -/
public theorem homeo_compactification {A : Set (Set ℕ)}
    {K : Type} [TopologicalSpace K] [T2Space K] [CompactSpace K] {p : K}
    (h : Nonempty (@Homeomorph (ℕ ⊕ A) {x : K // x ≠ p} (psiTopology A) _)) :
    Nonempty (OnePoint (PsiSpace A) ≃ₜ K) := by
  let _ : TopologicalSpace (ℕ ⊕ A) := psiTopology A
  obtain ⟨e⟩ := h
  let g := (homeoPsi A).trans e
  refine ⟨OnePoint.equivOfIsEmbeddingOfRangeEq p (Subtype.val ∘ g)
    (Topology.IsEmbedding.subtypeVal.comp g.isEmbedding) ?_⟩
  rw [range_comp, g.surjective.range_eq, image_univ]
  ext x
  simp

/-- Martin's axiom gives an affirmative answer to the original square question. -/
public theorem square_of_ma (h : SetTheory.MartinsAxiom) :
    KoszmiderMaSmallAdCfIsomorphicSquare := by
  intro A K _ p hd hA _ _ he
  rcases lt_or_ge (#A) ℵ₁ with ha | ha
  · obtain ⟨_, _, _⟩ := compactification ha he
    exact isomorphic (nonempty_equiv_square_of_countable_finiteRank K)
  have : Infinite A := infinite_iff.mpr (aleph0_lt_aleph_one.le.trans ha)
  obtain ⟨e⟩ := homeo_compactification he
  obtain ⟨i⟩ := nonempty_onePoint_equiv_prod_of_ma (h _ hA) hd
  let j := compEquiv e
  exact isomorphic ⟨((j.trans i).trans (j.symm.prodCongr j.symm)).trans sumEquivProd.symm⟩

/-- Martin's axiom gives an affirmative answer to the original equal-size question. -/
public theorem isomorphic_of_ma (h : SetTheory.MartinsAxiom) :
    KoszmiderMaSmallEqualCardAdIsomorphicCf := by
  intro A B K L _ _ p q hd hd' heq hA _ _ _ _ he hf
  rcases lt_or_ge (#A) ℵ₁ with ha | ha
  · obtain ⟨_, _, _⟩ := compactification ha he
    obtain ⟨_, _, _⟩ := compactification (heq.symm.trans_lt ha) hf
    exact isomorphic (nonempty_equiv_of_countable_finiteRank K L)
  have : Infinite A := infinite_iff.mpr (aleph0_lt_aleph_one.le.trans ha)
  have : Infinite B := infinite_iff.mpr ((aleph0_le_mk A).trans_eq heq)
  obtain ⟨e⟩ := homeo_compactification he
  obtain ⟨f⟩ := homeo_compactification hf
  obtain ⟨i⟩ := nonempty_onePoint_equiv_of_ma (h _ hA) hd hd' heq
  exact isomorphic ⟨((compEquiv e).trans i).trans (compEquiv f).symm⟩

/-- The affirmative answer to the square question in the form certified by a model of `MA(ℵ₁)`
with continuum `ℵ₂`. -/
public theorem square_of_maAleph1_continuumEqAleph2
    (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1) ∧
      Cardinal.continuum.{0} = Cardinal.aleph 2) :
    KoszmiderMaSmallAdCfIsomorphicSquare :=
  square_of_ma (Forcing.martinsAxiom_and_not_ch_of_maAleph1_continuumEqAleph2 h).1

/-- The affirmative answer to the equal-size question in the form certified by a model of
`MA(ℵ₁)` with continuum `ℵ₂`. -/
public theorem isomorphic_of_maAleph1_continuumEqAleph2
    (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1) ∧
      Cardinal.continuum.{0} = Cardinal.aleph 2) :
    KoszmiderMaSmallEqualCardAdIsomorphicCf :=
  isomorphic_of_ma (Forcing.martinsAxiom_and_not_ch_of_maAleph1_continuumEqAleph2 h).1

end TopologyByExample.OpenProblems.Solutions.SmallAdFamilies
