/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteNaturalsPower

/-!
# Approximating natural-number powers by finite blocks of bits

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

open DiscreteNaturalsPower

variable {I : Type}

/-- Read the number of ones in the first n positions of a column. -/
def ones (n : ℕ) (d : I × ℕ → Bool) (i : I) : ℕ :=
  ((Finset.range n).filter (fun k ↦ d (i, k))).card

/-- Every finite prescription is realized by a finite initial block
of some member of any dense family of binary tables. -/
theorem coded_dense {D : Set (I × ℕ → Bool)} (hd : Dense D) :
    DenseRange (fun p : ℕ × D ↦ ones p.1 p.2.val) := by
  classical
  apply dense_iff_inter_open.mpr
  rintro U ho ⟨x, hx⟩
  obtain ⟨S, hS⟩ := exists_cylinder ho hx
  let n := S.sup x
  let E := S ×ˢ Finset.range n
  let b : I × ℕ → Bool := fun p ↦ decide (p.2 < x p.1)
  let V := (E : Set (I × ℕ)).pi fun p ↦ {b p}
  have hv : IsOpen V := isOpen_set_pi E.finite_toSet fun _ _ ↦ isOpen_discrete _
  obtain ⟨d, hvd, hd'⟩ := hd.inter_open_nonempty V hv ⟨b, fun _ _ ↦ rfl⟩
  refine ⟨ones n d, hS (mem_cylinder_iff.mpr ?_), ⟨(n, ⟨d, hd'⟩), rfl⟩⟩
  intro i hi
  have hb : x i ≤ n := Finset.le_sup hi
  have he : (Finset.range n).filter (fun k ↦ d (i, k)) = Finset.range (x i) := by
    ext k
    rw [Finset.mem_filter, Finset.mem_range, Finset.mem_range]
    by_cases hk : k < n
    · have eq : d (i, k) = b (i, k) :=
        hvd _ (Finset.mem_product.mpr ⟨hi, Finset.mem_range.mpr hk⟩)
      simp [eq, b, hk]
    simp [hk, not_lt_of_ge (hb.trans (le_of_not_gt hk))]
  rw [ones, he, Finset.card_range]

end TopologyByExample.WideDiscrete
