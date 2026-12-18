/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.FiniteProfileTables
public import TopologyByExample.Spaces.FiniteT0Wave2
public import TopologyByExample.Spaces.SmallPropertySetWitnesses

/-!
# Unfloored cardinal profiles of small-property-set finite witnesses

Computes the six unfloored finite cardinal invariants (size, weight, density, Lindelöf degree,
spread, and extent) for `FourPointDiscrete`, `WithTopology (Fin 4) ⊤`, the seven finite T₀ poset
witnesses of `FiniteT0Wave2`, and their disjoint sums and products with `Unit` and the indiscrete
pair.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored

open Topology

/-- Specialization table for a `FinitePoset.Code.Space` with explicit size `n`. -/
def Table.code (c : FinitePoset.Code) (n : ℕ) (hn : c.n = n) : Table (Fin n) c.Space where
  point := (finCongr hn.symm).trans FinitePoset.Code.equivFin.symm
  rel i j := (c.down (finCongr hn.symm i)).testBit j.val
  spec i j := by
    rw [Topology.IsUpperSet.specializes_iff_le]
    rfl

/-- Specialization table for a product of two finite spaces. -/
def Table.prod {I J X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (t : Table I X) (u : Table J Y) : Table (I × J) (X × Y) where
  point := Equiv.prodCongr t.point u.point
  rel a b := t.rel a.1 b.1 && u.rel a.2 b.2
  spec a b := specializes_prod.trans
    ((and_congr (t.spec a.1 b.1) (u.spec a.2 b.2)).trans (by simp [Bool.and_eq_true]))

namespace Examples

private def pseudoTable : Table Pseudocircle Pseudocircle where
  point := Equiv.refl _
  rel x y := decide (y ≤ x)
  spec _ _ := Topology.IsUpperSet.specializes_iff_le.trans decide_eq_true_iff.symm

private def sierpSquare : Table (Bool × Bool) (Prop × Prop) :=
  Table.sierpinski.prod Table.sierpinski

theorem fourPointDiscrete :
    Profile SmallPropertySetWitnesses.FourPointDiscrete 4 4 4 4 4 4 :=
  profile_discrete (by
    rw [SmallPropertySetWitnesses.FourPointDiscrete, Cardinal.mk_fintype, Fintype.card_fin])

theorem indiscreteFour : Profile (WithTopology (Fin 4) ⊤) 4 1 1 1 1 0 :=
  (Table.indiscrete (Fin 4)).profile_all ![0] ![0] ![0] (fun _ ↦ 0)
    ![0] Fin.elim0 (by decide +kernel) (by decide +kernel)

theorem fourPointYPoset : Profile FourPointYPoset 4 4 1 2 2 2 :=
  (Table.code fourPointYPosetCode 4 rfl).profile_t0
    ![(3 : Fin 4)]
    ![(0 : Fin 4), (1 : Fin 4)]
    ![(0 : Fin 4), (1 : Fin 4)]
    (fun
      | 0 => 0
      | 1 => 1
      | 2 => (0 : Fin 2)
      | 3 => (0 : Fin 2))
    (by decide +kernel)

theorem fourPointChain : Profile FourPointChain 4 4 1 1 1 1 :=
  (Table.code fourPointChainCode 4 rfl).profile_t0
    ![(3 : Fin 4)]
    ![(0 : Fin 4)]
    ![(0 : Fin 4)]
    (fun
      | 0 => 0
      | 1 => 0
      | 2 => (0 : Fin 1)
      | 3 => (0 : Fin 1))
    (by decide +kernel)

theorem fourPointAsymmetricFork : Profile FourPointAsymmetricFork 4 4 2 1 2 1 :=
  (Table.code fourPointAsymmetricForkCode 4 rfl).profile_t0
    ![(2 : Fin 4), (3 : Fin 4)]
    ![(0 : Fin 4)]
    ![(1 : Fin 4), (3 : Fin 4)]
    (fun
      | 0 => 0
      | 1 => 0
      | 2 => (0 : Fin 2)
      | 3 => (1 : Fin 2))
    (by decide +kernel)

theorem fivePointRootedTree : Profile FivePointRootedTree 5 5 3 1 3 1 :=
  (Table.code fivePointRootedTreeCode 5 rfl).profile_t0
    ![(2 : Fin 5), (3 : Fin 5), (4 : Fin 5)]
    ![(0 : Fin 5)]
    ![(2 : Fin 5), (3 : Fin 5), (4 : Fin 5)]
    (fun
      | 0 => 0
      | 1 => 0
      | 2 => (0 : Fin 3)
      | 3 => 1
      | 4 => (2 : Fin 3))
    (by decide +kernel)

theorem fivePointDiamondWithLeaf : Profile FivePointDiamondWithLeaf 5 5 2 1 3 1 :=
  (Table.code fivePointDiamondWithLeafCode 5 rfl).profile_t0
    ![(3 : Fin 5), (4 : Fin 5)]
    ![(0 : Fin 5)]
    ![(1 : Fin 5), (2 : Fin 5), (4 : Fin 5)]
    (fun
      | 0 => 0
      | 1 => 0
      | 2 => (1 : Fin 3)
      | 3 => 0
      | 4 => (2 : Fin 3))
    (by decide +kernel)

theorem fivePointFence : Profile FivePointFence 5 5 3 2 3 2 :=
  (Table.code fivePointFenceCode 5 rfl).profile_t0
    ![(2 : Fin 5), (3 : Fin 5), (4 : Fin 5)]
    ![(0 : Fin 5), (1 : Fin 5)]
    ![(2 : Fin 5), (3 : Fin 5), (4 : Fin 5)]
    (fun
      | 0 => 0
      | 1 => 1
      | 2 => (0 : Fin 3)
      | 3 => 1
      | 4 => (2 : Fin 3))
    (by decide +kernel)

theorem pointedFivePointFence : Profile PointedFivePointFence 6 6 3 1 3 1 :=
  (Table.code pointedFivePointFenceCode 6 rfl).profile_t0
    ![(3 : Fin 6), (4 : Fin 6), (5 : Fin 6)]
    ![(0 : Fin 6)]
    ![(3 : Fin 6), (4 : Fin 6), (5 : Fin 6)]
    (fun
      | 0 => 0
      | 1 => 0
      | 2 => (1 : Fin 3)
      | 3 => 0
      | 4 => 1
      | 5 => (2 : Fin 3))
    (by decide +kernel)

theorem pseudocirclePlusPoint : Profile (Pseudocircle ⊕ Unit) 5 5 3 3 3 3 :=
  (pseudoTable.sum (Table.discrete Unit)).profile_t0
    ![Sum.inl Pseudocircle.b₀, Sum.inl Pseudocircle.b₁, Sum.inr ()]
    ![Sum.inl Pseudocircle.a₀, Sum.inl Pseudocircle.a₁, Sum.inr ()]
    ![Sum.inl Pseudocircle.a₀, Sum.inl Pseudocircle.a₁, Sum.inr ()]
    (fun
      | Sum.inl Pseudocircle.a₀ => 0
      | Sum.inl Pseudocircle.a₁ => (1 : Fin 3)
      | Sum.inl Pseudocircle.b₀ => 0
      | Sum.inl Pseudocircle.b₁ => (1 : Fin 3)
      | Sum.inr () => (2 : Fin 3))
    (by decide +kernel)

theorem fourPointAsymmetricForkPlusPoint : Profile (FourPointAsymmetricFork ⊕ Unit) 5 5 3 2 3 2 :=
  ((Table.code fourPointAsymmetricForkCode 4 rfl).sum (Table.discrete Unit)).profile_t0
    ![Sum.inl (2 : Fin 4), Sum.inl (3 : Fin 4), Sum.inr ()]
    ![Sum.inl (0 : Fin 4), Sum.inr ()]
    ![Sum.inl (1 : Fin 4), Sum.inl (3 : Fin 4), Sum.inr ()]
    (fun
      | Sum.inl 0 => 0
      | Sum.inl 1 => (0 : Fin 3)
      | Sum.inl 2 => 0
      | Sum.inl 3 => (1 : Fin 3)
      | Sum.inr () => (2 : Fin 3))
    (by decide +kernel)

theorem excludedPointCountablePlusPoint : Profile (OpenExtension Bool ⊕ Unit) 4 4 3 2 3 2 :=
  ((Table.discrete Bool).openExtension.sum (Table.discrete Unit)).profile_t0
    ![Sum.inl (some false), Sum.inl (some true), Sum.inr ()]
    ![Sum.inl none, Sum.inr ()]
    ![Sum.inl (some false), Sum.inl (some true), Sum.inr ()]
    (fun
      | Sum.inl none => 0
      | Sum.inl (some false) => (0 : Fin 3)
      | Sum.inl (some true) => 1
      | Sum.inr () => (2 : Fin 3))
    (by decide +kernel)

theorem pointedFivePointFencePlusPoint : Profile (PointedFivePointFence ⊕ Unit) 7 7 4 2 4 2 :=
  ((Table.code pointedFivePointFenceCode 6 rfl).sum (Table.discrete Unit)).profile_t0
    ![Sum.inl (3 : Fin 6), Sum.inl (4 : Fin 6), Sum.inl (5 : Fin 6), Sum.inr ()]
    ![Sum.inl (0 : Fin 6), Sum.inr ()]
    ![Sum.inl (3 : Fin 6), Sum.inl (4 : Fin 6), Sum.inl (5 : Fin 6), Sum.inr ()]
    (fun
      | Sum.inl 0 => 0
      | Sum.inl 1 => (0 : Fin 4)
      | Sum.inl 2 => 1
      | Sum.inl 3 => (0 : Fin 4)
      | Sum.inl 4 => 1
      | Sum.inl 5 => (2 : Fin 4)
      | Sum.inr () => (3 : Fin 4))
    (by decide +kernel)

theorem fivePointFencePlusPoint : Profile (FivePointFence ⊕ Unit) 6 6 4 3 4 3 :=
  ((Table.code fivePointFenceCode 5 rfl).sum (Table.discrete Unit)).profile_t0
    ![Sum.inl (2 : Fin 5), Sum.inl (3 : Fin 5), Sum.inl (4 : Fin 5), Sum.inr ()]
    ![Sum.inl (0 : Fin 5), Sum.inl (1 : Fin 5), Sum.inr ()]
    ![Sum.inl (2 : Fin 5), Sum.inl (3 : Fin 5), Sum.inl (4 : Fin 5), Sum.inr ()]
    (fun
      | Sum.inl 0 => 0
      | Sum.inl 1 => (1 : Fin 4)
      | Sum.inl 2 => 0
      | Sum.inl 3 => (1 : Fin 4)
      | Sum.inl 4 => 2
      | Sum.inr () => (3 : Fin 4))
    (by decide +kernel)

theorem particularPointFinitePlusPoint : Profile (ClosedExtension Bool ⊕ Unit) 4 4 2 3 3 3 :=
  ((Table.discrete Bool).closedExtension.sum (Table.discrete Unit)).profile_t0
    ![Sum.inl none, Sum.inr ()]
    ![Sum.inl (some false), Sum.inl (some true), Sum.inr ()]
    ![Sum.inl (some false), Sum.inl (some true), Sum.inr ()]
    (fun
      | Sum.inl none => 0
      | Sum.inl (some false) => (0 : Fin 3)
      | Sum.inl (some true) => 1
      | Sum.inr () => (2 : Fin 3))
    (by decide +kernel)

theorem sierpinskiSquarePlusPoint : Profile ((Prop × Prop) ⊕ Unit) 5 5 2 2 3 2 :=
  (sierpSquare.sum (Table.discrete Unit)).profile_t0
    ![Sum.inl (true, true), Sum.inr ()]
    ![Sum.inl (false, false), Sum.inr ()]
    ![Sum.inl (false, true), Sum.inl (true, false), Sum.inr ()]
    (fun
      | Sum.inl (false, false) => 0
      | Sum.inl (false, true) => (0 : Fin 3)
      | Sum.inl (true, false) => 1
      | Sum.inl (true, true) => (0 : Fin 3)
      | Sum.inr () => (2 : Fin 3))
    (by decide +kernel)

theorem fivePointDiamondWithLeafPlusPoint :
    Profile (FivePointDiamondWithLeaf ⊕ Unit) 6 6 3 2 4 2 :=
  ((Table.code fivePointDiamondWithLeafCode 5 rfl).sum (Table.discrete Unit)).profile_t0
    ![Sum.inl (3 : Fin 5), Sum.inl (4 : Fin 5), Sum.inr ()]
    ![Sum.inl (0 : Fin 5), Sum.inr ()]
    ![Sum.inl (1 : Fin 5), Sum.inl (2 : Fin 5), Sum.inl (4 : Fin 5), Sum.inr ()]
    (fun
      | Sum.inl 0 => 0
      | Sum.inl 1 => (0 : Fin 4)
      | Sum.inl 2 => 1
      | Sum.inl 3 => (0 : Fin 4)
      | Sum.inl 4 => 2
      | Sum.inr () => (3 : Fin 4))
    (by decide +kernel)

theorem sierpinskiSpacePlusIndiscretePair : Profile (Prop ⊕ WithTopology Bool ⊤) 4 3 2 2 2 1 :=
  (Table.sierpinski.sum (Table.indiscrete Bool)).profile_all
    ![Sum.inl true, Sum.inr false]
    ![Sum.inl false, Sum.inr false]
    ![Sum.inl false, Sum.inr false]
    (fun
      | Sum.inl false => 0
      | Sum.inl true => (0 : Fin 2)
      | Sum.inr false => 1
      | Sum.inr true => (1 : Fin 2))
    ![Sum.inl false, Sum.inl true, Sum.inr false]
    ![Sum.inl false]
    (by decide +kernel) (by decide +kernel)

theorem fourPointAsymmetricForkPlusIndiscretePair :
    Profile (FourPointAsymmetricFork ⊕ WithTopology Bool ⊤) 6 5 3 2 3 1 :=
  ((Table.code fourPointAsymmetricForkCode 4 rfl).sum (Table.indiscrete Bool)).profile_all
    ![Sum.inl (2 : Fin 4), Sum.inl (3 : Fin 4), Sum.inr false]
    ![Sum.inl (0 : Fin 4), Sum.inr false]
    ![Sum.inl (1 : Fin 4), Sum.inl (3 : Fin 4), Sum.inr false]
    (fun
      | Sum.inl 0 => 0
      | Sum.inl 1 => (0 : Fin 3)
      | Sum.inl 2 => 0
      | Sum.inl 3 => (1 : Fin 3)
      | Sum.inr false => 2
      | Sum.inr true => (2 : Fin 3))
    ![Sum.inl (0 : Fin 4), Sum.inl (1 : Fin 4), Sum.inl (2 : Fin 4), Sum.inl (3 : Fin 4),
      Sum.inr false]
    ![Sum.inl (0 : Fin 4)]
    (by decide +kernel) (by decide +kernel)

theorem fivePointDiamondWithLeafPlusIndiscretePair :
    Profile (FivePointDiamondWithLeaf ⊕ WithTopology Bool ⊤) 7 6 3 2 4 1 :=
  ((Table.code fivePointDiamondWithLeafCode 5 rfl).sum (Table.indiscrete Bool)).profile_all
    ![Sum.inl (3 : Fin 5), Sum.inl (4 : Fin 5), Sum.inr false]
    ![Sum.inl (0 : Fin 5), Sum.inr false]
    ![Sum.inl (1 : Fin 5), Sum.inl (2 : Fin 5), Sum.inl (4 : Fin 5), Sum.inr false]
    (fun
      | Sum.inl 0 => 0
      | Sum.inl 1 => (0 : Fin 4)
      | Sum.inl 2 => 1
      | Sum.inl 3 => (0 : Fin 4)
      | Sum.inl 4 => 2
      | Sum.inr false => (3 : Fin 4)
      | Sum.inr true => (3 : Fin 4))
    ![Sum.inl (0 : Fin 5), Sum.inl (1 : Fin 5), Sum.inl (2 : Fin 5), Sum.inl (3 : Fin 5),
      Sum.inl (4 : Fin 5), Sum.inr false]
    ![Sum.inl (0 : Fin 5)]
    (by decide +kernel) (by decide +kernel)

theorem sierpinskiSquarePlusIndiscretePair :
    Profile ((Prop × Prop) ⊕ WithTopology Bool ⊤) 6 5 2 2 3 1 :=
  (sierpSquare.sum (Table.indiscrete Bool)).profile_all
    ![Sum.inl (true, true), Sum.inr false]
    ![Sum.inl (false, false), Sum.inr false]
    ![Sum.inl (false, true), Sum.inl (true, false), Sum.inr false]
    (fun
      | Sum.inl (false, false) => 0
      | Sum.inl (false, true) => (0 : Fin 3)
      | Sum.inl (true, false) => 1
      | Sum.inl (true, true) => (0 : Fin 3)
      | Sum.inr false => 2
      | Sum.inr true => (2 : Fin 3))
    ![Sum.inl (false, false), Sum.inl (false, true), Sum.inl (true, false), Sum.inl (true, true),
      Sum.inr false]
    ![Sum.inl (false, false)]
    (by decide +kernel) (by decide +kernel)

theorem particularPointFinitePlusIndiscretePair :
    Profile (ClosedExtension Bool ⊕ WithTopology Bool ⊤) 5 4 2 3 3 2 :=
  ((Table.discrete Bool).closedExtension.sum (Table.indiscrete Bool)).profile_all
    ![Sum.inl none, Sum.inr false]
    ![Sum.inl (some false), Sum.inl (some true), Sum.inr false]
    ![Sum.inl (some false), Sum.inl (some true), Sum.inr false]
    (fun
      | Sum.inl none => 0
      | Sum.inl (some false) => (0 : Fin 3)
      | Sum.inl (some true) => 1
      | Sum.inr false => (2 : Fin 3)
      | Sum.inr true => (2 : Fin 3))
    ![Sum.inl none, Sum.inl (some false), Sum.inl (some true), Sum.inr false]
    ![Sum.inl (some false), Sum.inl (some true)]
    (by decide +kernel) (by decide +kernel)

theorem pseudocirclePlusIndiscretePair :
    Profile (Pseudocircle ⊕ WithTopology Bool ⊤) 6 5 3 3 3 2 :=
  (pseudoTable.sum (Table.indiscrete Bool)).profile_all
    ![Sum.inl Pseudocircle.b₀, Sum.inl Pseudocircle.b₁, Sum.inr false]
    ![Sum.inl Pseudocircle.a₀, Sum.inl Pseudocircle.a₁, Sum.inr false]
    ![Sum.inl Pseudocircle.a₀, Sum.inl Pseudocircle.a₁, Sum.inr false]
    (fun
      | Sum.inl Pseudocircle.a₀ => 0
      | Sum.inl Pseudocircle.a₁ => (1 : Fin 3)
      | Sum.inl Pseudocircle.b₀ => 0
      | Sum.inl Pseudocircle.b₁ => (1 : Fin 3)
      | Sum.inr false => 2
      | Sum.inr true => (2 : Fin 3))
    ![Sum.inl Pseudocircle.a₀, Sum.inl Pseudocircle.a₁, Sum.inl Pseudocircle.b₀,
      Sum.inl Pseudocircle.b₁, Sum.inr false]
    ![Sum.inl Pseudocircle.a₀, Sum.inl Pseudocircle.a₁]
    (by decide +kernel) (by decide +kernel)

theorem fivePointFencePlusIndiscretePair :
    Profile (FivePointFence ⊕ WithTopology Bool ⊤) 7 6 4 3 4 2 :=
  ((Table.code fivePointFenceCode 5 rfl).sum (Table.indiscrete Bool)).profile_all
    ![Sum.inl (2 : Fin 5), Sum.inl (3 : Fin 5), Sum.inl (4 : Fin 5), Sum.inr false]
    ![Sum.inl (0 : Fin 5), Sum.inl (1 : Fin 5), Sum.inr false]
    ![Sum.inl (2 : Fin 5), Sum.inl (3 : Fin 5), Sum.inl (4 : Fin 5), Sum.inr false]
    (fun
      | Sum.inl 0 => 0
      | Sum.inl 1 => (1 : Fin 4)
      | Sum.inl 2 => 0
      | Sum.inl 3 => (1 : Fin 4)
      | Sum.inl 4 => 2
      | Sum.inr false => (3 : Fin 4)
      | Sum.inr true => (3 : Fin 4))
    ![Sum.inl (0 : Fin 5), Sum.inl (1 : Fin 5), Sum.inl (2 : Fin 5), Sum.inl (3 : Fin 5),
      Sum.inl (4 : Fin 5), Sum.inr false]
    ![Sum.inl (0 : Fin 5), Sum.inl (1 : Fin 5)]
    (by decide +kernel) (by decide +kernel)

theorem pointedFivePointFencePlusIndiscretePair :
    Profile (PointedFivePointFence ⊕ WithTopology Bool ⊤) 8 7 4 2 4 1 :=
  ((Table.code pointedFivePointFenceCode 6 rfl).sum (Table.indiscrete Bool)).profile_all
    ![Sum.inl (3 : Fin 6), Sum.inl (4 : Fin 6), Sum.inl (5 : Fin 6), Sum.inr false]
    ![Sum.inl (0 : Fin 6), Sum.inr false]
    ![Sum.inl (3 : Fin 6), Sum.inl (4 : Fin 6), Sum.inl (5 : Fin 6), Sum.inr false]
    (fun
      | Sum.inl 0 => 0
      | Sum.inl 1 => (0 : Fin 4)
      | Sum.inl 2 => 1
      | Sum.inl 3 => (0 : Fin 4)
      | Sum.inl 4 => 1
      | Sum.inl 5 => (2 : Fin 4)
      | Sum.inr false => 3
      | Sum.inr true => (3 : Fin 4))
    ![Sum.inl (0 : Fin 6), Sum.inl (1 : Fin 6), Sum.inl (2 : Fin 6), Sum.inl (3 : Fin 6),
      Sum.inl (4 : Fin 6), Sum.inl (5 : Fin 6), Sum.inr false]
    ![Sum.inl (0 : Fin 6)]
    (by decide +kernel) (by decide +kernel)

theorem excludedPointCountablePlusIndiscretePair :
    Profile (OpenExtension Bool ⊕ WithTopology Bool ⊤) 5 4 3 2 3 1 :=
  ((Table.discrete Bool).openExtension.sum (Table.indiscrete Bool)).profile_all
    ![Sum.inl (some false), Sum.inl (some true), Sum.inr false]
    ![Sum.inl none, Sum.inr false]
    ![Sum.inl (some false), Sum.inl (some true), Sum.inr false]
    (fun
      | Sum.inl none => 0
      | Sum.inl (some false) => (0 : Fin 3)
      | Sum.inl (some true) => 1
      | Sum.inr false => (2 : Fin 3)
      | Sum.inr true => (2 : Fin 3))
    ![Sum.inl none, Sum.inl (some false), Sum.inl (some true), Sum.inr false]
    ![Sum.inl none]
    (by decide +kernel) (by decide +kernel)

theorem fivePointFenceTimesIndiscretePair :
    Profile (FivePointFence × WithTopology Bool ⊤) 10 5 3 2 3 0 :=
  ((Table.code fivePointFenceCode 5 rfl).prod (Table.indiscrete Bool)).profile_all
    ![((2 : Fin 5), false), ((3 : Fin 5), false), ((4 : Fin 5), false)]
    ![((0 : Fin 5), false), ((1 : Fin 5), false)]
    ![((2 : Fin 5), false), ((3 : Fin 5), false), ((4 : Fin 5), false)]
    (fun
      | (0, false) => 0
      | (0, true) => (0 : Fin 3)
      | (1, false) => 1
      | (1, true) => (1 : Fin 3)
      | (2, false) => 0
      | (2, true) => (0 : Fin 3)
      | (3, false) => 1
      | (3, true) => (1 : Fin 3)
      | (4, false) => 2
      | (4, true) => (2 : Fin 3))
    ![((0 : Fin 5), false), ((1 : Fin 5), false), ((2 : Fin 5), false), ((3 : Fin 5), false),
      ((4 : Fin 5), false)]
    Fin.elim0
    (by decide +kernel) (by decide +kernel)

theorem pseudocircleTimesIndiscretePair :
    Profile (Pseudocircle × WithTopology Bool ⊤) 8 4 2 2 2 0 :=
  (pseudoTable.prod (Table.indiscrete Bool)).profile_all
    ![(Pseudocircle.b₀, false), (Pseudocircle.b₁, false)]
    ![(Pseudocircle.a₀, false), (Pseudocircle.a₁, false)]
    ![(Pseudocircle.a₀, false), (Pseudocircle.a₁, false)]
    (fun
      | (Pseudocircle.a₀, false) => 0
      | (Pseudocircle.a₀, true) => (0 : Fin 2)
      | (Pseudocircle.a₁, false) => 1
      | (Pseudocircle.a₁, true) => (1 : Fin 2)
      | (Pseudocircle.b₀, false) => 0
      | (Pseudocircle.b₀, true) => (0 : Fin 2)
      | (Pseudocircle.b₁, false) => 1
      | (Pseudocircle.b₁, true) => (1 : Fin 2))
    ![(Pseudocircle.a₀, false), (Pseudocircle.a₁, false), (Pseudocircle.b₀, false),
      (Pseudocircle.b₁, false)]
    Fin.elim0
    (by decide +kernel) (by decide +kernel)

theorem fourPointYPosetTimesIndiscretePair :
    Profile (FourPointYPoset × WithTopology Bool ⊤) 8 4 1 2 2 0 :=
  ((Table.code fourPointYPosetCode 4 rfl).prod (Table.indiscrete Bool)).profile_all
    ![((3 : Fin 4), false)]
    ![((0 : Fin 4), false), ((1 : Fin 4), false)]
    ![((0 : Fin 4), false), ((1 : Fin 4), false)]
    (fun
      | (0, false) => 0
      | (0, true) => (0 : Fin 2)
      | (1, false) => 1
      | (1, true) => (1 : Fin 2)
      | (2, false) => 0
      | (2, true) => (0 : Fin 2)
      | (3, false) => 0
      | (3, true) => (0 : Fin 2))
    ![((0 : Fin 4), false), ((1 : Fin 4), false), ((2 : Fin 4), false), ((3 : Fin 4), false)]
    Fin.elim0
    (by decide +kernel) (by decide +kernel)

theorem sierpinskiSquareTimesIndiscretePair :
    Profile ((Prop × Prop) × WithTopology Bool ⊤) 8 4 1 1 2 0 :=
  (sierpSquare.prod (Table.indiscrete Bool)).profile_all
    ![((true, true), false)]
    ![((false, false), false)]
    ![((false, true), false), ((true, false), false)]
    (fun
      | ((false, false), false) => 0
      | ((false, false), true) => (0 : Fin 2)
      | ((false, true), false) => 0
      | ((false, true), true) => (0 : Fin 2)
      | ((true, false), false) => 1
      | ((true, false), true) => (1 : Fin 2)
      | ((true, true), false) => 0
      | ((true, true), true) => (0 : Fin 2))
    ![((false, false), false), ((false, true), false), ((true, false), false), ((true, true),
      false)]
    Fin.elim0
    (by decide +kernel) (by decide +kernel)

theorem fivePointDiamondWithLeafTimesIndiscretePair :
    Profile (FivePointDiamondWithLeaf × WithTopology Bool ⊤) 10 5 2 1 3 0 :=
  ((Table.code fivePointDiamondWithLeafCode 5 rfl).prod (Table.indiscrete Bool)).profile_all
    ![((3 : Fin 5), false), ((4 : Fin 5), false)]
    ![((0 : Fin 5), false)]
    ![((1 : Fin 5), false), ((2 : Fin 5), false), ((4 : Fin 5), false)]
    (fun
      | (0, false) => 0
      | (0, true) => (0 : Fin 3)
      | (1, false) => 0
      | (1, true) => (0 : Fin 3)
      | (2, false) => 1
      | (2, true) => (1 : Fin 3)
      | (3, false) => 0
      | (3, true) => (0 : Fin 3)
      | (4, false) => 2
      | (4, true) => (2 : Fin 3))
    ![((0 : Fin 5), false), ((1 : Fin 5), false), ((2 : Fin 5), false), ((3 : Fin 5), false),
      ((4 : Fin 5), false)]
    Fin.elim0
    (by decide +kernel) (by decide +kernel)

theorem fourPointAsymmetricForkTimesIndiscretePair :
    Profile (FourPointAsymmetricFork × WithTopology Bool ⊤) 8 4 2 1 2 0 :=
  ((Table.code fourPointAsymmetricForkCode 4 rfl).prod (Table.indiscrete Bool)).profile_all
    ![((2 : Fin 4), false), ((3 : Fin 4), false)]
    ![((0 : Fin 4), false)]
    ![((1 : Fin 4), false), ((3 : Fin 4), false)]
    (fun
      | (0, false) => 0
      | (0, true) => (0 : Fin 2)
      | (1, false) => 0
      | (1, true) => (0 : Fin 2)
      | (2, false) => 0
      | (2, true) => (0 : Fin 2)
      | (3, false) => 1
      | (3, true) => (1 : Fin 2))
    ![((0 : Fin 4), false), ((1 : Fin 4), false), ((2 : Fin 4), false), ((3 : Fin 4), false)]
    Fin.elim0
    (by decide +kernel) (by decide +kernel)

theorem fivePointRootedTreeTimesIndiscretePair :
    Profile (FivePointRootedTree × WithTopology Bool ⊤) 10 5 3 1 3 0 :=
  ((Table.code fivePointRootedTreeCode 5 rfl).prod (Table.indiscrete Bool)).profile_all
    ![((2 : Fin 5), false), ((3 : Fin 5), false), ((4 : Fin 5), false)]
    ![((0 : Fin 5), false)]
    ![((2 : Fin 5), false), ((3 : Fin 5), false), ((4 : Fin 5), false)]
    (fun
      | (0, false) => 0
      | (0, true) => (0 : Fin 3)
      | (1, false) => 0
      | (1, true) => (0 : Fin 3)
      | (2, false) => 0
      | (2, true) => (0 : Fin 3)
      | (3, false) => 1
      | (3, true) => (1 : Fin 3)
      | (4, false) => 2
      | (4, true) => (2 : Fin 3))
    ![((0 : Fin 5), false), ((1 : Fin 5), false), ((2 : Fin 5), false), ((3 : Fin 5), false),
      ((4 : Fin 5), false)]
    Fin.elim0
    (by decide +kernel) (by decide +kernel)

theorem pointedFivePointFenceTimesIndiscretePair :
    Profile (PointedFivePointFence × WithTopology Bool ⊤) 12 6 3 1 3 0 :=
  ((Table.code pointedFivePointFenceCode 6 rfl).prod (Table.indiscrete Bool)).profile_all
    ![((3 : Fin 6), false), ((4 : Fin 6), false), ((5 : Fin 6), false)]
    ![((0 : Fin 6), false)]
    ![((3 : Fin 6), false), ((4 : Fin 6), false), ((5 : Fin 6), false)]
    (fun
      | (0, false) => 0
      | (0, true) => (0 : Fin 3)
      | (1, false) => 0
      | (1, true) => (0 : Fin 3)
      | (2, false) => 1
      | (2, true) => (1 : Fin 3)
      | (3, false) => 0
      | (3, true) => (0 : Fin 3)
      | (4, false) => 1
      | (4, true) => (1 : Fin 3)
      | (5, false) => 2
      | (5, true) => (2 : Fin 3))
    ![((0 : Fin 6), false), ((1 : Fin 6), false), ((2 : Fin 6), false), ((3 : Fin 6), false),
      ((4 : Fin 6), false), ((5 : Fin 6), false)]
    Fin.elim0
    (by decide +kernel) (by decide +kernel)

theorem fourPointDiscrete_size :
    Cardinal.mk SmallPropertySetWitnesses.FourPointDiscrete = 4 := by
  simp

theorem indiscreteFour_size :
    Cardinal.mk (WithTopology (Fin 4) ⊤) = 4 := by
  simpa using indiscreteFour.size

theorem fourPointYPoset_size :
    Cardinal.mk FourPointYPoset = 4 := by
  simpa using fourPointYPoset.size

theorem fourPointChain_size :
    Cardinal.mk FourPointChain = 4 := by
  simpa using fourPointChain.size

theorem fourPointAsymmetricFork_size :
    Cardinal.mk FourPointAsymmetricFork = 4 := by
  simpa using fourPointAsymmetricFork.size

theorem fivePointRootedTree_size :
    Cardinal.mk FivePointRootedTree = 5 := by
  simpa using fivePointRootedTree.size

theorem fivePointDiamondWithLeaf_size :
    Cardinal.mk FivePointDiamondWithLeaf = 5 := by
  simpa using fivePointDiamondWithLeaf.size

theorem fivePointFence_size :
    Cardinal.mk FivePointFence = 5 := by
  simpa using fivePointFence.size

theorem pointedFivePointFence_size :
    Cardinal.mk PointedFivePointFence = 6 := by
  simpa using pointedFivePointFence.size

theorem pseudocirclePlusPoint_size :
    Cardinal.mk (Pseudocircle ⊕ Unit) = 5 := by
  simpa using pseudocirclePlusPoint.size

theorem fourPointAsymmetricForkPlusPoint_size :
    Cardinal.mk (FourPointAsymmetricFork ⊕ Unit) = 5 := by
  simpa using fourPointAsymmetricForkPlusPoint.size

theorem excludedPointCountablePlusPoint_size :
    Cardinal.mk (OpenExtension Bool ⊕ Unit) = 4 := by
  simpa using excludedPointCountablePlusPoint.size

theorem pointedFivePointFencePlusPoint_size :
    Cardinal.mk (PointedFivePointFence ⊕ Unit) = 7 := by
  simpa using pointedFivePointFencePlusPoint.size

theorem fivePointFencePlusPoint_size :
    Cardinal.mk (FivePointFence ⊕ Unit) = 6 := by
  simpa using fivePointFencePlusPoint.size

theorem particularPointFinitePlusPoint_size :
    Cardinal.mk (ClosedExtension Bool ⊕ Unit) = 4 := by
  simpa using particularPointFinitePlusPoint.size

theorem sierpinskiSquarePlusPoint_size :
    Cardinal.mk ((Prop × Prop) ⊕ Unit) = 5 := by
  simp

theorem fivePointDiamondWithLeafPlusPoint_size :
    Cardinal.mk (FivePointDiamondWithLeaf ⊕ Unit) = 6 := by
  simpa using fivePointDiamondWithLeafPlusPoint.size

theorem sierpinskiSpacePlusIndiscretePair_size :
    Cardinal.mk (Prop ⊕ WithTopology Bool ⊤) = 4 := by
  simpa using sierpinskiSpacePlusIndiscretePair.size

theorem fourPointAsymmetricForkPlusIndiscretePair_size :
    Cardinal.mk (FourPointAsymmetricFork ⊕ WithTopology Bool ⊤) = 6 := by
  simpa using fourPointAsymmetricForkPlusIndiscretePair.size

theorem fivePointDiamondWithLeafPlusIndiscretePair_size :
    Cardinal.mk (FivePointDiamondWithLeaf ⊕ WithTopology Bool ⊤) = 7 := by
  simpa using fivePointDiamondWithLeafPlusIndiscretePair.size

theorem sierpinskiSquarePlusIndiscretePair_size :
    Cardinal.mk ((Prop × Prop) ⊕ WithTopology Bool ⊤) = 6 := by
  simpa using sierpinskiSquarePlusIndiscretePair.size

theorem particularPointFinitePlusIndiscretePair_size :
    Cardinal.mk (ClosedExtension Bool ⊕ WithTopology Bool ⊤) = 5 := by
  simpa using particularPointFinitePlusIndiscretePair.size

theorem pseudocirclePlusIndiscretePair_size :
    Cardinal.mk (Pseudocircle ⊕ WithTopology Bool ⊤) = 6 := by
  simpa using pseudocirclePlusIndiscretePair.size

theorem fivePointFencePlusIndiscretePair_size :
    Cardinal.mk (FivePointFence ⊕ WithTopology Bool ⊤) = 7 := by
  simpa using fivePointFencePlusIndiscretePair.size

theorem pointedFivePointFencePlusIndiscretePair_size :
    Cardinal.mk (PointedFivePointFence ⊕ WithTopology Bool ⊤) = 8 := by
  simpa using pointedFivePointFencePlusIndiscretePair.size

theorem excludedPointCountablePlusIndiscretePair_size :
    Cardinal.mk (OpenExtension Bool ⊕ WithTopology Bool ⊤) = 5 := by
  simpa using excludedPointCountablePlusIndiscretePair.size

theorem fivePointFenceTimesIndiscretePair_size :
    Cardinal.mk (FivePointFence × WithTopology Bool ⊤) = 10 := by
  simpa using fivePointFenceTimesIndiscretePair.size

theorem pseudocircleTimesIndiscretePair_size :
    Cardinal.mk (Pseudocircle × WithTopology Bool ⊤) = 8 := by
  simpa using pseudocircleTimesIndiscretePair.size

theorem fourPointYPosetTimesIndiscretePair_size :
    Cardinal.mk (FourPointYPoset × WithTopology Bool ⊤) = 8 := by
  simpa using fourPointYPosetTimesIndiscretePair.size

theorem sierpinskiSquareTimesIndiscretePair_size :
    Cardinal.mk ((Prop × Prop) × WithTopology Bool ⊤) = 8 := by
  simpa using sierpinskiSquareTimesIndiscretePair.size

theorem fivePointDiamondWithLeafTimesIndiscretePair_size :
    Cardinal.mk (FivePointDiamondWithLeaf × WithTopology Bool ⊤) = 10 := by
  simpa using fivePointDiamondWithLeafTimesIndiscretePair.size

theorem fourPointAsymmetricForkTimesIndiscretePair_size :
    Cardinal.mk (FourPointAsymmetricFork × WithTopology Bool ⊤) = 8 := by
  simpa using fourPointAsymmetricForkTimesIndiscretePair.size

theorem fivePointRootedTreeTimesIndiscretePair_size :
    Cardinal.mk (FivePointRootedTree × WithTopology Bool ⊤) = 10 := by
  simpa using fivePointRootedTreeTimesIndiscretePair.size

theorem pointedFivePointFenceTimesIndiscretePair_size :
    Cardinal.mk (PointedFivePointFence × WithTopology Bool ⊤) = 12 := by
  simpa using pointedFivePointFenceTimesIndiscretePair.size

end Examples

end TopologyByExample.Cardinals.Unfloored
