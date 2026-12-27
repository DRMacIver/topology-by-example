/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiamondRowsConstruction

/-!
# Rows from later blocks give admissible limits

All entries queried by an old test lie below the current stage. Old
rows are unchanged by truncation, so each pattern on the old rows
and any proposed limits can be read on the entire tail.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.DiamondRows

open Tsaban

/-- In a disjoint uncountable family, some tuple misses any specified
countable set of labels. -/
theorem exists_missing {m : ℕ} {F : Set (Fin m → Ω)} (hu : ¬ F.Countable)
    (hd : PairwiseDisjointTuples F) {I : Set Ω} (hc : I.Countable) :
    ∃ t ∈ F, ∀ i, t i ∉ I := by
  by_contra! h
  choose k hk using fun s : F ↦ h s.val s.property
  let f (s : F) : I := ⟨s.val (k s), hk s⟩
  have hi : Function.Injective f := by
    intro s t he
    apply Subtype.ext
    by_contra hn
    exact disjoint_left.mp (hd s.property t.property hn) (mem_range_self (k s))
      ⟨k t, congrArg Subtype.val he.symm⟩
  have : Countable I := hc.to_subtype
  exact hu (countable_coe_iff.mp (Function.Injective.countable hi))

namespace Construction

variable (C : Construction)

/-- Truncating a sequence of late rows does not destroy any earlier
test, even if distinct rows now agree. -/
theorem admits_trunc {a : Ω} {q : ℕ → Ω}
    (hq : ∀ n, a ≤ (C.labels.slot (q n)).1) :
    Admits C.oracle.schedule C.blocks a (fun n ↦ trunc a (C.x (q n))) := by
  refine ⟨fun _ ↦ trunc_mem_powBelow _ _, fun b hb T ht ↦ ?_⟩
  have hf := full_later C.legal ht
  simp only [Oracle.schedule, sdiff_empty] at hf ⊢
  have hm : T.Full (trunc a '' later C.blocks b) := by
    apply hf.image
    intro y _ s hs i
    have h : s i < a := (((C.legal b).valid T ht).below s hs i).trans hb
    exact ite_eq_left h
  apply hm.mono
  rintro y (hy | ⟨n, rfl⟩)
  · obtain ⟨c, hc, n, rfl⟩ := mem_iUnion₂.mp hy
    refine ⟨_, mem_biUnion (s := Ioi b) (x := c) hc.1 (mem_range_self n), ?_⟩
    apply trunc_eq_of_mem_powBelow
    exact fun i hi ↦ (C.legal c).ok.1 n i (hc.2.le.trans hi)
  exact mem_image_of_mem _ (mem_biUnion (s := Ioi b) (x := (C.labels.slot (q n)).1)
    (hb.trans_le (hq n)) (mem_range_self (C.labels.slot (q n)).2))

/-- All but countably many rows occur after a given stage. -/
theorem small_early (a : Ω) : (range C.x \ later C.blocks a).Countable := by
  refine ((C.labels.small (Order.succ a)).image C.x).mono ?_
  rintro y ⟨⟨i, rfl⟩, hm⟩
  refine ⟨i, ?_, rfl⟩
  change (C.labels.slot i).1 < Order.succ a
  rw [Order.lt_succ_iff]
  exact le_of_not_gt fun h ↦ hm (mem_biUnion (s := Ioi a) (x := (C.labels.slot i).1) h
    (mem_range_self (C.labels.slot i).2))

end Construction

end TopologyByExample.DiamondRows
