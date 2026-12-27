/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinCross
public import TopologyByExample.Spaces.LeptinBaire

/-!
# Two obstructions to complete normality

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

variable {I J : Type}

/-- A countable family of fresh rows versus uncountably many columns. -/
theorem not_complete_rows [Uncountable I] [Infinite J] :
    ¬CompletelyNormalSpace (Power I J) := by
  intro h
  let e := Infinite.natEmbedding J
  let i := Classical.arbitrary I
  let f (n : ℕ) := (e (n+1), i)
  let g (a : I) := (e 0, a)
  have hd (n : ℕ) (a : I) : f n ≠ g a := fun h ↦
    Nat.succ_ne_zero n (e.injective (congrArg Prod.fst h))
  obtain ⟨R, A, S, B, ha, _, hv⟩ := cross hd
  obtain ⟨a, ha'⟩ := (fresh (countable_iUnion ha)).nonempty
  have hi : Function.Injective (fun n : ℕ ↦ e (n+1)) := e.injective.comp Nat.succ_injective
  obtain ⟨n, hn⟩ := ((S a).finite_toSet.preimage hi.injOn).exists_notMem
  exact (hv n a).elim (fun t ↦ ha' (mem_iUnion.mpr ⟨n, t.2⟩)) fun t ↦ hn t.1

/-- A row in which countable tests at ℵ₁ columns leave further columns free. -/
theorem not_complete_columns [Nonempty J] (hi : ℵ₁ < #I) :
    ¬CompletelyNormalSpace (Power I J) := by
  intro h
  obtain ⟨T, ht, he⟩ := le_mk_iff_exists_subset.mp
    (hi.le.trans_eq (mk_univ (α := I)).symm)
  let j := Classical.arbitrary J
  let f (i : T) := (j, i.val)
  let g (i : ↥(Tᶜ)) := (j, i.val)
  have hd (m : T) (n : ↥(Tᶜ)) : f m ≠ g n :=
    fun he ↦ n.property ((show m.val = n.val from congrArg Prod.snd he) ▸ m.property)
  obtain ⟨R, A, S, B, ha, hb, hv⟩ := cross hd
  have hc : #(⋃ m, A m) ≤ ℵ₁ := (mk_iUnion_le _).trans
    (mul_le_of_le aleph0_lt_aleph_one.le he.le (ciSup_le' fun m ↦
      (ha m).le_aleph0.trans aleph0_lt_aleph_one.le))
  have hu := (mk_union_le T (⋃ m, A m)).trans
    ((add_le_add he.le hc).trans_eq (add_eq_self aleph0_lt_aleph_one.le))
  have hn : ¬ (Set.univ : Set I) ⊆ T ∪ ⋃ m, A m := fun h ↦
    hi.not_ge ((mk_univ (α := I)).symm.trans_le ((mk_le_mk_of_subset h).trans hu))
  obtain ⟨a, _, ha'⟩ := Set.not_subset.mp hn
  let n : ↥(Tᶜ) := ⟨a, fun h ↦ ha' (Or.inl h)⟩
  have hT : T ⊆ B n := by
    intro b hb
    let m : T := ⟨b, hb⟩
    exact ((hv m n).resolve_left fun ht ↦ ha' (Or.inr (mem_iUnion.mpr ⟨m, ht.2⟩))).2
  exact aleph0_lt_aleph_one.not_ge (he.symm.trans_le
    ((mk_le_mk_of_subset hT).trans (hb n).le_aleph0))

end TopologyByExample.Leptin
