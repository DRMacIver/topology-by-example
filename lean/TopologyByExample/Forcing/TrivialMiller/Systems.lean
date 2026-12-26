/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Assembly
public import TopologyByExample.Forcing.TrivialMiller.RandomStep
import TopologyByExample.Forcing.RandomGuess.Fatou
import TopologyByExample.Forcing.RandomGuess.MergeTests
import TopologyByExample.Forcing.RandomGuess.MillerStep
import TopologyByExample.Forcing.RandomGuess.SystemCodes
import TopologyByExample.Forcing.RandomGuess.TotallyProperParam
import TopologyByExample.Forcing.SilverModels.DecisiveStep
import TopologyByExample.Forcing.TestSystems.Supply

/-!
# Points which stay random through an iteration

The construction under the continuum hypothesis gives a point of the Cantor space at each countable
ordinal, such that the point at the height of a countable elementary submodel is random over the
submodel. We consider the systems of tests for these points in which every sequence of relations is
caught. Random forcing for one real, Miller forcing, finitely decisive posets such as Silver
forcing, and totally proper posets have the one-step property for these systems. So in each
countable support iteration of such posets, every element of the last model belongs to a countable
elementary submodel over which some point of the ground model is random.

* `pointSystems`: the systems.
* `PointSteps`: the one-step property for them, `pointSteps_random`, `pointSteps_miller`,
  `pointSteps_finitelyDecisive`, `pointSteps_totallyProper`.
* `supplied_points`: the theorem on iterations.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TrivialMiller

open TransitiveModel PartitionForcing PartitionTight PPointLimit RandomGuess RandomGuess.IsGround
open ProperIteration TrivialGluing Encodable
open RowHitting (TotallyProper)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {ι r O J : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ}

/-- The system of tests for the point at a countable ordinal, in which everything is caught. -/
@[expose] noncomputable def pointSys (V : Set ZFSet.{u}) [TransitiveModel V]
    (U : ZFSet.{u} → Set ℕ) (δ : ZFSet.{u}) : TestSystem.{u} :=
  tests V (ptY (U δ)) Set.univ δ

/-- The systems of tests for the points at all countable ordinals. -/
@[expose] def pointSystems (V : Set ZFSet.{u}) [TransitiveModel V] (U : ZFSet.{u} → Set ℕ) :
    Set TestSystem.{u} := {T | ∃ δ ∈ aleph1In V, T = pointSys V U δ}

private theorem hit_eq (y : ℕ → Bool) (d : ZFSet.{u}) :
    (tests V y Set.univ d).hit = powersetIn V ZFSet.omega := by
  ext t
  constructor
  · intro ht
    have h : (tests V y Set.univ d).hit ⊆ powersetIn V ZFSet.omega := by
      rw [tests]
      dsimp only
      exact ZFSet.sep_subset
    exact h ht
  · intro ht
    obtain ⟨htV, htω⟩ := (mem_powersetIn omega_mem).mp ht
    obtain ⟨T, rfl⟩ := exists_natSet htω
    exact mem_testsHit.mpr ⟨htV, Set.subset_univ _⟩

theorem isIn_points (h : IsGround V ι r U) {T : TestSystem.{u}} (hT : T ∈ pointSystems V U) :
    T.IsIn V := by
  obtain ⟨δ, hδ, rfl⟩ := hT
  have hi := h.isIn ⟨δ, hδ, rfl⟩
  exact ⟨hi.A, hi.W, hi.bad, hi.B, hi.U, by
    rw [pointSys, hit_eq]
    exact powersetIn_mem omega_mem, hi.X, hi.K⟩

theorem exists_merges_points (V : Set ZFSet.{u}) [TransitiveModel V] (U : ZFSet.{u} → Set ℕ) :
    ∃ O ∈ V, ∃ J ∈ V, ∀ T ∈ pointSystems V U, T.Merges O J := by
  obtain ⟨O, hO, J, hJ, h⟩ := exists_merges V
  exact ⟨O, hO, J, hJ, fun _ ⟨_, _, hT⟩ ↦ hT ▸ h _ _ _⟩

/-! ### The iterands -/

