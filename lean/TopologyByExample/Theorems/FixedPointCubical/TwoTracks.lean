/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.SparseSplit
public import TopologyByExample.Theorems.FixedPointCubical.ClearBypasses
public import TopologyByExample.Theorems.FixedPointCubical.DustAvoid

/-!
# Refining a wall while preserving two tracks

In the chart of the obstruction, separate its contacts with the two
tracks by a frontier sparse in each coordinate. The cubical wall
construction removes this frontier, leaving two disjoint obstructions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {S T D E K L P Q U V O : Set Pt} {a b x y : Pt} {h r t : ℝ} {i j k : Axis}

variable {J : Pt ≃ₜ Pt}

/-- A compact connected subset linking two specified anchors on the wall. -/
structure Track (S : Set Pt) (a b : Pt) (P : Set Pt) : Prop where
  compact : IsCompact P
  connected : IsPreconnected P
  subset : P ⊆ S
  left : a ∈ P
  right : b ∈ P

theorem Sparse.split_image (hd : Sparse D) (hp : IsCompact P) (hq : IsCompact Q)
    (hx : Disjoint (P ∩ Q) (J '' D)) :
    ∃ E F : Set Pt, IsCompact E ∧ IsCompact F ∧ D = E ∪ F ∧ Dust (E ∩ F) ∧
      Disjoint (J '' E) P ∧ Disjoint (J '' F) Q := by
  have hh : Disjoint (D ∩ J ⁻¹' P) (D ∩ J ⁻¹' Q) :=
    disjoint_left.mpr fun _ h h' ↦
      disjoint_left.mp hx ⟨h.2, h'.2⟩ (mem_image_of_mem _ h.1)
  obtain ⟨E, F, he, hf, e, hu, he', hf'⟩ :=
    hd.split (hd.compact.inter_right (hp.isClosed.preimage J.continuous))
      (hd.compact.inter_right (hq.isClosed.preimage J.continuous))
      inter_subset_left inter_subset_left hh
  refine ⟨E, F, he, hf, e, hu, disjoint_left.mpr ?_, disjoint_left.mpr ?_⟩
  · rintro _ ⟨x, ha, rfl⟩ hb
    exact disjoint_left.mp he' ha ⟨e.symm ▸ (show x ∈ E ∪ F from .inl ha), hb⟩
  rintro _ ⟨x, ha, rfl⟩ hb
  exact disjoint_left.mp hf' ha ⟨e.symm ▸ (show x ∈ E ∪ F from .inr ha), hb⟩

theorem Sphere.two_tracks (hs : Sphere id S) (hd : Sparse D)
    (hp : Track S a b P) (hq : Track S a b Q) (hab : a 0 ≠ b 0)
    (hx : Disjoint (P ∩ Q) (J '' D)) (ho : IsOpen O)
    (hu : ∀ x ∈ S, x ≠ a → x ≠ b → x ∈ O) :
    ∃ T, Sphere id T ∧ P ⊆ T ∧ T ⊆ S ∪ O ∧ TwoBypasses T (J '' D) a b := by
  obtain ⟨E, F, he, hf, e, hr, he', hf'⟩ := hd.split_image hp.compact hq.compact hx
  have hn : Disjoint (P ∪ Q) (J '' (E ∩ F)) := disjoint_union_left.mpr
    ⟨he'.symm.mono_right (image_mono inter_subset_left),
      hf'.symm.mono_right (image_mono inter_subset_right)⟩
  have ha (x : Pt) : ∃ p ∈ P ∪ Q, x 0 ≠ p 0 := by
    by_cases h : x 0 = a 0
    · exact ⟨b, .inl hp.right, h ▸ hab⟩
    exact ⟨a, .inl hp.left, h⟩
  have ht : S ∩ J '' (E ∩ F) ⊆ O := fun x hx ↦ hu x hx.1
    (fun e ↦ disjoint_left.mp hn (.inl (e ▸ hp.left)) hx.2)
    (fun e ↦ disjoint_left.mp hn (.inl (e ▸ hp.right)) hx.2)
  have hc := hp.connected.union a hp.left hq.left hq.connected
  obtain ⟨T, hT, hPQ, hO, hY⟩ := hs.avoid_dust J hr ho ht ha
    (hp.compact.union hq.compact).isClosed hc (union_subset hp.subset hq.subset) hn
  have hP := subset_union_left.trans hPQ
  have hQ := subset_union_right.trans hPQ
  refine ⟨T, hT, hP, hO, J '' E ∩ T, J '' F ∩ T, P, Q, (he.image J.continuous).inter hT.compact,
    (hf.image J.continuous).inter hT.compact, disjoint_left.mpr ?_, ?_,
    ⟨hp.compact, hp.connected, hP, hp.left, hp.right, he'.mono_left inter_subset_left⟩,
    ⟨hq.compact, hq.connected, hQ, hq.left, hq.right, hf'.mono_left inter_subset_left⟩⟩
  · intro x hx hy
    apply disjoint_left.mp hY hx.2
    rw [Set.image_inter J.injective]
    exact ⟨hx.1, hy.1⟩
  rw [e, image_union, union_inter_distrib_right]

end TopologyByExample.FixedPointIndex.Cubical
