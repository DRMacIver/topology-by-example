/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitSeeds
import all TopologyByExample.Slices.FiniteT0.PromotedCorePart02
import TopologyByExample.Theorems.CWComplexExclusionsBase
import Mathlib.Tactic.FinCases

/-!
# Rigid finite contractible models

Fix the dimension and the existence of pointed contractions. After marking
every point, attach a single leaf at each point. This supplies a rigid
example with a cut point and a short leaf.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended

open Set FastCap Decoration

/-- The coordinates of a contractible finite T₀ order which is neither
normal nor extremally disconnected. -/
def unitRow (d g a t : Bool) : Slices.Row 32 :=
  ![false, false, false, false, false, false, g, a, false, false, t, false, d,
    true, false, false, false, false, false, true, true, true, true, true, true,
    true, true, true, true, true, true, false]

/-- A model of these coordinates with a cut point and a short leaf. -/
def LeafModel (d p g a t s : Bool) : Prop :=
  ∃ (X : Type) (_ : PartialOrder X) (_ : TopologicalSpace X)
    (_ : Topology.IsUpperSet X) (_ : Finite X),
    (∀ i, (coordinate i).holds X ↔ unitRow d g a t i = true) ∧
    HasCutPoint X ∧ (Stabilizers X ↔ s = true) ∧ (Contracts X ↔ p = true) ∧ ShortLeaf X

private theorem canonical {A B : Type} [PartialOrder A] [PartialOrder B]
    (h : Rigidify.Steps A B) :
    @Contracts B (Topology.upperSet B) ↔ @Contracts A (Topology.upperSet A) := by
  induction h with
  | refl => exact Iff.rfl
  | @add X _ _ S ih =>
    let : TopologicalSpace X := Topology.upperSet X
    let : Topology.IsUpperSet X := ⟨rfl⟩
    exact (Contracts.decoration S).trans ih

/-- The marking procedure consists of successive attachments of leaves. -/
theorem Contracts.steps {A B : Type} [PartialOrder A] [PartialOrder B] [tA : TopologicalSpace A]
    [tB : TopologicalSpace B] [uA : Topology.IsUpperSet A] [uB : Topology.IsUpperSet B]
    (h : Rigidify.Steps A B) : Contracts B ↔ Contracts A := by
  rw [uA.topology_eq_upperSetTopology, uB.topology_eq_upperSetTopology]
  exact canonical h

private theorem agrees {X : Type} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]
    [Finite X] [ContractibleSpace X] {d : Bool} (hn : ¬ NormalSpace X)
    (he : ¬ ExtremallyDisconnected X) (hd : DimAtMostOneSpace X ↔ d = true) :
    ∃ g a t : Bool, ∀ i, (coordinate i).holds X ↔ unitRow d g a t i = true := by
  classical
  have : T0Space X := t0Space_of_isUpperSet
  have : RationallyAcyclicSpace X := CWComplexes.contractible_rationallyAcyclic
  have fp := FiniteT0.fixedPointProperty_of_rationallyAcyclicSpace X
  have hf : HomeomorphismFixedPointProperty X := homeomorphismFixedPointProperty_iff.mpr
    fun e h ↦ fixedPointProperty_iff.mp fp e fun x y ↦ (h x y).mpr
  have hu : AdmitsHSpaceStructure X := FiniteOpens.admitsHSpace
    (Finite.of_injective (fun U : TopologicalSpace.Opens X ↦ (U : Set X)) SetLike.coe_injective)
  have hh := HomotopyValues.agrees_contractible X
  obtain ⟨n0, n1, n2, n3, n4, n5, n9, n14, n15, n16, n17, n18⟩ := negative hn he
  refine ⟨decide (RigidSpace X), decide (AbelianHomeomorphismGroup X),
    decide (SemiregularSpace X), ?_⟩
  intro i
  fin_cases i
  exacts [iff_of_false n0 Bool.false_ne_true, iff_of_false n1 Bool.false_ne_true,
    iff_of_false n2 Bool.false_ne_true, iff_of_false n3 Bool.false_ne_true,
    iff_of_false n4 Bool.false_ne_true, iff_of_false n5 Bool.false_ne_true,
    decide_eq_true_iff.symm, decide_eq_true_iff.symm, iff_of_false hn Bool.false_ne_true,
    iff_of_false n9 Bool.false_ne_true, decide_eq_true_iff.symm, iff_of_false he Bool.false_ne_true,
    hd, iff_of_true (inferInstanceAs (PreconnectedSpace X)) rfl,
    iff_of_false n14 Bool.false_ne_true,
    iff_of_false n15 Bool.false_ne_true, iff_of_false n16 Bool.false_ne_true,
    iff_of_false n17 Bool.false_ne_true, iff_of_false n18 Bool.false_ne_true,
    iff_of_true fp rfl, iff_of_true hf rfl, iff_of_true hu rfl, hh.simplyConnected,
    hh.aspherical, hh.abelianFundamentalGroup, hh.finiteFundamentalGroup,
    hh.torsionFreeFundamentalGroup, hh.acyclic, hh.rationallyAcyclic, hh.torsionFreeHomology,
    hh.trivialFirstHomology, iff_of_false (CWComplexes.rationallyAcyclic_not_eulerCharacteristicZero
      (X := X)) Bool.false_ne_true]

