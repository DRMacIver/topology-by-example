/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinOrdinalIndex
public import Mathlib.SetTheory.Ordinal.FundamentalSequence

/-!
# Finite cofinality classes and cofinal coordinate sequences

Cofinalities between `ℵ₀` and a finite aleph fall into finitely many successor
aleph classes. An ordinal of cofinality `ℵ_(n+1)` admits a strictly increasing
cofinal map indexed by the small type `Index n`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- Cardinals above `ℵ₀` and at most a finite successor aleph have a finite aleph index. -/
theorem exists_finite_aleph_index {c : Cardinal.{0}} (hc : ℵ₀ < c) (n : ℕ)
    (hn : c ≤ Cardinal.aleph (n + 1)) :
    ∃ i : ℕ, i ≤ n ∧ c = Cardinal.aleph (i + 1) := by
  induction n with
  | zero =>
    refine ⟨0, le_rfl, hn.antisymm ?_⟩
    simpa using Cardinal.aleph_one_le_iff.2 hc
  | succ n ih =>
    rcases lt_or_eq_of_le hn with hlt | heq
    · have hle : c ≤ Cardinal.aleph (n + 1) := by
        apply Order.lt_succ_iff.1
        simpa only [Cardinal.succ_aleph, Nat.cast_add, Nat.cast_one, add_assoc] using hlt
      obtain ⟨i, hi, hci⟩ := ih hle
      exact ⟨i, Nat.le_succ_of_le hi, hci⟩
    · exact ⟨n + 1, le_rfl, heq⟩

/-- An ordinal with the prescribed cofinality has a small strictly increasing
cofinal sequence, in the strict form used for neighbourhood bounds. -/
theorem exists_cofinal_index_map {n : ℕ} {a : Ordinal.{0}}
    (ha : a.cof = Cardinal.aleph (n + 1)) :
    ∃ f : Index n → Ordinal.{0}, StrictMono f ∧ (∀ i, f i < a) ∧
      ∀ b < a, ∃ i, b < f i := by
  obtain ⟨f, hf⟩ := Ordinal.exists_isFundamentalSeq (o := a)
    (a := Ordinal.omega (n + 1)) (by rw [ha, Cardinal.ord_aleph])
  let g : Index n → Ordinal := fun i ↦ (f i.toOrd).val
  refine ⟨g, ?_, fun i ↦ (f i.toOrd).property, ?_⟩
  · intro i j hij
    exact hf.strictMono (Ordinal.ToType.mk.symm.strictMono hij)
  · intro b hb
    have hlim : Order.IsSuccLimit a := Ordinal.one_lt_cof_iff.1 (by
      rw [ha]
      exact Cardinal.one_lt_aleph0.trans_le (Cardinal.aleph0_le_aleph _))
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hf.isCofinal_range ⟨b + 1, hlim.add_one_lt hb⟩
    refine ⟨Ordinal.ToType.mk i, ?_⟩
    have hlt : b < (f i).val := (lt_add_one b).trans_le hi
    simpa only [g, Ordinal.ToType.toOrd, OrderIso.symm_apply_apply] using hlt

end TopologyByExample.RudinDowker
