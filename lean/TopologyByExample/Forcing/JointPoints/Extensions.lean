/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Order

/-!
# Extending a condition

New coordinates, commitments and promises may be added without changing the
sequence. To extend the sequence to any greater countable length, choose one
tuple satisfying all the old commitments and outside the bad sets of all the
old promises. Enter this tuple at each of the new positions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel TreePoset FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I J P T U W x i v C p q r δ a Φ α : ZFSet.{u}}

/-- With no new positions, only the inclusions of the three sets are needed. -/
theorem below_pack (hv : active p ⊆ v) (hc : commits p ⊆ C) (hΦ : keep p ⊆ Φ) :
    Below (pack V I J v (len p) (seq p) C Φ) p := by
  constructor
  · simpa using hv
  · rw [len_pack]
  · simpa using hc
  · exact fun _ _ _ _ ↦ by rw [seq_pack]
  · exact fun _ _ _ h h' ↦ (h' (by rwa [len_pack] at h)).elim
  · intro Q hQ
    rw [keep_pack, residual_same (by rw [len_pack])]
    exact hΦ hQ

namespace Ideal

variable (H : Ideal V I J)
include H

theorem add_commit (hp : Cond V I J p) (hv : v ∈ finSubsetsIn V I)
    (hu : U ∈ J) (ho : U ∈ opens V I v) :
    ∃ q, H.poset.Le q p ∧ v ⊆ active q ∧ len q = len p ∧ U ∈ commits q := by
  have hs : active p ⊆ active p ∪ v := fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  have ht : v ⊆ active p ∪ v := fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  let q := pack V I J (active p ∪ v) (len p) (seq p) (insert U (commits p)) (keep p)
  have hq : Cond V I J q := by
    refine cond_pack (ctbl_union H.mem hp.coords (ctbl_finite H.mem hv)) hp.ord hp.table
      hp.func hp.small (ctbl_insert H.memJ hu hp.commit) ?_ hp.pro
      fun P hP _ h ↦ opens_mono hs (hp.sides P hP h)
    intro W hw
    rcases ZFSet.mem_insert_iff.mp hw with rfl | hw
    exacts [opens_mono ht ho, opens_mono hs (hp.support hw)]
  exact ⟨q, H.le_iff.mpr ⟨hq, hp, below_pack hs (fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
    (fun _ h ↦ h)⟩, by simpa [q] using ht, by simp [q], by simp [q]⟩

theorem activate (hp : Cond V I J p) (hi : i ∈ I) :
    ∃ q, H.poset.Le q p ∧ i ∈ active q ∧ len q = len p := by
  obtain ⟨q, hq, hs, he, -⟩ := H.add_commit hp (singleton_mem_finSubsetsIn H.mem hi)
    H.empty (opens_empty H.mem)
  exact ⟨q, hq, hs (ZFSet.mem_singleton.mpr rfl), he⟩

theorem add_promise (hp : Cond V I J p) (hp' : P ∈ promises V I J)
    (ho : P ⊆ opens V I (active p)) :
    ∃ q, H.poset.Le q p ∧ len q = len p ∧ P ∈ keep q := by
  let q := pack V I J (active p) (len p) (seq p) (commits p) (insert P (keep p))
  have hq : Cond V I J q := by
    refine cond_pack hp.coords hp.ord hp.table hp.func hp.small hp.commit hp.support
      (ctbl_insert (promises_mem H.mem H.memJ) hp' hp.pro) fun Q hQ ↦ ?_
    rcases ZFSet.mem_insert_iff.mp hQ with rfl | hQ
    exacts [ho, hp.sides Q hQ]
  exact ⟨q, H.le_iff.mpr ⟨hq, hp, below_pack (fun _ h ↦ h) (fun _ h ↦ h)
    (fun _ h ↦ ZFSet.mem_insert_of_mem _ h)⟩, by simp [q], by simp [q]⟩

/-- There is one tuple which respects all the commitments and gives a positive
restriction of every promise. -/
theorem good_point (hp : Cond V I J p) :
    ∃ x ∈ tuples V I, (∀ U ∈ commits p, x ∉ U) ∧ ∀ P ∈ keep p, through P x ∈ promises V I J := by
  have hx := tuples_mem H.mem
  have hj := H.memJ
  obtain ⟨hk, hs, hc⟩ := (mem_ctbl (promises_mem H.mem hj)).mp hp.pro
  let E (P W : ZFSet.{u}) := ∀ x ∈ tuples V I,
    (∃ U ∈ J, U = ZFSet.sUnion (through P x)) → x ∈ W
  have hd : Definable2 V E := by zfdef [definable_union_through]
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable hk hj hd fun P hP ↦ by
    obtain ⟨v, h⟩ := (mem_promises H.mem).mp (hs hP)
    obtain ⟨W, hw, h⟩ := H.covers_bad h
    exact ⟨W, hw, fun _ hx h' ↦ h (ZFSet.mem_sep.mpr ⟨hx, h'⟩)⟩
  obtain ⟨x, hxt, h⟩ := H.avoid (ctbl_union hj hp.commit
    ((mem_ctbl hj).mpr ⟨ran_mem hf, ran_subset_of_isFunc hff, isCountableIn_ran hk hc hf hff⟩))
  refine ⟨x, hxt, fun _ hu ↦ h _ (ZFSet.mem_union.mpr (.inl hu)), fun P hP ↦ ?_⟩
  obtain ⟨v, hv, hp, ho, -⟩ := (mem_promises H.mem).mp (hs hP)
  refine (mem_promises H.mem).mpr ⟨_, hv, through_mem hp (trans hx hxt),
    fun _ h ↦ ho (mem_through.mp h).1, fun hn ↦ ?_⟩
  exact h _ (ZFSet.mem_union.mpr (.inr ((in_range hff).mpr ⟨P, hP, rfl⟩)))
    (he P hP x hxt ⟨_, hn, rfl⟩)

/-- Extend to any greater countable length by repeating one admissible tuple. -/
theorem extend (hp : Cond V I J p) (hδ : δ ∈ aleph1In V) (hl : len p ∈ δ) :
    ∃ q, H.poset.Le q p ∧ len q = δ := by
  obtain ⟨x, hx, hn, hg⟩ := H.good_point hp
  have hX := tuples_mem H.mem
  have hxV := trans hX hx
  have hs := hp.table
  have hlV := len_mem (hp.mem H)
  obtain ⟨a, ha, haf, he⟩ := exists_selector_of_definable (trans aleph1In_mem hδ) hX
    (P := fun α y ↦ (α ∈ len p → y = apply (seq p) α) ∧ (α ∉ len p → y = x))
    (by zfdef) fun α _ ↦ by
      by_cases h : α ∈ len p
      · exact ⟨_, hp.point h, fun _ ↦ rfl, fun h' ↦ (h' h).elim⟩
      · exact ⟨_, hx, fun h' ↦ (h h').elim, fun _ ↦ rfl⟩
  have hk := promises_mem H.mem H.memJ
  obtain ⟨hkV, -, hc⟩ := (mem_ctbl hk).mp hp.pro
  obtain ⟨f, hf, hff, he'⟩ := exists_selector_of_definable hkV hk
    (P := fun P Q ↦ Q = through P x) (by unfold through; zfdef)
    fun P hP ↦ ⟨_, hg P hP, rfl⟩
  let q := pack V I J (active p) δ a (commits p) (ran f)
  have hle : len p ⊆ δ := (isOrdinal_aleph1In.mem hδ).isTransitive _ hl
  have hq : Cond V I J q := by
    refine cond_pack hp.coords hδ ha haf (fun i hi ↦ ?_) hp.commit hp.support
      ((mem_ctbl hk).mpr ⟨ran_mem hf, ran_subset_of_isFunc hff,
        isCountableIn_ran hkV hc hf hff⟩) fun Q hQ ↦ ?_
    · refine (H.small_union hi (ran_subset_of_isFunc hp.func)
        (fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hx) (hp.small i hi)
        (H.small_singleton hi hx)).mono fun y hy ↦ ?_
      obtain ⟨α, hα, rfl⟩ := (in_range haf).mp hy
      by_cases h : α ∈ len p
      · exact ZFSet.mem_union.mpr (.inl ((in_range hp.func).mpr ⟨_, h, (he α hα).1 h⟩))
      · exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr ((he α hα).2 h)))
    · obtain ⟨P, hp', rfl⟩ := (in_range hff).mp hQ
      rw [he' P hp']
      exact fun _ h ↦ hp.sides P hp' (mem_through.mp h).1
  refine ⟨q, H.le_iff.mpr ⟨hq, hp, ?_⟩, by simp [q]⟩
  constructor
  · simp [q]
  · simpa [q] using hle
  · simp [q]
  · intro α hα i _
    simp only [q, seq_pack, (he α (hle hα)).1 hα]
  · intro U hU α hα h
    rw [show len q = δ from len_pack] at hα
    rw [show seq q = a from seq_pack, (he α hα).2 h]
    exact hn U hU
  · intro P hP
    have heq : residual q p P = through P x := by
      refine ZFSet.ext fun U ↦ mem_residual.trans (Iff.trans ?_ mem_through.symm)
      simp only [Hits, q, len_pack, seq_pack]
      refine and_congr_right fun _ ↦ ⟨fun h ↦ ?_, fun hx α hα h ↦ ?_⟩
      · have h' := h _ hl (ZFSet.mem_irrefl _)
        rwa [(he _ hl).2 (ZFSet.mem_irrefl _)] at h'
      · rwa [(he α hα).2 h]
    rw [heq, show keep q = ran f from keep_pack]
    exact (in_range hff).mpr ⟨P, hP, (he' P hP).symm⟩

end Ideal

end TopologyByExample.Forcing.CompactPoints.Joint