/-- Rigidify any seed and attach a leaf at each point. -/
theorem Seed.rigid {d p : Bool} (hseed : Seed d p) : LeafModel d p true true false false := by
  obtain ⟨A, _, _, _, _, _, hn, he, hd, hp⟩ := hseed
  obtain ⟨_, _, _, h⟩ := agrees hn he hd
  obtain ⟨Y, _, _, steps, hy⟩ := Rigidify.exists_rigid A
  obtain ⟨_, _, _, r, hr, h8, h11, eq⟩ := Rigidify.transfer h rfl rfl steps
  have : T0Space Y := t0Space_of_isUpperSet
  have : Nontrivial Y := by
    by_contra! hs
    exact Bool.false_ne_true (h8.symm.trans ((hr 8).mp (inferInstanceAs (NormalSpace Y))))
  have ab : OrderAutomorphismsCommute Y := by
    intro f g hf hg x
    rw [hy f hf, hy g hg, hy g hg, hy f hf]
  have fp : OrderAutomorphismFixedPointProperty Y := fun f hf ↦
    ⟨Classical.arbitrary Y, hy f hf _⟩
  have ns : ¬ Stabilizers Y := by
    intro hh
    obtain ⟨f, _, hne⟩ := hh (Classical.arbitrary Y)
    exact hne ((rigidSpace_iff.mpr hy).out f)
  have hr' := decorated (S := univ) hr h8 h11
    (Single.rigid.trans (iff_of_true hy rfl)) (Single.abelian.trans (iff_of_true ab rfl))
    (iff_of_false Single.not_semi Bool.false_ne_true) (Single.hfpp.trans (iff_of_true fp rfl))
  change ∀ i, (coordinate i).holds (Single.Space Y) ↔ Rigidify.rigidRow r i = true at hr'
  rw [eq] at hr'
  obtain ⟨x, -, hx⟩ := Finite.exists_le_maximal (α := Yᵒᵈ) (p := fun _ ↦ True)
    (a := OrderDual.toDual (Classical.arbitrary Y)) trivial
  have hm : IsMin (OrderDual.ofDual x) := fun _ h ↦ hx.2 trivial h
  exact ⟨Single.Space Y, inferInstance, inferInstance, inferInstance, inferInstance,
    hr', (cut_of_minimum hm trivial).mpr ((hr' 13).mpr rfl),
    Single.stabilizers.trans (iff_of_false ns Bool.false_ne_true),
    (Contracts.decoration univ).trans ((Contracts.steps steps).trans hp),
    leaf_of_minimum hm trivial⟩

end TopologyByExample.FinitePoset.Extended
