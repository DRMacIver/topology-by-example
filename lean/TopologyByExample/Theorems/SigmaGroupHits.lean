/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaGroupTests

/-!
# Discarding exceptional petals

The number of pairwise disjoint petals meeting a set is bounded by
the size of that set. Thus a small set of exceptions cannot remove
an entire long row of petals, even after dropping an initial segment.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SigmaGroup

open Cardinal

variable {I J : Type}

/-- Count the indices hitting a set by choosing distinct coordinates. -/
theorem hits {T : Set J} {F : J → Set I} (hd : T.Pairwise fun a b ↦ Disjoint (F a) (F b))
    (H : Set I) : #{j ∈ T | ¬ Disjoint (F j) H} ≤ #H := by
  let D := {j ∈ T | ¬ Disjoint (F j) H}
  choose c hf hh using fun j : D ↦ Set.not_disjoint_iff.mp j.property.2
  refine ⟨⟨fun j ↦ ⟨c j, hh j⟩, ?_⟩⟩
  intro a b hab
  have he : c a = c b := congrArg Subtype.val hab
  apply Subtype.ext
  by_contra hn
  exact disjoint_left.mp (hd a.property.1 b.property.1 hn) (hf a) (he.symm ▸ hf b)

variable {κ : Cardinal.{0}}

/-- An injective row indexed by κ has points above any bound avoiding a small set. -/
theorem avoid (hk : ℵ₀ ≤ κ) {T : Set κ.ord.ToType}
    {F : κ.ord.ToType → Set I} (hd : T.Pairwise fun a b ↦ Disjoint (F a) (F b))
    (f : κ.ord.ToType → T) (hf : Function.Injective f) (m : κ.ord.ToType)
    {H : Set I} (hh : #H < κ) :
    ∃ t, m < (f t).val ∧ Disjoint (F (f t).val) H := by
  let B := {i ∈ T | ¬ Disjoint (F i) H}
  have hb : #B < κ := (hits hd H).trans_lt hh
  have hm : #(Iic m) < κ :=
    (mk_Iic_lt m (by simp) (by simpa using hk)).trans_eq (mk_ord_toType _)
  let g (t : κ.ord.ToType) := (f t).val
  have hcard : #(range g) = κ :=
    (mk_range_eq g (Subtype.val_injective.comp hf)).trans (mk_ord_toType _)
  by_contra! hn
  have hs : range g ⊆ Iic m ∪ B := by
    rintro _ ⟨t, rfl⟩
    rcases le_or_gt (f t).val m with h | h
    · exact Or.inl h
    exact Or.inr ⟨(f t).property, hn t h⟩
  exact (((mk_le_mk_of_subset hs).trans (mk_union_le _ _)).trans_lt
    (add_lt_of_lt hk hm hb)).ne hcard

end TopologyByExample.SigmaGroup
