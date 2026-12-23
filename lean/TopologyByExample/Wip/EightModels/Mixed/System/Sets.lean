/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Mixed.System.Frame
public import TopologyByExample.Wip.EightModels.Iteration.Limit

/-!
# The sets of conditions of a mixed iteration

We prove that the set of tails, the set of conditions and the order at each cut belong to the
ground model and are given by definable operations. A condition is the union of a prefix and a tail,
which can be recovered from it.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel

/-- An operation with values in the model and definable membership is a definable term. -/
theorem defTerm_of_mem {V : Set ZFSet.{u}} [TransitiveModel V] {t : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hm : ∀ ρ, (∀ i, ρ i ∈ V) → t ρ ∈ V)
    (h : DefinablePred V fun ρ ↦ ρ 0 ∈ t fun n ↦ ρ (n + 1)) : DefTerm V t := by
  refine ⟨hm, ?_⟩
  have h' : DefinablePred V fun ρ ↦ ∀ x ∈ V, x ∈ ρ 0 ↔ x ∈ t fun n ↦ ρ (n + 1) :=
    DefinablePred.all' (.iff (DefinablePred.mem' (.var 0) (.var 1))
      ((h.reindex (fun | 0 => 0 | n + 1 => n + 2)).of_iff fun _ _ ↦ Iff.rfl))
  refine h'.of_iff fun ρ hρ ↦ ⟨fun h ↦ ZFSet.ext fun x ↦ ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩, fun h x _ ↦ by
    rw [h]⟩
  · exact (h x (trans (hρ 0) hx)).mp hx
  · exact (h x (trans (hm _ fun i ↦ hρ (i + 1)) hx)).mpr hx

namespace Frame

variable {M : CTM.{u}} {F : Frame M} {C i j q q' h h' ξ : ZFSet.{u}}

theorem κ_mem (F : Frame M) : F.κ ∈ M.carrier := F.S.κ_mem

theorem κ_ord (F : Frame M) : ZFSet.IsOrdinal F.κ := F.S.κ_ord

theorem InH.mono (hh : InH C i h) (hi : i ⊆ j) : InH C j h :=
  hh.imp id fun ⟨ξ, hξ, h⟩ ↦ ⟨ξ, hi hξ, h⟩

theorem inH_empty : InH C i ∅ := .inl rfl

theorem inH_succ : InH C (insert ξ ξ) h ↔ InH C ξ h ∨ ZFSet.pair ξ (ZFSet.pair ∅ h) ∈ C := by
  constructor
  · rintro (rfl | ⟨η, hη, h⟩)
    · exact .inl inH_empty
    · rcases ZFSet.mem_insert_iff.mp hη with rfl | hη
      · exact .inr h
      · exact .inl (.inr ⟨η, hη, h⟩)
  · rintro (h | h)
    · exact h.mono fun _ ↦ ZFSet.mem_insert_of_mem ξ
    · exact .inr ⟨ξ, ZFSet.mem_insert _ _, h⟩

theorem InH.mem (hh : InH C i h) (hC : C ∈ M.carrier) : h ∈ M.carrier := by
  obtain rfl | ⟨ξ, -, h⟩ := hh
  · exact empty_mem _
  · exact (of_pair_mem (of_pair_mem (trans hC h)).2).2

theorem mem_tails : h ∈ tails C i ↔ InH C i h := by
  rw [tails, ZFSet.mem_insert_iff, ZFSet.mem_sep]
  exact or_congr Iff.rfl ⟨fun h ↦ h.2, fun ⟨ξ, hξ, h⟩ ↦
    ⟨mem_ran.mpr ⟨_, mem_ran.mpr ⟨_, h⟩⟩, ξ, hξ, h⟩⟩

theorem definable_inH : Definable3 M.carrier InH := by
  have h : Definable3 M.carrier fun C i h ↦ h = ∅ ∨ ∃ ξ ∈ i, ZFSet.pair ξ (ZFSet.pair ∅ h) ∈ C := by
    zfdef
  exact h

theorem tails_mem (hC : C ∈ M.carrier) (hi : i ∈ M.carrier) : tails C i ∈ M.carrier := by
  refine insert_mem (empty_mem _) (sep_mem_of_definable ?_ (ran_mem (ran_mem hC)))
  zfdef

