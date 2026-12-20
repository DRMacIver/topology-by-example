/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.Resolved.TopologicalGroups

/-!
# Finite partitions and the one-sided relation of TBE-OP-2143

Use the square shells in ℕ × ℕ, coded by the natural numbers. The ultrafilter q is
concentrated on row zero and induced by a free ultrafilter u on the columns.
Take an ultrafilter r outside the Rudin–Keisler images of q, and let p be the Fubini
sum of copies of u along r. Then p projects to r. Every p-large set P has a row
with u-many entries. For all sufficiently large column numbers n in that row of P,
shell n meets P. Inside each such shell we may choose the same number of entries
including the one in row zero. This gives a q-large set with the required counts.

The issue 46 annotation calls attention to the direction of the quantifiers. No
symmetry of the relation is assumed or deduced.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.FinitePartitionFubini

private def shell (k : ℕ) : Set ℕ :=
  {x | max (Nat.unpair x).1 (Nat.unpair x).2 = k}

private theorem shell_finite (k : ℕ) : (shell k).Finite := by
  refine (((finite_Iic k).prod (finite_Iic k)).image Nat.pairEquiv).subset ?_
  intro x hx
  exact ⟨Nat.unpair x, max_le_iff.mp (le_of_eq hx), Nat.pair_unpair x⟩

private theorem shell_disjoint : Pairwise fun i j ↦ Disjoint (shell i) (shell j) := by
  intro i j hij
  exact disjoint_left.mpr fun _ hi hj ↦ hij (Eq.trans (Eq.symm hi) hj)

private theorem shell_cover : ⋃ k, shell k = univ :=
  eq_univ_of_forall fun _ ↦ mem_iUnion.mpr ⟨_, rfl⟩

private theorem replace_shells (P : Set ℕ) :
    ∃ Q : Set ℕ, (∀ n, (P ∩ shell n).Nonempty → Nat.pair 0 n ∈ Q) ∧
      ∀ n, (P ∩ shell n).ncard = (Q ∩ shell n).ncard := by
  have aux (n : ℕ) : ∃ S ⊆ shell n, S.encard = (P ∩ shell n).encard ∧
      ((P ∩ shell n).Nonempty → Nat.pair 0 n ∈ S) := by
    by_cases h : (P ∩ shell n).Nonempty
    · have hs : {Nat.pair 0 n} ⊆ shell n := singleton_subset_iff.mpr (by simp [shell])
      obtain ⟨S, hS, hSn, he⟩ := exists_superset_subset_encard_eq hs
        (by rw [encard_singleton]; exact one_le_encard_iff_nonempty.mpr h)
        (encard_mono inter_subset_right)
      exact ⟨S, hSn, he, fun _ ↦ hS rfl⟩
    · exact ⟨_, inter_subset_right, rfl, fun hh ↦ (h hh).elim⟩
  choose S hs he hr using aux
  refine ⟨⋃ n, S n, fun n hn ↦ mem_iUnion.mpr ⟨n, hr n hn⟩, fun n ↦ ?_⟩
  have hi : (⋃ m, S m) ∩ shell n = S n := by
    refine Subset.antisymm ?_ (subset_inter (subset_iUnion S n) (hs n))
    rintro x ⟨hx, hn⟩
    obtain ⟨m, hm⟩ := mem_iUnion.mp hx
    have : m = n := by_contra fun h ↦ disjoint_left.mp (shell_disjoint h) (hs m hm) hn
    exact this ▸ hm
  rw [hi, ncard, ncard, he]

/-- TBE-OP-2143. A Fubini sum and a single row witness the one-directional statement. -/
public theorem proved : BetaNatAndUltrafilters.FinitePartitionEquivDiffersFromRk := by
  let u : Ultrafilter ℕ := Ultrafilter.of cofinite
  have hu : (u : Filter ℕ) ≤ cofinite := Ultrafilter.of_le _
  have free (m : ℕ) : (↑(u.map (Nat.pair m)) : Filter ℕ) ≤ cofinite := by
    have hi : Function.Injective (Nat.pair m) := by intro a b; simp
    exact hi.tendsto_cofinite.mono_left hu
  let q : BetaNatRemainder := ⟨u.map (Nat.pair 0), free 0⟩
  obtain ⟨r, hr⟩ := Solutions.TbeOp2874.exists_outside q.val
  let p := r.val.bind fun m ↦ u.map (Nat.pair m)
  have hp : (p : Filter ℕ) ≤ cofinite := by
    intro A hA
    change {m | A ∈ u.map (Nat.pair m)} ∈ r.val
    exact Filter.mem_of_superset univ_mem fun m _ ↦ free m hA
  have proj : p.map (fun n ↦ (Nat.unpair n).1) = r.val := by
    apply Ultrafilter.eq_of_le
    intro A hA
    change {m | {n | (Nat.unpair (Nat.pair m n)).1 ∈ A} ∈ u} ∈ r.val
    exact Filter.mem_of_superset hA fun m hm ↦
      Filter.mem_of_superset univ_mem fun n _ ↦ by simpa using hm
  refine ⟨⟨p, hp⟩, q, ⟨shell, shell, fun n ↦ ⟨shell_finite n, shell_finite n⟩,
    shell_cover, shell_disjoint, shell_cover, shell_disjoint, ?_⟩, ?_⟩
  · intro P hP
    obtain ⟨Q, hQ, he⟩ := replace_shells P
    refine ⟨Q, ?_, he⟩
    change {m | P ∈ u.map (Nat.pair m)} ∈ r.val at hP
    obtain ⟨m, hm⟩ := Filter.nonempty_of_mem hP
    change {n | Nat.pair m n ∈ P} ∈ u at hm
    have htail : Ici m ∈ u := hu (by rw [Nat.cofinite_eq_atTop]; exact Ici_mem_atTop _)
    change {n | Nat.pair 0 n ∈ Q} ∈ u
    exact Filter.mem_of_superset (inter_mem hm htail) fun n hn ↦
      hQ n ⟨Nat.pair m n, hn.1, by simp [shell, max_eq_right (show m ≤ n from hn.2)]⟩
  · rintro ⟨⟨f, hf⟩, _⟩
    change q.val.map f = p at hf
    rw [← hf, Ultrafilter.map_map] at proj
    exact hr _ proj

end TopologyByExample.OpenProblems.Resolved.FinitePartitionFubini
