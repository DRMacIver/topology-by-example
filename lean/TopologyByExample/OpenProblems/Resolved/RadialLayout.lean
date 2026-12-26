/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.RadialBase
import Mathlib.SetTheory.Cardinal.Finsupp
import Mathlib.SetTheory.Cardinal.Regular
import Mathlib.SetTheory.Ordinal.FixedPoint

/-!
# Assigning coordinate sets to countable sequences

Take the fixed point of the initial ordinal of the beth function
indexed by the first uncountable ordinal. Its cofinality is uncountable,
so the strong limit estimate bounds the number of countable graphs.
Use nested initial segments as blocks. At index a the earlier blocks
fit inside an initial segment of size beth(a), whereas the new segment
has size beth(a+1).

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Cardinal Ordinal Order

namespace TopologyByExample.OpenProblems.Resolved.Radial

private theorem list_sequences (I : Type) [Infinite I]
    (h : IsStrongLimit #I) (hc : ℵ₀ < (#I).ord.cof) :
    Nonempty ((ℕ ↪ V I) ↪ I) := by
  let A := ℕ × V I
  have ha : #A = #I := by
    rw [show #A = #(ℕ × (I →₀ ZMod 2)) from rfl, mk_prod, mk_nat, mk_finsupp_of_infinite,
      max_eq_left, Cardinal.lift_id, Cardinal.lift_id, aleph0_mul_mk_eq]
    exact mk_le_aleph0.trans (aleph0_le_mk I)
  let graph (s : ℕ ↪ V I) : Set A := range fun n ↦ (n, s n)
  have hg (s : ℕ ↪ V I) : #(graph s) < (#A).ord.cof := by
    rw [ha]
    exact mk_range_le.trans_lt (by simpa using hc)
  have hi : Function.Injective (fun s ↦
      (⟨graph s, hg s⟩ : {S : Set A // #S < (#A).ord.cof})) := by
    intro s t hst
    have he : graph s = graph t := congrArg Subtype.val hst
    ext n : 1
    have hm : (n, s n) ∈ graph t := he ▸ mem_range_self n
    obtain ⟨m, hm⟩ := hm
    obtain ⟨rfl, h'⟩ := Prod.mk.inj hm
    exact h'.symm
  apply (Cardinal.le_def _ _).mp
  apply (mk_le_of_injective hi).trans
  rw [mk_subset_mk_lt_cof (by rw [ha]; exact h.isStrongPrelimit), ha]

private theorem segments (o : Ordinal.{0}) (ho : (ℶ_ o).ord = o)
    (hc : ℵ₀ < o.cof) : ∃ (I : Type) (_ : Infinite I), Nonempty (Layout I) := by
  let I := o.ToType
  have hi : #I = ℶ_ o := by
    rw [show #I = #o.ToType from rfl, mk_toType, ← congrArg Ordinal.card ho, card_ord]
  have inf : Infinite I := Cardinal.infinite_iff.mpr (by rw [hi]; exact aleph0_le_beth o)
  have lim : IsSuccLimit o := one_lt_cof_iff.mp (one_lt_aleph0.trans hc)
  obtain ⟨e⟩ := list_sequences I (by rw [hi]; exact isStrongLimit_beth.mpr lim.isSuccPrelimit)
    (by rwa [hi, ho])
  let r (s : ℕ ↪ V I) := typein LT.lt (e s)
  have hr (s : ℕ ↪ V I) : r s < o := typein_lt_self _
  let B (a : Ordinal.{0}) : Set I := {i | typein LT.lt i < (ℶ_ a).ord}
  have hB (a : Ordinal.{0}) (ha : a < o) : #(B a) = ℶ_ a := by
    have hlt : (ℶ_ a).ord < typeLT I := by
      rw [show typeLT I = o from type_toType _]
      exact (ord_lt_ord.mpr (beth_lt_beth.mpr ha)).trans_eq ho
    obtain ⟨i, he⟩ := typein_surj (α := I) LT.lt hlt
    have hd : B a = {j | j < i} := by
      ext j
      change typein LT.lt j < (ℶ_ a).ord ↔ j < i
      rw [← he, typein_lt_typein]
    rw [hd]
    change (typein LT.lt i).card = _
    rw [he, card_ord]
  refine ⟨I, inf, ⟨⟨fun s ↦ B (succ (r s)), fun s ↦ B (r s), ?_, ?_, ?_⟩⟩⟩
  · intro s
    rw [hB _ (lim.succ_lt (hr s))]
    exact (aleph0_le_beth _).trans_lt (beth_lt_beth.mpr (lt_succ _))
  · intro s
    rw [hB _ (hr s), hB _ (lim.succ_lt (hr s))]
    exact beth_lt_beth.mpr (lt_succ _)
  · intro s t hne hle
    rw [hB _ (lim.succ_lt (hr t)), hB _ (lim.succ_lt (hr s))] at hle
    have hts : r t < r s := by
      by_contra! h
      have hne' : r s ≠ r t := fun e' ↦ hne (e.injective (typein_injective LT.lt e'.symm))
      exact hle.not_gt (beth_lt_beth.mpr (succ_lt_succ (lt_of_le_of_ne h hne')))
    intro i hi
    change typein LT.lt i < (ℶ_ (succ (r t))).ord at hi
    change typein LT.lt i < (ℶ_ (r s)).ord
    exact lt_of_lt_of_le hi
      (Cardinal.ord_le_ord.mpr (isNormal_beth.monotone (succ_le_of_lt hts)))

/-- A family of blocks with enough distinct cardinal bounds to treat every sequence. -/
public theorem layout : ∃ (I : Type) (_ : Infinite I), Nonempty (Layout I) := by
  let f : Ordinal.{0} → Ordinal.{0} := fun a ↦ (ℶ_ a).ord
  have hn : Order.IsNormal f := isNormal_ord.comp isNormal_beth
  apply segments (deriv f ω₁) (deriv_fp hn ω₁)
  rw [cof_map_of_isNormal (isNormal_deriv _) (isSuccLimit_omega 1), cof_omega_one]
  exact aleph0_lt_aleph_one

end TopologyByExample.OpenProblems.Resolved.Radial
