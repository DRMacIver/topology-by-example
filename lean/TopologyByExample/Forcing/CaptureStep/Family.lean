/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureLists.Pure
public import TopologyByExample.Forcing.CaptureBorel.Segments

/-!
# Collecting families of open names

For each possible letter, the relevant event is specified by an
internal open code. Uniform definability of the columns suffices
to collect all these codes into a single word name.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStep

open TransitiveModel CaptureTraces CaptureFrame CaptureBorel CaptureLists
open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureSucc
open PartitionForcing
open Capture.Trace (Alphabet Budget)
open CaptureVertices (def_app app_mem graph)

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
  {X Y H S A B U Z L E D F T m n p q r z t x y a b i j k l s u v w d f : ZFSet.{u}}
  {G K W : Set ZFSet.{u}} {I : C.Iter f i} {J : C.Iter f (insert j j)} {c : ℕ → ℕ}

/-- Pack a family of open event codes into a function on the alphabet. -/
theorem pack {P : ForcingPoset M.carrier} {g : ZFSet.{u} → ZFSet.{u}}
    (hH : H ∈ M.carrier) (hT : T ∈ M.carrier) (hg : ∀ a ∈ H, Code P T (g a))
    (hd : Definable3 M.carrier fun a p t ↦ At (g a) p t) :
    ∃ D ∈ M.carrier, ∀ a ∈ H, apply D a = g a := by
  have hp := P.P_mem
  let R a p t := At (g a) p t
  have hR : Definable3 M.carrier R := hd
  have hr : Definable2 M.carrier fun a B ↦ ∀ p ∈ P.P, ∀ t ∈ T, ZFSet.pair p t ∈ B ↔ R a p t := by
    zfdef [hR]
  have hv := prod_mem hp hT
  obtain ⟨D, hd, hfunc, hh⟩ := exists_selector_of_definable hH (powersetIn_mem hv) hr
    fun a ha ↦ ⟨g a, (mem_powersetIn hv).mpr ⟨(hg _ ha).mem, (hg _ ha).sub⟩, fun _ _ _ _ ↦ Iff.rfl⟩
  refine ⟨D, hd, fun a ha ↦ ZFSet.ext fun z ↦ ?_⟩
  have hs := ((mem_powersetIn hv).mp (apply_mem_codomain hfunc ha)).2
  constructor
  · intro hz
    obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
    exact (hh _ ha _ hp _ ht).mp hz
  intro hz
  obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp ((hg _ ha).sub hz)
  exact (hh _ ha _ hp _ ht).mpr hz

end TopologyByExample.Forcing.CaptureStep
