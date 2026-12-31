/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Column

/-!
# Choosing the half with odd intersection number

The seam contributes no hits. In the two alternative capped walls
the contributions of the cap occur twice, hence cancel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}
  {A B C D E Q K : Set X} {i j : Axis}

omit [MetricSpace X] in
theorem hits_subset (π : X → Pt) (a : Pt) (S : Set X) : hits π a S ⊆ S := inter_subset_left

omit [MetricSpace X] in
theorem hits_mono (π : X → Pt) (a : Pt) (hs : S ⊆ T) : hits π a S ⊆ hits π a T :=
  inter_subset_inter_left _ hs

omit [MetricSpace X] in
theorem parity_image {Y : Type*} {ρ : Y → Pt} {f : X → Y}
    (hi : InjOn f S) (he : ∀ x ∈ S, ρ (f x) ∈ column a ↔ π x ∈ column a) :
    parity ρ a (f '' S) = parity π a S := by
  have eq : hits ρ a (f '' S) = f '' hits π a S := by
    ext y
    constructor
    · rintro ⟨⟨x, hx, rfl⟩, hy⟩
      exact ⟨x, ⟨hx, (he _ hx).mp hy⟩, rfl⟩
    rintro ⟨x, ⟨hx, hy⟩, rfl⟩
    exact ⟨⟨_, hx, rfl⟩, (he _ hx).mpr hy⟩
  rw [parity, parity, eq, (hi.mono (hits_subset ..)).ncard_image]

omit [MetricSpace X] in
theorem parity_add (hs : (hits π a S).Finite) (ht : (hits π a T).Finite)
    (he : ∀ x ∈ S ∩ T, π x ∉ column a) :
    parity π a (S ∪ T) = parity π a S + parity π a T := by
  have hd : Disjoint (hits π a S) (hits π a T) :=
    disjoint_left.mpr fun x hx hy ↦ he x ⟨hx.1, hy.1⟩ hx.2
  have he : hits π a (S ∪ T) = hits π a S ∪ hits π a T := union_inter_distrib_right ..
  unfold parity
  rw [he, ncard_union_eq hd hs ht, Nat.cast_add]

theorem Cut.hits (h : Cut π S T C A B) (hp : Sheet π) (ha : Fresh a) :
    (Cubical.hits π a A).Finite :=
  (h.crossing.left.finite_hits hp ha).subset (hits_mono π a h.split.subset)

theorem Cut.sum (h : Cut π S T C A B) (hp : Sheet π) (ha : Fresh a) :
    parity π a S = parity π a A + parity π a B := by
  have he := parity_add (h.hits hp ha) (h.swap.hits hp ha) (fun _ hx ↦
    h.crossing.missed hp ha (h.split.inter ▸ hx))
  rwa [h.split.union] at he

theorem Cut.plus (h : Cut π S T C A B) (k : Cut π T S C D E)
    (hp : Sheet π) (ha : Fresh a) (he : D ∩ S = C) :
    parity π a (A ∪ D) = parity π a A + parity π a D :=
  parity_add (h.hits hp ha) (k.hits hp ha) fun _ hx ↦
    h.crossing.missed hp ha (he ▸ ⟨hx.2, h.split.subset hx.1⟩)

theorem Cut.alternative (h : Cut π S T C A B) (k : Cut π T S C D E)
    (hp : Sheet π) (ha : Fresh a) (he : D ∩ S = C) (ho : parity π a S ≠ 0) :
    parity π a (A ∪ D) ≠ 0 ∨ parity π a (B ∪ D) ≠ 0 := by
  rw [h.plus k hp ha he, h.swap.plus k hp ha he]
  rw [h.sum hp ha] at ho
  by_contra! hh
  apply ho
  rw [Steps.bit_eq_of_add hh.1, Steps.bit_eq_of_add hh.2, bit_double]

end TopologyByExample.FixedPointIndex.Cubical
