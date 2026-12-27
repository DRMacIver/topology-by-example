/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactTracePresentation
public import TopologyByExample.Spaces.MooreTraceRules
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Validity of compact-open lifts

Finite covers of the remainder and disjointness of basic sets are
preserved on integer traces after discarding a finite initial segment.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CompactTraces.Presentation

open Set Topology Filter MooreTraces

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (P : Presentation X Y)

theorem late [T1Space Y] {K : Set Y} (ho : IsOpen K) (hne : (P.old ⁻¹' K).Nonempty) (m : ℕ) :
    ∃ n ≥ m, P.added n ∈ K := by
  obtain ⟨x, hx⟩ := hne
  have hx' : P.old x ∈ K \ (P.added '' Iio m) :=
    ⟨hx, fun ⟨n, _, he⟩ ↦ P.apart x n he.symm⟩
  obtain ⟨_, ⟨hy, hn⟩, n, rfl⟩ := P.dense.inter_open_nonempty _
    (ho.sdiff ((finite_Iio m).image _).isClosed) ⟨_, hx'⟩
  exact ⟨n, le_of_not_gt (fun h ↦ hn (mem_image_of_mem _ h)), hy⟩

theorem valid [T2Space Y] {I : Type} {B : I → Set X} {K : I → Set Y}
    (hc : ∀ i, IsCompact (K i)) (ho : ∀ i, IsOpen (K i))
    (he : ∀ i, P.old ⁻¹' K i = B i) :
    Traces B (fun i ↦ P.added ⁻¹' K i) := by
  constructor
  · intro i hi
    exact P.late (ho i) (by rwa [he])
  · intro i j hd
    apply P.eventual (hc i) (hc j).isClosed.isOpen_compl
    rw [preimage_compl, he, he]
    exact disjoint_left.mp hd
  intro T _ i hs
  have ht : P.old ⁻¹' K i ⊆ P.old ⁻¹' (⋃ j ∈ T, K j) := by
    rw [he]
    intro x hx
    obtain ⟨j, hj, hy⟩ := mem_iUnion₂.mp (hs hx)
    exact mem_iUnion₂.mpr ⟨j, hj, show x ∈ P.old ⁻¹' K j from (he j).symm ▸ hy⟩
  filter_upwards [P.eventual (hc i) (isOpen_biUnion fun j _ ↦ ho j) ht]
    with n hn
  intro hx
  obtain ⟨j, hj, hh⟩ := mem_iUnion₂.mp (hn hx)
  exact ⟨j, hj, hh⟩

end TopologyByExample.CompactTraces.Presentation