/-- The one-step property for all systems of the points and all suitable parameters. -/
@[expose] def PointSteps (V : Set ZFSet.{u}) [TransitiveModel V] (U : ZFSet.{u} → Set ℕ)
    (O J : ZFSet.{u}) (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  V ⊆ N.carrier → ∀ T ∈ pointSystems V U, ∀ z, Suits V U O J ∅ N.carrier z → OneStep N T Q z

omit [TransitiveModel V] in
private theorem isIn_of_subset {T : TestSystem.{u}} {W : Set ZFSet.{u}} (hT : T.IsIn V)
    (hVW : V ⊆ W) : T.IsIn W :=
  ⟨hVW hT.A, hVW hT.W, hVW hT.bad, hVW hT.B, hVW hT.U, hVW hT.hit, hVW hT.X, hVW hT.K⟩

section Steps

variable (h : IsGround V ι r U)

include h

/-- Random forcing for one real. -/
theorem pointSteps_random (hm : ∀ T ∈ pointSystems V U, T.Merges O J) (N : CTM.{u}) :
    PointSteps V U O J N (randomTrees N.carrier) := by
  intro hVN T hT z hz
  have hI := isIn_of_subset (isIn_points h hT) hVN
  have hJ := hm T hT
  obtain ⟨δ, hδ, rfl⟩ := hT
  intro θ K D r g c n
  exact oneStep_randomTrees hI hJ fun {θ K} hK hzK ↦
    let ⟨⟨h1, h2, h3, _⟩, _⟩ := hz θ K hK hzK
    ⟨h1, h2, h3⟩

/-- Miller forcing. -/
theorem pointSteps_miller (hm : ∀ T ∈ pointSystems V U, T.Merges O J) (N : CTM.{u}) :
    PointSteps V U O J N (millerPoset N.carrier) := by
  intro hVN T hT z hz
  refine oneStep_miller (isIn_of_subset (isIn_points h hT) hVN) (hm T hT)
    fun {θ K} hK hzK hTK hG ↦ ?_
  obtain ⟨⟨h1, h2, h3, -⟩, h4, -⟩ := hz θ K hK hzK
  obtain ⟨δ, hδ, rfl⟩ := hT
  exact ⟨h1, h2, h4, fatouAt ⟨hK, h3⟩ hTK hG⟩

/-- Finitely decisive posets. -/
theorem pointSteps_finitelyDecisive (hm : ∀ T ∈ pointSystems V U, T.Merges O J) {N : CTM.{u}}
    {Q : ForcingPoset N.carrier} (hQ : FinitelyDecisive N.carrier Q) :
    PointSteps V U O J N Q := by
  intro hVN T hT z hz
  refine oneStep_of_finitelyDecisive hQ (isIn_of_subset (isIn_points h hT) hVN) (hm T hT)
    fun {θ K} hK hzK ↦ ?_
  obtain ⟨⟨h1, h2, h3, -⟩, h4, -⟩ := hz θ K hK hzK
  obtain ⟨δ, hδ, rfl⟩ := hT
  exact ⟨h1, h2, h4⟩

/-- Totally proper posets. -/
theorem pointSteps_totallyProper {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (hQ : TotallyProper N.carrier Q) : PointSteps V U O J N Q := by
  intro hVN T hT z hz
  refine oneStep_of_powersets hQ (isIn_of_subset (isIn_points h hT) hVN) fun θ K hK hzK _ ↦ ?_
  obtain ⟨-, h1, h2⟩ := hz θ K hK hzK
  obtain ⟨δ, hδ, rfl⟩ := hT
  exact ⟨h1, h2⟩

end Steps

/-! ### The iteration -/

/-- The systems of the points form a family given by sets of the ground model. -/
theorem exists_family {M : CTM.{u}} (h : IsGround M.carrier ι r U) (hO : O ∈ M.carrier)
    (hJ : J ∈ M.carrier) (hm : ∀ T ∈ pointSystems M.carrier U, T.Merges O J) :
    ∃ F a₀ z₁, SuppliedRates.Family M (pointSystems M.carrier U) (pointSys M.carrier U ∅)
      {(pointSys M.carrier U ∅).W} F O J a₀ z₁ := by
  have hω := omega_mem (M := M.carrier)
  have hR := powersetIn_mem hω
  have hRR := powersetIn_mem hR
  have ha := aleph1In_mem (M := M.carrier)
  obtain ⟨F, hF, hFc⟩ := h.exists_systemCodes
  obtain ⟨z₁, hz₁, hzg⟩ := h.exists_param ∅ (empty_mem _)
  have h0 : ∅ ∈ aleph1In M.carrier := isOrdinal_aleph1In.isTransitive.mem_trans ZFSet.omega_zero
    omega_mem_aleph1In
  let P := powersetIn M.carrier ZFSet.omega
  let F' := ZFSet.pairSep (fun b q ↦ ∃ k ∈ aleph1In M.carrier, q = ZFSet.pair P k ∧
    ∃ s ∈ powersetIn M.carrier P, ZFSet.pair b (ZFSet.pair s k) ∈ F) P
    (ZFSet.prod {P} (aleph1In M.carrier))
  have hF' : F' ∈ M.carrier := pairSep_mem (by zfdef) hR (prod_mem (singleton_mem hR) ha)
  have hI := isIn_points h ⟨∅, h0, rfl⟩
  refine ⟨F', zfNat (encode ([] : List Str)), z₁,
    { set_mem := hF'
      coded := fun b s k ↦ ?_
      eq := by rintro _ ⟨δ, hδ, rfl⟩; rfl
      isIn := fun _ hT ↦ isIn_points h hT
      isIn' := hI
      rates_mem := singleton_mem hI.W
      up_mem := hO
      index_mem := hJ
      merges := by
        rintro _ ⟨δ, hδ, rfl⟩
        exact hm _ ⟨δ, hδ, rfl⟩
      test_mem := nil_mem_sys M.carrier U ∅
      test_small := ⟨_, ZFSet.mem_singleton.mpr rfl, nil_light M.carrier U ∅⟩
      param_mem := hz₁
      good := fun θ N hN hzN ↦ ?_ }⟩
  · refine pair_mem_pairSep.trans ⟨?_, ?_⟩
    · rintro ⟨-, -, k', hk, he, s', -, h1⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨_, ⟨δ, hδ, rfl⟩, hb, -, rfl⟩ := (hFc _ _ _).mp h1
      exact ⟨_, ⟨_, hδ, rfl⟩, hb, (hit_eq _ _).symm, rfl⟩
    · rintro ⟨_, ⟨δ, hδ, rfl⟩, rfl, rfl, rfl⟩
      have hi := h.isIn ⟨k, hδ, rfl⟩
      have hs : (sys M.carrier U k).hit ⊆ P := by
        rw [sys, tests]
        dsimp only
        exact ZFSet.sep_subset
      have hh : (pointSys M.carrier U k).hit = P := hit_eq _ _
      rw [hh]
      exact ⟨(mem_powersetIn hω).mpr ⟨hi.bad, natSet_subset _⟩,
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hδ⟩, k, hδ, rfl, _,
        (mem_powersetIn hR).mpr ⟨hi.hit, hs⟩, (hFc _ _ _).mpr ⟨_, ⟨k, hδ, rfl⟩, rfl, rfl, rfl⟩⟩
  · obtain ⟨-, -, -, -, h1, h2⟩ := hzg θ N hN hzN
    exact ⟨_, ⟨_, hN.height_mem, rfl⟩, ⟨h1.A, h1.W, h1.B, h1.U, h1.X⟩,
      goodR_singleton.mpr (good_univ h2)⟩

/-- **Some point of the ground model stays random over suitable submodels.** In a countable support
iteration whose iterands are proper and have the one-step property, each element of the extension
belongs to a countable elementary submodel which is good for the system of some point. -/
theorem supplied_points {M : CTM.{u}} {κ β : ZFSet.{u}} {S : CSIterSpec M κ}
    (h : IsGround M.carrier ι r U) (hO : O ∈ M.carrier) (hJ : J ∈ M.carrier)
    (hm : ∀ T ∈ pointSystems M.carrier U, T.Merges O J) (hprop : CSIterAllProper M S)
    (hstep : ∀ γ (hγ : γ ∈ κ) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem κ hγ)) K),
      PointSteps M.carrier U O J (M.extend _ hK) ((csIterStageQ M S hγ).eval hK))
    (hβ : β ∈ insert κ κ) {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S hβ) G) :
    Supplied (M.extend _ hG).carrier (pointSystems M.carrier U) := by
  obtain ⟨z₀, hz₀, C, hC, hz⟩ := exists_suits (p₀ := ∅) h hO hJ (empty_mem _)
  obtain ⟨F, g, z₁, hF⟩ := exists_family h hO hJ hm
  refine SuppliedRates.supplied_iterate hF hprop hz₀ hC (fun γ hγ K hK _ T hT ↦ ?_) hβ hG
  have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  intro θ N D r g c n
  exact hstep γ hγ K hK hsub T hT _ (hz _ hsub)

end TopologyByExample.Forcing.TrivialMiller
