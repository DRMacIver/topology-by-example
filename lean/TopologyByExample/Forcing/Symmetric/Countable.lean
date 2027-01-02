/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Names
public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Cardinals.Unions
public import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Countable supports

Countability here is computed by the ground model. A countable family of
supported names in the ground has a common support when the support
basis is closed under countable unions. We choose supports in the ground
and make no choice assumption about the resulting symmetric extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Symmetric

open TransitiveModel PosetAutomorphism

section

variable {M : Set ZFSet.{u}} [TransitiveZF M] {P : ForcingPoset M}
  {family : ZFSet.{u}}

/-- Allow supports which are countable in the ground. -/
abbrev SupportBasis.countable (P : ForcingPoset M) (h : family ∈ M) :=
  SupportBasis.ofBound P h (.countable M)

/-- Closure under unions of ground families injecting into the index set. -/
def SupportBasis.ClosedAt (B : SupportBasis P family) (I : ZFSet.{u}) : Prop :=
  ∀ ⦃F⦄, F ∈ M → F ⊆ B.sets → HasInjectionIn M F I → ZFSet.sUnion F ∈ B.sets

theorem SupportBasis.ClosedAt.mono {B : SupportBasis P family} {I J : ZFSet.{u}}
    (h : B.ClosedAt J) (hi : I ∈ M) (hj : J ∈ M) (hle : HasInjectionIn M I J) :
    B.ClosedAt I :=
  fun _ hf hs hc ↦ h hf hs (hasInjectionIn_trans hf hi hj hc hle)

/-- Closure under unions indexed by a ground-countable set of supports. -/
abbrev SupportBasis.SigmaClosed (B : SupportBasis P family) := B.ClosedAt ZFSet.omega

end

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M}
  {family : ZFSet.{u}}

theorem SupportBasis.countable_sigmaClosed (P : ForcingPoset M) (h : family ∈ M) :
    (SupportBasis.countable P h).SigmaClosed := by
  intro F hf hs hc
  refine (mem_cntSubsetsIn h).mpr ⟨sUnion_mem hf, fun t ht ↦ ?_,
    isCountableIn_sUnion_of_isCountableIn hf hc fun _ ha ↦
      ((mem_cntSubsetsIn h).mp (hs ha)).2.2⟩
  obtain ⟨a, ha, ht⟩ := ZFSet.mem_sUnion.mp ht
  exact ((mem_cntSubsetsIn h).mp (hs ha)).2.1 ht

theorem System.common_support {S : System P} {I B : ZFSet.{u}} (hc : S.basis.ClosedAt I)
    (hi : I ∈ M) (hb : B ∈ M) (hcnt : HasInjectionIn M B I)
    (hs : ∀ x ∈ B, S.Supported x) : ∃ a ∈ S.basis.sets, ∀ x ∈ B, S.Supports a x := by
  obtain ⟨f, hf, hfn, hs⟩ := exists_selector_of_definable hb S.basis.mem
    (P := fun x a ↦ S.Supports a x) (by zfdef [S.definable_supports]) hs
  have h := hasInjectionIn_trans (ran_mem hf) hb hi (hasInjectionIn_ran_of_func hb hf hfn) hcnt
  refine ⟨ZFSet.sUnion (ran f), hc (ran_mem hf) (fun a ha ↦ ?_) h,
    fun x hx π hp hfix ↦ hs x hx π hp (hfix.mono fun t ht ↦ ?_)⟩
  · obtain ⟨_, h⟩ := mem_ran.mp ha
    exact (ZFSet.pair_mem_prod.mp (hfn.1 h)).2
  exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨x,
    pair_apply_mem (isFunction_of_isFunc hfn) (dom_eq_of_isFunc hfn ▸ hx)⟩, ht⟩

end TopologyByExample.Forcing.Symmetric
