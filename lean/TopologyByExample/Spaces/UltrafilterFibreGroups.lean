/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterFibre
public import TopologyByExample.Theorems.CoarseningSingular
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SingularHomologyBase
import TopologyByExample.Theorems.MayerVietorisSplitting

/-!
# Homotopy groups and homology of an ultrafilter fibre

The extension is sequentially equivalent to the topological sum of the fibre
and a discrete space. Based cubes of positive dimension stay in the summand of
their basepoint. The discrete summand contributes no positive singular homology.
Neither calculation requires the fibre to be path connected.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Filter Set Topology

namespace TopologyByExample.UltrafilterFibre

universe u

variable {p : Ultrafilter ℕ} {X : Type u} [TopologicalSpace X]

/-- Replacing a free ultrafilter limit by a space is sequentially equivalent
to taking the topological sum of that space and the discrete natural numbers. -/
def seqEquiv (X : Type u) [TopologicalSpace X] (hp : (p : Filter ℕ) ≤ cofinite) :
    SeqEquiv (X ⊕ ULift.{u} ℕ) (UltrafilterFibre p X) :=
  ⟨sumEquiv p X, continuous_sumEquiv.seqContinuous, seqContinuous_symm hp⟩

private def left (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    C(X, X ⊕ Y) := ⟨Sum.inl, continuous_inl⟩

private theorem left_bijective (Y : Type u) [TopologicalSpace Y] (x : X) (n : ℕ) :
    Function.Bijective (homotopyGroupMap (N := Fin (n + 1)) (left X Y) x) := by
  let r : C(X ⊕ Y, X) := ⟨Sum.elim id (fun _ ↦ x), continuous_id.sumElim continuous_const⟩
  let g : HomotopyGroup.Pi (n + 1) (X ⊕ Y) (Sum.inl x) → HomotopyGroup.Pi (n + 1) X x :=
    homotopyGroupMap r (Sum.inl x)
  constructor
  · refine Function.LeftInverse.injective (g := g) fun a ↦ ?_
    exact Quotient.inductionOn a fun _ ↦ rfl
  intro a
  refine ⟨g a, Quotient.inductionOn a fun q ↦ ?_⟩
  have hs : range q.val ⊆ range (Sum.inl : X → X ⊕ Y) :=
    (isPreconnected_range q.val.continuous).subset_isClopen isClopen_range_inl
      ⟨_, ⟨0, q.property _ ⟨0, Or.inl rfl⟩⟩, x, rfl⟩
  apply congrArg Quotient.mk'
  apply GenLoop.ext
  intro t
  change Sum.inl (r (q.val t)) = q.val t
  obtain ⟨y, hy⟩ := hs (mem_range_self t)
  rw [← hy]
  rfl

/-- At any basepoint of the fibre, all positive homotopy groups agree. -/
def homotopyMulEquiv (hp : (p : Filter ℕ) ≤ cofinite) (x : X) (n : ℕ) :
    HomotopyGroup.Pi (n + 1) X x ≃* HomotopyGroup.Pi (n + 1) (UltrafilterFibre p X) (fibre x) :=
  (MulEquiv.ofBijective (homotopyGroupMapHom (left X (ULift.{u} ℕ)) x)
    (left_bijective _ x n)).trans ((seqEquiv X hp).homotopyMulEquiv (Sum.inl x) n)

/-- The homotopy group isomorphism is induced by the inclusion. -/
theorem homotopyMulEquiv_apply (hp : (p : Filter ℕ) ≤ cofinite) (x : X) (n : ℕ)
    (a : HomotopyGroup.Pi (n + 1) X x) :
    homotopyMulEquiv hp x n a = homotopyGroupMap (inclusion p) x a :=
  Quotient.inductionOn a fun _ ↦ rfl

/-- In particular the fundamental group at a fibre point is unchanged. -/
def fundamentalEquiv (hp : (p : Filter ℕ) ≤ cofinite) (x : X) :
    FundamentalGroup X x ≃* FundamentalGroup (UltrafilterFibre p X) (fibre x) :=
  (HomotopyGroup.pi1MulEquivFundamentalGroup (X := X) (x := x)).symm.trans
    ((homotopyMulEquiv hp x 0).trans HomotopyGroup.pi1MulEquivFundamentalGroup)

private theorem left_homology (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    [DiscreteTopology Y] (R : Type) [CommRing R] (n : ℕ) :
    Function.Bijective (singularHomologyMap R (left X Y) (n + 1)) := by
  let U := range (Sum.inl : X → X ⊕ Y)
  let V := range (Sum.inr : Y → X ⊕ Y)
  have hU : IsOpen U := isClopen_range_inl.isOpen
  have hV : IsOpen V := isClopen_range_inr.isOpen
  have h : U ∪ V = univ := by
    apply eq_univ_of_forall
    rintro (x | y)
    · exact Or.inl (mem_range_self x)
    exact Or.inr (mem_range_self y)
  have : IsEmpty (U ∩ V : Set (X ⊕ Y)) := by
    constructor
    rintro ⟨_, ⟨x, rfl⟩, y, hy⟩
    cases hy
  have hz (m : ℕ) : Subsingleton (SingularHomology R (U ∩ V : Set (X ⊕ Y)) m) :=
    isEmpty_singularHomology_subsingleton R m
  have hm : Function.Bijective (mayerVietorisOut R U V (n + 1)) :=
    ⟨mayerVietorisOut_injective_of_subsingleton_inter R hU hV h _,
      mayerVietorisOut_surjective_of_subsingleton_inter R hU hV h n⟩
  let e : X ≃ₜ U := IsClosedEmbedding.inl.isEmbedding.toHomeomorph
  let f : Y ≃ₜ V := IsClosedEmbedding.inr.isEmbedding.toHomeomorph
  let j : C(Y, X ⊕ Y) := ⟨Sum.inr, continuous_inr⟩
  have hc := bijective_coprod_homology_of_mayerVietorisOut R hm
    e.toHomotopyEquiv f.toHomotopyEquiv (i := left X Y) (j := j) rfl rfl
  have : Subsingleton (SingularHomology R Y (n + 1)) :=
    totallyDisconnected_singularHomology_subsingleton R (Nat.succ_pos n)
  let addZero (a : SingularHomology R X (n + 1)) := (a, (0 : SingularHomology R Y (n + 1)))
  have ha : Function.Bijective addZero := by
    refine ⟨fun _ _ h ↦ congrArg Prod.fst h, ?_⟩
    exact fun z ↦ ⟨z.1, Prod.ext rfl (Subsingleton.elim _ _)⟩
  have he : singularHomologyMap R (left X Y) (n + 1) =
      ⇑((singularHomologyMap R (left X Y) (n + 1)).hom.coprod
        (singularHomologyMap R j (n + 1)).hom) ∘ addZero := by
    funext a
    simp only [Function.comp_apply, LinearMap.coprod_apply, addZero, map_zero, add_zero]
  rw [he]
  exact hc.comp ha

/-- The inclusion of the fibre induces an isomorphism on singular homology in
every positive degree, over any commutative coefficient ring. -/
def homEquiv (X : Type u) [TopologicalSpace X] (hp : (p : Filter ℕ) ≤ cofinite)
    (R : Type) [CommRing R] {n : ℕ} (hn : 1 ≤ n) :
    SingularHomology R X n ≃ₗ[R] SingularHomology R (UltrafilterFibre p X) n := by
  refine LinearEquiv.ofBijective (singularHomologyMap R (inclusion p) n).hom ?_
  let g : C(X ⊕ ULift.{u} ℕ, UltrafilterFibre p X) := ⟨sumEquiv p X, continuous_sumEquiv⟩
  have he : inclusion p = g.comp (left X _) := rfl
  rw [he, singularHomologyMap_comp]
  cases n with
  | zero => omega
  | succ m =>
    exact ((seqEquiv X hp).homEquiv R (m + 1)).bijective.comp (left_homology X _ R m)

/-- Evaluation on a singular homology class. -/
theorem homEquiv_apply (hp : (p : Filter ℕ) ≤ cofinite) (R : Type) [CommRing R]
    {n : ℕ} (hn : 1 ≤ n) (a : SingularHomology R X n) :
    homEquiv X hp R hn a = singularHomologyMap R (inclusion p) n a := by
  rfl

end TopologyByExample.UltrafilterFibre
