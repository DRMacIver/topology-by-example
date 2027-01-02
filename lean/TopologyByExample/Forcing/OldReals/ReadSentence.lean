/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OldReals.ReadPrinciple
import TopologyByExample.Forcing.OldReals.ReadCodes
import TopologyByExample.Forcing.OldReals.ReadFormula
import all TopologyByExample.Forcing.OldReals.GroundFamily
import all TopologyByExample.Forcing.OldReals.OldSentence

/-!
# A sentence for the reading principle

The formulas for passing, common length and agreement with a prefix need only
be correct on codes for reals and numbers. The quantifiers in the reading clause
range over the family, the internal powerset of ω and ω itself.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

namespace TopologyByExample.Forcing.OldReals

open TransitiveModel TreePoset PartitionTight ReadingCode

/-- Translate an existential quantifier over the internal family into one
over the sets of numbers it represents. -/
private theorem ex_reals {D : ZFSet.{0}} (hd : ∀ s ∈ D, s ⊆ ZFSet.omega)
    {P : ZFSet.{0} → Prop} : (∃ s ∈ D, P s) ↔ ∃ S ∈ reals D, P (natSet S) := by
  refine ⟨?_, fun ⟨S, hs, h⟩ ↦ ⟨_, hs, h⟩⟩
  rintro ⟨s, hs, h⟩
  obtain ⟨S, rfl⟩ := exists_natSet (hd s hs)
  exact ⟨S, hs, h⟩

/-- The reading clause in terms of the three arithmetic tests. -/
private def ReadsBy (P L H : ZFSet.{0} → ZFSet.{0} → ZFSet.{0} → Prop)
    (D E : ZFSet.{0}) : Prop :=
  ∀ X ∈ E, ∃ Z ∈ E, (∀ A ∈ D, P A Z (zfNat 0)) ∧
    ∃ B ∈ D, ∀ i ∈ ZFSet.omega, L B Z i ∧ (i ∈ X ↔ H B Z i)

/-- A single closed sentence defines the reading principle in all transitive models. -/
public theorem ReadableIn.hasSentence : HasSentence.{0} ReadableIn := by
  obtain ⟨P, hP, hp⟩ := uniform_of_par par_pass.{0}
  obtain ⟨L, hL, hl⟩ := uniform_of_par par_level.{0}
  obtain ⟨H, hH, hh⟩ := uniform_of_par par_hit.{0}
  have hr : Uniform.{0} fun _ _ ρ ↦ ReadsBy P L H (ρ 0) (ρ 1) := by
    unfold ReadsBy
    uform_auto [hP, hL, hH]
  have hu : Uniform.{0} fun V _ _ ↦
      ∃ D ∈ V, D ⊆ powersetIn V ZFSet.omega ∧ ArithmeticFamily D ∧
        (∀ g ∈ omegaFunsIn V, ∃ f ∈ omegaFunsIn V, CodesGraph D f ∧ EventuallyLe g f) ∧
        ReadsBy P L H D (powersetIn V ZFSet.omega) := by
    uform_auto [uniform_arithmeticFamily, uniform_codesGraph, hr]
  refine HasSentence.of_uniform (hu.of_iff fun V _ _ _ ↦ ?_)
  unfold ReadableIn
  refine exists_congr fun D ↦ and_congr_right fun _ ↦ and_congr_right fun hsub ↦
    and_congr_right fun ha ↦ and_congr Iff.rfl ?_
  have hv : ∀ s ∈ powersetIn V ZFSet.omega, s ⊆ ZFSet.omega :=
    fun _ hs ↦ ((mem_powersetIn omega_mem).mp hs).2
  have hd : ∀ s ∈ D, s ⊆ ZFSet.omega := fun s hs ↦ hv s (hsub hs)
  have he : reals (powersetIn V ZFSet.omega) = reals V := Set.ext fun S ↦
    (mem_powersetIn omega_mem).trans (and_iff_left (natSet_subset S))
  simp only [ReadsBy, all_reals hv, ex_reals hv, all_reals hd, ex_reals hd, forall_mem_omega,
    hp, hl, hh, zfNat_mem_natSet, he, reads_iff ((arithmeticFamily_iff hd).mp ha)]

end TopologyByExample.Forcing.OldReals
