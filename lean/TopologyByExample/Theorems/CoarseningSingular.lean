/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoarseningSequences

/-!
# Singular simplices and homotopy groups from convergent sequences

A bijection preserving convergent sequences with their limits in both directions
induces an isomorphism of singular simplicial sets, homology isomorphisms and
homotopy group isomorphisms. Neither direction needs to be continuous.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

universe u

/-- A bijection preserving all convergent sequences and their limits in each direction. -/
structure SeqEquiv (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] where
  /-- The underlying bijection. -/
  e : X ≃ Y
  /-- The forward map preserves convergence. -/
  forward : SeqContinuous e
  /-- The inverse map preserves convergence. -/
  backward : SeqContinuous e.symm

namespace SeqEquiv

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] (s : SeqEquiv X Y)

/-- Reverse the underlying bijection. -/
def symm : SeqEquiv Y X := ⟨s.e.symm, s.backward, s.forward⟩

/-- Postcomposition of a continuous map on a sequential domain. -/
theorem continuous_comp {D : Type*} [TopologicalSpace D] [SequentialSpace D]
    {f : D → X} (hf : Continuous f) : Continuous (s.e ∘ f) :=
  SeqContinuous.continuous fun _ _ hu ↦ s.forward (hf.seqContinuous hu)

/-- The continuous maps on a sequential domain correspond by postcomposition. -/
def mapEquiv (D : Type*) [TopologicalSpace D] [SequentialSpace D] : C(D, X) ≃ C(D, Y) where
  toFun f := ⟨s.e ∘ f, s.continuous_comp f.continuous⟩
  invFun g := ⟨s.e.symm ∘ g, s.symm.continuous_comp g.continuous⟩
  left_inv f := ContinuousMap.ext fun x ↦ s.e.symm_apply_apply (f x)
  right_inv g := ContinuousMap.ext fun x ↦ s.e.apply_symm_apply (g x)

/-- The map on based cubes preserves the boundary condition. -/
def loopEquiv (x : X) (n : ℕ) :
    GenLoop (Fin n) X x ≃ GenLoop (Fin n) Y (s.e x) where
  toFun f := ⟨s.mapEquiv _ f.val, fun t ht ↦ congrArg s.e (f.property t ht)⟩
  invFun g := ⟨(s.mapEquiv _).symm g.val, fun t ht ↦
    (congrArg s.e.symm (g.property t ht)).trans (s.e.symm_apply_apply x)⟩
  left_inv f := Subtype.ext ((s.mapEquiv _).symm_apply_apply f.val)
  right_inv g := Subtype.ext ((s.mapEquiv _).apply_symm_apply g.val)

