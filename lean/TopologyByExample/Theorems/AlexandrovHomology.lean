/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrincipalHomology
public import TopologyByExample.Theorems.LeafBundle001

/-!
# Dual Alexandrov spaces have the same homology

The space of intervals projects to either endpoint. Over a principal open
set the two coordinates can be moved in succession to the generating
point by specialization homotopies. Thus each projection is a homology
equivalence, interchanging Artinian and Noetherian cases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.AlexandrovHomology

universe u

/-- A copy of an Alexandrov space whose open sets are the original closed sets. -/
@[expose] def Reversed (X : Type u) := X

variable {X : Type u} [TopologicalSpace X] [AlexandrovDiscrete X]

instance : TopologicalSpace (Reversed X) where
  IsOpen s := IsClosed (X := X) s
  isOpen_univ := isClosed_univ (X := X)
  isOpen_inter _ _ := IsClosed.inter (X := X)
  isOpen_sUnion S h := isClosed_sUnion (α := X) (S := S) h

instance : AlexandrovDiscrete (Reversed X) where
  isOpen_sInter S h := isClosed_sInter (X := X) (s := S) h

theorem rev_spec {a b : X} : @Specializes (Reversed X) _ a b ↔ b ⤳ a := by
  exact Iff.trans (@specializes_iff_forall_open (Reversed X) _ a b)
    (@specializes_iff_forall_closed X _ b a).symm

private def Interval (X : Type u) [TopologicalSpace X] : Set (X × Reversed X) :=
  {p | @Specializes X _ p.2 p.1}

private def left : C(Interval X, X) :=
  ⟨fun p ↦ p.val.1, continuous_subtypeVal.fst⟩

private def right : C(Interval X, Reversed X) :=
  ⟨fun p ↦ p.val.2, continuous_subtypeVal.snd⟩

private theorem left_fibres : PrincipalComparison.Fibres (left (X := X)) := by
  intro a
  let F := {z : Interval X | left z ⤳ a}
  let p : F := ⟨⟨(a, a), specializes_rfl⟩, specializes_rfl⟩
  let r : C(F, F) := ⟨fun z ↦ ⟨⟨(a, z.val.val.2),
      (show @Specializes X _ z.val.val.2 z.val.val.1 from z.val.property).trans z.property⟩,
      specializes_rfl⟩, by fun_prop⟩
  refine (contractible_iff_id_nullhomotopic F).mpr ⟨p, ?_⟩
  have hi : (ContinuousMap.id F).Homotopic r :=
    SpecializationContractions.homotopic_of_specializes fun z ↦
      IsInducing.subtypeVal.specializes_iff.mp (IsInducing.subtypeVal.specializes_iff.mp
        ((show z.val.val.1 ⤳ a from z.property).prod specializes_rfl))
  refine hi.trans (SpecializationContractions.homotopic_of_specializes
    (f := ContinuousMap.const F p) (g := r) fun z ↦ ?_).symm
  exact IsInducing.subtypeVal.specializes_iff.mp (IsInducing.subtypeVal.specializes_iff.mp
    (specializes_rfl.prod ((rev_spec (X := X)).mpr
      ((show @Specializes X _ z.val.val.2 z.val.val.1 from z.val.property).trans z.property))))

private theorem right_fibres : PrincipalComparison.Fibres (right (X := X)) := by
  intro b
  let F := {z : Interval X | right z ⤳ b}
  let p : F := ⟨⟨(b, b), specializes_rfl⟩, specializes_rfl⟩
  let r : C(F, F) := ⟨fun z ↦ ⟨⟨(z.val.val.1, b),
      ((rev_spec (X := X)).mp (show z.val.val.2 ⤳ b from z.property)).trans z.val.property⟩,
      specializes_rfl⟩, by fun_prop⟩
  refine (contractible_iff_id_nullhomotopic F).mpr ⟨p, ?_⟩
  have hi : (ContinuousMap.id F).Homotopic r :=
    SpecializationContractions.homotopic_of_specializes fun z ↦
      IsInducing.subtypeVal.specializes_iff.mp (IsInducing.subtypeVal.specializes_iff.mp
        (specializes_rfl.prod (show z.val.val.2 ⤳ b from z.property)))
  refine hi.trans (SpecializationContractions.homotopic_of_specializes
    (f := ContinuousMap.const F p) (g := r) fun z ↦ ?_).symm
  exact IsInducing.subtypeVal.specializes_iff.mp (IsInducing.subtypeVal.specializes_iff.mp
    ((((rev_spec (X := X)).mp (show z.val.val.2 ⤳ b from z.property)).trans z.val.property).prod
      specializes_rfl))

/-- Reversing the specialization preorder preserves homology with any
constant coefficients in a commutative ring. -/
def equivalence (R : Type) [CommRing R] (X : Type u) [TopologicalSpace X]
    [AlexandrovDiscrete X] (n : ℕ) :
    SingularHomology R X n ≃ₗ[R] SingularHomology R (Reversed X) n :=
  ((PrincipalComparison.homologyIso R left left_fibres).equiv n).symm.trans
    ((PrincipalComparison.homologyIso R right right_fibres).equiv n)

/-- The homology groups of a pair of dual Alexandrov spaces are isomorphic. -/
theorem equivalent (R : Type) [CommRing R] (X : Type u) [TopologicalSpace X]
    [AlexandrovDiscrete X] (n : ℕ) :
    Nonempty (SingularHomology R X n ≃ₗ[R] SingularHomology R (Reversed X) n) :=
  ⟨equivalence R X n⟩

/-- The dual of a Noetherian Alexandrov space is Artinian. -/
theorem artinian [NoetherianSpace X] : ArtinianSpace (Reversed X) := by
  let r : Opens (Reversed X) → Closeds X := fun U ↦ ⟨U.carrier, U.isOpen⟩
  exact InvImage.wf r (wellFounded_lt (α := Closeds X))

/-- A Noetherian Alexandrov space has the homology of an Artinian space. -/
theorem fg [NoetherianSpace X] : FinitelyGeneratedHomologySpace X := by
  have := artinian (X := X)
  have h := ArtinianSpace.fgHomology (X := Reversed X)
  obtain ⟨N, hn⟩ := h.bounded
  refine ⟨⟨N, fun n hle ↦ ?_⟩, fun n ↦ ?_⟩
  · have := hn n hle
    exact (equivalence ℤ X n).toEquiv.subsingleton
  have := h.fg n
  exact Module.Finite.equiv (equivalence ℤ X n).symm

end TopologyByExample.AlexandrovHomology
