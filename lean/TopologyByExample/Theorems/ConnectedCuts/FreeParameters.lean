/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.NoUnions
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Avoiding the coset ring on free coordinates

An affine map whose linear part is coordinatewise multiplication by
an infinitely supported function takes a residual set of inputs outside
the coset ring. A cylinder of bad inputs would absorb all perturbations
supported on the remaining free coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Lift

open scoped Function

theorem perturbation {S : Set Coordinate} (h : S.Infinite) :
    ∃ u : Bits, support u ⊆ S ∧ u ∉ ring := by
  let e := h.natEmbedding _
  let A := fun n : ℕ ↦ ({(e n).val} : Set Coordinate)
  have hd : Pairwise (Disjoint on A) := by
    intro i j hij
    exact disjoint_singleton.mpr fun he ↦ hij (e.injective (Subtype.ext he))
  obtain ⟨J, hj⟩ := exists_union_notMem_ring hd (fun _ ↦ singleton_nonempty _)
  refine ⟨_, ?_, hj⟩
  intro x hx
  by_contra hn
  apply hx
  rw [mark_apply, ite_eq_right]
  intro hm
  obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp hm
  exact hn ((show x = (e i).val from hi).symm ▸ (e i).property)

theorem free_dense (a v : Bits) (hv : (support v).Infinite) :
    Dense {t : Bits | a + t * v ∉ ring} := by
  apply dense_iff_inter_open.mpr
  rintro U ho ⟨t, ht⟩
  by_cases h : a + t * v ∈ ring
  · have hn := ho.mem_nhds ht
    rw [nhds_pi, Filter.mem_pi] at hn
    obtain ⟨F, hf, D, hd, hu⟩ := hn
    obtain ⟨u, hs, hr⟩ := perturbation (hv.sdiff hf)
    refine ⟨t + u, hu ?_, ?_⟩
    · intro i hi
      have he : u i = 0 := Classical.byContradiction fun he ↦ (hs he).2 hi
      rw [Pi.add_apply, he, add_zero]
      exact mem_of_mem_nhds (hd i)
    · have he : u * v = u := by
        funext i
        by_cases hi : u i = 0
        · rw [Pi.mul_apply, hi, zero_mul]
        · rw [Pi.mul_apply, (bit_cases (v i)).resolve_left (hs hi).1, mul_one]
      intro h'
      have hm := ring.add_mem h h'
      rw [add_mul, he, ← add_assoc a, ← add_assoc, ZModModule.add_self, zero_add] at hm
      exact hr hm
  · exact ⟨t, ht, h⟩

theorem continuous_affine (a v : Bits) : Continuous (fun t : Bits ↦ a + t * v) := by
  refine continuous_pi fun i ↦ ?_
  have hc : Continuous (fun x : Scalar ↦ a i + x * v i) := continuous_of_discreteTopology
  exact hc.comp (continuous_apply i)

theorem simultaneous {ι : Type*} [Countable ι] (a v : ι → Bits)
    (hv : ∀ i, (support (v i)).Infinite) :
    Dense {t : Bits | ∀ i, a i + t * v i ∉ ring} := by
  let D (p : ι × ℕ) := {t : Bits | a p.1 + t * v p.1 ∉ pieces p.2}
  have ho (p : ι × ℕ) : IsOpen (D p) :=
    ((pieces_compact p.2).isClosed.preimage (continuous_affine (a p.1) (v p.1))).isOpen_compl
  have hd (p : ι × ℕ) : Dense (D p) := by
    refine (free_dense (a p.1) (v p.1) (hv p.1)).mono ?_
    intro t ht he
    exact ht (mem_of_piece he)
  refine (dense_iInter_of_isOpen ho hd).mono ?_
  intro t ht i hi
  obtain ⟨n, hn⟩ := mem_ring_iff.mp hi
  exact mem_iInter.mp ht (i, n) hn

end Lift

end TopologyByExample.ConnectedCuts.Boolean
