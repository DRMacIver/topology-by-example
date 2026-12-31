/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Choose
public import TopologyByExample.Forcing.MarkedTree.Stages
public import TopologyByExample.Forcing.SequentialModels.GuessedRelations
import TopologyByExample.Forcing.CompactPoints.Third
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.Preservation.Aleph2CC

/-!
# Reading a guessed relation at a reflecting stage

The chain condition, preservation of the first uncountable ordinal and
the continuum bounds allow the usual guessing argument. It suffices to
use the order at the limit itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree

open TransitiveModel

open ProperIteration StageReflect NamedOrder FarRelationRows MillerReflect SymmetricSystems

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  {T : ZFSet.{u}}

theorem small_size (hGCH : GCHIn M.carrier) (P : ForcingPoset M.carrier)
    (hp : P.P ⊆ PartitionForcing.Small M.carrier) :
    HasInjectionIn M.carrier P.P (aleph2In M.carrier) :=
  hasInjectionIn_trans P.P_mem PartitionForcing.small_mem aleph2In_mem
    (hasInjectionIn_of_subset P.P_mem hp) (PartitionForcing.small_card hGCH)

theorem Bounds.guessing (hS : Bounds S) (hGCH : GCHIn M.carrier)
    (hs : (full S).P ⊆ PartitionForcing.Small M.carrier) : GuessingBounds S where
  cc := hS.cc
  preserves _ hG := hS.preserves hG
  small := fun {_} hG {_} hα ↦ by
    obtain ⟨f, hf, hi⟩ := hS.ch hα (generic_upTo hG hα)
    refine ⟨f, stage_subset hG hα hf, ?_⟩
    rw [hS.preserves hG, ← hS.stage hα (generic_upTo hG hα)]
    exact hi
  continuum hG := by
    have h1 := hS.preserves hG
    have he : aleph2In (finalModel hG).carrier = aleph2In M.carrier :=
      aleph2CC_preserves_alephNat M _ hS.cc hG h1 2
    rw [← he]
    exact (cardinal_upper_bounds_of_preserves M (full S) hGCH hS.cc
      (small_size hGCH _ hs) hG h1).2.1

namespace Ideal

variable (B : FarRelationRows.Book M)

/-- The trace of any given relation on the reals is guessed at a limit. -/
theorem exists_trace (hS : Bounds S) (hGCH : GCHIn M.carrier)
    (hSm : (full S).P ⊆ PartitionForcing.Small M.carrier) (hG : IsGeneric (full S) G)
    (hT : T ∈ (finalModel hG).carrier)
    (ht : T ⊆ ZFSet.prod (realsIn (finalModel hG).carrier) (realsIn (finalModel hG).carrier)) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, IsLimitOrdinal α ∧
      ∃ C ∈ (stage hG hα).carrier, C = decodeRel (stage hG hα).carrier α
        (val (upTo (S := S) α G) (guessName B α (poset (S := S) hα).P)) ∧
          ∀ z, z ∈ C ↔ z ∈ T ∧ z ∈ (stage hG hα).carrier := by
  obtain ⟨c, hcm, ⟨hcf, hcs⟩, hcl⟩ :=
    exists_list_of_small hGCH B.W_mem B.listing B.e_mem B.pairing hSm
  obtain ⟨ν, -, -, hν, hνG⟩ :=
    (hS.guessing hGCH hSm).exists_guessing_relations
      B.g_mem B.guessing B.e_mem B.pairing hcm hcf hcs B.i_mem B.tripling
  obtain ⟨α, hα, hb, -, hh⟩ := hνG G hG T hT ht (fun _ _ ↦ True) (by zfdef)
    (fun x hx ↦ ⟨x, hx, trivial⟩) (fun _ _ _ _ _ _ _ h ↦ h)
  have hl := isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hα)
    (ground_subset hG (trans aleph2In_mem hα)) hb
  have hv := val_guessName_later B hG hα hα (fun _ h ↦ h) hcl (hν α hα).1 (hν α hα).2
  refine ⟨_, hα, hl, _, ?_, congrArg _ hv.symm, hh⟩
  exact decodeRel_mem (ground_stage hG hα (trans aleph2In_mem hα))
    ⟨_, trans (codes_mem _ triples_mem) (hν α hα).1, code_name _ triples_mem (hν α hα).1, rfl⟩

end Ideal

end TopologyByExample.Forcing.MarkedTree
