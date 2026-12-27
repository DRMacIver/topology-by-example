/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Dynamics.FixedPoints.Topology
public import Mathlib.Topology.Compactness.Compact
import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Data.Set.Finite.Lattice

/-!
# Orbit closures inside completely invariant open sets

If a subsequence along an arithmetic progression converges to a
point of a completely invariant open set, the entire orbit, including
all its limit points, lies in that set. The proof uses compactness
of a convergent sequence with its limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [T2Space X] {f : X → X} {x b : X}
  {p j : ℕ} {U : Set X}

/-- Cover the closure of the full orbit by finitely many images of
one compact set, together with a finite initial segment. -/
theorem closure_range_iterate_subset_images {K : Set X} (hf : Continuous f) (hp : 0 < p)
    (hk : IsCompact K) (h : ∀ n : ℕ, f^[p * n + j] x ∈ K) :
    closure (range fun n : ℕ ↦ f^[n] x) ⊆
      (fun n : ℕ ↦ f^[n] x) '' Iio j ∪ ⋃ i ∈ Iio p, f^[i] '' K := by
  refine closure_minimal ?_ (((finite_Iio j).image _).isClosed.union
    ((finite_Iio p).isCompact_biUnion fun i _ ↦ hk.image (hf.iterate i)).isClosed)
  rintro _ ⟨n, rfl⟩
  rcases lt_or_ge n j with hn | hn
  · exact Or.inl (mem_image_of_mem _ hn)
  · refine Or.inr (mem_iUnion₂.mpr ⟨(n - j) % p, Nat.mod_lt _ hp, _, h ((n - j) / p), ?_⟩)
    rw [← iterate_add_apply, ← add_assoc, Nat.mod_add_div, Nat.sub_add_cancel hn]

/-- Convergence along any arithmetic progression into a completely
invariant open set puts the full orbit closure there. -/
theorem closure_range_iterate_subset_of_tendsto (hf : Continuous f) (ho : IsOpen U)
    (hm : ∀ y, f y ∈ U ↔ y ∈ U) (hp : 0 < p) (hb : b ∈ U)
    (ht : Tendsto (fun n : ℕ ↦ f^[p * n + j] x) atTop (𝓝 b)) :
    closure (range fun n : ℕ ↦ f^[n] x) ⊆ U := by
  have hmem (n : ℕ) : f^[n] x ∈ U ↔ x ∈ U := by
    induction n with
    | zero => rfl
    | succ n ih => rw [iterate_succ_apply', hm, ih]
  obtain ⟨k, hk⟩ := (ht.eventually (ho.eventually_mem hb)).exists
  have hall (n) : f^[n] x ∈ U := (hmem n).mpr ((hmem _).mp hk)
  have hmap : MapsTo f U U := fun y hy ↦ (hm y).mpr hy
  refine (closure_range_iterate_subset_images hf hp ht.isCompact_insert_range
    (j := j) (x := x) (fun n ↦ mem_insert_of_mem _ (mem_range_self n))).trans ?_
  refine union_subset (image_subset_iff.mpr (fun n _ ↦ hall n)) (iUnion₂_subset fun i _ ↦ ?_)
  refine image_subset_iff.mpr fun y hy ↦ hmap.iterate i ?_
  rcases hy with rfl | ⟨n, rfl⟩
  · exact hb
  · exact hall _

end TopologyByExample
