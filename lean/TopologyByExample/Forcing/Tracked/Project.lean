/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Heights

/-!
# Recovering a projection from its clopen tests

The tests through a height determine precisely the marked history up to that
height. A first difference occurs at an active node, and every other coordinate
at that level is locally determined by lower ones.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {H a b c x y s A B : ZFSet.{u}}

theorem restrict_congr (he : restrict x a = restrict y a) (hs : b ⊆ a) :
    restrict x b = restrict y b :=
  (restrict_restrict_of_subset hs).symm.trans
    ((congrArg (fun z ↦ restrict z b) he).trans (restrict_restrict_of_subset hs))

theorem value_congr (hx : Path V x) (hy : Path V y) (he : restrict x a = restrict y a)
    (hb : b ∈ a) : apply x b = apply y b := by
  by_cases hbx : b ∈ dom x
  · have hm := pair_mem_restrict.mpr ⟨pair_apply_mem hx.fn hbx, hb⟩
    rw [he] at hm
    exact (apply_eq_of_mem hy.fn (pair_mem_restrict.mp hm).1).symm
  · have hby : b ∉ dom y := by
      intro h
      have hm := pair_mem_restrict.mpr ⟨pair_apply_mem hy.fn h, hb⟩
      rw [← he] at hm
      exact hbx (mem_dom.mpr ⟨_, (pair_mem_restrict.mp hm).1⟩)
    rw [apply_eq_empty_of_notMem_dom hbx, apply_eq_empty_of_notMem_dom hby]

theorem restrict_eq_of_values (hx : Path V x) (hy : Path V y)
    (h : ∀ b ∈ a, apply x b = apply y b) : restrict x a = restrict y a := by
  ext z
  constructor
  · intro hz
    obtain ⟨b, i, rfl⟩ := hx.fn.1 z (mem_restrict.mp hz).1
    obtain ⟨hm, hb⟩ := pair_mem_restrict.mp hz
    exact pair_mem_restrict.mpr ⟨hy.mark_iff.mpr
      ((hx.mark_iff.mp hm).imp_left fun hv ↦ (h b hb).symm.trans hv), hb⟩
  · intro hz
    obtain ⟨b, i, rfl⟩ := hy.fn.1 z (mem_restrict.mp hz).1
    obtain ⟨hm, hb⟩ := pair_mem_restrict.mp hz
    exact pair_mem_restrict.mpr ⟨hx.mark_iff.mpr
      ((hy.mark_iff.mp hm).imp_left fun hv ↦ (h b hb).trans hv), hb⟩

theorem node_of_value (hx : Path V x) (hb : b ∈ V) (hn : apply x b ≠ ∅) :
    restrict x b ∈ nodes V b := by
  have hdom : b ∈ dom x := by_contra fun he ↦ hn (apply_eq_empty_of_notMem_dom he)
  refine mem_nodes.mpr ⟨mem_branches.mpr ⟨hx.initial hb, hx.prior _ hdom⟩, ?_⟩
  rw [dom_restrict]
  exact fun _ hz ↦ (ZFSet.mem_inter.mp hz).2

theorem first_difference (hx : Path V x) (hy : Path V y) (ha : a ∈ V)
    (ho : ZFSet.IsOrdinal a) (he : restrict x a ≠ restrict y a) :
    ∃ b ∈ a, restrict x b = restrict y b ∧ restrict x b ∈ nodes V b ∧
      apply x b ≠ apply y b := by
  induction a using ZFSet.inductionOn with
  | _ a ih =>
    have hn : ¬ ∀ b ∈ a, apply x b = apply y b := fun h ↦ he (restrict_eq_of_values hx hy h)
    push Not at hn
    obtain ⟨b, hb, hn⟩ := hn
    have hm := trans ha hb
    by_cases hd : restrict x b = restrict y b
    · refine ⟨b, hb, hd, ?_, hn⟩
      by_cases h : apply x b = ∅
      · rw [hd]
        exact node_of_value hy hm fun h' ↦ hn (h.trans h'.symm)
      exact node_of_value hx hm h
    · obtain ⟨c, hc, h⟩ := ih b hb hm (ho.mem hb) hd
      exact ⟨c, ho.isTransitive.mem_trans hc hb, h⟩

