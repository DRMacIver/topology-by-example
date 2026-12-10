/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpPointwiseDimension.Families
public import TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients.CoordinateAlgebra
public import TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients.StageDimension
public import TopologyByExample.OpenProblems.Solutions.CpPointwiseDimension.BoundedCoord

/-!
# Choosing the original and compactified coordinates

The construction is applied to the algebra and lattice operations on real-valued
functions, restrictions along the Stone–Čech unit, and bounded threshold extensions.
All coordinate families remain countable.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions
open CpDimensionQuotients BoundedCoord0015 PairedFamilies0015
namespace TopologyByExample.OpenProblems.Solutions.OriginalCoord0015
noncomputable section
variable {X : Type} [TopologicalSpace X]

/-- Pointwise additive inverse. -/
def cpNeg (f : CpSpace X) : CpSpace X := ⟨fun x ↦ -f.val x, f.prop.neg⟩
/-- Pointwise minimum. -/
def cpMin (f g : CpSpace X) : CpSpace X := ⟨fun x ↦ min (f.val x) (g.val x), f.prop.min g.prop⟩
/-- Pointwise maximum. -/
def cpMax (f g : CpSpace X) : CpSpace X := ⟨fun x ↦ max (f.val x) (g.val x), f.prop.max g.prop⟩
/-- The real-valued function given by clipping between two rational thresholds. -/
def cpClip (a b : ℚ) (f : CpSpace X) : CpSpace X :=
  ⟨fun x ↦ (CompactLabels0015.clip a b (f.val x)).val,
    continuous_subtypeVal.comp ((CompactLabels0015.cclip a b).comp f.prop)⟩
/-- Restriction of a real-valued function along the Stone–Čech unit. -/
def restrict (f : CpSpace (StoneCech X)) : CpSpace X :=
  ⟨fun x ↦ f.val (stoneCechUnit x), f.prop.comp continuous_stoneCechUnit⟩

private def ops (X : Type) [TopologicalSpace X] : Operations (CpSpace X) where
  c := ⟨range (fun q : ℚ ↦ cpConst (X := X) (q : ℝ)), countable_range _⟩
  u := ⟨{cpNeg, modulus} ∪ range (fun q : ℚ × ℚ ↦ cpClip (X := X) q.1 q.2),
    (toFinite _).countable.union (countable_range _)⟩
  b := ⟨{cpAdd, cpMul, cpMin, cpMax}, (toFinite _).countable⟩

private def rules (X : Type) [TopologicalSpace X] : Rules (CpSpace X) (CpSpace (StoneCech X)) where
  base := ops X
  comp := ops (StoneCech X)
  restrict := restrict
  lifts := ⟨{lift} ∪ range (fun q : ℚ × ℚ ↦ fun f : CpSpace X ↦ threshold f q.1 q.2),
    (countable_singleton _).union (countable_range _)⟩

/-- All pointwise operations used to form rational separators, finite maxima, and blends. -/
structure Algebra (A : Set (CpSpace X)) : Prop where
  const : ∀ q : ℚ, cpConst (q : ℝ) ∈ A
  add : ∀ f ∈ A, ∀ g ∈ A, cpAdd f g ∈ A
  mul : ∀ f ∈ A, ∀ g ∈ A, cpMul f g ∈ A
  min : ∀ f ∈ A, ∀ g ∈ A, cpMin f g ∈ A
  max : ∀ f ∈ A, ∀ g ∈ A, cpMax f g ∈ A
  neg : ∀ f ∈ A, cpNeg f ∈ A
  abs : ∀ f ∈ A, modulus f ∈ A
  clip : ∀ a b : ℚ, ∀ f ∈ A, cpClip a b f ∈ A

private lemma stable_algebra (A : Set (CpSpace X)) (h : Stable (ops X) A) : Algebra A := by
  refine ⟨fun q ↦ h.1 (mem_range_self q), h.2.2 _ ?_, h.2.2 _ ?_, h.2.2 _ ?_,
    h.2.2 _ ?_, h.2.1 _ ?_, h.2.1 _ ?_, fun a b ↦ h.2.1 _ (Or.inr (mem_range_self (a, b)))⟩
  all_goals simp [ops]

