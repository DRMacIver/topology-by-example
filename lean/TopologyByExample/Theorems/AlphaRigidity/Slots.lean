/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Weights
import all TopologyByExample.Theorems.AlphaRigidity.Weights

/-!
# Two finite-to-one projections of the ground set

Given blocks of diverging finite sizes, use the first position in each
block to enumerate the old points. Reserve the next position for an
injective sequence. Use the remaining positions to represent every
point of a finite set at a level growing sufficiently slowly. Disjointness
of the levels keeps the projection onto the old points finite-to-one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter

namespace TopologyByExample.Alpha.Copies

variable {r : ℕ → ℕ}

/-- Let a second index tend to infinity slowly enough to respect
an arbitrary sequence of finite requirements. -/
private theorem slow (hr : Tendsto r atTop atTop) (u : ℕ → ℕ) :
    ∃ k : ℕ → ℕ, Tendsto k atTop atTop ∧ ∀ᶠ n in atTop, u (k n) + 2 ≤ r n := by
  let k (n : ℕ) := Nat.findGreatest (fun i ↦ u i + 2 ≤ r n) n
  refine ⟨k, tendsto_atTop.mpr fun i ↦ ?_, ?_⟩
  · filter_upwards [eventually_ge_atTop i, hr.eventually (eventually_ge_atTop (u i + 2))]
      with n hn hrn
    exact le_of_not_gt fun h ↦ Nat.findGreatest_is_greatest h hn hrn
  filter_upwards [hr.eventually (eventually_ge_atTop (u 0 + 2))] with n hn
  exact Nat.findGreatest_spec (P := fun i ↦ u i + 2 ≤ r n) (Nat.zero_le n) hn

/-- The second finite-to-one projection represents a whole level,
and one additional designated point, on each sufficiently late block. -/
theorem blocks (hr : Tendsto r atTop atTop)
    {B : ℕ → Set ℕ} (hb : ∀ i, (B i).Finite) (hd : Pairwise (Disjoint on B))
    {t : ℕ → ℕ} (ht : Injective t) :
    ∃ (q : Copies) (k : ℕ → ℕ), Tendsto k atTop atTop ∧
      ∀ᶠ n in atTop, ∀ m ∈ insert (t n) (B (k n)),
        ∃ a, (weighted r).base a = n ∧ q.base a = m := by
  classical
  choose u hu using fun i ↦ (hb i).bddAbove
  obtain ⟨k, hk, hkr⟩ := slow hr u
  have finite_levels (m : ℕ) : {n | m ∈ B (k n)}.Finite := by
    by_cases hm : ∃ i, m ∈ B i
    · obtain ⟨i, hi⟩ := hm
      have he := hk.eventually (eventually_gt_atTop i)
      rw [← Nat.cofinite_eq_atTop] at he
      exact he.subset fun n hn h' ↦ disjoint_left.mp (hd (ne_of_lt h')) hi hn
    exact finite_empty.subset fun n hn ↦ (hm ⟨k n, hn⟩).elim
  let p := weighted r
  let index (a : ℕ) := (code r a).2.val
  have hs (n) (j : Fin (r n + 1)) : index (slot r n j) = j.val :=
    congrArg (fun a ↦ a.2.val) ((code r).apply_symm_apply ⟨n, j⟩)
  have hp (n) (j : Fin (r n + 1)) : p.base (slot r n j) = n := by simp [p, weighted, slot]
  let q (a : ℕ) := if index a = 0 then p.base a else if index a = 1 then t (p.base a)
    else if index a - 2 ∈ B (k (p.base a)) then index a - 2 else p.base a
  have hsurj : Surjective q := fun n ↦ ⟨slot r n 0, by simp [q, hs, hp]⟩
  have hfin (m : ℕ) : (q ⁻¹' {m}).Finite := by
    have ht' : (t ⁻¹' {m}).Finite := (finite_singleton m).preimage ht.injOn
    apply (Fibres.finite_preimage p.finite
      ((finite_singleton m).union (ht'.union (finite_levels m)))).subset
    intro a ha
    change q a = m at ha
    unfold q at ha
    split_ifs at ha with h₁ h₂ h₃
    · exact .inl ha
    · exact .inr (.inl ha)
    · exact .inr (.inr (ha ▸ h₃))
    exact .inl ha
  refine ⟨⟨q, hsurj, hfin⟩, k, hk, ?_⟩
  filter_upwards [hkr] with n hn
  rintro m (rfl | hm)
  · refine ⟨slot r n ⟨1, by omega⟩, by simp [slot, weighted], ?_⟩
    simp [q, hs, hp]
  have hle := hu (k n) hm
  refine ⟨slot r n ⟨m + 2, by omega⟩, by simp [slot, weighted], ?_⟩
  simp [q, hs, hp, hm]

end TopologyByExample.Alpha.Copies
