/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteHitting.Iteration
public import TopologyByExample.Forcing.ConvergenceModels.OmegaHitting
import TopologyByExample.Forcing.Cardinals.AlephOneBounds

/-!
# Transferring a hitting family to the final model

Suppose a family of early reals catches every sequence of infinite sets
in the early model. A member of the family passes any given countable
initial segment of the enumeration there. If the tests persist, the
family catches all the later sequences as well. The family itself need
not belong to the early model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.FiniteHitting

open Forcing Forcing.TransitiveModel

open Forcing.RowHitting Forcing.ProperPreservation IndependentSplitting

variable {U V : Set ZFSet.{u}} [TransitiveModel U] [TransitiveModel V]
  {R F K η : ZFSet.{u}}

/-- A family catching all ground sequences contains a real passing any
specified countable initial segment of a ground enumeration. -/
theorem exists_passing (h : CatchesRows U ZFSet.omega tailRows K)
    (hF : F ∈ U) (hf : ZFSet.IsFunc (aleph1In U) R F) (hη : η ∈ aleph1In U) :
    ∃ X ∈ K, Passes F η X := by
  have hs := isOrdinal_aleph1In.isTransitive _ hη
  have hu := trans aleph1In_mem hη
  have hr := restrict_mem hF hu
  have hc := isCountableIn_ran hu (isCountableIn_of_mem_aleph1In hη) hr
    (isFunc_restrict_of_subset hf hs)
  obtain ⟨X, hX, hit⟩ := h.countable tailRows_mem nonemptyRows_tailRows (ran_mem hr) hc
  refine ⟨X, hX, fun ξ hξ hi ↦ hit _ ?_ (meetsSet_tailRows.mpr hi)⟩
  have hd : ξ ∈ dom F := (dom_eq_of_isFunc hf).symm ▸ hs hξ
  exact mem_ran.mpr ⟨ξ, pair_mem_restrict.mpr
    ⟨pair_apply_mem (isFunction_of_isFunc hf) hd, hξ⟩⟩

/-- If the ground tests still suffice, a family of ground reals catching
all ground sequences catches every sequence. -/
theorem catches_of_tested (h : CatchesRows U ZFSet.omega tailRows K)
    (hF : F ∈ U) (hf : ZFSet.IsFunc (aleph1In U) R F)
    (h1 : aleph1In V = aleph1In U) (hs : K ⊆ R) (ht : Tested V R F) :
    CatchesRows V ZFSet.omega tailRows K := by
  intro D hD hd
  obtain ⟨η, hη, hb⟩ := ht.uniform omega_mem isCountableIn_omega
    (W := natSection D) (by unfold natSection sectionIn; zfdef)
  obtain ⟨X, hX, hP⟩ := exists_passing h hF hf (h1 ▸ hη)
  refine ⟨X, hX, fun n hn ↦ ?_⟩
  have hi : IsInfiniteSubOmega (natSection D n) := by
    refine ⟨ZFSet.sep_subset, fun m hm ↦ ?_⟩
    obtain ⟨i, hi, hmi, hni⟩ := hd n hn m hm
    exact ⟨i, mem_natSection.mpr ⟨hi, hni⟩, (mem_tailRows.mp hmi).2.2⟩
  obtain ⟨i, hi, hiX⟩ := hb n hn hi X (hs hX) hP
  obtain ⟨hi, hni⟩ := mem_natSection.mp hi
  exact ⟨i, hi, hni, hiX⟩

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {α : ZFSet.{u}}
  (hG : IsGeneric (B.poset B.index_top) G)

/-- A family of reals from an early CH stage catching all sequences there
is a small `ω`-hitting family at the end of the iteration. -/
theorem small_of_early (ht : StepTests hG) (hα : B.Index α) (hCH : CHIn (St hG hα))
    (hK : K ∈ St hG B.index_top) (hs : K ⊆ powersetIn (St hG hα) ZFSet.omega)
    (hk : CatchesRows (St hG hα) ZFSet.omega tailRows K) :
    HasInjectionIn (St hG B.index_top) K (aleph1In (St hG B.index_top)) ∧
      OmegaHittingIn (St hG B.index_top) K := by
  have h1 := (aleph1_st hG B.index_top).trans (aleph1_st hG hα).symm
  have hsub := st_mono hG B.index_top hα (B.index_subset hα)
  have hR := powersetIn_mem (M := St hG hα) omega_mem
  constructor
  · obtain ⟨f, hf, hi⟩ := hCH
    rw [h1]
    exact hasInjectionIn_trans hK (hsub hR) (hsub aleph1In_mem)
      (hasInjectionIn_of_subset hK hs) ⟨f, hsub hf, hi⟩
  · obtain ⟨F, hF, hf⟩ := chIn_iff_hasSurjectionIn.mp hCH
    have h := tested_of_surjection hR hF hf fun _ hA hi ↦
      (mem_powersetIn omega_mem).mpr ⟨hA, hi.1⟩
    exact omegaHittingIn_iff_catchesRows.mpr (catches_of_tested hk hF hf.1 h1 hs
      (tested_stages hG ht hα h B.index_top (B.index_subset hα)))

end TopologyByExample.FiniteHitting
