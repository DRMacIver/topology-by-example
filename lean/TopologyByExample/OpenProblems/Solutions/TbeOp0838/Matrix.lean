/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0838.Interface
import TopologyByExample.OpenProblems.Solutions.TbeOp0838.Blocks
import Mathlib.Analysis.Real.Cardinality

/-!
# Realizing a countable matrix of interval values

For each countable tuple, choose countably many binary coordinates which
distinguish its entries. List the corresponding strings with repetitions,
using the same enumeration of positions for every tuple. After thinning,
the coordinates and the list are fixed. A table of outputs indexed by
pairs of list positions now decodes the required matrix.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal Order
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0838

private abbrev Bits := ℕ × ℕ → Bool
private abbrev Scheme := (ℕ × ℕ → Ix M) × (ℕ → Bits)
private abbrev Table := Scheme × (ℕ → ℕ → unitInterval)

private theorem fun_small {D E : Type} [Countable D] (h : #E ≤ M) : #(D → E) ≤ M := by
  rw [mk_arrow, lift_id, lift_id]
  exact (power_le_power_right h).trans ((power_le_power_left regular_M.ne_zero
    mk_le_aleph0).trans countable_power_M.le)

private theorem scheme_small : #Scheme ≤ M := by
  rw [mk_prod, lift_id, lift_id]
  exact mul_le_of_le large_M.le (fun_small (mk_ix M).le)
    (fun_small (fun_small (mk_le_aleph0.trans large_M.le)))

private theorem table_small : #Table ≤ M := by
  rw [mk_prod, lift_id, lift_id]
  exact mul_le_of_le large_M.le scheme_small
    (fun_small (fun_small (mk_unitInterval.le.trans ((le_succ 𝔠).trans (le_succ K)))))

/-- Read a countable list of bits from the binary code of an index. -/
private def bits (z : Index ↪ (Ix M → Bool)) (u : ℕ × ℕ → Ix M) (x : Index) : Bits :=
  z x ∘ u

private theorem distinguish (z : Index ↪ (Ix M → Bool)) {P : Type}
    (p : ℕ → P) (hp : Function.Surjective p) (a : P → Index) (ha : Function.Injective a) :
    ∃ q : Scheme, Function.Injective (bits z q.1 ∘ a) ∧ ∀ n, q.2 n = bits z q.1 (a (p n)) := by
  classical
  have aux (d : ℕ × ℕ) :
      ∃ x, p d.1 ≠ p d.2 → z (a (p d.1)) x ≠ z (a (p d.2)) x := by
    by_cases h : p d.1 = p d.2
    · exact ⟨Classical.arbitrary _, fun h' ↦ (h' h).elim⟩
    obtain ⟨x, hx⟩ := Function.ne_iff.mp (z.injective.ne (ha.ne h))
    exact ⟨x, fun _ ↦ hx⟩
  choose u hu using aux
  refine ⟨⟨u, bits z u ∘ a ∘ p⟩, ?_, fun _ ↦ rfl⟩
  intro i j hij
  obtain ⟨m, rfl⟩ := hp i
  obtain ⟨n, rfl⟩ := hp j
  exact by_contra fun h ↦ hu (m, n) h (congrFun hij (m, n))

/-- Choose a position representing the index when its bits occur in the scheme. -/
private noncomputable def decode (z : Index ↪ (Ix M → Bool)) (q : Scheme) (x : Index) :=
  Function.invFun q.2 (bits z q.1 x)

private theorem decode_spec (z : Index ↪ (Ix M → Bool)) {P : Type} {p : ℕ → P}
    (hp : Function.Surjective p) {a : P → Index} {q : Scheme}
    (hinj : Function.Injective (bits z q.1 ∘ a)) (hq : ∀ n, q.2 n = bits z q.1 (a (p n)))
    (i : P) : p (decode z q (a i)) = i := by
  apply hinj
  change bits z q.1 (a (p (decode z q (a i)))) = bits z q.1 (a i)
  rw [← hq]
  apply Function.invFun_eq
  obtain ⟨n, rfl⟩ := hp i
  exact ⟨n, hq n⟩

