/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaGroupHits

/-!
# Reserving a row of patterns for each scale

Give every requested scale a long row of indices. Retain only petals
avoiding an earlier forbidden set. Each row still has arbitrarily late
indices whose petals miss a specified countable set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SigmaGroup

open Cardinal

variable {I J : Type} {κ : Cardinal.{0}}

/-- A row for each requested scale, with all surviving petals avoiding H. -/
theorem rows (hk : ℵ₀ < κ) {C : Set J} (hc : #C ≤ κ)
    {T : Set κ.ord.ToType} (ht : κ ≤ #T) {F : κ.ord.ToType → Set I}
    (hd : T.Pairwise fun a b ↦ Disjoint (F a) (F b))
    {H : Set I} (hh : #H < κ) :
    ∃ V : J → Set κ.ord.ToType,
      (∀ j, V j ⊆ T) ∧ (∀ j, ∀ i ∈ V j, Disjoint (F i) H) ∧
      (Pairwise fun j k ↦ Disjoint (V j) (V k)) ∧
      ∀ j ∈ C, ∀ m : κ.ord.ToType, ∀ E : Set I, E.Countable →
        ∃ i ∈ V j, m < i ∧ Disjoint (F i) E := by
  obtain ⟨r⟩ : Nonempty (C × κ.ord.ToType ↪ T) := by
    change #(C × κ.ord.ToType) ≤ #T
    rw [mk_prod, lift_id, lift_id, mk_ord_toType]
    exact (mul_le_of_le hk.le hc le_rfl).trans ht
  let V (j : J) :=
    {i | (∃ hj : j ∈ C, ∃ t, (r (⟨j, hj⟩, t)).val = i) ∧ Disjoint (F i) H}
  refine ⟨V, ?_, fun _ _ hi ↦ hi.2, ?_, ?_⟩
  · rintro j _ ⟨⟨hj, t, rfl⟩, -⟩
    exact (r (⟨j, hj⟩, t)).property
  · intro j k hjk
    apply disjoint_left.mpr
    rintro _ ⟨⟨hj, s, rfl⟩, -⟩ ⟨⟨hk', t, he⟩, -⟩
    have h := r.injective (Subtype.ext he)
    exact hjk (congrArg (fun z : C × κ.ord.ToType ↦ z.1.val) h.symm)
  intro j hj m E he
  let f (t : κ.ord.ToType) := r (⟨j, hj⟩, t)
  have hf : Function.Injective f := fun _ _ h ↦ congrArg Prod.snd (r.injective h)
  have hu : #(H ∪ E : Set I) < κ :=
    (mk_union_le _ _).trans_lt (add_lt_of_lt hk.le hh (he.le_aleph0.trans_lt hk))
  obtain ⟨t, hm, ha⟩ := avoid hk.le hd f hf m hu
  exact ⟨_, ⟨⟨hj, t, rfl⟩, ha.mono_right subset_union_left⟩, hm,
    ha.mono_right subset_union_right⟩

end TopologyByExample.SigmaGroup
