/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.Axioms.SetTheoryFoundation
import all TopologyByExample.OpenProblems.Resolved.BanachSmallFamilies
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

private noncomputable def homeoPsi (A : Set (Set ℕ)) :
    @Homeomorph (PsiSpace A) (ℕ ⊕ A) _ (psiTopology A) := by
  let _ : TopologicalSpace (ℕ ⊕ A) := psiTopology A
  let f : PsiSpace A → ℕ ⊕ A := fun x ↦ match x with
    | nat n => .inl n
    | point a => .inr a
  refine { toFun := f
           invFun := Sum.elim nat point
           left_inv := by rintro (n | a) <;> rfl
           right_inv := by rintro (n | a) <;> rfl
           continuous_toFun := ?_
           continuous_invFun := ?_ }
  · refine continuous_generateFrom_iff.mpr ?_
    rintro _ (⟨n, rfl⟩ | ⟨a, F, rfl⟩)
    · exact PsiSpace.isOpen_iff.mpr fun a ha ↦ by simp [f] at ha
    refine PsiSpace.isOpen_iff.mpr fun b hb ↦ ?_
    have he : b = a := by simpa [f] using hb
    subst b
    apply F.finite_toSet.subset
    exact fun n hn ↦ by_contra fun h ↦ hn.2 (Or.inr ⟨n, ⟨hn.1, h⟩, rfl⟩)
  · refine continuous_def.mpr fun U hu ↦ isOpen_iff_forall_mem_open.mpr ?_
    rintro (n | a) h
    · exact ⟨_, singleton_subset_iff.mpr h, isOpen_generateFrom_of_mem (Or.inl ⟨n, rfl⟩), rfl⟩
    have hF := PsiSpace.isOpen_iff.mp hu a h
    refine ⟨_, ?_, isOpen_generateFrom_of_mem (Or.inr ⟨a, hF.toFinset, rfl⟩), Or.inl rfl⟩
    rintro x (hx | ⟨n, hn, rfl⟩)
    · exact hx.symm ▸ h
    exact by_contra fun h' ↦ hn.2 (hF.mem_toFinset.mpr ⟨hn.1, h'⟩)

private theorem homeo_compactification {A : Set (Set ℕ)}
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

end TopologyByExample.OpenProblems.Solutions.SmallAdFamilies
