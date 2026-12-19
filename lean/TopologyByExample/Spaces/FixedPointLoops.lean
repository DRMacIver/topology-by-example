/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FixedPointPseudocircle
import all TopologyByExample.Theorems.FiniteCovers

/-!
# Loops in the fixed-point pseudocircle

The projection to the four central points is continuous on separable subspaces.
It takes loops to loops, and a single specialisation jump gives the inverse
homotopy on loops based in the central copy.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

open Set Function Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.FixedPointPseudocircle

open CocountableCopies

private theorem step (x : Space) : x ⤳ base (read x.val) :=
  IsInducing.subtypeVal.specializes_iff.mp (jump x.val)

private theorem joined (x : Space) : Joined (base (read x.val)) x := by
  refine ⟨{
    toFun := ({0} : Set I).piecewise (fun _ ↦ base (read x.val)) (fun _ ↦ x)
    continuous_toFun := isClosed_singleton.continuous_piecewise_of_specializes
      continuous_const continuous_const (fun _ ↦ step x)
    source' := by simp [Set.piecewise]
    target' := by simp [Set.piecewise] }⟩

/-- Each extra point is joined to the path connected central copy. -/
theorem pathConnected : PathPreconnectedSpace Space := by
  have := Pseudocircle.pathConnected
  exact ⟨fun x y ↦ (joined x).symm.trans
    (((PathConnectedSpace.joined _ _).map base.continuous).trans (joined y))⟩

private def project {x : Pseudocircle} (γ : Path (base x) (base x)) : Path x x where
  toFun t := read (γ t).val
  continuous_toFun := read_cont (continuous_subtypeVal.comp γ.continuous)
  source' := by rw [γ.source]; rfl
  target' := by rw [γ.target]; rfl

private theorem return_loop {x : Pseudocircle} (γ : Path (base x) (base x)) :
    γ.Homotopic ((project γ).map base.continuous) := by
  classical
  let S : Set (I × I) := Prod.fst ⁻¹' {1}
  have hs : IsClosed S := isClosed_singleton.preimage continuous_fst
  let δ := (project γ).map base.continuous
  exact ⟨{
    toFun := S.piecewise (δ ∘ Prod.snd) (γ ∘ Prod.snd)
    continuous_toFun := hs.continuous_piecewise_of_specializes
      (δ.continuous.comp continuous_snd) (γ.continuous.comp continuous_snd)
      fun z ↦ step (γ z.2)
    map_zero_left := fun t ↦ by simp [S, Set.piecewise]
    map_one_left := fun t ↦ by simp [S, Set.piecewise, δ]
    prop' := by
      rintro t s (rfl | hs)
      · simp [Set.piecewise]
      rw [mem_singleton_iff] at hs
      subst s
      simp [Set.piecewise] }⟩

/-- Including the central pseudocircle induces an isomorphism on fundamental groups. -/
theorem fundamental (x : Pseudocircle) : Bijective (FundamentalGroup.map base x) := by
  constructor
  · let j : C(Space, CocountableCopies Pseudocircle) := ⟨Subtype.val, continuous_subtypeVal⟩
    rintro ⟨a⟩ ⟨b⟩
    refine Quotient.inductionOn₂ a b fun _ _ h ↦ ?_
    apply (CocountableCopies.fundamental x).injective
    exact congrArg (FundamentalGroup.map j (base x)) h
  rintro ⟨p⟩
  refine Quotient.inductionOn p fun γ ↦ ?_
  refine ⟨FundamentalGroup.fromPath ⟦project γ⟧, ?_⟩
  exact congrArg CategoryTheory.End.of (Quotient.sound (return_loop γ).symm)

private def equiv (z : Space) :
    FundamentalGroup Space z ≃* FundamentalGroup Pseudocircle (read z.val) :=
  ((MulEquiv.ofBijective _ (fundamental (read z.val))).trans
    (FundamentalGroup.fundamentalGroupMulEquivOfPath (joined z).somePath)).symm

/-- At every basepoint the fundamental group is infinite cyclic. -/
theorem fundamentalGroup (z : Space) :
    Nonempty (FundamentalGroup Space z ≃* Multiplicative ℤ) :=
  ⟨(equiv z).trans (Pseudocircle.fundamentalGroup _).some⟩

/-- No fundamental group has nontrivial torsion. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace Space := by
  refine ⟨fun z g n hn hg ↦ ?_⟩
  apply (equiv z).injective
  rw [map_one]
  exact Pseudocircle.torsionFree.out _ _ n hn (by rw [← map_pow, hg, map_one])

/-- The infinite cyclic fundamental group precludes simple connectedness. -/
theorem not_simplyConnected : ¬SimplyConnectedSpace Space := by
  intro h
  obtain ⟨e⟩ := fundamentalGroup (base Pseudocircle.a₀)
  exact not_subsingleton (Multiplicative ℤ) e.symm.injective.subsingleton

/-- The homology isomorphism preserves the nonzero first homology group. -/
theorem not_trivialFirst : ¬TrivialFirstHomologySpace Space := by
  intro h
  have := h.out
  exact Pseudocircle.not_trivialFirst ⟨(homology ℤ 1).injective.subsingleton⟩

/-- All integral homology groups are torsion free, as on the central copy. -/
theorem torsionFreeHomology : TorsionFreeHomologySpace Space := by
  refine ⟨fun n x k hk hx ↦ ?_⟩
  let e := LinearEquiv.ofBijective (singularHomologyMap ℤ base n).hom (homology ℤ n)
  apply e.symm.injective
  rw [map_zero]
  apply Pseudocircle.torsionFreeHomology.out n _ k hk
  rw [← map_nsmul, hx, map_zero]

end TopologyByExample.FixedPointPseudocircle
