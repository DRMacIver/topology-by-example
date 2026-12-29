/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Fibres.Thick

/-!
# Evaluation on shifted generators

Every finite combination of shifted generators is determined by a single
term. Indeed, the latest assigned limit involved in such a combination is
independent of everything occurring before it, up to its required order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.Fibres

open MixedGroups

variable {G I : Type} [AddCommGroup G] [LinearOrder I]

/-- Sequences obtained by subtracting the assigned limits. -/
def shifts (A : System I G) :=
  Submodule.span ℤ (range (fun (j : I) n ↦ A.s j n - A.e j))

theorem shift_zero (A : System I G) (n : ℕ) {x : ℕ → G}
    (hx : x ∈ shifts A) (hz : x n = 0) : x = 0 := by
  classical
  let v (j : I) (n : ℕ) := A.s j n - A.e j
  obtain ⟨u, rfl⟩ := Finsupp.mem_span_range_iff_exists_finsupp.mp
    (show x ∈ Submodule.span ℤ (range v) from hx)
  change (∑ j ∈ u.support, u j • v j) n = 0 at hz
  change (∑ j ∈ u.support, u j • v j) = 0
  let T := u.support.filter fun j ↦ u j • v j ≠ 0
  have ht : ∑ j ∈ T, u j • v j = ∑ j ∈ u.support, u j • v j :=
    Finset.sum_subset (Finset.filter_subset _ _) fun j hj hn ↦
      by_contra fun h ↦ hn (Finset.mem_filter.mpr ⟨hj, h⟩)
  rw [← ht] at hz ⊢
  by_contra hne
  have hn : T.Nonempty := Finset.nonempty_of_sum_ne_zero hne
  let i := T.max' hn
  have hi := T.max'_mem hn
  have hm (j : I) (hj : j ∈ T.erase i) : u j • v j n ∈ A.H i := by
    obtain ⟨hne, hj⟩ := Finset.mem_erase.mp hj
    apply A.monotone (lt_of_le_of_ne (T.le_max' j hj) hne)
    exact (A.reach j).zsmul_mem ((A.reach j).sub_mem
      ((le_sup_left : A.H j ≤ A.reach j) (A.mem _ _)) (A.mem_reach _)) _
  have he : u i • A.e i ∈ A.H i := by
    rw [← Finset.sum_erase_add _ _ hi, Pi.add_apply, Finset.sum_apply] at hz
    change (∑ j ∈ T.erase i, u j • v j n) + u i • (A.s i n - A.e i) = 0 at hz
    rw [smul_sub, ← add_sub_assoc, sub_eq_zero] at hz
    rw [← hz]
    exact (A.H i).add_mem ((A.H i).sum_mem hm) ((A.H i).zsmul_mem (A.mem _ _) _)
  obtain ⟨k, hk⟩ := A.free i _ he
  apply (Finset.mem_filter.mp hi).2
  funext m
  change u i • (A.s i m - A.e i) = 0
  rw [hk, mul_comm, mul_smul, natCast_zsmul, smul_sub, A.kill_seq, A.kill, sub_zero, smul_zero]

theorem shift_injective (A : System I G) (n : ℕ) :
    Injective (fun x : shifts A ↦ x.val n) := by
  intro x y he
  exact Subtype.ext (sub_eq_zero.mp (shift_zero A n
    ((shifts A).sub_mem x.property y.property) (sub_eq_zero.mpr he)))

end TopologyByExample.OpenProblems.Resolved.Fibres
