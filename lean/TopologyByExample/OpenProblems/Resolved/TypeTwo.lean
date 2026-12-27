/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.CurveLadder
import TopologyByExample.OpenProblems.Resolved.CurveMoves
import TopologyByExample.OpenProblems.Resolved.Helpers.JonesTContinuous
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer060
import TopologyByExample.Spaces.MengerCells.Thirds
import TopologyByExample.Theorems.HahnMazurkiewicz
import TopologyByExample.OpenProblems.Resolved.CurveFacts
import TopologyByExample.OpenProblems.Resolved.EvenAposyndetic
import TopologyByExample.OpenProblems.Resolved.EvenDimension
import TopologyByExample.OpenProblems.Resolved.SolenoidPaths
import Mathlib.Tactic

/-!
# A path connected homogeneous curve that is not locally connected

The bundle of all halves over the homogeneous locally connected curve of finite graphs is a
homogeneous one-dimensional metric continuum. It is path connected and aposyndetic, but not locally
connected. We draw three conclusions.

* A curve of Type 2 need not have a retraction to a solenoid, since a solenoid is not path
  connected.
* A curve of Type 2 need not be a bundle over the Menger curve with Cantor set fibres, since the
  total space of such a bundle is not path connected.
* The set function `T` of Jones need not be continuous on a homogeneous curve. If it is continuous
  on an aposyndetic continuum, then each closed set `A` satisfies `T(A) = A`, and the continuum is
  locally connected.

The first two questions are due to Rogers. The first homogeneous arcwise connected curve which is
not locally connected was constructed by J. R. Prajs (*A homogeneous arcwise connected
non-locally-connected curve*, Amer. J. Math. 124, 2002). The construction here is different.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TypeTwoCurves

open EvenCovers GraphCurve

/-- A connected strongly locally homogeneous space is homogeneous. -/
private theorem exists_homeomorph_eq {X : Type*} [TopologicalSpace X] [ConnectedSpace X]
    [StronglyLocallyHomogeneousSpace X] (x y : X) : ∃ k : X ≃ₜ X, k x = y := by
  have h : IsClopen {y | ∃ k : X ≃ₜ X, k x = y} := by
    constructor
    · refine ⟨isOpen_iff_mem_nhds.2 fun y hy ↦ ?_⟩
      obtain ⟨U, hU, hyU, -, hh⟩ := StronglyLocallyHomogeneousSpace.out y univ isOpen_univ trivial
      refine Filter.mem_of_superset (hU.mem_nhds hyU) ?_
      rintro z hz ⟨k, hk⟩
      obtain ⟨g, hg, -⟩ := hh z hz y hyU
      exact hy ⟨k.trans g, by simp [hk, hg]⟩
    · refine isOpen_iff_mem_nhds.2 ?_
      rintro y ⟨k, hk⟩
      obtain ⟨U, hU, hyU, -, hh⟩ := StronglyLocallyHomogeneousSpace.out y univ isOpen_univ trivial
      refine Filter.mem_of_superset (hU.mem_nhds hyU) fun z hz ↦ ?_
      obtain ⟨g, hg, -⟩ := hh y hyU z hz
      exact ⟨k.trans g, by simp [hk, hg]⟩
  have h1 := h.eq_univ ⟨x, Homeomorph.refl X, rfl⟩
  exact h1.symm.subset (mem_univ y)