theorem defTerm_tails {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm M.carrier t)
    (hs : DefTerm M.carrier s) : DefTerm M.carrier fun ρ ↦ tails (t ρ) (s ρ) := by
  refine defTerm_of_mem (fun ρ hρ ↦ tails_mem (ht.mem ρ hρ) (hs.mem ρ hρ)) ?_
  exact (definable_inH.app ht.shift hs.shift (.var 0)).of_iff fun _ _ ↦ mem_tails.symm

/-! ### Decoding -/

theorem elt_mem (hξ : ξ ∈ M.carrier) {y : ZFSet.{u}} (hy : y ∈ M.carrier) :
    F.elt ξ y ∈ M.carrier :=
  singleton_mem (pair_mem F.κ_mem (pair_mem hξ hy))

theorem elt_inj {η y z : ZFSet.{u}} : F.elt ξ y = F.elt η z ↔ ξ = η ∧ y = z := by
  rw [elt, elt, ZFSet.singleton_injective.eq_iff, ZFSet.pair_inj, ZFSet.pair_inj]
  exact and_iff_right rfl

theorem elt_ne_empty {y : ZFSet.{u}} : F.elt ξ y ≠ ∅ := fun h ↦
  ZFSet.notMem_empty _ (h ▸ ZFSet.mem_singleton.mpr rfl : ZFSet.pair F.κ (ZFSet.pair ξ y) ∈ _)

/-- The set `h` is empty or contains a single tail. -/
@[expose] def IsTail (F : Frame M) (h : ZFSet.{u}) : Prop := h = ∅ ∨ ∃ ξ y, h = F.elt ξ y

theorem isTail_empty : F.IsTail ∅ := .inl rfl

private theorem fst_not_mem (hq : q ∈ F.P.P) {a c : ZFSet.{u}} (h : ZFSet.pair a c ∈ q) :
    a ∈ F.κ := F.dom_subset q hq (mem_dom.mpr ⟨c, h⟩)

private theorem tail_fst (hh : F.IsTail h) {z : ZFSet.{u}} (hz : z ∈ h) :
    ∃ y, z = ZFSet.pair F.κ y := by
  obtain rfl | ⟨ξ, y, rfl⟩ := hh
  · exact (ZFSet.notMem_empty _ hz).elim
  · exact ⟨_, ZFSet.mem_singleton.mp hz⟩

/-- The prefix of a condition. -/
theorem restrict_union (hq : q ∈ F.P.P) (hh : F.IsTail h) : restrict (q ∪ h) F.κ = q := by
  ext z
  rw [mem_restrict, ZFSet.mem_union]
  constructor
  · rintro ⟨hz | hz, a, ha, c, rfl⟩
    · exact hz
    · obtain ⟨y, hy⟩ := tail_fst hh hz
      obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp hy
      exact (ZFSet.mem_irrefl _ ha).elim
  · intro hz
    obtain ⟨a, c, rfl⟩ := (F.fn q hq).1 z hz
    exact ⟨.inl hz, a, fst_not_mem hq hz, c, rfl⟩

