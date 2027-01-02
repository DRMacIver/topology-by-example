/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.FiniteCharacter
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Extending a family without a finite subcover

Well-order the available sets in the transitive model. Accept the set at each
step precisely when the enlarged family still has no finite subcover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FiniteCover

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveZF V] {E X J A : ZFSet.{u}}

/-- A maximal family of sets in `E` such that no finitely many cover `X`. -/
structure Maximal (V : Set ZFSet.{u}) [TransitiveZF V] (X E J : ZFSet.{u}) : Prop where
  /-- The family belongs to the model. -/
  mem : J ∈ V
  /-- Only available sets are used. -/
  sub : J ⊆ E
  /-- No finite subcover. -/
  avoids : ∀ F ∈ finSubsetsIn V E, F ⊆ J → ∃ x ∈ X, ∀ U ∈ F, x ∉ U
  /-- Every further set gives a finite subcover. -/
  covers : ∀ U ∈ E, U ∉ J → ∃ F ∈ finSubsetsIn V E, F ⊆ J ∧
    ∀ x ∈ X, x ∉ U → ∃ W ∈ F, x ∈ W

/-- It is enough that the available sets admit a well-order. -/
theorem exists_maximal_of_wellOrderable (hw : WellOrderableIn V E)
    (hX : X ∈ V) (hE : E ∈ V) (ha : A ∈ V) (hs : A ⊆ E)
    (hn : ∀ F ∈ finSubsetsIn V E, F ⊆ A → ∃ x ∈ X, ∀ U ∈ F, x ∉ U) :
    ∃ J, Maximal V X E J ∧ A ⊆ J := by
  obtain ⟨J, hm, hJ, hA, avoid, max⟩ := hw.maximal_finite hE ha hs
    (P := fun F ↦ ∃ x ∈ X, ∀ U ∈ F, x ∉ U) (by zfdef) hn
  refine ⟨J, ⟨hm, hJ, avoid, ?_⟩, hA⟩
  intro U hu hn
  obtain ⟨F, hf, hs, hh⟩ := max U hu hn
  push Not at hh
  refine ⟨F \ {U}, mem_finSubsetsIn_of_subset hE hf (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1),
    fun W hw ↦ ?_, fun x hx h' ↦ ?_⟩
  · obtain ⟨hw, hn⟩ := ZFSet.mem_sdiff.mp hw
    exact (hs W hw).resolve_left fun he ↦ hn (ZFSet.mem_singleton.mpr he)
  · obtain ⟨W, hw, h⟩ := hh x hx
    exact ⟨W, ZFSet.mem_sdiff.mpr ⟨hw, fun he ↦ h' (ZFSet.mem_singleton.mp he ▸ h)⟩, h⟩

/-- A given family without a finite subcover extends to a maximal one. -/
theorem exists_maximal {M : Set ZFSet.{u}} [TransitiveModel M]
    (hX : X ∈ M) (hE : E ∈ M) (ha : A ∈ M) (hs : A ⊆ E)
    (hn : ∀ F ∈ finSubsetsIn M E, F ⊆ A → ∃ x ∈ X, ∀ U ∈ F, x ∉ U) :
    ∃ J, Maximal M X E J ∧ A ⊆ J :=
  exists_maximal_of_wellOrderable (wellOrderableIn hE) hX hE ha hs hn

end TopologyByExample.Forcing.FiniteCover
