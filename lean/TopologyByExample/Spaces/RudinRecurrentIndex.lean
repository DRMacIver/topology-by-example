/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinCofinalityTools

/-!
# Recurrent cofinal indices

A family of at most `ℵ_(n+1)` requirements can be enumerated along `ω_(n+1)`
so that every requirement recurs arbitrarily late. We apply this to finite
tuples of cofinal indices in Rudin's collectionwise-normality argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- A small enough nonempty type can be listed so that each value occurs
arbitrarily late in the regular ordinal index. -/
theorem exists_recurrent_index_map (n : ℕ) (R : Type) [Nonempty R]
    (hR : Cardinal.mk R ≤ Cardinal.aleph (n + 1)) :
    ∃ r : Index n → R, ∀ a : Index n, ∀ b : R, ∃ c, a < c ∧ r c = b := by
  classical
  have hcard : Cardinal.mk (Index n × R) = Cardinal.mk (Index n) := by
    rw [Cardinal.mk_prod, cardinal_index, Cardinal.lift_id, Cardinal.lift_id]
    exact Cardinal.mul_eq_left (Cardinal.aleph0_le_aleph _) hR (Cardinal.mk_ne_zero R)
  let e : Index n × R ≃ Index n := Classical.choice (Cardinal.eq.1 hcard)
  refine ⟨fun c ↦ (e.symm c).2, ?_⟩
  intro a b
  by_contra! h
  have hle (i : Index n) : e (i, b) ≤ a := by
    by_contra hle
    exact h (e (i, b)) (lt_of_not_ge hle) (by simp)
  let g : Index n → Iio (Order.succ a) := fun i ↦
    ⟨e (i, b), Order.lt_succ_iff.2 (hle i)⟩
  have hg : Function.Injective g := by
    intro i j hij
    exact (Prod.mk.inj (e.injective (congrArg Subtype.val hij))).1
  have hc := Cardinal.mk_le_of_injective hg
  rw [cardinal_index] at hc
  exact (cardinal_initial_lt (Order.succ a)).not_ge hc

/-- A tuple of one cofinal index for each of finitely many successor alephs. -/
abbrev CofinalityTuple (n : ℕ) : Type := ∀ i : Fin (n + 1), Index i.val

/-- There are at most `ℵ_(n+1)` such finite tuples. -/
theorem cardinal_cofinalityTuple_le (n : ℕ) :
    Cardinal.mk (CofinalityTuple n) ≤ Cardinal.aleph (n + 1) := by
  classical
  have embeddings : ∀ i : Fin (n + 1), Nonempty (Index i.val ↪ Index n) := by
    intro i
    apply (Cardinal.le_def _ _).1
    rw [cardinal_index, cardinal_index]
    exact Cardinal.aleph.monotone (by exact_mod_cast (show i.val + 1 ≤ n + 1 by omega))
  let e (i : Fin (n + 1)) : Index i.val ↪ Index n := Classical.choice (embeddings i)
  let f : CofinalityTuple n → (Fin (n + 1) → Index n) := fun r i ↦ e i (r i)
  have hf : Function.Injective f := by
    intro r s hrs
    funext i
    exact (e i).injective (congrFun hrs i)
  apply (Cardinal.mk_le_of_injective hf).trans
  simp only [Cardinal.mk_arrow, cardinal_index, Cardinal.lift_id, Cardinal.mk_fintype,
    Fintype.card_fin, Cardinal.power_natCast]
  exact Cardinal.power_nat_le (Cardinal.aleph0_le_aleph (n + 1))

/-- The finite cofinality tuples admit a recurrent enumeration. -/
theorem exists_recurrent_cofinalityTuple (n : ℕ) :
    ∃ r : Index n → CofinalityTuple n,
      ∀ a : Index n, ∀ b : CofinalityTuple n, ∃ c, a < c ∧ r c = b :=
  exists_recurrent_index_map n (CofinalityTuple n) (cardinal_cofinalityTuple_le n)

end TopologyByExample.RudinDowker
