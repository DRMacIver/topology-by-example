/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Paths.Tuples.Core
import TopologyByExample.Theorems.Transversal.Paths.Cones

/-!
# Labels of a convergent subsequence of hits

At an infinite-support path, the presence of a late one forces a
lower bound on the length of any word whose extension has the same
prefix. The convergence of labels therefore enforces all the tests
attached to a matching assignment.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.Transversal.Paths.Tuples

open CardinalCharacteristics ScaleSets

variable {I : Type} {f : BoundingIndex → ℕ → ℕ}

private theorem eventually_cone {v : ℕ → D} {w : Path}
    (hw : w ∉ ScaleSets.finiteSupport)
    (ht : Tendsto (fun n ↦ extend (v n).1) atTop (𝓝 w)) (k : ℕ) :
    ∀ᶠ n in atTop, v n ∈ cone w k := by
  obtain ⟨j, hj, hkj⟩ := (show (ScaleSets.support w).Infinite from hw).exists_gt k
  have hs := (PiNat.isOpen_cylinder (fun _ ↦ Bool) w (j + 1)).eventually_mem
    (PiNat.self_mem_cylinder w _)
  filter_upwards [ht.eventually hs] with n hn
  have he := PiNat.mem_cylinder_iff.mp hn
  have hlen : j < (v n).1.1 := by
    by_contra h
    have hh : extend (v n).1 j = true := (he j j.lt_succ_self).trans hj
    rw [extend, dite_eq_right h] at hh
    contradiction
  exact ⟨(hkj.trans hlen).le, fun l hl ↦ he l (hl.trans (hkj.trans j.lt_succ_self))⟩

variable {A : Set (I → D)} {x : ℕ → I → D} {z : I → Path}

/-- At every coordinate, a limiting label of hits in a bounded set has
finite support or codes a term of the scale. -/
theorem valid_limit (ha : BoundedTuples f A) (hx : ∀ n, x n ∈ A)
    (ht : Tendsto (labels ∘ x) atTop (𝓝 z)) : Valid f z := by
  intro j
  by_contra h
  obtain ⟨k, hk⟩ := (ha j).1.1 (z j) h
  obtain ⟨n, hn⟩ := (eventually_cone (v := fun n ↦ x n j)
    (show z j ∉ ScaleSets.finiteSupport from fun hh ↦ h (.inl hh))
    (tendsto_pi_nhds.mp ht j) k).exists
  exact disjoint_left.mp hk (mem_image_of_mem _ (hx n)) hn

private theorem eventually_low (hf : Scale f) (ha : BoundedTuples f A) (hx : ∀ n, x n ∈ A)
    (ht : Tendsto (labels ∘ x) atTop (𝓝 z)) (j : I) :
    ∀ᶠ n in atTop, ∀ i, z j = code f i → (x n j).2 ≤ f i (x n j).1.1 := by
  by_cases hj : ∃ i, z j = code f i
  · obtain ⟨i, hi⟩ := hj
    obtain ⟨k, hk⟩ := (ha j).1.2 i
    have he := eventually_cone (v := fun n ↦ x n j) (hf.infinite i)
      (hi ▸ tendsto_pi_nhds.mp ht j) k
    filter_upwards [he] with n hn b hb
    have hbi := hf.injective (hb.symm.trans hi)
    rw [hbi]
    exact hk _ (mem_image_of_mem _ (hx n)) hn
  exact Eventually.of_forall fun _ i hi ↦ (hj ⟨i, hi⟩).elim

/-- A sequence in a bounded set whose labels converge to a matching
centre eventually belongs to every test at this centre. -/
theorem eventually_test [Finite I] (hf : Scale f) (ha : BoundedTuples f A)
    (hx : ∀ n, x n ∈ A) (ht : Tendsto (labels ∘ x) atTop (𝓝 z))
    {a : Assignment I} (hm : Matches f a z) (l : ℕ) :
    ∀ᶠ n in atTop, x n ∈ test f a z l := by
  have hs := (isOpen_prefixBox z l).eventually_mem (fun _ _ _ ↦ rfl)
  filter_upwards [ht.eventually hs, eventually_all.mpr (eventually_low hf ha hx ht)]
    with n hn h
  exact ⟨fun j i hi ↦ h j i (hm j i hi), hn⟩

end TopologyByExample.Alpha.Transversal.Paths.Tuples
