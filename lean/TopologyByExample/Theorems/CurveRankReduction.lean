/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CurveCircleTransversal
public import TopologyByExample.Theorems.SequentialInvariants
import all TopologyByExample.Theorems.CurveRankCriteria
import TopologyByExample.Theorems.ArtinianDimension
import TopologyByExample.Theorems.SubmaximalFree
import TopologyByExample.Theorems.CountableSubgroupHomology
import Mathlib.GroupTheory.FreeGroup.NielsenSchreier
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.CompactCircleSemilocal
import all TopologyByExample.Theorems.PairLoops
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps

/-!
# Transferring the circle criteria along a sequential equivalence

The comparison need only preserve convergent sequences on the way to a
homotopy equivalent model. For the local conclusion we require two additional
facts. Fibres in the original space must be closed so that one can avoid a
finite list of marks, and contractions must project continuously back.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set Topology

namespace TopologyByExample.CurveRank

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- A refinement with the same convergent sequences followed by a homotopy
equivalence to a space admitting the circle tests. -/
@[expose] def Reduction (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (Z Y : Type u) (_ : TopologicalSpace Z) (_ : TopologicalSpace Y)
    (s : SeqEquiv X Z) (e : ContinuousMap.HomotopyEquiv Z Y),
    Test Y ∧ Continuous s.e.symm ∧ ∀ y : Y, IsClosed ((e ∘ s.e) ⁻¹' {y})

/-- The points of either test space are closed. -/
theorem Test.t1 (ht : Test Y) : T1Space Y :=
  ht.elim (fun ⟨_, _⟩ ↦ t1_of_weakHausdorff) (fun ⟨_, _⟩ ↦ t1Space_of_uniqueSequentialLimitsSpace)

/-- A homotopy equivalence suffices when no change of topology is needed. -/
theorem Test.of_equiv (ht : Test Y) (e : ContinuousMap.HomotopyEquiv X Y) : Reduction X := by
  have := ht.t1
  exact ⟨X, Y, inferInstance, inferInstance,
    ⟨Equiv.refl X, continuous_id.seqContinuous, continuous_id.seqContinuous⟩, e, ht,
    continuous_id, fun _ ↦ isClosed_singleton.preimage e.toFun.continuous⟩

/-- The identity comparison. -/
theorem Test.reduction (ht : Test X) : Reduction X :=
  ht.of_equiv (ContinuousMap.HomotopyEquiv.refl X)

namespace Reduction

open CWComplexes

/-- Two open sets suffice to compare parallel paths. Pull back the complements
of two disjoint sets of marks and project contractions back to the original space. -/
theorem cover (h : Reduction X) (R : Type) [CommRing R] [Nontrivial R]
    (hf : Module.Finite R (SingularHomology R X 1)) :
    ∃ U : Bool → Set X, (∀ i, IsOpen (U i)) ∧ (∀ x, ∃ i, x ∈ U i) ∧
      ∀ i {a b : X} (p q : Path a b), (∀ t, p t ∈ U i) → (∀ t, q t ∈ U i) → p.Homotopic q := by
  obtain ⟨Z, Y, _, _, s, e, ht, hc, hr⟩ := h
  have := (s.finite_iff R 1).mp hf
  have hy : Module.Finite R (SingularHomology R Y 1) :=
    Module.Finite.equiv (homotopyEquivSingularHomologyEquiv R e 1)
  obtain ⟨U, hu, hcov, he⟩ := ht.two_sets R hy (e ∘ s.e) hr
  refine ⟨U, hu, hcov, fun i {_ _} ↦ SemilocallySimple.homotopic_of_loops ?_⟩
  intro a p hp
  let q : Path (s.e a) (s.e a) := ⟨⟨_, s.continuous_comp p.continuous⟩,
    congrArg s.e p.source, congrArg s.e p.target⟩
  have hq : q.Homotopic (Path.refl _) := by
    let E := FundamentalGroupoidFunctor.equivOfHomotopyEquiv e
    apply Path.Homotopic.Quotient.eq.mp
    apply E.fullyFaithfulFunctor.map_injective
      (X := FundamentalGroupoid.mk (s.e a)) (Y := FundamentalGroupoid.mk (s.e a))
    refine Quotient.sound (ht.contract_loop (q.map e.toFun.continuous) fun f hs ↦ he i f ?_)
    intro z hz
    obtain ⟨t, rfl⟩ := hs hz
    exact ⟨p t, hp t, rfl⟩
  exact LocalHomotopy.contract_image q p ⟨s.e.symm, hc⟩ (s.e.symm_apply_apply a) hq
    (fun t ↦ s.e.symm_apply_apply (p t))

/-- A two-set cover supplies the required neighbourhood of each point. -/
theorem parallel (h : Reduction X) (R : Type) [CommRing R] [Nontrivial R]
    (hf : Module.Finite R (SingularHomology R X 1)) : SemilocallySimple X := by
  obtain ⟨U, ho, hc, hp⟩ := h.cover R hf
  intro x
  obtain ⟨i, hi⟩ := hc x
  exact ⟨U i, ho i, hi, hp i⟩

/-- A global cover of order two gives a section of the canonical map
from the free group on the elements of each fundamental group. -/
theorem free (h : Reduction X) (R : Type) [CommRing R] [Nontrivial R]
    (hf : Module.Finite R (SingularHomology R X 1)) (x : X) :
    IsFreeGroup (FundamentalGroup X x) := by
  obtain ⟨U, ho, hc, hp⟩ := h.cover R hf
  obtain ⟨L, hL⟩ := FreeCharts.section_of_orderTwo_cover U ho hc hp
    (fun _ i j k _ _ _ ↦ by cases i <;> cases j <;> cases k <;> decide) x
  exact IsFreeGroup.ofMulEquiv (MonoidHom.ofInjective hL.injective).symm

/-- A free group has partial lifts. -/
theorem lifts (h : Reduction X) (R : Type) [CommRing R] [Nontrivial R]
    (hf : Module.Finite R (SingularHomology R X 1)) : LiftedGroups X := by
  intro x
  have := h.free R hf x
  exact LocallyFree.partialLifts (fun _ _ ↦ inferInstance)

/-- Use finite generation of the integral first homology group. -/
theorem parallel_of_homology [hf : FinitelyGeneratedHomologySpace X] (h : Reduction X) :
    SemilocallySimple X :=
  h.parallel ℤ (hf.fg 1)

/-- The abelianisation of a free group detects its rank. -/
theorem fg_of_homology [hf : FinitelyGeneratedHomologySpace X] (h : Reduction X) :
    FinitelyGeneratedFundamentalGroupSpace X := by
  have := hf.fg 1
  exact ⟨fg_pi1_of_free_of_fg_homology (h.free ℤ (hf.fg 1))⟩

/-- A finite first Betti number suffices for finite generation at every basepoint. -/
theorem fg_of_euler [he : EulerCharacteristicZeroSpace X] (h : Reduction X) :
    FinitelyGeneratedFundamentalGroupSpace X := by
  obtain ⟨_, _, hf, _⟩ := he.out
  have := hf 1
  refine ⟨fg_pi1_of_free_countable_subgroups_of_finite_betti fun x _ _ ↦ ?_⟩
  have := h.free ℚ (hf 1) x
  infer_instance

/-- Use the finite first Betti number. -/
theorem parallel_of_euler [he : EulerCharacteristicZeroSpace X] (h : Reduction X) :
    SemilocallySimple X := by
  obtain ⟨_, _, hf, _⟩ := he.out
  exact h.parallel ℚ (hf 1)

/-- A free fundamental group with trivial abelianisation is trivial. -/
theorem finite_of_trivial [hf : TrivialFirstHomologySpace X] (h : Reduction X) :
    FiniteFundamentalGroupSpace X := by
  have := hf.out
  refine ⟨fun x ↦ ?_⟩
  have := trivial_pi1_of_free_of_trivialFirstHomology (h.free ℤ inferInstance) x
  infer_instance

/-- An abelian fundamental group is cyclic in the test space. -/
theorem fg_of_abelian [ha : AbelianFundamentalGroupSpace X] (h : Reduction X) :
    FinitelyGeneratedFundamentalGroupSpace X := by
  obtain ⟨Z, Y, _, _, s, e, ht, _, _⟩ := h
  have := (abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp (s.abelian_iff.mp ha)
  exact s.fgFundamental_iff.mpr (fg_of_equiv e (CurveRank.fg_of_abelian ht))

private theorem joined (e : ContinuousMap.HomotopyEquiv X Y) (hp : PathPreconnectedSpace X) :
    PathPreconnectedSpace Y := by
  obtain ⟨H⟩ := e.right_inv
  exact ⟨fun a b ↦ ⟨(H.evalAt a).symm.trans
    (((hp.joined (e.invFun a) (e.invFun b)).somePath.map e.toFun.continuous).trans
      (H.evalAt b))⟩⟩

/-- Euler characteristic zero leaves just one circle in the path connected case. -/
theorem abelian_of_euler [hp : PathPreconnectedSpace X] [hz : EulerCharacteristicZeroSpace X]
    (h : Reduction X) : AbelianFundamentalGroupSpace X := by
  obtain ⟨Z, Y, _, _, s, e, ht, _, _⟩ := h
  have := joined e (s.pathPreconnectedSpace_iff.mp hp)
  have := (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e).mp (s.euler_iff.mp hz)
  exact s.abelian_iff.mpr ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr
    (CurveRank.abelian_of_euler ht))

/-- In the path connected case finite generation of the fundamental group
gives finite generation of total homology. -/
theorem fg_homology [hp : PathPreconnectedSpace X] [hf : FinitelyGeneratedFundamentalGroupSpace X]
    (h : Reduction X) : FinitelyGeneratedHomologySpace X := by
  obtain ⟨Z, Y, _, _, s, e, ht, _, _⟩ := h
  have := joined e (s.pathPreconnectedSpace_iff.mp hp)
  have := fg_of_equiv e.symm (s.fgFundamental_iff.mp hf)
  exact s.fg_iff.mpr ((finitelyGeneratedHomologySpace_iff_of_homotopyEquiv e).mpr
    (CurveRank.fg_homology ht))

/-- The first homology criterion also applies to finitely generated fundamental groups
in the path connected case. -/
theorem parallel_of_fg [PathPreconnectedSpace X] [FinitelyGeneratedFundamentalGroupSpace X]
    (h : Reduction X) : SemilocallySimple X := by
  have := h.fg_homology
  exact h.parallel_of_homology

end Reduction

end TopologyByExample.CurveRank
