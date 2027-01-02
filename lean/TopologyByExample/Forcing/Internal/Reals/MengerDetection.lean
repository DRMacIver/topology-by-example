/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.MengerSmallBounds
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.Sequence.Binary

/-!
# Recognizing approximations to Menger factors

A sequence `a` of subsets of ω gives a sequence of pairs of binary reals, by using
the positions `e (0, i)` and `e (1, i)` for the two coordinates. For each factor,
cover it in row `n` by all cylinders if the corresponding approximation belongs
to the factor, and by cylinders witnessing a mismatch otherwise. The small family
of selections for this cover gives a family of tests. Agreement of a point with
the approximation up to its test bound ensures that the approximation belongs
to the factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal.Mp

open TransitiveModel Cylinders

variable {M : Set ZFSet.{u}} [TransitiveModel M] {X e a b : ZFSet.{u}}

/-- Bit `i` of `x` agrees with coordinate `b` of the approximation at `n`. -/
@[expose] def AgreesAt (e a b n x i : ZFSet.{u}) : Prop :=
  apply x i = zfNat 1 ↔ apply e (ZFSet.pair b i) ∈ apply a n

/-- The real `x` is coordinate `b` of the approximation at `n`. -/
@[expose] def Realizes (e a b n x : ZFSet.{u}) : Prop :=
  ∀ i ∈ ZFSet.omega, AgreesAt e a b n x i

/-- The test `f` certifies that agreement on a long enough prefix of `x` implies
that the approximation belongs to `X`. -/
@[expose] def Detects (X e a b x f : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, (∀ i ∈ apply f n, AgreesAt e a b n x i) →
    ∃ w ∈ X, Realizes e a b n w

/-- At most ℵ₁ tests suffice to recognize approximations to all points of `X`. -/
theorem exists_detectors (hr : MillerReapingIn M) (hg : MillerGroupingIn M)
    (h : Menger M X) (hX : X ∈ powersetIn M (cantorRealsIn M))
    (he : e ∈ M) (ha : a ∈ M) (hb : b ∈ M) :
    ∃ F ∈ powersetIn M (omegaFunsIn M), SmallIn M F ∧
      ∀ x ∈ X, ∃ f ∈ F, Detects X e a b x f := by
  obtain ⟨hXM, hsub⟩ := (mem_powersetIn cantorRealsIn_mem).mp hX
  let R := fun n s ↦ (∃ w ∈ X, Realizes e a b n w) ∨ ∃ i ∈ dom s, ¬ AgreesAt e a b n s i
  let V := ZFSet.pairSep R ZFSet.omega rndBinSeqs
  have hV : V ∈ M := pairSep_mem (P := R) (by unfold R Realizes AgreesAt; zfdef)
    omega_mem rndBinSeqs_mem
  have hc : Cylinders.Covers X V := by
    intro n hn x hx
    by_cases hreal : Realizes e a b n x
    · exact ⟨∅, empty_mem_rndBinSeqs, pair_mem_pairSep.mpr
        ⟨hn, empty_mem_rndBinSeqs, .inl ⟨x, hx, hreal⟩⟩, ZFSet.empty_subset _⟩
    unfold Realizes at hreal
    push Not at hreal
    obtain ⟨i, hi, hi'⟩ := hreal
    obtain ⟨s, hs, hsx, his⟩ := exists_prefix (hsub hx) hi
    refine ⟨s, hs, pair_mem_pairSep.mpr ⟨hn, hs, .inr ⟨i, his, ?_⟩⟩, hsx⟩
    unfold AgreesAt
    rw [agree (hsub hx) hs hsx his]
    exact hi'
  obtain ⟨F, hF, hsmall, hsel⟩ := h.exists_small_bounds hr hg hX hV hc
  refine ⟨F, hF, hsmall, fun x hx ↦ ?_⟩
  obtain ⟨f, hf, hhit⟩ := hsel x hx
  refine ⟨f, hf, fun n hn hmatch ↦ ?_⟩
  obtain ⟨s, hs, hp, hsx, hsf⟩ := hhit n hn
  refine (pair_mem_pairSep.mp hp).2.2.resolve_right ?_
  rintro ⟨i, hi, hne⟩
  apply hne
  unfold AgreesAt
  rw [agree (hsub hx) hs hsx hi]
  exact hmatch i (hsf hi)

end TopologyByExample.Forcing.Internal.Mp
