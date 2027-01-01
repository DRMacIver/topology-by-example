/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Definability.Operations
import TopologyByExample.Forcing.Cardinals.SplittingTower
import TopologyByExample.Forcing.Cardinals.UnderCH
import TopologyByExample.Forcing.Cohen.SplittingNumber
import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
public import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.PPoint.Chain
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Dense families of infinite sets of natural numbers

A family of infinite sets of natural numbers is dense if every infinite set contains a member of
it. If in a transitive model there is no tower of length `ω₁`, then for `ℵ₁` dense families
there is one infinite set which is almost contained in a member of each of them.

The recursion is adapted from the proof of
`splittingNumberEqAleph1In_implies_towerNumberEqAleph1In`, written by Gemini (Google's AI model)
under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- **If no tower has length `ω₁`, then `ℵ₁` dense families of infinite sets have a common
almost lower bound.** The members of the family with index `i` are the sets `a` with
`(i, a) ∈ Z`. -/
theorem exists_almostSubset_of_dense (ht : ¬ TowerNumberEqAleph1In M) {I Z : ZFSet.{u}}
    (hI : I ∈ M) (hI1 : HasInjectionIn M I (aleph1In M)) (hZ : Z ∈ M)
    (hd : ∀ i ∈ I, ∀ X ∈ powersetIn M ZFSet.omega.{u}, IsInfiniteSubOmega X →
      ∃ a ∈ powersetIn M ZFSet.omega.{u}, IsInfiniteSubOmega a ∧ a ⊆ X ∧ ZFSet.pair i a ∈ Z) :
    ∃ S ∈ powersetIn M ZFSet.omega.{u}, IsInfiniteSubOmega S ∧
      ∀ i ∈ I, ∃ a ∈ powersetIn M ZFSet.omega.{u}, ZFSet.pair i a ∈ Z ∧ AlmostSubset S a := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have ho := isOrdinal_aleph1In (M := M)
  let R := powersetIn M ZFSet.omega.{u}
  have hR : R ∈ M := powersetIn_mem hω
  have hωR : ZFSet.omega ∈ R := (mem_powersetIn hω).mpr ⟨hω, fun _ h ↦ h⟩
  have hωi : IsInfiniteSubOmega ZFSet.omega.{u} :=
    ⟨fun _ h ↦ h, fun N hN ↦ ⟨insert N N, ZFSet.omega_succ hN, ZFSet.mem_insert _ _⟩⟩
  by_cases hne : ∃ d, d ∈ I
  swap
  · exact ⟨_, hωR, hωi, fun d hd ↦ (hne ⟨d, hd⟩).elim⟩
  obtain ⟨d₀, hd₀⟩ := hne
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hI h1 hd₀ hI1
  have hinf := definable1_infiniteSubOmega (M := M)
  have halm := definable2_almostSubset (M := M)
  obtain ⟨T, hT, hstep⟩ := exists_ord_seq_of_step
    (Step := fun α r y ↦ IsInfiniteSubOmega y ∧ (∃ i ∈ I, ZFSet.pair α i ∈ e ∧
      ∃ a ∈ R, ZFSet.pair i a ∈ Z ∧ y ⊆ a) ∧
      ∀ β ∈ α, ∀ a ∈ R, ZFSet.pair β a ∈ r → AlmostSubset y a ∧ ¬ AlmostSubset a y)
    h1 ho hR hωR (by zfdef [hinf, halm]) fun α hα r hr hrf hprev ↦ by
      have hαo := ho.mem hα
      have hpair {β : ZFSet.{u}} (hβ : β ∈ α) : ZFSet.pair β (apply r β) ∈ r :=
        pair_apply_mem (isFunction_of_isFunc hrf) ((dom_eq_of_isFunc hrf).symm ▸ hβ)
      obtain ⟨X, hX, hXi, hXr⟩ : ∃ X ∈ R, IsInfiniteSubOmega X ∧
          ∀ β ∈ α, AlmostSubset X (apply r β) := by
        by_contra! hno
        refine not_isCountableIn_of_isTowerIn (trans h1 hα) hr ⟨hαo, hrf,
          fun β hβ ↦ (hprev β hβ).1, fun γ hγ β hβ hγβ ↦ (hprev β hβ).2.2 γ hγβ _
            (apply_mem_codomain hrf hγ) (mem_restrict.mpr ⟨hpair hγ, γ, hγβ, _, rfl⟩), hno⟩
          (isCountableIn_of_mem_aleph1In hα)
      have hXM := trans hR hX
      have hed := apply_mem_codomain hef hα
      obtain ⟨a, ha, hai, haX, haZ⟩ := hd _ hed X hX hXi
      obtain ⟨Y, hY, hYs, hYi, hYd⟩ := exists_split_of_isInfiniteSubOmega (trans hR ha) hai
      have hYX : Y ⊆ X := fun i hi ↦ haX (hYs hi)
      refine ⟨Y, hY, hYi, ⟨_, hed, pair_apply_mem (isFunction_of_isFunc hef)
        ((dom_eq_of_isFunc hef).symm ▸ hα), a, ha, haZ, hYs⟩,
        fun β hβ c _ hc ↦ ?_⟩
      obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hrf) hc
      refine ⟨(AlmostSubset.of_subset hYX).trans (hXr β hβ) hYi.1, fun h ↦ ?_⟩
      obtain ⟨N, hN, hNY⟩ := (hXr β hβ).trans h hXi.1
      obtain ⟨i, hi, hNi⟩ := hYd.2 N hN
      obtain ⟨hiX, hiY⟩ := ZFSet.mem_sdiff.mp hi
      exact hiY (hNY i (haX hiX) hNi)
  obtain ⟨hTM, hTf⟩ := (mem_funsIn h1 hR).mp hT
  have hpair {β : ZFSet.{u}} (hβ : β ∈ aleph1In M) : ZFSet.pair β (apply T β) ∈ T :=
    pair_apply_mem (isFunction_of_isFunc hTf) ((dom_eq_of_isFunc hTf).symm ▸ hβ)
  obtain ⟨S, hS, hSi, hST⟩ : ∃ S ∈ R, IsInfiniteSubOmega S ∧
      ∀ α ∈ aleph1In M, AlmostSubset S (apply T α) := by
    by_contra! hno
    exact ht ⟨T, hTM, ho, hTf, fun α hα ↦ (hstep α hα).1, fun α hα β hβ hαβ ↦
      (hstep β hβ).2.2 α hαβ _ (apply_mem_codomain hTf hα)
        (mem_restrict.mpr ⟨hpair hα, α, hαβ, _, rfl⟩), hno⟩
  refine ⟨S, hS, hSi, fun d hd ↦ ?_⟩
  obtain ⟨α, hα, hαd⟩ := hes d hd
  obtain ⟨-, ⟨d', -, hd', a, ha, haZ, hTa⟩, -⟩ := hstep α hα
  obtain rfl := (isFunction_of_isFunc hef).2 α d d' hαd hd'
  exact ⟨a, ha, haZ, (hST α hα).trans (.of_subset hTa) hSi.1⟩

end TopologyByExample.Forcing
