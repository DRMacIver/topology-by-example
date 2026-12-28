/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceCut

/-!
# Deciding one label, bit, bound or pass value

In the construction following A. Dow's *Compact C-closed spaces need not be
sequential*, each datum needed in the amalgamation can be decided by a member
of the filter. A test with parameters in the hull can be decided inside it.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Run

open TopologyByExample.Forcing TransitiveModel Iteration Slots Vote

variable (W : Run.{u}) {N a j i : ZFSet.{u}}

/-- All small pass requests are decidable by conditions in this hull. -/
def Answers (N : ZFSet.{u}) :=
  ∀ a ∈ W.κ, a ∈ N → ∀ i ∈ W.cut N, ∀ j ∈ W.cut N,
    W.Secures N.toSet (fun U ↦ U.passes a i j ↔ W.passes a i j)

/-- Put all truth tables for these requests in one hull. -/
theorem large_answers : W.Large W.Answers := by
  have hh := W.large_handles (Z := ZFSet.prod W.κ (ZFSet.prod W.O W.O)) (X := ZFSet.omega)
    (prod_mem aleph2In_mem (prod_mem aleph1In_mem aleph1In_mem)) omega_mem
    (PureFormula.bex_pair 1 (PureFormula.bex_pair 0
      ((PureDelta0.isEmpty 4).toPureFormula.iff (uniform 8 7 3 1 0))))
    (R := fun U z x ↦ ∃ a ij, z = ZFSet.pair a ij ∧
      ∃ i j, ij = ZFSet.pair i j ∧ (x = ∅ ↔ U.passes a i j)) (by
      intro H z hz x _
      obtain ⟨a, ha, ij, hij, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp hij
      change (∃ b kl, ZFSet.pair a (ZFSet.pair i j) = ZFSet.pair b kl ∧
        ∃ k l, kl = ZFSet.pair k l ∧ (x = ∅ ↔ test (W.change H).N.carrier
          (W.change H).D.param (W.change H).g b k l)) ↔ _
      simp only [ZFSet.pair_inj, and_assoc, exists_and_left, exists_eq_left',
        (W.change H).test_pass ha hi hj])
  refine hh.mono fun N h hn a ha han i hi j hj ↦ ?_
  obtain ⟨hin, hi'⟩ := ZFSet.mem_inter.mp hi
  obtain ⟨hjn, hj'⟩ := ZFSet.mem_inter.mp hj
  have ht : ∃ x ∈ ZFSet.omega.{u}, x = ∅ ↔ W.passes a i j := by
    by_cases hp : W.passes a i j
    · exact ⟨_, ZFSet.omega_zero, iff_of_true rfl hp⟩
    · exact ⟨_, zfNat_mem_omega 1, iff_of_false
        (mt (digit_empty (b := true)).mp (by decide : true ≠ false)) hp⟩
  obtain ⟨x, hx, ht⟩ := ht
  obtain ⟨y, -, -, p, hp, hs, hf⟩ := hn _
    (ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.pair_mem_prod.mpr ⟨hi', hj'⟩⟩)
    (h.pair han (h.pair hin hjn)) ⟨_, hx, a, _, rfl, i, j, rfl, ht⟩
  have hy (H : W.Alternative) (hm : p ∈ H.val) : y = ∅ ↔ (W.change H).passes a i j := by
    obtain ⟨b, kl, he, k, l, he', h'⟩ := hf H hm
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact h'
  exact ⟨_, hp, hs, fun H hm ↦ (hy H hm).symm.trans (hy ⟨W.G, W.generic⟩ hp)⟩

