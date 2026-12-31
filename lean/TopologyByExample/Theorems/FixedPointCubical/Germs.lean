/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Model

/-!
# Gluing the germs of the chosen side

If prescribed set germs can be represented locally near each point
of a compact set, one set represents them simultaneously. Use
closed shrinks so that only the pieces containing a point can affect
its germ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

private def Patches (S : Set X) (m : X → X → Prop) (A : Set X) : Prop :=
  ∃ K V : Set X, IsClosed K ∧ A ⊆ interior K ∧
    ∀ x ∈ S ∩ K, ∀ᶠ y in 𝓝 x, y ∈ K → (y ∈ V ↔ m x y)

private theorem absent_or_patch {K V : Set X} {m : X → X → Prop}
    (hk : IsClosed K) (hv : ∀ x ∈ S ∩ K, ∀ᶠ y in 𝓝 x, y ∈ K → (y ∈ V ↔ m x y))
    (hx : x ∈ S) : ∀ᶠ y in 𝓝 x, y ∈ K → (y ∈ V ↔ m x y) := by
  by_cases he : x ∈ K
  · exact hv x ⟨hx, he⟩
  filter_upwards [hk.isOpen_compl.mem_nhds he] with y hy h'
  exact (hy h').elim

private theorem Patches.union {m : X → X → Prop} {A B : Set X}
    (ha : Patches S m A) (hb : Patches S m B) : Patches S m (A ∪ B) := by
  obtain ⟨K, V, hk, hA, hv⟩ := ha
  obtain ⟨L, W, hl, hB, hw⟩ := hb
  refine ⟨K ∪ L, (K ∩ V) ∪ (L ∩ W), hk.union hl, ?_, fun x hx ↦ ?_⟩
  · exact union_subset (hA.trans (interior_mono subset_union_left))
      (hB.trans (interior_mono subset_union_right))
  filter_upwards [absent_or_patch hk hv hx.1, absent_or_patch hl hw hx.1] with y hy hz he
  grind

theorem glue_germs (hs : IsCompact S) (m : X → X → Prop)
    (hl : ∀ x ∈ S, ∃ V : Set X, ∀ᶠ y in 𝓝 x, y ∈ S → ∀ᶠ z in 𝓝 y, z ∈ V ↔ m y z) :
    ∃ V : Set X, ∀ x ∈ S, ∀ᶠ y in 𝓝 x, y ∈ V ↔ m x y := by
  have hp : Patches S m S := by
    refine hs.induction_on (p := Patches S m) ⟨∅, ∅, isClosed_empty, empty_subset _, by simp⟩
      ?_ (fun _ _ ↦ Patches.union) ?_
    · rintro A B h ⟨K, V, hk, hb, hv⟩
      exact ⟨K, V, hk, h.trans hb, hv⟩
    intro x hx
    obtain ⟨V, hv⟩ := hl _ hx
    obtain ⟨r, hr, he⟩ := Metric.nhds_basis_closedBall.mem_iff.mp hv
    exact ⟨interior (closedBall x r), mem_nhdsWithin_of_mem_nhds
      (interior_mem_nhds.mpr (closedBall_mem_nhds _ hr)),
      closedBall x r, V, isClosed_closedBall, Subset.rfl, fun y hy ↦
        (he hy.2 hy.1).mono (fun _ h _ ↦ h)⟩
  obtain ⟨K, V, -, hK, hv⟩ := hp
  refine ⟨V, fun x hx ↦ ?_⟩
  have h' := mem_interior_iff_mem_nhds.mp (hK hx)
  filter_upwards [h', hv x ⟨hx, mem_of_mem_nhds h'⟩] with y hy he
  exact he hy

end TopologyByExample.FixedPointIndex.Cubical
