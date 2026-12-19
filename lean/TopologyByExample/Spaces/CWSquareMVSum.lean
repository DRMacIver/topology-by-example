/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWSquareMVCylinder
public import TopologyByExample.Spaces.CWSquareBase

/-!
# The two copies of the common source

For the disjoint union of two copies of the Higman double, keep the actual
inclusion maps in the direct sum formula for singular homology. This allows
the fold and axis maps to be read off directly in the open-cover sequence.
The argument adapts the disjoint open cover in BinaryHomology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWSquare

open Set Topology Function CategoryTheory FinitePoset.DoubleCylinder CylinderMV

variable (R : Type) [CommRing R]

/-- The copy of the double attached to the first axis. -/
def in₁ : C(B, E) := ⟨Sum.inl, continuous_inl⟩

/-- The copy attached to the second axis. -/
def in₂ : C(B, E) := ⟨Sum.inr, continuous_inr⟩

/-- The sum of the two inclusion maps. -/
def joinClasses (n : ℕ) :
    (SingularHomology R B n × SingularHomology R B n) →ₗ[R] SingularHomology R E n :=
  (singularHomologyMap R in₁ n).hom.coprod (singularHomologyMap R in₂ n).hom

theorem join_bijective (n : ℕ) : Bijective (joinClasses R n) := by
  let L := range (Sum.inl : B → E)
  let M := range (Sum.inr : B → E)
  have hl : IsOpen L := isClopen_range_inl.2
  have hm : IsOpen M := isClopen_range_inr.2
  have hc : L ∪ M = univ := eq_univ_of_forall (Sum.rec
    (fun x ↦ Or.inl ⟨x, rfl⟩) (fun y ↦ Or.inr ⟨y, rfl⟩))
  have : IsEmpty (L ∩ M : Set E) := by
    constructor
    rintro ⟨_, ⟨x, rfl⟩, ⟨y, h⟩⟩
    cases h
  have hb : Bijective (mayerVietorisOut R L M n) := by
    constructor
    · rw [injective_iff_map_eq_zero]
      intro x hx
      obtain ⟨a, ha⟩ := (mayerVietoris_exact_mid R hl hm hc n _).mp hx
      have : Subsingleton (SingularHomology R (L ∩ M : Set E) n) :=
        isEmpty_singularHomology_subsingleton R n
      rw [← ha, Subsingleton.elim a 0, map_zero]
    · cases n with
      | zero => exact mayerVietoris_surjective_zero R hl hm hc
      | succ n =>
        have : Subsingleton (SingularHomology R (L ∩ M : Set E) n) :=
          isEmpty_singularHomology_subsingleton R n
        exact fun z ↦ (mayerVietoris_exact_right R hl hm hc n z).mp (Subsingleton.elim _ _)
  let l : B ≃ₜ L := IsClosedEmbedding.inl.isEmbedding.toHomeomorph
  let m : B ≃ₜ M := IsClosedEmbedding.inr.isEmbedding.toHomeomorph
  let e := (homotopyEquivSingularHomologyEquiv R l.toHomotopyEquiv n).prodCongr
    (homotopyEquivSingularHomologyEquiv R m.toHomotopyEquiv n)
  have hj : ⇑(joinClasses R n) = (mayerVietorisOut R L M n) ∘ e := by
    funext ⟨x, y⟩
    change singularHomologyMap R in₁ n x + singularHomologyMap R in₂ n y =
      singularHomologyMap R (mvInclUToX L) n (singularHomologyMap R l.toContinuousMap n x) +
      singularHomologyMap R (mvInclVToX M) n (singularHomologyMap R m.toContinuousMap n y)
    rw [push, push]
    rfl
  rw [hj]
  exact hb.comp e.bijective

/-- Homology of the common source using the inclusions of its two components. -/
def copies (n : ℕ) :
    (SingularHomology R B n × SingularHomology R B n) ≃ₗ[R] SingularHomology R E n :=
  LinearEquiv.ofBijective _ (join_bijective R n)

theorem copies_apply (n : ℕ) (x y : SingularHomology R B n) :
    copies R n (x, y) = singularHomologyMap R in₁ n x + singularHomologyMap R in₂ n y := rfl

theorem fold_copies (n : ℕ) (x y : SingularHomology R B n) :
    singularHomologyMap R (continuousMap g) n (copies R n (x, y)) = x + y := by
  rw [copies_apply, map_add, push, push,
    show (continuousMap g).comp in₁ = ContinuousMap.id B from rfl,
    show (continuousMap g).comp in₂ = ContinuousMap.id B from rfl,
    singularHomologyMap_id, ConcreteCategory.id_apply, ConcreteCategory.id_apply]

end TopologyByExample.CWSquare
