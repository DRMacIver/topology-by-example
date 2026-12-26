/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Souslin
import TopologyByExample.Forcing.Capture.Frame.Patterns.Chain
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Layer032
import TopologyByExample.Forcing.Examples.SigmaCentredPart1
import TopologyByExample.Forcing.Examples.NSVGammaNDefs

/-!
# Initial models and the cardinal bounds after preparation

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {C : Plan V}
variable {i j k f p q r A B T E X Y F Z d e w y z t a b : ZFSet.{u}}

open CapturePatterns CaptureEvents
open TreePoset (ctbl ctbl_mem mem_ctbl)

open CaptureStart

/-- The original model, vertices and generic preparation giving the plan. -/
structure Source where
  /-- Ground countable transitive model. -/
  ground : CTM.{u}
  /-- Set of vertices from the ground setup. -/
  X : ZFSet.{u}
  setup : Setup ground.carrier X
  tree : ExistsBinarySouslinTreeIn ground.carrier
  /-- Generic filter for the preparation forcing. -/
  G : Set ZFSet.{u}
  generic : IsGeneric (prep (aleph2In_mem (M := ground.carrier))) G

namespace Source

variable (s : Source.{u})

/-- The model in which the scheduled iteration is constructed. -/
abbrev middle : CTM.{u} := s.ground.extend _ s.generic

/-- The plan using the patterns obtained by the preparation. -/
abbrev base : Plan s.middle.carrier := plan s.generic isOrdinal_aleph2In

/-- All the trace data survive the preparation. -/
theorem prepared : Setup s.middle.carrier s.X := s.setup.prepared s.generic

/-- The length is still the second uncountable ordinal after the preparation. -/
theorem length : s.base.κ = aleph2In s.middle.carrier :=
  (aleph2CC_and_countablyClosed_preserves_alephNat s.ground _ (prep_closed aleph2In_mem)
    (prep_cc s.setup.ch aleph2In_mem) s.generic 2).symm

/-- The full pattern order has the countable chain condition. -/
theorem ccc : HasCCC s.middle.carrier (s.base.sys.poset s.base.sys.coords) :=
  poset_ccc s.generic s.base.sys.coords

/-- The original tree survives the scheduled iteration. -/
theorem souslin {H : Set ZFSet.{u}} (I : s.base.Iter f s.base.κ) (hH : IsGeneric I.poset H) :
    ExistsBinarySouslinTreeIn (s.middle.extend _ hH).carrier :=
  I.exists_souslin s.tree hH

/-- A small power of the first uncountable cardinal is preserved by the preparation. -/
theorem small (h : HasInjectionIn s.ground.carrier
    (powersetIn s.ground.carrier (aleph1In s.ground.carrier)) (aleph2In s.ground.carrier)) :
    HasInjectionIn s.middle.carrier (powersetIn s.middle.carrier (aleph1In s.middle.carrier))
      (aleph2In s.middle.carrier) := by
  rw [← s.length, (prep_fixed s.generic).aleph1]
  exact aleph2CC_powerset_aleph1_bound s.ground _ (prep_cc s.setup.ch aleph2In_mem) s.generic
    aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
    (size_prep 1 s.setup.ch aleph2In_mem (hasInjectionIn_of_subset aleph2In_mem fun _ h ↦ h))
    (hasInjectionIn_funsIn_aleph1_aleph2_of_pow1To2 h)

/-- A large power survives by preservation of the third uncountable cardinal. -/
theorem large (h : HasInjectionIn s.ground.carrier (alephNatIn s.ground.carrier 3)
    (powersetIn s.ground.carrier (aleph1In s.ground.carrier))) :
    HasInjectionIn s.middle.carrier (alephNatIn s.middle.carrier 3)
      (powersetIn s.middle.carrier (aleph1In s.middle.carrier)) := by
  have ht := prep_fixed s.generic
  have he : alephNatIn s.middle.carrier 3 = alephNatIn s.ground.carrier 3 :=
    aleph2CC_and_countablyClosed_preserves_alephNat s.ground _ (prep_closed aleph2In_mem)
      (prep_cc s.setup.ch aleph2In_mem) s.generic 3
  rw [he, ht.aleph1]
  obtain ⟨f, hf, hi⟩ := h
  refine hasInjectionIn_trans (ht.sub (alephNatIn_mem 3)) (ht.sub (powersetIn_mem aleph1In_mem))
    (powersetIn_mem (ht.sub aleph1In_mem)) ⟨f, ht.sub hf, hi⟩
    (hasInjectionIn_of_subset (ht.sub (powersetIn_mem aleph1In_mem)) ?_)
  intro Y hy
  obtain ⟨hy, hs⟩ := (mem_powersetIn aleph1In_mem).mp hy
  exact (mem_powersetIn (ht.sub aleph1In_mem)).mpr ⟨ht.sub hy, hs⟩

/-- Every model of diamond is the ground of some source. -/
theorem exists_ground {M : CTM.{u}} (hd : DiamondIn M.carrier) :
    ∃ s : Source.{u}, s.ground = M := by
  obtain ⟨X, hx⟩ := exists_setup hd
  obtain ⟨G, hG, -⟩ := exists_generic M (prep (aleph2In_mem (M := M.carrier)))
    (ForcingPoset.one_mem_P _)
  exact ⟨⟨M, X, hx, diamondIn_implies_existsBinarySouslinTreeIn hd, G, hG⟩, rfl⟩

end Source

end Plan

end TopologyByExample.Forcing.CaptureIteration