/-- The tail of a condition. -/
theorem above_union (hq : q ∈ F.P.P) (hh : F.IsTail h) : above (q ∪ h) F.κ = h := by
  ext z
  rw [above, restrict_union hq hh, ZFSet.mem_sdiff, ZFSet.mem_union]
  refine ⟨fun h ↦ h.1.resolve_left h.2, fun hz ↦ ⟨.inr hz, fun hz' ↦ ?_⟩⟩
  obtain ⟨y, rfl⟩ := tail_fst hh hz
  exact ZFSet.mem_irrefl _ (fst_not_mem hq hz')

theorem cle_union (hq' : q' ∈ F.P.P) (hh' : F.IsTail h') (hq : q ∈ F.P.P) (hh : F.IsTail h) :
    F.CLe C (q' ∪ h') (q ∪ h) ↔ F.P.Le q' q ∧ F.HLe C q' h' h := by
  rw [CLe, restrict_union hq' hh', restrict_union hq hh, above_union hq' hh', above_union hq hh]

/-! ### Conditions -/

theorem mem_conds {c : ZFSet.{u}} (hC : C ∈ M.carrier) (hi : i ∈ M.carrier) :
    c ∈ F.conds C i j ↔ ∃ q h, F.Pre j q ∧ InH C i h ∧ c = q ∪ h := by
  have ht := tails_mem hC hi
  have hU : F.P.P.sUnion ∪ (tails C i).sUnion ∈ M.carrier :=
    union_mem (sUnion_mem F.P.P_mem) (sUnion_mem ht)
  rw [conds, ZFSet.mem_sep, mem_powersetIn hU]
  constructor
  · rintro ⟨-, q, hq, hqj, h, hh, rfl⟩
    exact ⟨q, h, ⟨hq, hqj⟩, mem_tails.mp hh, rfl⟩
  · rintro ⟨q, h, ⟨hq, hqj⟩, hh, rfl⟩
    have hh' := mem_tails.mpr hh
    refine ⟨⟨union_mem (trans F.P.P_mem hq) (trans ht hh'), fun z hz ↦ ?_⟩, q, hq, hqj, h, hh', rfl⟩
    exact ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hz).imp
      (fun hz ↦ ZFSet.mem_sUnion.mpr ⟨q, hq, hz⟩) fun hz ↦ ZFSet.mem_sUnion.mpr ⟨h, hh', hz⟩)

theorem defTerm_union {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm M.carrier t)
    (hs : DefTerm M.carrier s) : DefTerm M.carrier fun ρ ↦ t ρ ∪ s ρ := DefTerm.union ht hs

theorem definable_hLe {t s r p : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm M.carrier t)
    (hs : DefTerm M.carrier s) (hr : DefTerm M.carrier r) (hp : DefTerm M.carrier p) :
    DefinablePred M.carrier fun ρ ↦ F.HLe (t ρ) (s ρ) (r ρ) (p ρ) := by
  have hκ := F.κ_mem
  have he : ({∅} : ZFSet.{u}) ∈ M.carrier := singleton_mem (empty_mem _)
  have h : DefinablePred M.carrier fun ρ ↦ p ρ = ∅ ∨ ∃ ξ ∈ F.κ, ZFSet.pair ξ (ZFSet.pair {∅}
      (ZFSet.pair (restrict (s ρ) ξ) (ZFSet.pair (r ρ) (p ρ)))) ∈ t ρ := by
    refine .or (.eq' hp (.const (empty_mem _))) (.bex' (.const hκ) (.mem' ?_ ht.shift))
    exact .pair (.var 0) (.pair (.const he) (.pair (.restrict hs.shift (.var 0))
      (.pair hr.shift hp.shift)))
  exact h

theorem definable_cLe {t s r : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm M.carrier t)
    (hs : DefTerm M.carrier s) (hr : DefTerm M.carrier r) :
    DefinablePred M.carrier fun ρ ↦ F.CLe (t ρ) (s ρ) (r ρ) := by
  have hκ := DefTerm.const (V := M.carrier) F.κ_mem
  exact ((definable_le F.P).app (.restrict hs hκ) (.restrict hr hκ)).and
    (definable_hLe ht (.restrict hs hκ) (EightModels.DefTerm.above hs hκ)
      (EightModels.DefTerm.above hr hκ))

private theorem definable_cond {t s r c : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm M.carrier t)
    (hs : DefTerm M.carrier s) (hr : DefTerm M.carrier r) (hc : DefTerm M.carrier c) :
    DefinablePred M.carrier fun ρ ↦
      ∃ q ∈ F.P.P, dom q ⊆ r ρ ∧ ∃ h ∈ tails (t ρ) (s ρ), c ρ = q ∪ h := by
  refine .bex' (.const F.P.P_mem) (.and (.subset' (.dom (.var 0)) hr.shift) (.bex' ?_ ?_))
  · exact defTerm_tails ht.shift hs.shift
  · exact .eq' hc.shift.shift (defTerm_union (.var 1) (.var 0))

theorem conds_mem (hC : C ∈ M.carrier) (hi : i ∈ M.carrier) (hj : j ∈ M.carrier) :
    F.conds C i j ∈ M.carrier := by
  have hU : F.P.P.sUnion ∪ (tails C i).sUnion ∈ M.carrier :=
    union_mem (sUnion_mem F.P.P_mem) (sUnion_mem (tails_mem hC hi))
  have h : Definable1 M.carrier fun c ↦ ∃ q ∈ F.P.P, dom q ⊆ j ∧ ∃ h ∈ tails C i, c = q ∪ h :=
    definable_cond (.const hC) (.const hi) (.const hj) (.var 0)
  exact sep_mem_of_definable h (powersetIn_mem hU)

theorem defTerm_conds {t s r : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm M.carrier t)
    (hs : DefTerm M.carrier s) (hr : DefTerm M.carrier r) :
    DefTerm M.carrier fun ρ ↦ F.conds (t ρ) (s ρ) (r ρ) := by
  refine defTerm_of_mem (fun ρ hρ ↦ conds_mem (ht.mem ρ hρ) (hs.mem ρ hρ) (hr.mem ρ hρ)) ?_
  refine (definable_cond (F := F) ht.shift hs.shift hr.shift (.var 0)).of_iff fun ρ hρ ↦ ?_
  rw [mem_conds (ht.mem _ fun i ↦ hρ (i + 1)) (hs.mem _ fun i ↦ hρ (i + 1))]
  constructor
  · rintro ⟨q, hq, hqj, h, hh, he⟩
    exact ⟨q, h, ⟨hq, hqj⟩, mem_tails.mp hh, he⟩
  · rintro ⟨q, h, hq, hh, he⟩
    exact ⟨q, hq.1, hq.2, h, mem_tails.mpr hh, he⟩

theorem pair_mem_leSet {c c' : ZFSet.{u}} : ZFSet.pair c' c ∈ F.leSet C i j ↔
    c' ∈ F.conds C i j ∧ c ∈ F.conds C i j ∧ F.CLe C c' c := by
  rw [leSet, ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨-, a, ha, d, hd, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ha, hd, h⟩
  · exact fun ⟨h₁, h₂, h₃⟩ ↦ ⟨⟨h₁, h₂⟩, _, h₁, _, h₂, rfl, h₃⟩

private theorem definable_leSet {t s r c : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : DefTerm M.carrier t) (hs : DefTerm M.carrier s) (hr : DefTerm M.carrier r)
    (hc : DefTerm M.carrier c) : DefinablePred M.carrier fun ρ ↦
      ∃ c' ∈ F.conds (t ρ) (s ρ) (r ρ), ∃ d ∈ F.conds (t ρ) (s ρ) (r ρ),
        c ρ = ZFSet.pair c' d ∧ F.CLe (t ρ) c' d := by
  have h := defTerm_conds (F := F) ht hs hr
  exact .bex' h (.bex' h.shift (.and (.eq' hc.shift.shift (.pair (.var 1) (.var 0)))
    (definable_cLe ht.shift.shift (.var 1) (.var 0))))

theorem leSet_mem (hC : C ∈ M.carrier) (hi : i ∈ M.carrier) (hj : j ∈ M.carrier) :
    F.leSet C i j ∈ M.carrier := by
  have h := conds_mem (F := F) hC hi hj
  have hd : Definable1 M.carrier fun z ↦ ∃ c' ∈ F.conds C i j, ∃ d ∈ F.conds C i j,
      z = ZFSet.pair c' d ∧ F.CLe C c' d :=
    definable_leSet (.const hC) (.const hi) (.const hj) (.var 0)
  exact sep_mem_of_definable hd (prod_mem h h)

theorem defTerm_leSet {t s r : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm M.carrier t)
    (hs : DefTerm M.carrier s) (hr : DefTerm M.carrier r) :
    DefTerm M.carrier fun ρ ↦ F.leSet (t ρ) (s ρ) (r ρ) := by
  refine defTerm_of_mem (fun ρ hρ ↦ leSet_mem (ht.mem ρ hρ) (hs.mem ρ hρ) (hr.mem ρ hρ)) ?_
  refine (definable_leSet (F := F) ht.shift hs.shift hr.shift (.var 0)).of_iff fun ρ _ ↦ ?_
  rw [leSet, ZFSet.mem_sep]
  refine ⟨fun h ↦ ⟨?_, h⟩, fun h ↦ h.2⟩
  obtain ⟨a, ha, d, hd, he, -⟩ := h
  rw [he]
  exact ZFSet.pair_mem_prod.mpr ⟨ha, hd⟩

end Frame

end TopologyByExample.Forcing.EightModels.Mixed

end
