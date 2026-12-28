/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerThin
public import TopologyByExample.Theorems.SparseTwin009

/-!
# Small sets of Cantor space are λ′-sets

Take an eventual bound on the first differences from a prescribed
countable set. Increasing that bound by a finite floor handles all
initial exceptions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

open Cardinal CardinalCharacteristics PiNat OpenProblems.Solutions.TbeOp0149

theorem small_lambda {Y : Set Cantor} (hy : #Y < boundingNumber) : LambdaPrime Y := by
  intro C hc
  rcases C.eq_empty_or_nonempty with rfl | hn
  · exact ⟨fun _ ↦ univ, fun _ ↦ isClosed_univ, fun _ ↦ disjoint_empty _,
      fun _ _ _ ↦ ⟨0, mem_univ _⟩⟩
  obtain ⟨c, rfl⟩ := hc.exists_eq_range hn
  let f (x : Y) (n : ℕ) := firstDiff x.val (c n)
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt
    (F := range f) (mk_range_le.trans_lt hy)
  let F (k : ℕ) : Set Cantor := ⋂ n, (cylinder (c n) (max k (g n) + 1))ᶜ
  refine ⟨F, fun _ ↦ isClosed_iInter fun n ↦
    (isOpen_cylinder (E := fun _ ↦ Bool) _ _).isClosed_compl, ?_, ?_⟩
  · intro k
    apply disjoint_left.mpr
    rintro _ hx ⟨n, rfl⟩
    exact mem_iInter.mp hx n (self_mem_cylinder _ _)
  intro y hy' hm
  let x : Y := ⟨y, hy'⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hg (f x) (mem_range_self x))
  let k := (Finset.range N).sup (f x)
  refine ⟨k, mem_iInter.mpr fun n hn ↦ ?_⟩
  have h : f x n ≤ max k (g n) := by
    rcases lt_or_ge n N with hl | hl
    · exact le_max_of_le_left (Finset.le_sup (f := f x) (Finset.mem_range.mpr hl))
    exact le_max_of_le_right (hN n hl)
  have he : y ≠ c n := fun e ↦ hm ⟨n, e.symm⟩
  exact (Nat.lt_succ_of_le h).not_ge ((mem_cylinder_iff_le_firstDiff he _).mp hn)

end TopologyByExample.SplitPower
