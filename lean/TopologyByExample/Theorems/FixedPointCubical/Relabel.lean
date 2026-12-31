/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Atlas

/-!
# Maps induced by changes of labels

A map of labels that preserves both the target regions and adjacency
induces a local isometry of the sheets. When adjacency is reflected,
this local isometry is injective.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {ι κ : Type*} {U : ι → Set Pt} {A : Nerve ι} {V : ι → Set X} {i j k : ι}

variable {Y : Type*} [MetricSpace Y] {ρ : Y → Pt} {L : κ → Set Pt} {B : Nerve κ}
  {W : κ → Set Y} {f : ι → κ} {g : X → Y}

theorem Atlas.relabel (h : Atlas π U A V) (k : Atlas ρ L B W)
    (hu : ∀ i, U i ⊆ L (f i)) (he : ∀ i j, A.edge i j → B.edge (f i) (f j)) :
    ∃ g : X → Y, Over π ρ g ∧ ∀ i, MapsTo g (V i) (W (f i)) := by
  have hv (x : X) : ∃ y : Y, ρ y = π x ∧ ∀ i, x ∈ V i → y ∈ W (f i) := by
    obtain ⟨i, hi⟩ := h.cover x
    obtain ⟨y, hy, hz⟩ := k.onto (hu i (h.maps hi))
    exact ⟨y, hz, fun j hj ↦ (k.overlap hy).mpr ⟨he _ _ (h.edge hi hj),
      hz.symm ▸ hu j (h.maps hj)⟩⟩
  choose g hg hk using hv
  refine ⟨g, ⟨continuous_iff_continuousAt.mpr fun x ↦ ?_, hg⟩, fun i x ↦ hk x i⟩
  obtain ⟨i, hi⟩ := h.cover x
  rw [Metric.continuousAt_iff]
  intro ε hε
  obtain ⟨r, hr, hr'⟩ := Metric.isOpen_iff.mp (h.source i) _ hi
  refine ⟨min ε r, lt_min hε hr, fun y hy ↦ ?_⟩
  have hz := hr' (mem_ball.mpr (lt_min_iff.mp hy).2)
  rw [← k.metric (hk y i hz) (hk x i hi), hg, hg, h.metric hz hi]
  exact (lt_min_iff.mp hy).1

theorem Atlas.injective (h : Atlas π U A V) (k : Atlas ρ L B W)
    (he : ∀ i j, B.edge (f i) (f j) → A.edge i j) (hg : Over π ρ g)
    (hn : ∀ i, MapsTo g (V i) (W (f i))) : Function.Injective g := by
  intro x y heq
  obtain ⟨i, hi⟩ := h.cover x
  obtain ⟨j, hj⟩ := h.cover y
  have ha : π x = π y := by rw [← hg.coord, ← hg.coord, heq]
  exact (h.eq hi hj ha).mpr (he i j (k.edge (hn i hi) (heq.symm ▸ hn j hj)))

theorem Over.wall (h : Over π ρ g) (hp : Sheet π) (hq : Sheet ρ)
    (hi : Function.Injective g) (ho : OddWall π a) : OddWall ρ a := by
  obtain ⟨S, hs, hn⟩ := ho
  exact ⟨_, h.sphere hp hq hi.injOn hs, (h.parity hi.injOn a).trans_ne hn⟩

end TopologyByExample.FixedPointIndex.Cubical
