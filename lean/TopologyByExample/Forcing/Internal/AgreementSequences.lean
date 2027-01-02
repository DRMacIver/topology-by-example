/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Agreement
public import TopologyByExample.Forcing.Internal.Alpha
public import TopologyByExample.Forcing.Internal.Alternatives

/-!
# Converging sets and alternatives across an extension

Agreement on countable sequences fixes every old sequence and its
subsequences. To quantify over converging subsets of the carrier
we also use agreement on its power set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Agreement

open TransitiveModel Internal

variable {M N : Set ZFSet.{u}} [TransitiveZF M] [TransitiveZF N]
  {e : Agreement M N} {X τ A : ZFSet.{u}}

theorem betaSequence (e : Agreement M N) (f : ZFSet.{u}) :
    BetaSequence N X τ f ↔ BetaSequence M X τ f := by
  rw [BetaSequence, BetaSequence, e.reals]

namespace OnSpace

variable (h : e.OnSpace X τ)
include h

theorem convergingSet (ha : A ∈ M) (x : ZFSet.{u}) :
    ConvergingSet N τ x A ↔ ConvergingSet M τ x A := by
  rw [ConvergingSet, ConvergingSet, e.countable ha, e.finite ha]
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ forall₂_congr fun U hu ↦ ?_
  rw [e.finite (sdiff_mem ha (trans h.opens.mem hu))]

theorem amalgamates {R S : ZFSet.{u} → ZFSet.{u} → Prop}
    (hrs : ∀ D ∈ M, ∀ A ∈ M, R D A ↔ S D A) :
    Amalgamates N R X τ ↔ Amalgamates M S X τ := by
  have hx := h.carrier.mem
  have hp := powersetIn_mem hx
  rw [Amalgamates, Amalgamates, h.carrier.powerset, e.naturals.functions hp]
  refine forall₂_congr fun x _ ↦ forall₂_congr fun s hs ↦ ?_
  have hm := ((mem_funsIn omega_mem hp).mp hs).1
  have ha : ∀ n ∈ ZFSet.omega, apply s n ∈ M := fun _ hn ↦ apply_mem hm (trans omega_mem hn)
  refine imp_congr (forall₂_congr fun n hn ↦ h.convergingSet (ha n hn) x) ?_
  refine exists_congr fun A ↦ and_congr_right fun hA ↦ and_congr_right fun _ ↦ ?_
  have hA' := trans hp hA
  exact and_congr (h.convergingSet hA' x) (forall₂_congr fun n hn ↦ hrs _ (ha n hn) _ hA')

theorem alphaOne : AlphaOne N X τ ↔ AlphaOne M X τ :=
  h.amalgamates fun _ hd _ ha ↦ e.finite (sdiff_mem hd ha)

theorem alphaTwo : AlphaTwo N X τ ↔ AlphaTwo M X τ :=
  h.amalgamates fun _ hd _ ha ↦ not_congr (e.finite (inter_mem hd ha))

theorem piCharacter (x : ZFSet.{u}) :
    CountablePiCharacter N τ x ↔ CountablePiCharacter M τ x := by
  rw [CountablePiCharacter, CountablePiCharacter, h.opens.powerset]
  refine exists_congr fun _ ↦ and_congr_right fun hb ↦ ?_
  rw [e.countable (h.opens.part hb).mem]

theorem nontrivial : NontrivialSequence N X τ ↔ NontrivialSequence M X τ := by
  rw [NontrivialSequence, NontrivialSequence, e.naturals.functions h.carrier.mem]

end OnSpace

end TopologyByExample.Forcing.Agreement
