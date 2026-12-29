/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Diagonal

/-!
# Changing the initial Cohen condition

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u v

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Elementary

variable {M : CTM.{u}} {B : Book M} {α β R e T A θ K δ ξ m i t : ZFSet.{u}}
  {ι : Type v} {G : ι → Set ZFSet.{u}} {c : ι → Bool} {p q : ι → ZFSet.{u}}

open Book

/-- An extension that leaves all positive labels unchanged preserves every decision. -/
theorem Decided.strengthen (h : Decided B T A K p) (hα : B.Index α)
    (hle : ∀ i, (B.poset hα).Le (q i) (p i))
    (hlabel : ∀ β, ∅ ∈ β → column q β = column p β) :
    Decided B T A K q := by
  intro β hβ hpos hk
  obtain ⟨t, ht⟩ := h β hβ hpos hk
  rw [hlabel β hpos]
  refine ⟨t, fun i ↦ (ht i).mono ?_⟩
  rcases (B.index_ordinal hα).subset_total (B.index_ordinal (B.index_lt hβ)) with hs | hs
  · have hq := (hle i).mem_left
    have hp := (hle i).mem_right
    have hj := B.index_lt hβ
    have hq' := domain_mono hj hα hs hq
    have hp' := domain_mono hj hα hs hp
    rw [earlier, earlier, restrict_eq_self_of_mem_fsDomain (B.index_mem hj) hq',
      restrict_eq_self_of_mem_fsDomain (B.index_mem hj) hp']
    exact (fsIter_le_iff_of_mem hj hα hs hq hp).mpr (hle i)
  exact fsIter_le_restrict (book := B.f) hα (B.index_lt hβ) hs (hle i)

private theorem first_sub {α : ZFSet.{u}} (hpos : ∅ ∈ α) :
    (insert ∅ ∅ : ZFSet.{u}) ⊆ α := by
  intro x hx
  obtain rfl := (ZFSet.mem_insert_iff.mp hx).resolve_right (ZFSet.notMem_empty _)
  exact hpos

/-- Change just the first coordinate to a stronger one. -/
theorem Setup.replace (h : Setup B R e T A) (hα : B.Index α) (hpos : ∅ ∈ α)
    {a r : ZFSet.{u}} (ha : a ∈ fsDomain M.carrier α)
    (hr : ZFSet.pair r (apply a ∅) ∈ R) :
    ∃ q, (B.poset hα).Le q a ∧ ZFSet.pair ∅ r ∈ q ∧ ∀ β, ∅ ∈ β → apply q β = apply a β := by
  have h₀ := B.index_subset hα hpos
  have hi := B.index_lt h₀
  have hj := B.index_succ h₀
  have hs := first_sub hpos
  have hp := restrict_mem_domain hα hj hs ha
  let p := restrict a (insert ∅ ∅)
  let u := restrict p ∅
  have hu := restrict_mem_domain hj hi (subset_insert_self ∅) hp
  have hr' : r ∈ aleph1In M.carrier := (ZFSet.pair_mem_prod.mp (h.start.sub hr)).1
  have he : apply p ∅ = apply a ∅ :=
    congrFun (column_earlier (p := fun _ : Unit ↦ a) hα (fun _ ↦ ha) (ZFSet.mem_insert ∅ ∅)) ()
  have hp' := label_mem hj hp ∅
  have hle := insert_le h₀ hu hr' hp ((B.poset hi).le_refl _ hu) fun _ _ ↦
    (fsNameMem_iff_forall_generic M B.mem B.func hi (B.name_mem h₀) hu hr' hp').mpr
      fun G hg _ ↦ by
        change ZFSet.pair r (apply p ∅) ∈ B.rel h₀ G
        rwa [he, h.stages.first h₀ G hg]
  obtain ⟨hq, _, _, hqa⟩ := fsIter_compat_of_le_restrict (book := B.f)
    hα hj hs ha hle.mem_left hle
  refine ⟨_, hqa, ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _)), fun β hβ ↦ ?_⟩
  have hn : β ∉ (insert ∅ ∅ : ZFSet.{u}) := by
    intro h
    obtain rfl := (ZFSet.mem_insert_iff.mp h).resolve_right (ZFSet.notMem_empty _)
    exact ZFSet.mem_irrefl _ hβ
  have hiff (x) : ZFSet.pair β x ∈ insert (ZFSet.pair ∅ r) u ∪ (a \ p) ↔
      ZFSet.pair β x ∈ a := by
    rw [ZFSet.mem_union, ZFSet.mem_sdiff]
    exact ⟨fun h ↦ h.elim (fun h' ↦ (hn (pair_mem_condition hj hle.mem_left h').1).elim)
      And.left, fun h ↦ .inr ⟨h, fun h' ↦ hn (pair_mem_restrict.mp h').2⟩⟩
  by_cases hd : β ∈ dom a
  · exact apply_eq_of_mem ((mem_fsDomain (B.index_mem hα)).mp hq).2.2.1
      ((hiff _).mpr (dom_apply hα ha hd).2)
  rw [apply_eq_empty_of_notMem_dom hd, apply_eq_empty_of_notMem_dom]
  intro h
  obtain ⟨x, hx⟩ := mem_dom.mp h
  exact hd (mem_dom.mpr ⟨x, (hiff _).mp hx⟩)

/-- Give two different sides opposite bits in any prescribed high row of the first
family, without changing the matching requirements. -/
theorem Setup.distinguish (h : Setup B R e T A) (hα : B.Index α) (hpos : ∅ ∈ α)
    (hp : ∀ i, p i ∈ fsDomain M.carrier α) (ha : Aligned B e T A K ξ m c p)
    {i j : ι} (hij : i ≠ j) {η : ZFSet.{u}} (hη : η ∈ aleph1In M.carrier) (hk : η ∉ K) :
    ∃ q, (∀ i, (B.poset hα).Le (q i) (p i)) ∧ Aligned B e T A K ξ m c q ∧
      (∀ i, ZFSet.pair ∅ (column q ∅ i) ∈ q i) ∧ ∃ n ∈ ZFSet.omega,
        ZFSet.pair (ZFSet.pair (ZFSet.pair ∅ η) n) ∅ ∈ apply e (column q ∅ i) ∧
        ZFSet.pair (ZFSet.pair (ZFSet.pair ∅ η) n) (zfNat 1) ∈ apply e (column q ∅ j) := by
  obtain ⟨x, hl, hs, hv⟩ := ha.sync.split h.cohen (fun i ↦ label_mem hα (hp i) ∅) hij
    hη (fun he ↦ hk (ZFSet.mem_inter.mp he).1)
  choose q hq hx he using fun i ↦ h.replace hα hpos (hp i) (hl i)
  have hcol : column q ∅ = x :=
    funext fun i ↦ (pair_mem_condition hα (hq i).mem_left (hx i)).2.2.2
  refine ⟨q, hq, ⟨hcol.symm ▸ hs, ha.later.strengthen hα hq fun β hb ↦ ?_⟩, ?_, ?_⟩
  · exact funext fun i ↦ he i β hb
  · rwa [hcol]
  · rwa [hcol]

end TopologyByExample.Forcing.FreeQSet
