/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphicOverSplitting
public import TopologyByExample.Spaces.CWConnectedSumCover

/-!
# Adding a summand with split homology

Suppose a summand with one open disk removed is path connected and
includes into that summand by a split injection on positive homology.
Its positive homology then adds as a direct summand to that of any
space to which it is joined by a connected sum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function CategoryTheory

namespace TopologyByExample

/-- Inclusion of a subspace has a left inverse on singular homology in
every positive degree. -/
def SplitsPositiveHomology (R : Type) [CommRing R] {X : Type*} [TopologicalSpace X] (A : Set X) :
    Prop :=
  ∀ n, ∃ r : SingularHomology R X (n + 1) →ₗ[R] SingularHomology R A (n + 1),
    LeftInverse r (singularHomologyMap R (mvInclUToX A) (n + 1))

namespace CWConnectedSum

open CWComplexes

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
  {A : Set X} {B : Set Y} {d : ℕ} (a : CellAttach X A (d + 1)) (b : CellAttach Y B (d + 1))

theorem cover_cell : {a.center}ᶜ ∪ Aᶜ = (univ : Set X) := by
  refine eq_univ_of_forall fun x ↦ ?_
  by_cases h : x = a.center
  · exact Or.inr (h.symm ▸ a.center_mem_compl)
  · exact Or.inl h

theorem preimage_cell : fst a b ⁻¹' Aᶜ = right a b :=
  Set.ext fun z ↦ (fst_mem_iff a b z).not

variable [T2Space X] [T2Space Y] [CompactSpace X] [CompactSpace Y]

omit [T2Space Y] in
/-- The first projection is a homeomorphism over the punctured summand. -/
theorem fst_over : HomeomorphicOver (fst a b) ({a.center}ᶜ : Set X) :=
  ⟨leftHomeomorph a b, fun _ ↦ rfl⟩

variable (R : Type) [CommRing R]

omit [T2Space X] [T2Space Y] [CompactSpace X] [CompactSpace Y] in
private theorem snd_left (n : ℕ) (z : SingularHomology R (left a b) (n + 1)) :
    singularHomologyMap R (snd a b) (n + 1)
      (singularHomologyMap R (mvInclUToX (left a b)) (n + 1) z) = 0 := by
  let f : C(left a b, (Bᶜ : Set Y)) :=
    ⟨fun z ↦ ⟨snd a b z, fun hz ↦ z.property ((fst_mem_iff b a (swap a b z.val)).mp hz)⟩,
      ((snd a b).continuous.comp continuous_subtypeVal).subtype_mk _⟩
  have he : (snd a b).comp (mvInclUToX (left a b)) = (mvInclUToX Bᶜ).comp f := rfl
  have := b.openCell_contractible
  rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp, he, singularHomologyMap_comp,
    ConcreteCategory.comp_apply, (contractible_singularHomology_subsingleton R n.succ_pos).elim
      (singularHomologyMap R f (n + 1) z) 0, map_zero]

omit [T2Space X] in
private theorem right_projection (hs : SplitsPositiveHomology R B) (n : ℕ) :
    ∃ r : SingularHomology R (Space a b) (n + 1) →ₗ[R] SingularHomology R (right a b) (n + 1),
      ∀ z, r (mayerVietorisOut R (left a b) (right a b) (n + 1) z) = z.2 := by
  obtain ⟨t, ht⟩ := hs n
  let e := homotopyEquivSingularHomologyEquiv R (rightEquiv a b).symm (n + 1)
  refine ⟨e.toLinearMap.comp (t.comp (singularHomologyMap R (snd a b) (n + 1)).hom), ?_⟩
  rintro ⟨x, y⟩
  obtain ⟨z, rfl⟩ := e.surjective y
  have eq : ((snd a b).comp (mvInclVToX (right a b))).comp (rightEquiv a b).invFun =
      mvInclUToX B := ContinuousMap.ext (rightEquiv_invFun a b)
  change e (t (singularHomologyMap R (snd a b) (n + 1) (mayerVietorisOut R _ _ _ (x,
    singularHomologyMap R (rightEquiv a b).invFun (n + 1) z)))) = e z
  rw [mayerVietorisOut_apply, map_add, snd_left, zero_add, ← ConcreteCategory.comp_apply,
    ← singularHomologyMap_comp, ← ConcreteCategory.comp_apply, ← singularHomologyMap_comp,
    eq, ht z]

/-- The full positive-degree homology of a connected sum whose second
punctured summand includes by split injections. -/
theorem positive_homology [PathConnectedSpace B] (hs : SplitsPositiveHomology R B)
    (n : ℕ) (hn : 1 ≤ n) :
    Nonempty ((SingularHomology R B n × SingularHomology R X n) ≃ₗ[R]
      SingularHomology R (Space a b) n) := by
  obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' hn
  have := a.openCell_contractible
  have : PathConnectedSpace (right a b) := pathConnectedSpace_of_homotopyEquiv (rightEquiv a b)
  obtain ⟨e⟩ := HomeomorphicOver.positive_split R (fst_over a b) isClosed_singleton.isOpen_compl
    a.isClosed_A.isOpen_compl (cover_cell a)
    (fun j ↦ contractible_singularHomology_subsingleton R j.succ_pos) (preimage_cell a b)
    (right_projection a b R hs) i
  exact ⟨((homotopyEquivSingularHomologyEquiv R (rightEquiv a b).symm (i + 1)).prodCongr
    (LinearEquiv.refl _ _)).trans e⟩

end CWConnectedSum
end TopologyByExample