/-- Every prescribed matrix is realized between two countable tuples whose
coordinates are bounded below by their indices in a family of full size. -/
public theorem exists_matrix :
    ∃ c : Index → Index → unitInterval, ∀ (P : Type) [Countable P] [Nonempty P]
      (a : Index → P → Index) (S : Set Index), #S = L →
      (∀ i ∈ S, Function.Injective (a i) ∧ ∀ s, i ≤ a i s) →
      ∀ m : P → P → unitInterval, ∃ i ∈ S, ∃ j ∈ S, i < j ∧
        ∀ s t, a i s < a j t ∧ c (a i s) (a j t) = m s t := by
  classical
  obtain ⟨z⟩ : Nonempty (Index ↪ (Ix M → Bool)) := by
    apply (Cardinal.le_def _ _).mp
    rw [mk_ix, ← Cardinal.power_def, mk_bool, mk_ix]
    exact succ_le_of_lt (cantor _)
  obtain ⟨e⟩ : Nonempty (Table ↪ Ix M) :=
    (Cardinal.le_def _ _).mp (table_small.trans_eq (mk_ix M).symm)
  obtain ⟨g, hg⟩ := exists_block_color
  let val (t : Table) (x y : Index) := t.2 (decode z t.1 x) (decode z t.1 y)
  refine ⟨fun x y ↦ val (Function.invFun e (g x y)) x y, ?_⟩
  intro P _ _ a S hs ha m
  obtain ⟨p, hp⟩ := exists_surjective_nat P
  choose! q hq hv using fun i (hi : i ∈ S) ↦ distinguish z p hp (a i) (ha i hi).1
  obtain ⟨r, hr⟩ := thin hs q (scheme_small.trans_lt (lt_succ _))
  let T := S ∩ q ⁻¹' {r}
  have hd (i) (hi : i ∈ T) (s) : p (decode z r (a i s)) = s := by
    rw [← show q i = r from hi.2]
    exact decode_spec z hp (hq i hi.1) (hv i hi.1) s
  let t : Table := (r, fun i j ↦ m (p i) (p j))
  let R (B : Set Index) := ∃ i ∈ T, B = insert i (range (a i))
  have small (B) (h : R B) : B.Countable := by
    obtain ⟨i, -, rfl⟩ := h
    exact (countable_range _).insert _
  have high (ξ : Index) : ∃ B, R B ∧ ∀ y ∈ B, ξ < y := by
    obtain ⟨η, hη⟩ := exists_gt ξ
    have h : ¬ T ⊆ Iio η := fun h ↦
      (mk_Iio_ix_lt η).not_ge (hr.ge.trans (mk_le_mk_of_subset h))
    obtain ⟨i, hi, hle⟩ := not_subset.mp h
    have hlt := hη.trans_le (not_lt.mp hle)
    refine ⟨_, ⟨i, hi, rfl⟩, ?_⟩
    rintro y (rfl | ⟨x, rfl⟩)
    · exact hlt
    exact hlt.trans_le ((ha _ hi.1).2 x)
  obtain ⟨_, _, ⟨i, hi, rfl⟩, ⟨j, hj, rfl⟩, hG⟩ := hg R small high (e t)
  refine ⟨i, hi.1, j, hj.1, (hG _ (mem_insert _ _) _ (mem_insert _ _)).1, fun u v ↦ ?_⟩
  obtain ⟨hlt, he⟩ := hG (a i u) (mem_insert_of_mem _ (mem_range_self _))
    (a j v) (mem_insert_of_mem _ (mem_range_self _))
  refine ⟨hlt, ?_⟩
  change val (Function.invFun e (g (a i u) (a j v))) (a i u) (a j v) = m u v
  rw [he, Function.leftInverse_invFun e.injective t]
  change m (p (decode z r (a i u))) (p (decode z r (a j v))) = m u v
  rw [hd i hi, hd j hj]

end TopologyByExample.OpenProblems.Solutions.TbeOp0838