/-- Decide the code enumeration at a promise. -/
theorem fix_bound (ha : a ∈ W.κ) :
    W.Secures Set.univ (fun U ↦ U.bound a = W.bound a) := by
  apply W.secure (T := fun U ↦ U.bound a = W.bound a)
    (trans aleph2In_mem ha) (trans aleph1In_mem (W.bound_spec a).1)
    (delta_limit 5 7 3 1 0).toPureFormula _ rfl
  intro H
  change Limit W.O W.D.S.f (W.change H).g a (W.bound a) ↔ _
  exact ⟨fun h ↦ ((W.change H).bound_spec a).2.unique h,
    fun he ↦ he ▸ ((W.change H).bound_spec a).2⟩

/-- Decide any particular bit of a scheduled branch. -/
theorem fix_bit (ha : a ∈ W.κ) (hj : j ∈ W.O) :
    W.Secures Set.univ (fun U ↦ U.T a j = W.T a j) := by
  have hm : digit (W.T a j) ∈ ZFSet.omega.{u} := by
    cases W.T a j
    exacts [ZFSet.omega_zero, zfNat_mem_omega 1]
  apply W.secure (T := fun U ↦ U.T a j = W.T a j)
    (pair_mem (trans aleph2In_mem ha) (trans aleph1In_mem hj)) (trans omega_mem hm)
    (PureDelta0.bex_pair 1 ((PureDelta0.isEmpty 2).not.iff
      (delta_column 9 5 1 0 0))).toPureFormula _ rfl
  intro H
  change (∃ b k, ZFSet.pair a j = ZFSet.pair b k ∧ (digit (W.T a j) ≠ ∅ ↔
    Column (W.change H).D.S.f (W.change H).g b k 0)) ↔ _
  simp only [ZFSet.pair_inj, and_assoc, exists_and_left, exists_eq_left', Ne, digit_empty]
  rw [(W.change H).column ha hj, ← bit_true]
  change (_ ↔ (W.change H).T a j = true) ↔ _
  cases W.T a j <;> cases (W.change H).T a j <;> decide

/-- Decide the first matching block, and hence the split label. -/
theorem fix_label (ha : a ∈ W.κ) (hj : j ∈ W.O) :
    W.Secures Set.univ (fun U ↦ U.L a j = W.L a j) := by
  let b := W.block (W.r a) j
  have hb : b ∈ W.κ := (W.first (W.branch ha) j).1
  have hh : W.Secures Set.univ (fun U ↦ U.block (U.r a) j = b) := by
    apply W.secure (T := fun U ↦ U.block (U.r a) j = b)
      (pair_mem (trans aleph2In_mem ha) (trans aleph1In_mem hj))
      (trans aleph2In_mem hb) (PureFormula.bex_pair 1 (PureFormula.ex
        ((delta_path 0 8 10 6 2).and (delta_earliest 9 10 6 0 1 3)).toPureFormula)) _ rfl
    intro H
    let U := W.change H
    change (∃ c k, ZFSet.pair a j = ZFSet.pair c k ∧ ∃ s ∈ U.N.carrier,
      s = path U.O U.D.S.f U.g c ∧ Earliest U.κ U.D.S.f U.g s k b) ↔ U.block (U.r a) j = b
    simp only [ZFSet.pair_inj, and_assoc, exists_and_left, exists_eq_left']
    rw [path_eq U.D U.B.index_top U.generic ha]
    constructor
    · rintro ⟨_, -, rfl, h⟩
      exact U.D.S.first_eq U.B (U.first (U.branch ha) j)
        ((U.D.S.earliest_iff U.B.index_top U.generic (ZFSet.mem_insert_of_mem _ hj)).mp h)
          (fun _ _ ↦ Iff.rfl)
    · intro he
      refine ⟨_, (U.branch ha).1, rfl, ?_⟩
      apply (U.D.S.earliest_iff U.B.index_top U.generic (ZFSet.mem_insert_of_mem _ hj)).mpr
      rw [← he]
      exact U.first (U.branch ha) _
  exact hh.mono fun _ h ↦ congrArg (fun x ↦ slot W.O x j) h

end TopologyByExample.OpenProblems.Resolved.Dow.Run
