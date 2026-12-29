/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.Characters

/-!
# A regular sequence with finite image under its exponent

To avoid finitely many fibres of scalar multiplications of infinite image,
choose a translation separating the forbidden values for one coefficient.
For each other coefficient avoid the enlarged finite list that accounts for
both translates. A diagonal sequence then forces any annihilator of a
translated subsequence to have finite image.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.FinalRows

open Set Filter Topology TopologicalSpace Function

variable {G : Type} [AddCommGroup G]

private theorem avoid (Q : Finset ℕ) (H : ∀ q ∈ Q, (range fun x : G ↦ q • x).Infinite)
    (F : ℕ → Set G) (hF : ∀ q, (F q).Finite) :
    ∃ x : G, ∀ q ∈ Q, q • x ∉ F q := by
  classical
  induction Q using Finset.induction_on generalizing F with
  | empty => exact ⟨0, by simp⟩
  | @insert q Q _ ih =>
    obtain ⟨_, ⟨r, rfl⟩, hr⟩ := (H q (Finset.mem_insert_self ..)).exists_notMem_finite
      (((hF q).prod (hF q)).image (fun p : G × G ↦ p.1 - p.2))
    obtain ⟨x, hx⟩ := ih (fun i hi ↦ H i (Finset.mem_insert_of_mem hi))
      (fun i ↦ F i ∪ (fun y ↦ y - i • r) '' F i)
      (fun i ↦ (hF i).union ((hF i).image _))
    by_cases h : q • x ∈ F q
    · refine ⟨x + r, ?_⟩
      intro i hi hi'
      rcases Finset.mem_insert.mp hi with rfl | hi
      · exact hr ⟨(i • (x + r), i • x), ⟨hi', h⟩, by simp [smul_add]⟩
      · exact hx i hi (.inr ⟨i • (x + r), hi', by simp [smul_add]⟩)
    · refine ⟨x, ?_⟩
      intro i hi hi'
      rcases Finset.mem_insert.mp hi with rfl | hi
      · exact h hi'
      · exact hx i hi (.inl hi')

/-- In any infinite abelian group, some regular sequence has exponent
whose multiplication map has finite image. -/
theorem exists_regular_finite [Infinite G] :
    ∃ (m : ℕ) (s : ℕ → G), MixedGroups.Regular m s ∧ (range fun x : G ↦ m • x).Finite := by
  classical
  let R (a b : ℕ × G) := a.1 < b.1 ∧ ∀ q ≤ b.1,
    (range fun x : G ↦ q • x).Infinite → q • b.2 ≠ q • a.2
  have hnext (S : Finset (ℕ × G)) (_h : ∀ x ∈ S, True) :
      ∃ y, True ∧ ∀ x ∈ S, R x y := by
    let k := S.sup Prod.fst + 1
    let Q := (Finset.Iic k).filter (fun q ↦ (range fun x : G ↦ q • x).Infinite)
    obtain ⟨y, hy⟩ := avoid Q (fun i hi ↦ (Finset.mem_filter.mp hi).2)
      (fun q ↦ (fun z : ℕ × G ↦ q • z.2) '' (S : Set (ℕ × G)))
      (fun q ↦ S.finite_toSet.image _)
    refine ⟨(k, y), trivial, ?_⟩
    intro z hz
    refine ⟨Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) hz), ?_⟩
    intro q hq hi he
    exact hy q (Finset.mem_filter.mpr ⟨Finset.mem_Iic.mpr hq, hi⟩) ⟨z, hz, he.symm⟩
  obtain ⟨f, -, hf⟩ := exists_seq_of_forall_finset_exists (fun _ ↦ True) R hnext
  have hm : StrictMono fun n ↦ (f n).1 := fun _ _ h ↦ (hf _ _ h).1
  have hne (i j : ℕ) (hij : i < j) : (f j).2 ≠ (f i).2 := by
    have h1 : (range fun x : G ↦ 1 • x).Infinite := by
      simpa using (infinite_univ : (univ : Set G).Infinite)
    simpa only [one_smul] using (hf _ _ hij).2 1
      ((show 1 ≤ j by omega).trans (hm.id_le j)) h1
  obtain ⟨φ, a, m, hreg⟩ := MixedGroups.regular_subsequence (fun i ↦ (f i).2)
    (fun i j hij ↦ le_antisymm (not_lt.mp fun h ↦ hne j i h hij)
      (not_lt.mp fun h ↦ hne i j h hij.symm))
  refine ⟨m, _, hreg, ?_⟩
  by_contra hinf
  obtain ⟨n, hn⟩ := (φ.injective.nat_tendsto_atTop.eventually
    (eventually_ge_atTop (max (φ 0 + 1) m))).exists
  have hk (i : ℕ) : m • (f (φ i)).2 = m • a := by
    rw [← sub_eq_zero, ← smul_sub]
    exact hreg.kill i
  exact (hf (φ 0) (φ n) (le_max_left _ _ |>.trans hn)).2 m
    (((le_max_right _ _).trans hn).trans (hm.id_le _)) hinf ((hk n).trans (hk 0).symm)

end TopologyByExample.OpenProblems.Resolved.FinalRows
