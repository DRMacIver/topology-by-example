/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Naturals

/-!
# Members of pairs, successors and natural numbers

Elementary facts on sets which are used everywhere: intersections, the successor `x ∪ {x}`, pairs,
and the members of natural numbers. A transitive model contains the entries of its pairs and all
natural numbers, and two of its members are equal if they have the same members in the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

variable {a b x y α β k l m n : ZFSet.{u}}

/-! ### Intersections, successors and pairs -/

/-- The intersection of two sets is contained in the first. -/
theorem zfInter_subset_left : a ∩ b ⊆ a := fun _ h ↦ (ZFSet.mem_inter.mp h).1

/-- The intersection of two sets is contained in the second. -/
theorem zfInter_subset_right : a ∩ b ⊆ b := fun _ h ↦ (ZFSet.mem_inter.mp h).2

/-- A set is contained in its successor. -/
theorem subset_insert_self (β : ZFSet.{u}) : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h

/-- Sets with the same successor are equal. -/
theorem eq_of_insert_self_eq (h : insert a a = (insert b b : ZFSet.{u})) : a = b := by
  rcases ZFSet.mem_insert_iff.mp (h ▸ ZFSet.mem_insert a a : a ∈ insert b b) with h₁ | h₁
  · exact h₁
  rcases ZFSet.mem_insert_iff.mp (h ▸ ZFSet.mem_insert b b : b ∈ insert a a) with h₂ | h₂
  exacts [h₂.symm, (ZFSet.mem_asymm h₁ h₂).elim]

/-- The successor of an ordinal is an ordinal. -/
theorem isOrdinal_insert_self (hα : ZFSet.IsOrdinal α) : ZFSet.IsOrdinal (insert α α) :=
  isOrdinal_zfSucc hα

/-- The union of the successor of an ordinal is this ordinal. -/
theorem sUnion_insert_self (hα : α.IsOrdinal) : ZFSet.sUnion (insert α α) = α := by
  ext z
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨w, hw, hz⟩
    exact (ZFSet.mem_insert_iff.mp hw).elim (fun h ↦ h ▸ hz) fun h ↦ hα.isTransitive _ h hz
  · exact fun hz ↦ ⟨α, ZFSet.mem_insert α α, hz⟩

/-- A pair is not the empty set. -/
theorem pair_ne_empty (x y : ZFSet.{u}) : ZFSet.pair x y ≠ ∅ := fun h ↦
  have h' : ({x} : ZFSet.{u}) ∈ ZFSet.pair x y := ZFSet.mem_pair.mpr (.inl rfl)
  ZFSet.notMem_empty _ (h ▸ h')

/-- The members of a relation with a single pair. -/
theorem pair_mem_singleton_pair :
    ZFSet.pair x y ∈ ({ZFSet.pair a b} : ZFSet.{u}) ↔ x = a ∧ y = b :=
  ZFSet.mem_singleton.trans ZFSet.pair_inj

/-! ### Natural numbers -/

/-- The set `{∅}` is the natural number one. -/
theorem singleton_empty_mem_omega : ({∅} : ZFSet.{u}) ∈ ZFSet.omega := by
  have h := ZFSet.omega_succ ZFSet.omega_zero.{u}
  rwa [show insert (∅ : ZFSet.{u}) ∅ = {∅} by ext; simp] at h

/-- One is not the empty set. -/
theorem zfNat_one_ne_empty : zfNat.{u} 1 ≠ ∅ := fun h ↦
  absurd (zfNat_injective (a₁ := 1) (a₂ := 0) h) one_ne_zero

/-- The members of a natural number are natural numbers. -/
theorem mem_omega_of_mem_zfNat {n : ℕ} (h : x ∈ zfNat.{u} n) : x ∈ ZFSet.omega :=
  isOrdinal_omega.isTransitive.mem_trans h (zfNat_mem_omega n)

/-- The order of the natural numbers is transitive. -/
theorem mem_trans_of_mem_omega (hm : m ∈ ZFSet.omega) (h : k ∈ l) (h' : l ∈ m) : k ∈ m :=
  (isOrdinal_omega.mem hm).isTransitive _ h' h

/-- The union of two natural numbers is a natural number. -/
theorem union_mem_omega (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) : m ∪ n ∈ ZFSet.omega := by
  rcases (isOrdinal_omega.mem hm).subset_total (isOrdinal_omega.mem hn) with h | h
  · rwa [show m ∪ n = n from ZFSet.ext fun x ↦
      ZFSet.mem_union.trans ⟨fun hx ↦ hx.elim (h ·) id, .inr⟩]
  · rwa [show m ∪ n = m from ZFSet.ext fun x ↦
      ZFSet.mem_union.trans ⟨fun hx ↦ hx.elim id (h ·), .inl⟩]

/-- The members of a natural number form a finite set. -/
theorem finite_of_mem_omega (hn : n ∈ ZFSet.omega) : {x | x ∈ n}.Finite := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  refine ((Set.finite_lt_nat n).image zfNat).subset fun x hx ↦ ?_
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp (mem_omega_of_mem_zfNat hx)
  exact ⟨k, zfNat_mem_iff.mp hx, rfl⟩

/-- The members of a numeral form a finite set. -/
theorem finite_zfNat (n : ℕ) : {x | x ∈ zfNat.{u} n}.Finite :=
  finite_of_mem_omega (zfNat_mem_omega n)

/-! ### Members of a model -/

/-- The entries of a pair which belongs to a transitive class belong to it. -/
theorem IsTransitiveClass.of_pair_mem {U : Set ZFSet.{u}} (ht : IsTransitiveClass U)
    (h : ZFSet.pair x y ∈ U) : x ∈ U ∧ y ∈ U :=
  have h' : ({x, y} : ZFSet.{u}) ∈ U := ht h (ZFSet.mem_pair.mpr (.inr rfl))
  ⟨ht h' (ZFSet.mem_pair.mpr (.inl rfl)), ht h' (ZFSet.mem_pair.mpr (.inr rfl))⟩

namespace TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The entries of a pair in the model belong to the model. -/
theorem of_pair_mem (h : ZFSet.pair x y ∈ M) : x ∈ M ∧ y ∈ M := trans.of_pair_mem h

/-- The natural numbers belong to the model. -/
theorem zfNat_mem (n : ℕ) : zfNat.{u} n ∈ M := trans omega_mem (zfNat_mem_omega n)

/-- The set `{∅}` belongs to the model. -/
theorem singleton_empty_mem : ({∅} : ZFSet.{u}) ∈ M := singleton_mem (empty_mem M)

/-- Members of the model are equal if they have the same members in the model. -/
theorem eq_iff_forall_mem (ha : a ∈ M) (hb : b ∈ M) : a = b ↔ ∀ z ∈ M, z ∈ a ↔ z ∈ b :=
  ⟨fun e _ _ ↦ e ▸ Iff.rfl, fun h ↦ ZFSet.ext fun z ↦
    ⟨fun hz ↦ (h z (trans ha hz)).mp hz, fun hz ↦ (h z (trans hb hz)).mpr hz⟩⟩

end TransitiveModel

end TopologyByExample.Forcing
