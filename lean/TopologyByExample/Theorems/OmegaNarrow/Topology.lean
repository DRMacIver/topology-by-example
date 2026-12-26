/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OmegaNarrow.Group
public import TopologyByExample.Theorems.PSpaces
public import Mathlib.Topology.Algebra.FilterBasis
import Mathlib.Topology.Algebra.Group.Pointwise

/-!
# The topology of agreement on countable initial segments

Boundedness of countable families yields the P-space property, and countability
of each projected group gives ω-narrowness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.OmegaNarrow

noncomputable section

/-- The kernels of the projections as a group filter basis. -/
@[instance_reducible] def basis : GroupFilterBasis G where
  sets := range fun a ↦ (tail a : Set G)
  nonempty := ⟨_, ⊥, rfl⟩
  inter_sets := by
    rintro _ _ ⟨a, rfl⟩ ⟨b, rfl⟩
    exact ⟨_, ⟨max a b, rfl⟩, fun _ h ↦
      ⟨tail_mono (le_max_left a b) h, tail_mono (le_max_right a b) h⟩⟩
  one' := by
    rintro _ ⟨a, rfl⟩
    exact (tail a).one_mem
  mul' := by
    rintro _ ⟨a, rfl⟩
    refine ⟨_, ⟨a, rfl⟩, ?_⟩
    rintro _ ⟨x, hx, y, hy, rfl⟩
    exact (tail a).mul_mem hx hy
  inv' := by
    rintro _ ⟨a, rfl⟩
    exact ⟨_, ⟨a, rfl⟩, fun _ h ↦ (tail a).inv_mem h⟩
  conj' := by
    rintro x _ ⟨a, rfl⟩
    refine ⟨_, ⟨a, rfl⟩, fun y hy ↦ ?_⟩
    change x * y * x⁻¹ ∈ tail a
    rwa [mul_comm x, mul_inv_cancel_right]

instance : TopologicalSpace G := basis.topology

instance : IsTopologicalGroup G := basis.isTopologicalGroup

theorem tail_mem (a : OmegaOne) : (tail a : Set G) ∈ 𝓝 (1 : G) :=
  basis.mem_nhds_one ⟨a, rfl⟩

instance : T2Space G := by
  refine IsTopologicalGroup.t2Space_of_one_sep fun x hx ↦ ?_
  by_contra! h
  apply hx
  apply coords_injective
  funext t
  obtain ⟨a, ha⟩ := exists_gt t
  exact congrFun (show proj a x = 1 from h _ (tail_mem a)) ⟨t, ha⟩

instance : PSpace G where
  isOpen_of_isGδ s hs := by
    obtain ⟨U, ho, rfl⟩ := hs.eq_iInter_nat
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    have hU (n : ℕ) : ∃ a, (fun y ↦ x * y) '' (tail a : Set G) ⊆ U n := by
      obtain ⟨_, ⟨a, rfl⟩, h⟩ := (basis.nhds_hasBasis x).mem_iff.mp
        ((ho n).mem_nhds (mem_iInter.mp hx n))
      exact ⟨a, h⟩
    choose a ha using hU
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
    refine (basis.nhds_hasBasis x).mem_iff.mpr ⟨_, ⟨b, rfl⟩, subset_iInter fun n ↦ ?_⟩
    exact (image_mono (show (tail b : Set G) ⊆ tail (a n) from
      tail_mono (hb (mem_range_self n)))).trans (ha n)

/-- Every identity neighbourhood has countably many left translates covering the group. -/
theorem countable_cover (U : Set G) (hU : U ∈ 𝓝 (1 : G)) :
    ∃ C : Set G, C.Countable ∧ ⋃ d ∈ C, (fun x ↦ d * x) '' U = univ := by
  obtain ⟨_, ⟨a, rfl⟩, h⟩ := basis.nhds_one_hasBasis.mem_iff.mp hU
  let := (countable_proj a).to_subtype
  refine ⟨range (rangeSplitting (proj a)), countable_range _, eq_univ_iff_forall.mpr fun x ↦ ?_⟩
  let d := rangeSplitting (proj a) (rangeFactorization (proj a) x)
  have hd : proj a d = proj a x := apply_rangeSplitting _ _
  refine mem_iUnion₂.mpr ⟨d, mem_range_self _, d⁻¹ * x, h ?_, mul_inv_cancel_left _ _⟩
  change proj a (d⁻¹ * x) = 1
  rw [map_mul, map_inv, hd, inv_mul_cancel]

end
end TopologyByExample.OmegaNarrow