/-- Original and compact coordinate sets closed under the operations and maps
used to interpret the compactified matching predicates on actual points. -/
structure Compatible (A : Set (CpSpace X)) (C : Set (CpSpace (StoneCech X))) : Prop where
  base : Algebra A
  comp : Algebra C
  restrict_mem : ∀ f ∈ C, restrict f ∈ A
  lift_mem : ∀ f ∈ A, lift f ∈ C
  threshold_mem : ∀ f ∈ A, ∀ a b : ℚ, threshold f a b ∈ C

private theorem compatible (s : Side (CpSpace X) (CpSpace (StoneCech X)))
    (h : ClosedSide (rules X) s) : Compatible s.base.val s.comp.val :=
  ⟨stable_algebra _ h.base, stable_algebra _ h.comp, h.restrict,
   h.lift _ (Or.inl (mem_singleton _)), fun f hf a b ↦
     h.lift _ (Or.inr (mem_range_self (a, b))) f hf⟩

/-- Build compatible original and compactified coordinates on both sides. At each
stage one may prescribe additional compactified coordinates on the input side. -/
theorem compatible_extra {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : CpSpace X ≃ₜ CpSpace Y) (seed : Family (CpSpace (StoneCech Y)))
    (extra : Family (CpSpace (StoneCech X)) → Family (CpSpace (StoneCech X)))
    (P : Set (CpSpace (StoneCech X)) → Prop)
    (enforce : ∀ K : ℕ → Family (CpSpace (StoneCech X)), Monotone (fun i ↦ (K i).val) →
      (∀ i, (extra (K i)).val ⊆ (K (i + 1)).val) → P (⋃ i, (K i).val)) :
    ∃ (A : Set (CpSpace X)) (B : Set (CpSpace Y))
      (C : Set (CpSpace (StoneCech X))) (D : Set (CpSpace (StoneCech Y))),
      A.Countable ∧ B.Countable ∧ C.Countable ∧ D.Countable ∧ Compatible A C ∧ Compatible B D ∧
      seed.val ⊆ D ∧ e '' A = B ∧ P C := by
  obtain ⟨s, u, ls, lu, hin, he, hp⟩ :=
    four_families (rules X) (rules Y) e.toEquiv seed extra P enforce
  exact ⟨_, _, _, _, s.base.prop, u.base.prop, s.comp.prop, u.comp.prop, compatible _ ls,
    compatible _ lu, hin, he, hp⟩

/-- For every finite output seed, a homeomorphism of pointwise function spaces
gives compatible countable original and compactified coordinate families on both
sides. The input compactified image inherits the prescribed dimension bound. -/
theorem coordinate_families {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {n : ℕ}
    (e : CpSpace X ≃ₜ CpSpace Y) (hd : CoveringDimLe n (StoneCech X))
    (S : Set (CpSpace (StoneCech Y))) (hs : S.Countable) :
    ∃ (A : Set (CpSpace X)) (B : Set (CpSpace Y))
      (C : Set (CpSpace (StoneCech X))) (D : Set (CpSpace (StoneCech Y))),
      A.Countable ∧ B.Countable ∧ C.Countable ∧ D.Countable ∧ Compatible A C ∧ Compatible B D ∧
      S ⊆ D ∧ e '' A = B ∧ CoveringDimLe n (Image C) := by
  let extra (K : Family (CpSpace (StoneCech X))) : Family (CpSpace (StoneCech X)) :=
    ⟨enlarge hd K.val K.prop, enlarge_countable hd K.val K.prop⟩
  exact compatible_extra e ⟨S, hs⟩ extra (fun C ↦ CoveringDimLe n (Image C))
    (fun K hK inc ↦ dim_limit hd (fun i ↦ (K i).val) (fun i ↦ (K i).prop) hK inc)
end
end TopologyByExample.OpenProblems.Solutions.OriginalCoord0015
