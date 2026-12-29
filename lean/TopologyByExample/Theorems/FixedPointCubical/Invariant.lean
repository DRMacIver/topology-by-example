/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Mirror

/-!
# An invariant seam

If the clean disk touches its image, the common boundary is
invariant. In that case the half on the corresponding side is
exactly the image disk and the capped wall made from it has even
intersection count.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}
  {A B C D E Q V W : Set X} {j : X → X} {σ τ : Signs} {i : Axis}
  {u : Dir → Prop} {w : X → Pt}

theorem Mirror.invariant (h : Mirror π j) (hc : Component (S ∩ j '' S) C)
    (hd : D ⊆ j '' S) (he : D ∩ S = C) (hx : x ∈ D) (hy : j x ∈ D) :
    j '' C = C := by
  have ht : j '' C ⊆ S ∩ j '' S := by
    rintro _ ⟨y, hz, rfl⟩
    exact ⟨h.mem.mp (hc.subset hz).2, h.mem_iff.mpr (hc.subset hz).1⟩
  have hu : j '' C ⊆ C := by
    apply hc.maximal (hc.connected.image _ h.continuous.continuousOn).isPreconnected ht
    refine ⟨x, he ▸ ⟨hx, h.mem_iff.mp (hd hy)⟩, h.mem.mpr ?_⟩
    exact he ▸ ⟨hy, h.mem.mp (hd hx)⟩
  exact subset_antisymm hu fun _ hz ↦ h.mem.mpr (hu (h.mem_iff.mpr hz))

theorem Mirror.identify (h : Mirror π j) (hp : Sheet π) (hc : j '' C = C)
    (ha : Cut π S (j '' S) C A B) (hk : Cut π (j '' S) S C D E)
    (hb : Beside S C (j '' W) A) (hd : Beside (j '' S) C W D) :
    A = j '' D := by
  have hv := h.beside hp hd
  have ht := h.split hk.split
  rw [h.twice, hc] at hv ht
  have hn := ha.crossing.component.connected.nonempty
  refine subset_antisymm (ha.split.determine ht hn ?_) (ht.determine ha.split hn ?_)
  · intro x hx
    filter_upwards [hb _ hx, hv _ hx] with y hy he
    exact (hy.trans he.symm).mp
  intro x hx
  filter_upwards [hb _ hx, hv _ hx] with y hy he
  exact (he.trans hy.symm).mp

theorem Mirror.forced (h : Mirror π j) (hp : Sheet π) (hf : Fresh a)
    (ha : Cut π S (j '' S) C A B) (hk : Cut π (j '' S) S C D E)
    (he : D ∩ S = C) (hb : Beside S C (j '' W) A) (hd : Beside (j '' S) C W D)
    (ho : parity π a (A ∪ D) ≠ 0) : j '' C ≠ C := by
  intro hc
  apply ho
  rw [ha.plus hk hp hf he, h.identify hp hc ha hk hb hd, h.toOver.parity
    h.inv.injective.injOn, bit_double]

end TopologyByExample.FixedPointIndex.Cubical
