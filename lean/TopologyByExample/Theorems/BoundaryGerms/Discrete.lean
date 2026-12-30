/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundaryGerms.Frontiers
public import TopologyByExample.Theorems.DiscreteCovers
import Mathlib.Data.Nat.Pairing
import Mathlib.Tactic.TypeStar

/-!
# Discrete covers obstruct common closure points

For each member of a discrete cover keep a countable
coordinate-dense part and add all points over the exterior.
The resulting dense coordinate sets remain dense after one
deletion. Over a common limit avoiding the frontiers these
deletions are incompatible with discreteness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace Coordinates

open UltrafilterRows

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [PolishSpace Y] [PerfectSpace Y] [Nonempty Y] {e : X → Y}

theorem dense_case (h : CommonClosure e) (hi : Injective e) (he : Continuous e)
    (hd : DenseRange e) : ¬ SigmaDiscreteSpace X := by
  intro hσ
  obtain ⟨D, hu, hD⟩ := SigmaDiscreteSpace.out (X := X)
  choose A ha hc hm using fun n ↦ CommonClosure.approximate hi (D n)
  let F (n : ℕ) := closure (e '' D n)
  let R (n : ℕ) := A n ∪ e ⁻¹' (F n)ᶜ
  have hr (n : ℕ) : Dense (e '' R n) := by
    intro y
    refine closure_minimal ?_ isClosed_closure (hd y)
    rintro _ ⟨x, rfl⟩
    by_cases hx : e x ∈ F n
    · exact closure_mono (image_mono subset_union_left) (hm n hx)
    exact subset_closure (mem_image_of_mem _ (Or.inr hx))
  obtain ⟨K, hk, hn, hs⟩ := avoid F (fun n ↦ isClosed_closure)
  obtain ⟨_, x₀, rfl⟩ := (show Dense (range e) from hd).nonempty
  obtain ⟨a, heq⟩ := ((countable_iUnion hc).insert x₀).exists_eq_range (insert_nonempty _ _)
  let T (m : ℕ) := R m.unpair.1 \ {a m.unpair.2}
  have hT (m : ℕ) : K ⊆ closure (e '' T m) := by
    rw [show T m = R m.unpair.1 \ {a m.unpair.2} from rfl, image_sdiff hi, image_singleton]
    exact fun _ _ ↦ (hr _).sdiff_singleton _ _
  obtain ⟨x, hx, ht⟩ := near h hi he T hk hn hT
  obtain ⟨i, hxi⟩ := iUnion_eq_univ_iff.mp hu x
  obtain ⟨U, ho, hU⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (hD i) x hxi
  have hxU : x ∈ U :=
    (show x ∈ U ∩ D i from hU.symm.subset (mem_singleton _)).1
  have hxF := hs i (show e x ∈ K ∩ F i from
    ⟨hx, subset_closure (mem_image_of_mem _ hxi)⟩)
  have hmem (j : ℕ) : x ∈ A i ∧ x ≠ a j := by
    have h' : x ∈ closure (R i \ {a j}) := by simpa [T] using ht (Nat.pair i j)
    obtain ⟨y, ⟨hy, hy'⟩, hR, hn⟩ := mem_closure_iff.mp h' _
      (ho.inter (isOpen_interior.preimage he)) ⟨hxU, hxF⟩
    have hA := hR.resolve_right (fun hh ↦ hh (interior_subset hy'))
    have hyx : y = x := hU.subset ⟨hy, ha i hA⟩
    exact hyx ▸ ⟨hA, hn⟩
  have hxA : x ∈ range a := heq.subset (Or.inr (mem_iUnion.mpr ⟨i, (hmem 0).1⟩))
  obtain ⟨j, hj⟩ := hxA
  exact (hmem j).2 hj.symm

end Coordinates

end TopologyByExample.BoundaryGerms
