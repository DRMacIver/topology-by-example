/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DowCompacta.Topology
public import Mathlib.Topology.Sequences

/-!
# A countably tight compact space which is not sequential

The ordinary points form a sequentially closed set. Every countably
infinite set of them meets some compact neighbourhood infinitely often.
The extra point belongs to their closure, and absence of a triangular
array of incidences gives countable tightness there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.DowCompacta

open Set Filter
open scoped Topology

variable {X : Type} {U : X → Set X}

theorem mem_closure_none (U : X → Set X) (A : Set X) :
    none ∈ @closure _ (topology U) (some '' A) ↔
      ∀ F : Finset X, ∃ x ∈ A, ¬ Covered U F x := by
  let _ := topology U
  rw [mem_closure_iff]
  constructor
  · intro h F
    have ho : IsOpen (⋂ y ∈ F, (block U y)ᶜ) := isOpen_biInter_finset fun y _ ↦
      (isClopen_block U y).isClosed.isOpen_compl
    obtain ⟨_, hm, x, hx, rfl⟩ := h _ ho (mem_iInter₂.mpr fun y _ ↦ notMem_block U y)
    exact ⟨x, hx, fun ⟨y, hy, hxy⟩ ↦ (mem_iInter₂.mp hm y hy) ((mem_block U).mpr hxy)⟩
  intro h O ho hn
  obtain ⟨F, hF⟩ := ho none hn
  obtain ⟨x, hx, hxm⟩ := h F
  exact ⟨some x, hF _ fun y hy ↦ iff_of_false
    (fun h ↦ hxm ⟨y, hy, (mem_block U).mp h⟩) (notMem_block U _), mem_image_of_mem _ hx⟩

variable [LinearOrder X] (h : Pattern U)

include h

theorem Pattern.tight : @CountablyTightSpace (Option X) (topology U) := by
  let _ := topology U
  constructor
  intro A p hp
  rcases p with _ | p
  · by_cases hA : none ∈ A
    · exact ⟨{none}, singleton_subset_iff.mpr hA, countable_singleton _, subset_closure rfl⟩
    have he : some '' (some ⁻¹' A) = A := by
      refine Subset.antisymm (image_preimage_subset _ _) ?_
      rintro (_ | x) hx
      · exact (hA hx).elim
      exact ⟨x, hx, rfl⟩
    rw [← he, mem_closure_none] at hp
    obtain ⟨D, hd, hc, hD⟩ := h.countable_escape hp
    exact ⟨some '' D, image_subset_iff.mpr hd, hc.image _, (mem_closure_none U D).mpr hD⟩
  refine ⟨block U p ∩ A, inter_subset_right, ((h.small p).image some).mono inter_subset_left,
    mem_closure_iff.mpr fun O ho hO ↦ ?_⟩
  obtain ⟨q, ⟨hq, hq'⟩, hA⟩ := mem_closure_iff.mp hp _
    (ho.inter (isClopen_block U p).isOpen) ⟨hO, (mem_block U).mpr (h.self p)⟩
  exact ⟨q, hq, hq', hA⟩

/-- No sequence of ordinary points converges to infinity. -/
theorem Pattern.seqClosed :
    @IsSeqClosed _ (topology U) (range (some : X → Option X)) := by
  let _ := topology U
  intro u p hu ht
  rcases p with _ | p
  · choose v hv using hu
    have miss (y : X) : ∀ᶠ n in atTop, v n ∉ U y := by
      have he := ht.eventually ((isClopen_block U y).isClosed.isOpen_compl.eventually_mem
        (notMem_block U y))
      exact he.mono fun n hn hny ↦ hn (hv n ▸ (mem_block U).mpr hny)
    have hi : (range v).Infinite := by
      intro hf
      obtain ⟨n, hn⟩ := (hf.eventually_all.mpr fun y _ ↦ miss y).exists
      exact hn _ (mem_range_self n) (h.self _)
    obtain ⟨y, hy⟩ := h.capture _ (countable_range v) hi
    obtain ⟨n, hn⟩ := eventually_atTop.1 (miss y)
    exfalso
    apply hy
    refine ((finite_Iio n).image v).subset ?_
    rintro _ ⟨⟨m, rfl⟩, hm⟩
    exact ⟨m, lt_of_not_ge (fun h ↦ hn m h hm), rfl⟩
  exact mem_range_self p

theorem Pattern.not_sequential [Uncountable X] :
    @SequentialSpace (Option X) (topology U) → False := by
  let _ := topology U
  intro hs
  have hn : none ∈ closure (some '' (univ : Set X)) := by
    rw [mem_closure_none]
    intro F
    by_contra! hc
    have hb : (⋃ y ∈ F, U y).Countable := F.countable_toSet.biUnion fun y _ ↦ h.small y
    apply not_countable_univ (α := X)
    refine hb.mono fun x hx ↦ ?_
    obtain ⟨y, hy, hxy⟩ := hc x hx
    exact mem_iUnion₂.mpr ⟨y, hy, hxy⟩
  rw [image_univ, h.seqClosed.isClosed.closure_eq] at hn
  obtain ⟨_, hnone⟩ := hn
  contradiction

omit h in
/-- The compact neighbourhood pattern refutes the Moore–Mrówka assertion. -/
theorem Principle.counterexample (hp : Principle) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), CompactSpace Y ∧ T2Space Y ∧
      CountablyTightSpace Y ∧ ¬ SequentialSpace Y := by
  obtain ⟨Y, _, _, _, V, hv⟩ := hp
  exact ⟨Option Y, topology V, hv.compact, hv.t2, hv.tight, hv.not_sequential⟩

end TopologyByExample.DowCompacta
