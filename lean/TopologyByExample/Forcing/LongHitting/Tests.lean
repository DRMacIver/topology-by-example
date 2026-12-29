/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.FiniteHitting.Chain
public import TopologyByExample.Forcing.FiniteHitting.Step
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Cardinals.Unions

/-!
# Countable tests without an enumeration by ω₁

Fix a set `R` of old reals. A countable family of those reals tests an infinite set `A` if
each old real meeting the infinite members of the family meets `A`. We take countable unions
of tests. This works regardless of the size of `R`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.LongHitting

open Forcing Forcing.TransitiveModel

open IndependentSplitting Forcing.ProperPreservation Forcing.RowHitting

/-- An old set passing the tests in `T` meets `A`. -/
def Tests (R T A : ZFSet.{u}) : Prop :=
  ∀ B ∈ R, (∀ X ∈ T, IsInfiniteSubOmega X → ∃ i ∈ X, i ∈ B) → ∃ i ∈ A, i ∈ B

/-- Every infinite subset of `ω` in `V` has countably many tests in `R`. -/
structure Tested (V : Set ZFSet.{u}) [TransitiveModel V] (R : ZFSet.{u}) : Prop where
  reals : R ∈ V
  test : ∀ A ∈ V, IsInfiniteSubOmega A → ∃ T ∈ cntSubsetsIn V R, Tests R T A

variable {U V : Set ZFSet.{u}} [TransitiveModel U] [TransitiveModel V]
  {R T A I : ZFSet.{u}}

/-- In the original model use the set itself. -/
theorem self_tested (V : Set ZFSet.{u}) [TransitiveModel V] :
    Tested V (powersetIn V ZFSet.omega) := by
  have hr := powersetIn_mem (M := V) omega_mem
  refine ⟨hr, fun X hX hi ↦ ⟨{X}, (mem_cntSubsetsIn hr).mpr ⟨singleton_mem hX,
    fun Y hY ↦ ?_, isCountableIn_singleton hX⟩, fun B _ h ↦ h X (ZFSet.mem_singleton.mpr rfl) hi⟩⟩
  rw [ZFSet.mem_singleton.mp hY]
  exact (mem_powersetIn omega_mem).mpr ⟨hX, hi.1⟩

/-- A countable test family remains countable in extensions. -/
theorem extend_tests (hs : U ⊆ V) (hR : R ∈ U) (hT : T ∈ cntSubsetsIn U R) :
    T ∈ cntSubsetsIn V R := by
  obtain ⟨ht, htr, f, hf, hi⟩ := (mem_cntSubsetsIn hR).mp hT
  exact (mem_cntSubsetsIn (hs hR)).mpr ⟨hs ht, htr, f, hs hf, hi⟩

/-- Combine previously chosen tests of countably many sets. -/
theorem combine (hR : R ∈ V) (hI : I ∈ V) (hc : IsCountableIn V I)
    {W : ZFSet.{u} → ZFSet.{u}} (hW : DefTerm V (fun ρ ↦ W (ρ 0)))
    (h : ∀ a ∈ I, IsInfiniteSubOmega (W a) → ∃ T ∈ cntSubsetsIn V R, Tests R T (W a)) :
    ∃ T ∈ cntSubsetsIn V R, ∀ a ∈ I, IsInfiniteSubOmega (W a) → Tests R T (W a) := by
  let P (a T) := IsInfiniteSubOmega (W a) → Tests R T (W a)
  have hd : Definable2 V P := by
    unfold P Tests IsInfiniteSubOmega
    zfdef [hW, hW.shift]
  have he : ∀ a ∈ I, ∃ T ∈ cntSubsetsIn V R, P a T := by
    intro a ha
    by_cases hi : IsInfiniteSubOmega (W a)
    · obtain ⟨T, ht, hT⟩ := h a ha hi
      exact ⟨T, ht, fun _ ↦ hT⟩
    · exact ⟨∅, (mem_cntSubsetsIn hR).mpr
        ⟨empty_mem _, ZFSet.empty_subset _, isCountableIn_empty⟩, fun h' ↦ (hi h').elim⟩
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable hI (cntSubsetsIn_mem hR) hd he
  have hr {T} (ht : T ∈ ran f) : T ∈ V ∧ T ⊆ R ∧ IsCountableIn V T := by
    obtain ⟨a, ha⟩ := mem_ran.mp ht
    exact (mem_cntSubsetsIn hR).mp (ZFSet.pair_mem_prod.mp (hff.1 ha)).2
  refine ⟨_, (mem_cntSubsetsIn hR).mpr ⟨sUnion_mem (ran_mem hf), fun X hX ↦ ?_,
    isCountableIn_sUnion_of_isCountableIn (ran_mem hf) (isCountableIn_ran hI hc hf hff)
      (fun _ h ↦ (hr h).2.2)⟩, fun a ha hi B hb hB ↦ ?_⟩
  · obtain ⟨T, ht, hXT⟩ := ZFSet.mem_sUnion.mp hX
    exact (hr ht).2.1 hXT
  obtain ⟨T, ht, -⟩ := hff.2 a ha
  rw [← apply_eq_of_mem (isFunction_of_isFunc hff) ht] at ht
  exact hfs a ha hi B hb fun X hX ↦ hB X
    (ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, ht⟩, hX⟩)

