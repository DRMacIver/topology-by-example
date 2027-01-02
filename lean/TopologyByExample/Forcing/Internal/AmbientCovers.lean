/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Hereditary
public import TopologyByExample.Forcing.Model.Image
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations

/-!
# Covers of compact subspaces

Replacing a cover by its traces and lifting a finite subcover takes
only finite choice. There is no choice of lifts for the entire family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {S : Space M}
  {x y U V A B : ZFSet.{u}}

/-- Finite selections from a relation, with no definability requirement. -/
theorem finite_witnesses {C F : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (ha : A ∈ M) (hc : C ∈ M) (h : ∀ i ∈ A, ∃ x ∈ C, R i x)
    (hf : F ∈ finSubsetsIn M A) :
    ∃ G ∈ finSubsetsIn M C, ∀ i ∈ F, ∃ x ∈ G, R i x := by
  refine finSubsetsIn_induction ha (fun F ↦ ∃ G ∈ finSubsetsIn M C,
    ∀ i ∈ F, ∃ x ∈ G, R i x) ⟨_, empty_mem_finSubsetsIn hc,
      fun _ hi ↦ (ZFSet.notMem_empty _ hi).elim⟩ ?_ F hf
  rintro H _ i hi ⟨G, hg, hG⟩
  obtain ⟨x, hx, hix⟩ := h i hi
  refine ⟨_, insert_mem_finSubsetsIn hc hx hg, fun j hj ↦ ?_⟩
  rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
  · exact ⟨_, ZFSet.mem_insert _ _, hix⟩
  obtain ⟨y, hy, hjy⟩ := hG j hj
  exact ⟨_, ZFSet.mem_insert_of_mem _ hy, hjy⟩

/-- A compact subspace, covered by ambient opens, has a finite subcover
by those very opens. -/
theorem Compact.ambient {D : S.Part} (h : Compact M D.val D.traces)
    (hb : B ∈ powersetIn M S.opens) (hc : Covers D.val B) :
    ∃ F ∈ finSubsetsIn M B, Covers D.val F := by
  obtain ⟨hm, hs⟩ := (mem_powersetIn S.opens_mem).mp hb
  let C := imageOf B (· ∩ D.val)
  have ht : C ∈ M := imageOf_mem hm (fun _ h ↦ inter_mem (trans hm h) D.mem)
    (by have := D.mem; zfdef)
  have ho : C ∈ powersetIn M D.traces := by
    refine (mem_powersetIn D.traces_mem).mpr ⟨ht, fun W hw ↦ ?_⟩
    obtain ⟨U, hu, rfl⟩ := mem_imageOf.mp hw
    exact D.trace_open (hs hu)
  have hcov : Covers D.val C := by
    intro x hx
    obtain ⟨U, hu, hxu⟩ := hc x hx
    exact ⟨_, mem_imageOf.mpr ⟨U, hu, rfl⟩, ZFSet.mem_inter.mpr ⟨hxu, hx⟩⟩
  obtain ⟨F, hf, hF⟩ := h C ho hcov
  obtain ⟨G, hg, hG⟩ := finite_witnesses ht hm (R := fun W U ↦ W = U ∩ D.val)
    (fun _ hw ↦ mem_imageOf.mp hw) hf
  refine ⟨G, hg, fun x hx ↦ ?_⟩
  obtain ⟨W, hw, hxw⟩ := hF x hx
  obtain ⟨U, hu, rfl⟩ := hG W hw
  exact ⟨U, hu, (ZFSet.mem_inter.mp hxw).1⟩

theorem Compact.cover_closed (h : Compact M S.carrier S.opens) {D : S.Part}
    (hd : D.IsClosed) (hb : B ∈ powersetIn M S.opens) (hc : Covers D.val B) :
    ∃ F ∈ finSubsetsIn M B, Covers D.val F :=
  (h.closed_subspace hd).ambient hb hc

end TopologyByExample.Forcing.Internal