/-- The correspondence of based cubes descends through homotopy relative to the boundary. -/
def homotopyEquiv (x : X) (n : ℕ) :
    HomotopyGroup.Pi n X x ≃ HomotopyGroup.Pi n Y (s.e x) :=
  Quotient.congr (s.loopEquiv x n) fun f g ↦ by
    constructor
    · rintro ⟨H⟩
      exact ⟨{ toFun := s.e ∘ H
               continuous_toFun := s.continuous_comp H.continuous
               map_zero_left := fun t ↦ congrArg s.e (H.apply_zero t)
               map_one_left := fun t ↦ congrArg s.e (H.apply_one t)
               prop' := fun t y hy ↦ congrArg s.e (H.prop' t y hy) }⟩
    · rintro ⟨H⟩
      exact ⟨{ toFun := s.e.symm ∘ H
               continuous_toFun := s.symm.continuous_comp H.continuous
               map_zero_left := fun t ↦
                 (congrArg s.e.symm (H.apply_zero t)).trans (s.e.symm_apply_apply (f t))
               map_one_left := fun t ↦
                 (congrArg s.e.symm (H.apply_one t)).trans (s.e.symm_apply_apply (g t))
               prop' := fun t y hy ↦
                 (congrArg s.e.symm (H.prop' t y hy)).trans (s.e.symm_apply_apply (f y)) }⟩

/-- The correspondence preserves concatenation, hence all positive homotopy groups. -/
def homotopyMulEquiv (x : X) (n : ℕ) :
    HomotopyGroup.Pi (n + 1) X x ≃* HomotopyGroup.Pi (n + 1) Y (s.e x) where
  toEquiv := s.homotopyEquiv x (n + 1)
  map_mul' a b := Quotient.inductionOn₂ a b fun f g ↦ by
    simp only [HomotopyGroup.mul_spec (i := (0 : Fin (n + 1)))]
    refine Eq.trans ?_ (HomotopyGroup.mul_spec (i := (0 : Fin (n + 1)))
      (p := s.loopEquiv x _ f) (q := s.loopEquiv x _ g)).symm
    refine congrArg Quotient.mk' (show s.loopEquiv x _ (GenLoop.transAt 0 g f) =
      GenLoop.transAt 0 (s.loopEquiv x _ g) (s.loopEquiv x _ f) from ?_)
    ext t
    change s.e ((GenLoop.transAt 0 g f) t) = _
    simp only [GenLoop.transAt, GenLoop.copy, GenLoop.mk_apply, ContinuousMap.coe_mk]
    split <;> rfl

/-- The corresponding fundamental groups. -/
def fundamentalEquiv (x : X) : FundamentalGroup X x ≃* FundamentalGroup Y (s.e x) :=
  (HomotopyGroup.pi1MulEquivFundamentalGroup (X := X) (x := x)).symm.trans
    ((s.homotopyMulEquiv x 0).trans HomotopyGroup.pi1MulEquivFundamentalGroup)

open CategoryTheory AlgebraicTopology Convexity

local instance (n : ℕ) : FirstCountableTopology (StdSimplex ℝ (Fin n)) :=
  (StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin n)).firstCountableTopology

/-- Postcomposition commutes with all faces and degeneracies. -/
def singularIso : TopCat.toSSet.obj (TopCat.of X) ≅ TopCat.toSSet.obj (TopCat.of Y) :=
  NatIso.ofComponents (fun n ↦ Equiv.toIso
    (((TopCat.of X).toSSetObjEquiv n).trans
      ((s.mapEquiv (StdSimplex ℝ (Fin (n.unop.len + 1)))).trans
        ((TopCat.of _).toSSetObjEquiv n).symm))) (by intros; rfl)

/-- All singular homology groups with coefficients in a commutative ring agree. -/
def homEquiv (R : Type) [CommRing R] (n : ℕ) :
    SingularHomology R X n ≃ₗ[R] SingularHomology R Y n :=
  (HomologicalComplex.homologyMapIso
    (((SSet.chainComplexFunctor (ModuleCat.{u} R)).obj
      (ModuleCat.of R (ULift.{u} R))).mapIso s.singularIso) n).toLinearEquiv

end SeqEquiv

variable {X : Type u} [TopologicalSpace X] [SequentialSpace X] [UniqueSequentialLimitsSpace X]

/-- A continuous bijection from a sequential space with unique sequential limits
that preserves closedness of countable closed sets induces a sequential equivalence. -/
def SeqEquiv.ofCountableClosed {Y : Type u} [TopologicalSpace Y] (e : X ≃ Y)
    (he : Continuous e) (h : ∀ D : Set X, D.Countable → IsClosed D → IsClosed (e '' D)) :
    SeqEquiv X Y :=
  ⟨e, he.seqContinuous, seqContinuous_of_countable_closed_preimages fun D hc hd ↦ by
    rw [← Equiv.image_eq_preimage_symm]
    exact h D hc hd⟩

/-- The sequential equivalence from a space to its cocountable coarsening. -/
def CocountableAt.seqEquiv (p : Nonempty X → X) : SeqEquiv X (CocountableAt X p) :=
  ⟨⟨mk, val, fun _ ↦ rfl, fun _ ↦ rfl⟩, (includeX p).continuous.seqContinuous,
    seqContinuous_val_of_sequential⟩

/-- On sequential inputs with unique limits, all positive homotopy groups are unchanged. -/
def CocountableAt.homotopyMulEquivOfSequential (p : Nonempty X → X) (x : X) (n : ℕ) :
    HomotopyGroup.Pi (n + 1) X x ≃* HomotopyGroup.Pi (n + 1) (CocountableAt X p) (mk x) :=
  (seqEquiv p).homotopyMulEquiv x n

/-- On sequential inputs with unique limits, the singular homology is unchanged. -/
def CocountableAt.homEquivOfSequential (p : Nonempty X → X) (R : Type) [CommRing R] (n : ℕ) :
    SingularHomology R X n ≃ₗ[R] SingularHomology R (CocountableAt X p) n :=
  (seqEquiv p).homEquiv R n

end TopologyByExample