theorem Splits.agree (h : Splits V H a) (ha : a ∈ V) (ho : ZFSet.IsOrdinal a)
    (hx : x ∈ paths V) (hy : y ∈ paths V) (he : restrict x a = restrict y a)
    (hA : A ∈ base V H a) (hm : x ∈ A) : y ∈ A := by
  induction a using ZFSet.inductionOn generalizing A with
  | _ a ih =>
    obtain ⟨d, hd, rfl⟩ := (mem_base h.mem ha).mp hA
    refine mem_meet.mpr ⟨hy, fun B hb ↦ ?_⟩
    obtain ⟨b, hba, s, hs, i, _, hl⟩ := (mem_lits h.mem ha).mp
      (subset_of_mem_finSubsetsIn (lits_mem h.mem ha) hd hb)
    have he' := restrict_congr he (ho.isTransitive _ hba)
    refine hl.same hy ((mem_meet.mp hm).2 B hb) ?_
    by_cases hs' : restrict x b = s
    · rw [h.on_node b hba s hs y hy (he'.symm.trans hs'), h.on_node b hba s hs x hx hs']
      exact (value_congr (mem_paths.mp hx) (mem_paths.mp hy) he hba).symm
    · obtain ⟨C, hc, hxC, hC⟩ := h.off_node b hba s hs x hx hs'
      exact hC _ (ih b hba (h.sub (ho.isTransitive _ hba)) (trans ha hba) (ho.mem hba) he' hc hxC)

theorem Splits.separate (h : Splits V H a) (ha : a ∈ V) (ho : ZFSet.IsOrdinal a)
    (hx : x ∈ paths V) (hy : y ∈ paths V) (he : restrict x a ≠ restrict y a) :
    ∃ A ∈ base V H a, x ∈ A ∧ y ∉ A := by
  obtain ⟨b, hb, heq, hs, hn⟩ :=
    first_difference (mem_paths.mp hx) (mem_paths.mp hy) ha ho he
  have ex := h.on_node b hb _ hs x hx rfl
  have ey := h.on_node b hb _ hs y hy heq.symm
  rcases ZFSet.mem_insert_iff.mp ((mem_paths.mp hx).value b) with hv | hv
  · have hi : apply y b ∈ ZFSet.omega :=
      (ZFSet.mem_insert_iff.mp ((mem_paths.mp hy).value b)).resolve_left fun h' ↦
        hn (hv.trans h'.symm)
    refine ⟨_, lit_basic h.mem ha ((mem_lits h.mem ha).mpr
      ⟨_, hb, _, hs, _, hi, .inr rfl⟩), ZFSet.mem_sdiff.mpr ⟨hx, ?_⟩, ?_⟩
    · exact fun hm ↦ hn (ex.symm.trans (mem_test.mp hm).2)
    exact fun hm ↦ (ZFSet.mem_sdiff.mp hm).2 (mem_test.mpr ⟨hy, ey⟩)
  · refine ⟨_, lit_basic h.mem ha ((mem_lits h.mem ha).mpr
      ⟨_, hb, _, hs, _, hv, .inl rfl⟩), mem_test.mpr ⟨hx, ex⟩, ?_⟩
    exact fun hm ↦ hn ((mem_test.mp hm).2.symm.trans ey)

theorem Splits.clopen (h : Splits V H (aleph1In V)) (hA : A ∈ base V H (aleph1In V)) :
    (space V H).Clopen A := by
  refine ⟨⟨base_sub hA, fun x hx h' ↦ ?_⟩,
    ⟨fun _ hz ↦ (ZFSet.mem_sdiff.mp hz).1, fun x hx h' ↦ ZFSet.mem_sdiff.mpr ⟨hx, ?_⟩⟩⟩
  · by_contra hn
    obtain ⟨B, hb, hm, hd⟩ := base_compl h.mem aleph1In_mem hA hx hn
    obtain ⟨y, hy, hy'⟩ := h' B hb hm
    exact hd y hy' hy
  · intro hm
    obtain ⟨y, hy, hy'⟩ := h' A hA hm
    exact (ZFSet.mem_sdiff.mp hy).2 hy'

theorem Splits.separate_paths (h : Splits V H (aleph1In V))
    (hx : x ∈ paths V) (hy : y ∈ paths V) (he : x ≠ y) :
    ∃ A ∈ base V H (aleph1In V), x ∈ A ∧ y ∉ A := by
  apply h.separate aleph1In_mem isOrdinal_aleph1In hx hy
  rwa [(mem_paths.mp hx).full (mem_paths.mp hx).dom_sub,
    (mem_paths.mp hy).full (mem_paths.mp hy).dom_sub]

end TopologyByExample.Forcing.Tracked
