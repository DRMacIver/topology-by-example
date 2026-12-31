/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Down

/-!
# Transverse barriers with preserved intersection count

A small normal perturbation of a wall separates all its face
levels from those of another prescribed orthogonal set. Keep
the test ray fixed in each transverse coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {w : X → Pt} {O K Q : Set X} {σ : Signs}

theorem VectorField.within_open (h : VectorField w) (hp : Sheet π)
    (ht : IsCompact T) (ho : IsOpen O) (hs : T ⊆ O) :
    ∀ᶠ t in fine, move π w t '' T ⊆ O := by
  simp only [image_subset_iff]
  exact eventually_on ht (fun t x ↦ move π w t x ∈ O)
    fun x hx ↦ (h.limit hp tendsto_fst nearby).eventually (ho.mem_nhds (hs hx))

theorem Sphere.barrier (h : Sphere π T) (hp : Sheet π) (ha : Fresh a)
    (hs : Orthogonal π S) (ho : IsOpen O) (ht : T ⊆ O) :
    ∃ Q, Sphere π Q ∧ Transverse π S Q ∧ parity π a Q = parity π a T ∧ Q ⊆ O := by
  have he : Orthogonal π ∅ := Orthogonal.mk_of_mem hp isCompact_empty (by simp)
  have hv : Transverse π ∅ T :=
    fun _ i hx ↦ (inactive_outside hp isClosed_empty (notMem_empty _) i hx).elim
  have hi (i : Axis) : InjOn π (locus π ∅ i) :=
    fun _ hz ↦ (inactive_outside hp isClosed_empty (notMem_empty _) i hz).elim
  obtain ⟨σ, hd⟩ := h.oriented
  obtain ⟨w, hu, hg, -⟩ := guarded_push hp ha he h.orthogonal hv σ
    isClosed_empty (disjoint_empty _)
  obtain ⟨K, hk, hh⟩ := hp.padding h.compact
  have hb := h.blend hp hd ∅ σ
  have h₁ := hb.sphere hp hu he h.orthogonal hi h.injective
  have h₂ := hg.parity hp hu.field h.compact
  have h₃ := hu.field.within_open hp h.compact ho ht
  have h₄ := hu.carry hp he h.orthogonal hi h.injective σ
  have h₅ := hu.field.small hp hk
  have h₆ := separate_fine hp hs h.orthogonal σ
  obtain ⟨t, hq, hp', hq', ⟨ρ, hc⟩, hm, hl⟩ :=
    (h₁.and (h₂.and (h₃.and (h₄.and (h₅.and h₆))))).exists
  refine ⟨_, hq, ?_, hp', hq'⟩
  intro x i hx hx'
  obtain ⟨y, hy, rfl⟩ := locus_subset hp hq.compact.isClosed i hx'
  rw [(hb.transport hp hu hm hh hc hy).1] at hx'
  have hxy : π (move π w t y) i = offset σ t i (π y i) := by
    simp [hm.coord (interior_subset (hh hy)), hu.shift (show y ∈ locus π T i from hx'), offset]
  exact hl.away i _ ⟨_, hx', rfl⟩ ⟨_, hx, hxy⟩

end TopologyByExample.FixedPointIndex.Cubical