/-- A definable countable family admits one common test. -/
theorem Tested.uniform (h : Tested V R) (hI : I ∈ V) (hc : IsCountableIn V I)
    {W : ZFSet.{u} → ZFSet.{u}} (hW : DefTerm V (fun ρ ↦ W (ρ 0))) :
    ∃ T ∈ cntSubsetsIn V R, ∀ a ∈ I, IsInfiniteSubOmega (W a) → Tests R T (W a) :=
  combine h.reals hI hc hW fun a ha ↦ h.test _ (hW.mem (fun _ ↦ a) (fun _ ↦ trans hI ha))

/-- Countable tests compose at a successor step. -/
theorem Tested.step {H : Set ZFSet.{u}} {Q : ForcingPoset U} (h : Tested U R)
    (he : IsGenExt U V Q.P Q.le H) (hq : HasTests U Q tailRows ∅) : Tested V R := by
  refine ⟨he.subset_model h.reals, fun A hA hi ↦ ?_⟩
  obtain ⟨I, hI, hc, T, hT, hu⟩ := FiniteHitting.one_step_tests he hq hA hi
  obtain ⟨S, hs, hb⟩ := h.uniform hI hc (W := natSection T) (by unfold natSection sectionIn; zfdef)
  exact ⟨S, extend_tests he.subset_model h.reals hs, fun B hB hP ↦
    hu _ (trans h.reals hB) fun a ha hm ↦ hb a ha hm B hB hP⟩

/-- A decreasing chain of infinite approximations admits one common test. -/
theorem tests_chain (hR : R ∈ V) (hI : I ∈ V)
    {W : ZFSet.{u} → ZFSet.{u}} (hW : DefTerm V (fun ρ ↦ W (ρ 0)))
    (hw : ∀ a ∈ I, IsInfiniteSubOmega (W a))
    (hc : ∀ a ∈ I, ∀ b ∈ I, W a ⊆ W b ∨ W b ⊆ W a)
    (h : ∀ a ∈ I, ∃ T ∈ cntSubsetsIn V R, Tests R T (W a)) :
    ∃ T ∈ cntSubsetsIn V R, ∀ a ∈ I, Tests R T (W a) := by
  obtain ⟨J, hJ, hj, hs, hmin⟩ := FiniteHitting.countable_coinitial hI hW
    (fun a ha ↦ (hw a ha).1) hc
  obtain ⟨T, ht, hT⟩ := combine hR hJ hj hW fun a ha _ ↦ h a (hs ha)
  refine ⟨T, ht, fun a ha B hB hP ↦ ?_⟩
  obtain ⟨b, hb, hba⟩ := hmin a ha
  obtain ⟨i, hi, hiB⟩ := hT b hb (hw b (hs hb)) B hB hP
  exact ⟨i, hba hi, hiB⟩

end TopologyByExample.LongHitting
