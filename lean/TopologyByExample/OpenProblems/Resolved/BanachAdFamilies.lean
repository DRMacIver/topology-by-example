/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BanachSmallFamilies
public import TopologyByExample.Theorems.BanachCK.Psi

/-!
# Identifying the two presentations of an almost disjoint family space

The natural numbers and the points indexed by the family give a disjoint
sum as a set. Compare the generated topology with the neighbourhood
criterion on the Ψ-space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Solutions.SmallAdFamilies

open Set TopologicalSpace RecentProgress3Part2 BanachCK PsiSpace _root_.OnePoint

/-- The two presentations are related by the canonical bijection. -/
public noncomputable def homeoPsi (A : Set (Set ℕ)) :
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

/-- Deleting the distinguished point gives the catalogue Ψ-space. -/
public theorem punctured (A : Set (Set ℕ)) :
    Nonempty (@Homeomorph (ℕ ⊕ A) {x : OnePoint (PsiSpace A) // x ≠ ∞}
      (psiTopology A) _) := by
  let _ : TopologicalSpace (ℕ ⊕ A) := psiTopology A
  have h : range ((↑) : PsiSpace A → OnePoint (PsiSpace A)) = {x | x ≠ ∞} := by
    ext x
    exact iff_not_comm.mp OnePoint.notMem_range_coe_iff.symm
  exact ⟨((homeoPsi A).symm.trans OnePoint.isOpenEmbedding_coe.isEmbedding.toHomeomorph).trans
    (_root_.Homeomorph.setCongr h)⟩

end TopologyByExample.OpenProblems.Solutions.SmallAdFamilies
