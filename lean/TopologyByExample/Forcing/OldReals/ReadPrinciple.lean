/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OldReals.GroundFamily
public import TopologyByExample.Forcing.OldReals.Reading
import all TopologyByExample.Forcing.OldReals.GroundTransfer
import all TopologyByExample.Forcing.OldReals.Universe
import TopologyByExample.Forcing.Principles.Coding

/-!
# A family coding dominators and readings

The family of reals belongs to the model. Its graphs encode dominating functions,
and its level codes read every real of the model from the even bits of a sequence
passing all its tests of finite weight.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

namespace TopologyByExample.Forcing.OldReals

open TransitiveModel PartitionTight

/-- The internal reading principle. The last clause uses the ordinary sets of natural
numbers represented in the family and in the model. -/
@[expose] public def ReadableIn (V : Set ZFSet.{0}) [TransitiveModel V] : Prop :=
  ∃ D ∈ V, D ⊆ powersetIn V ZFSet.omega ∧ ArithmeticFamily D ∧
    (∀ g ∈ omegaFunsIn V, ∃ f ∈ omegaFunsIn V, CodesGraph D f ∧ EventuallyLe g f) ∧
    Reads (reals D) (reals V)

/-- Decoding the reals and the graphs in the universe gives the reading principle. -/
public theorem ReadableIn.univ_iff :
    ReadableIn (Set.univ : Set ZFSet.{0}) ↔ Readable := by
  unfold ReadableIn Readable
  rw [subsets.ex_sub_iff]
  refine exists_congr fun D ↦ ?_
  have hd : ∀ s ∈ subsets.subsetCode D, s ⊆ ZFSet.omega :=
    fun _ hs ↦ mem_powersetIn_univ.mp (subsets.subsetCode_subset D hs)
  have he : reals (subsets.subsetCode D) = D := Set.ext fun _ ↦ subsets.enc_mem
  have hu : reals (Set.univ : Set ZFSet.{0}) = Set.univ := rfl
  simp only [arithmeticFamily_iff hd, functions.all_iff, functions.ex_iff, function_iff hd,
    eventuallyLe_iff, he, hu]

/-- In an extension with domination and readings by the ground model, the old
powerset of ω witnesses the internal principle. -/
public theorem ReadableIn.of_extension {V W : Set ZFSet.{0}} [TransitiveModel V] [TransitiveModel W]
    (h : V ⊆ W) (hd : IsDominatingIn W (omegaFunsIn V))
    (hr : Reads (reals V) (reals W)) : ReadableIn W := by
  have hs : ∀ s ∈ powersetIn V ZFSet.omega, s ⊆ ZFSet.omega :=
    fun _ hs ↦ ((mem_powersetIn omega_mem).mp hs).2
  have he : reals (powersetIn V ZFSet.omega) = reals V := Set.ext fun S ↦
    (mem_powersetIn omega_mem).trans (and_iff_left (natSet_subset S))
  have ho := h (powersetIn_mem omega_mem)
  refine ⟨_, ho, ?_, (arithmeticFamily_iff hs).mpr ?_, ?_, ?_⟩
  · exact fun s hs' ↦ (mem_powersetIn omega_mem).mpr ⟨trans ho hs', hs s hs'⟩
  · rw [he]
    exact arithClosed_reals
  · intro g hg
    obtain ⟨f, hf, hgf⟩ := hd.2 g hg
    exact ⟨_, hd.1 hf, codesGraph_of_mem (mem_omegaFunsIn.mp hf).1, hgf⟩
  · rwa [he]

end TopologyByExample.Forcing.OldReals
