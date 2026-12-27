/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSupportMixed

/-!
# Countably many interchangeable coordinates at rank one

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.RankedSupports

namespace Copies

open Order

/-- The terminal label of rank zero. -/
def leaf := Label.node ⊥ ∅ fun i ↦ False.elim i.property

/-- The same sole child, indexed in different ways. -/
def mark (n : ℕ) := Label.node (succ ⊥) {n} fun _ ↦ leaf

theorem injective : Injective mark := by
  intro m n h
  have : ({m} : Set ℕ) = {n} :=
    congrArg (fun d ↦ match d with | Label.node _ s _ => s) h
  exact singleton_eq_singleton_iff.mp this

theorem supp_leaf : supp leaf = ∅ := by simp [leaf, supp]

theorem supp_mark (n : ℕ) : supp (mark n) = {leaf} := by
  ext d
  exact ⟨fun ⟨_, h⟩ ↦ h.symm, fun h ↦ ⟨⟨n, rfl⟩, Eq.symm h⟩⟩

theorem leaf_valid {V} (hv : Rich V) : V leaf :=
  hv.finite (supp_leaf.symm ▸ finite_empty) (by simp [supp_leaf])

theorem mark_valid {V} (hv : Rich V) (n : ℕ) : V (mark n) := by
  apply hv.finite (by rw [supp_mark]; exact finite_singleton _)
  rw [supp_mark]
  exact fun d hd ↦ (mem_singleton_iff.mp hd).symm ▸
    (show rank leaf < rank (mark n) ∧ V leaf from ⟨lt_succ _, leaf_valid hv⟩)

/-- The set of marked labels. -/
def strip := range mark

instance : Countable strip := (countable_range mark).to_subtype

instance : Infinite strip :=
  Infinite.of_injective (rangeFactorization mark) fun _ _ h ↦
    injective (congrArg Subtype.val h)

private theorem piece_finite {V} (hv : Rich V) {P : Piece} (hp : P.Good V) :
    (P.carrier ∩ strip).Finite := by
  by_cases h : (P.carrier ∩ strip).Nonempty
  · obtain ⟨_, ha, n, rfl⟩ := h
    obtain ⟨K, hk, he⟩ := hp.2 (mark 0) (hp.1 (mark n) ha) (mark_valid hv 0)
    refine hk.subset ?_
    rintro _ ⟨hd, m, rfl⟩
    exact he _ hd fun i _ ↦ by simp [code, supp_mark]
  exact (not_nonempty_iff_eq_empty.mp h).symm ▸ finite_empty

/-- Every point uses only finitely many marked labels. -/
theorem finite {V} (hv : Rich V) (x : ↥(rows V)) :
    {d : strip | x.val d.val = true}.Finite := by
  obtain ⟨a, ha, he⟩ := x.property
  obtain ⟨H, hh, hg, hc⟩ := hv.pieces ha
  have hf := hh.biUnion fun P hp ↦ piece_finite hv (hg P hp)
  refine (hf.preimage Subtype.val_injective.injOn).subset ?_
  intro d hd
  obtain ⟨P, hp, h⟩ := hc d.val ((code_true _ _).mp (he.symm ▸ hd))
  exact mem_iUnion₂.mpr ⟨P, hp, h, d.property⟩

/-- An original label with infinitely many children must have rank above one. -/
theorem high {a : Label} (ha : Valid a) (h : (supp a).Infinite) : succ ⊥ < rank a := by
  obtain ⟨b, hb⟩ := h.nonempty
  obtain ⟨K, hk, he⟩ := ((valid_iff _).mp ha).2 leaf
    (bot_le.trans_lt (((valid_iff _).mp ha).1 _ hb).1) (leaf_valid rich)
  by_contra! hn
  apply h
  refine hk.subset fun d hd ↦ he _ hd ?_
  obtain ⟨hlt, hv⟩ := ((valid_iff _).mp ha).1 _ hd
  have h0 : rank d ≤ ⊥ := lt_succ_iff.mp (hlt.trans_le hn)
  have hs : supp d = ∅ := eq_empty_iff_forall_notMem.mpr fun i hi ↦
    not_lt_of_ge (h0.trans bot_le) (((valid_iff _).mp hv).1 _ hi).1
  exact fun i _ ↦ by simp [code, hs, supp_leaf]

end Copies

end TopologyByExample.RankedSupports
