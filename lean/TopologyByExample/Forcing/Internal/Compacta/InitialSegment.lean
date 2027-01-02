/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.Tail
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Cardinals.Injection
public import TopologyByExample.Forcing.FormulaMeta.Comprehension
public import TopologyByExample.Forcing.FormulaMeta.Derive
import TopologyByExample.Forcing.Model.Elements

/-!
# Exhausting a countable set by finite subsets

Use any injection into the naturals. Its bounded preimages are finite, increase to
the original set, and eventually contain any prescribed finite subset.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {X Y e n m F : ZFSet.{u}}

/-- Finite subsets pass to larger internal ambient sets. -/
theorem finSubsets_mono (hX : X ∈ M) (hY : Y ∈ M) (hs : X ⊆ Y) :
    finSubsetsIn M X ⊆ finSubsetsIn M Y := by
  intro F hF
  obtain ⟨h, hf⟩ := (mem_finSubsetsIn_iff hX).mp hF
  exact mem_finSubsetsIn_of_finite hY hf fun _ hi ↦ hs (h hi)

/-- The initial segment of a set ranked in the natural numbers. -/
def segment (X e n : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun i ↦ apply e i ∈ n) X

derive_zf segment

theorem mem_segment {i : ZFSet.{u}} : i ∈ segment X e n ↔ i ∈ X ∧ apply e i ∈ n :=
  ZFSet.mem_sep

theorem segment_mono (h : m ⊆ n) : segment X e m ⊆ segment X e n :=
  fun _ hi ↦ mem_segment.mpr ((mem_segment.mp hi).imp_right fun h' ↦ h h')

theorem finite_segment (he : IsInjection X ZFSet.omega e) (hn : n ∈ ZFSet.omega) :
    {x | x ∈ segment X e n}.Finite :=
  Set.Finite.of_injOn (f := apply e) (fun _ hi ↦ (mem_segment.mp hi).2)
    (fun _ hi _ hj ↦ he.apply_inj (mem_segment.mp hi).1 (mem_segment.mp hj).1)
    (finite_of_mem_omega hn)

theorem segment_mem (hX : X ∈ M) (he : IsInjection X ZFSet.omega e)
    (hn : n ∈ ZFSet.omega) : segment X e n ∈ finSubsetsIn M X :=
  mem_finSubsetsIn_of_finite hX (finite_segment he hn) ZFSet.sep_subset

theorem onTail_mem_segment (he : IsInjection X ZFSet.omega e) {i : ZFSet.{u}} (hi : i ∈ X) :
    OnTail ZFSet.omega fun n ↦ i ∈ segment X e n :=
  ⟨_, apply_mem_codomain he.1 hi, fun _ _ h ↦ mem_segment.mpr ⟨hi, h⟩⟩

/-- Every finite subset is eventually covered by the increasing segments. -/
theorem onTail_subset_segment (hX : X ∈ M) (he : IsInjection X ZFSet.omega e)
    (hF : F ∈ finSubsetsIn M X) : OnTail ZFSet.omega fun n ↦ F ⊆ segment X e n := by
  obtain ⟨k, hk, ht⟩ := onTail_finite (P := fun i n ↦ i ∈ segment X e n) subset_rfl
    (finite_of_mem_finSubsetsIn hX hF) fun _ hi ↦
      onTail_mem_segment he (subset_of_mem_finSubsetsIn hX hF hi)
  exact ⟨k, hk, fun n hn hkn _ hi ↦ ht n hn hkn _ hi⟩

end TopologyByExample.Forcing.Internal
