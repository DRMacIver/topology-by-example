/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.SequentialLimits
public import TopologyByExample.Forcing.Internal.Compacta.SmallSets
import TopologyByExample.Forcing.FormulaMeta.InModel

/-!
# Bounding a single step of sequential closure

The limits of sequences from a subset of cardinality at most the continuum
again have cardinality at most the continuum in a Hausdorff space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]
  {X τ Y D x : ZFSet.{u}}

/-- The set of limits of sequences from `Y`. -/
def limits (M : Set ZFSet.{u}) [TransitiveModel M] (X τ Y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ f ∈ funsIn M ZFSet.omega Y, ConvergesAlong τ f ZFSet.omega x) X

derive_zf limits

theorem mem_limits : x ∈ limits M X τ Y ↔ x ∈ X ∧
    ∃ f ∈ funsIn M ZFSet.omega Y, ConvergesAlong τ f ZFSet.omega x :=
  ZFSet.mem_sep

theorem SeqClosed.limits_subset (h : SeqClosed M X τ D) (hd : D ∈ M)
    (hy : Y ∈ M) (hs : Y ⊆ D) : limits M X τ Y ⊆ D := by
  intro x hx
  obtain ⟨hx, f, hf, hc⟩ := mem_limits.mp hx
  obtain ⟨hm, h'⟩ := (mem_funsIn omega_mem hy).mp hf
  exact h f ((mem_funsIn omega_mem hd).mpr ⟨hm, isFunc_mono h' hs⟩) x hx hc

theorem Small.seqLimits (h : Small M Y) (hx : X ∈ M) (ht : τ ∈ M) (hy : Y ∈ M)
    (hh : Hausdorff X τ) : Small M (limits M X τ Y) := by
  have hm : limits M X τ Y ∈ M := by in_model
  have hf := funsIn_mem omega_mem hy
  refine (h.sequences hy).of_injection hm hf (hasInjectionIn_of_selector
    (P := fun x f ↦ ConvergesAlong τ f ZFSet.omega x) hm hf (by in_model)
    (fun _ h ↦ (mem_limits.mp h).2) ?_)
  intro x hx y hy f _ h h'
  exact ConvergesAlong.unique h h' isInfinite_omega hh
    (mem_limits.mp hx).1 (mem_limits.mp hy).1

end TopologyByExample.Forcing.Internal