/-- There is a path connected curve of Type 2. -/
private theorem exists_curve : ∃ (X : Type) (_ : TopologicalSpace X),
    Opit1GeneralContinuaAlgCp.IsTypeTwoCurve X ∧ PathConnectedSpace X := by
  let := metrizableSpaceMetric Curve
  have : LocallyPathConnectedSpace Curve := by
    have := Peano.locallyInjectivelyPathConnectedSpace (X := Curve)
    infer_instance
  obtain ⟨o, B, hB, ho, h, h0, hne⟩ := exists_sequence
  have hpc := pathConnectedSpace_total o
  have : PathConnectedSpace Curve := PathConnectedSpace.of_locallyPathConnectedSpace
  have hdiv : ∃ u : Based o, ¬ ∃ v : Based o, u = 2 • v := by
    have h1 : (h 1 - h 0) o = 0 := by
      change h 1 o - h 0 o = 0
      rw [h0 1 o ho, h0 0 o ho, sub_self]
    let u : Based o := ⟨h 1 - h 0, h1⟩
    refine ⟨u, ?_⟩
    rintro ⟨v, hv⟩
    exact hne 0 1 one_pos ⟨v.val, congrArg Subtype.val hv⟩
  have : TotallyDisconnectedSpace Thread := inferInstanceAs (TotallyDisconnectedSpace (Subtype _))
  obtain ⟨y, y', hy⟩ := exists_pair_ne Curve
  obtain ⟨z, hz⟩ := exists_mem_total (o := o) y
  obtain ⟨z', hz'⟩ := exists_mem_total (o := o) y'
  have hzz : (⟨_, hz⟩ : Total o) ≠ ⟨_, hz'⟩ := fun h1 ↦ hy (congrArg (fun p ↦ p.val.1) h1)
  have hc : IsContinuum (Total o) := ⟨⟨_, _, hzz⟩, inferInstance, inferInstance, inferInstance⟩
  refine ⟨Total o, inferInstance, ⟨⟨hc, inferInstance⟩, ?_, ?_, fun x x' ↦ ?_, ⟨hc, fun x y hxy ↦
    exists_continuum GraphCurve.noLocalCut hdiv hxy⟩, not_locallyConnectedSpace_total hB ho h0 hne⟩,
    hpc⟩
  · refine coveringDimLe_one_total continuous_q q_surjective fun a b c hab hac ↦ ?_
    obtain ⟨a', ha'⟩ := exists_partner a
    rcases ha' b (q_eq.1 hab) with rfl | rfl
    · exact Or.inl rfl
    · rcases ha' c (q_eq.1 hac) with rfl | rfl
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr rfl)
  · exact Solutions.TbeOp2408.not_coveringDimLe_zero hzz
  · obtain ⟨k, hk⟩ := exists_homeomorph_eq x.val.1 x'.val.1
    exact exists_homeomorph k x x' hk

/-- A curve of Type 2 need not have a retraction to a solenoid. -/
theorem op0503 : ¬ Opit1GeneralContinuaAlgCp.RogersTypeTwoCurveRetractsOntoSolenoid := by
  intro h
  obtain ⟨X, _, hX, hpc⟩ := exists_curve
  obtain ⟨m, hm, i, r, -, hr, hri⟩ := h X hX
  have hs : Function.Surjective r := fun s ↦ ⟨i s, hri s⟩
  exact not_pathConnectedSpace_solenoid hm (hs.pathConnectedSpace hr)

/-- A curve of Type 2 need not be a Cantor bundle over the Menger curve. -/
theorem op0249 : ¬ Opit1GeneralContinuaAlgCp.RogersTypeTwoCurveCantorBundleOverMenger := by
  intro h
  obtain ⟨X, _, hX, hpc⟩ := exists_curve
  obtain ⟨π, hπ, -, hloc⟩ := h X hX
  have : LocallyConnectedSpace ↥Opit1GeneralContinuaAlgCp.mengerCurveSet := by
    have he : Opit1GeneralContinuaAlgCp.mengerCurveSet = MengerCurve.carrier :=
      MengerCells.carrier_eq.symm
    rw [he]
    exact inferInstanceAs (LocallyConnectedSpace MengerCurve)
  exact not_pathConnectedSpace_bundle hπ hloc hpc

/-- The set function of Jones need not be continuous on a homogeneous curve. -/
theorem op1633 : ¬ Opit2Ch18To37.NadlerBellamyHomogeneousCurveJonesFunctionContinuous := by
  intro h
  obtain ⟨X, _, ⟨hX, hd, hd', hhom, hap, hlc⟩, -⟩ := exists_curve
  have hT : Solutions.JonesTContinuous.JonesTCont X := h X hX hhom hd hd'
  obtain ⟨⟨_, _, _, _⟩, _⟩ := hX
  have h1 (x : X) : Solutions.JonesTContinuous.jonesT ({x} : Set X) ⊆ {x} := by
    intro y hy
    by_contra hne
    obtain ⟨K, hK, hKc, hxK, hyK⟩ := hap.2 y x hne
    obtain ⟨z, hz, rfl⟩ := hy K hK hKc hyK
    exact hxK hz
  refine hlc (locallyConnectedSpace_iff_connected_subsets.2 fun x U hU ↦ ?_)
  have hC : IsClosed (interior U)ᶜ := isOpen_interior.isClosed_compl
  have h2 : x ∉ Solutions.JonesTContinuous.jonesT (interior U)ᶜ := fun h3 ↦ by
    obtain ⟨c, hc, hxc⟩ := mem_iUnion₂.1 (hT.jonesT_subset_biUnion hC h3)
    exact hc (h1 c hxc ▸ mem_interior_iff_mem_nhds.2 hU)
  obtain ⟨K, -, hKc, hxK, hd⟩ := Solutions.JonesTContinuous.notMem_jonesT.1 h2
  exact ⟨K, mem_interior_iff_mem_nhds.1 hxK, hKc.isPreconnected,
    (disjoint_compl_right_iff_subset.1 hd).trans interior_subset⟩

end TopologyByExample.OpenProblems.Resolved.TypeTwoCurves
