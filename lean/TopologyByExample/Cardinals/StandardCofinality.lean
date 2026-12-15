/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Cofinal families of countable sets

At a successor cardinal of uncountable cofinality each countable set
is bounded. We pass from small cofinal families on initial segments
to a cofinal family on the whole ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal

namespace TopologyByExample.Cardinals.Standard

open Order

variable {X Y : Type u} {κ : Cardinal.{u}}

/-- The countable subsets of X have a cofinal family of size at most κ. -/
def CountableCover (X : Type u) (κ : Cardinal.{u}) : Prop :=
  ∃ B : Set (Set X), #B ≤ κ ∧ (∀ b ∈ B, b.Countable) ∧
    ∀ s : Set X, s.Countable → ∃ b ∈ B, s ⊆ b

/-- Pull back a cofinal family along any injection. -/
theorem CountableCover.of_injective {f : X → Y} (hf : Function.Injective f)
    (h : CountableCover Y κ) : CountableCover X κ := by
  obtain ⟨B, hb, hc, hr⟩ := h
  refine ⟨Set.preimage f '' B, mk_image_le.trans hb, ?_, ?_⟩
  · rintro _ ⟨b, hB, rfl⟩
    exact (hc _ hB).preimage hf
  intro s hs
  obtain ⟨b, hB, hsub⟩ := hr _ (hs.image f)
  exact ⟨_, mem_image_of_mem _ hB, image_subset_iff.mp hsub⟩

/-- Ranges of sequences give a cofinal family without regularity assumptions. -/
theorem CountableCover.of_power [Nonempty X] (h : #X ^ ℵ₀ ≤ κ) :
    CountableCover X κ := by
  refine ⟨range (Set.range : (ℕ → X) → Set X), mk_range_le.trans ?_, ?_, ?_⟩
  · simpa only [mk_arrow, lift_uzero, mk_nat, lift_aleph0] using h
  · rintro _ ⟨f, rfl⟩
    exact countable_range f
  intro s hs
  let x := Classical.arbitrary X
  obtain ⟨f, hf⟩ := (hs.insert x).exists_eq_range (insert_nonempty _ _)
  exact ⟨_, mem_range_self f, hf ▸ subset_insert _ _⟩

/-- A countable set has a one-member cofinal family. -/
theorem CountableCover.small (hx : #X ≤ ℵ₀) : CountableCover X ℵ₀ := by
  let : Countable X := mk_le_aleph0_iff.mp hx
  exact ⟨{Set.univ}, le_aleph0_iff_set_countable.mpr (countable_singleton _),
    fun _ _ ↦ Set.to_countable _, fun s _ ↦ ⟨_, mem_singleton _, subset_univ s⟩⟩

/-- Every countable subset of an uncountable regular initial ordinal is bounded. -/
theorem bound_countable (hr : Cardinal.IsRegular κ) (hk : ℵ₀ < κ)
    {s : Set κ.ord.ToType} (hs : s.Countable) : ∃ i, s ⊆ Iio i := by
  have he : Order.cof κ.ord.ToType = κ := by rw [Ordinal.cof_toType, hr.cof_ord]
  have hn : ¬ IsCofinal s := fun h ↦ hk.not_ge
    (he.ge.trans ((Order.cof_le h).trans (le_aleph0_iff_set_countable.mpr hs)))
  obtain ⟨i, hi⟩ := not_isCofinal_iff.mp hn
  exact ⟨i, fun _ h ↦ hi _ h⟩

/-- A cofinal family on each initial segment suffices at a successor. -/
theorem CountableCover.succ (hk : ℵ₀ ≤ κ)
    (h : ∀ Y : Type u, #Y ≤ κ → CountableCover Y κ)
    (hx : #X ≤ Order.succ κ) : CountableCover X (Order.succ κ) := by
  let I := (Order.succ κ).ord.ToType
  have hi : #I = Order.succ κ := mk_ord_toType _
  obtain ⟨e⟩ : Nonempty (X ↪ I) := hx.trans_eq hi.symm
  apply CountableCover.of_injective e.injective
  have hlt (j : I) : #(Iio j) ≤ κ :=
    Order.lt_succ_iff.mp ((Cardinal.mk_Iio_lt j
      (by rw [hi]; exact (Ordinal.type_toType _).symm)).trans_eq hi)
  choose B hb hc hr using fun j ↦ h _ (hlt j)
  let F (j : I) := Set.image (Subtype.val : Iio j → I) '' B j
  have hκ := hk.trans_lt (lt_succ κ)
  refine ⟨⋃ j, F j, (mk_iUnion_le _).trans ?_, ?_, ?_⟩
  · exact (mul_le_mul' hi.le (ciSup_le' fun j ↦
      (mk_image_le.trans (hb j)).trans (le_succ κ))).trans_eq (mul_eq_self hκ.le)
  · intro b hB
    obtain ⟨j, a, ha, rfl⟩ := mem_iUnion.mp hB
    exact (hc j _ ha).image _
  intro s hs
  obtain ⟨j, hj⟩ := bound_countable (isRegular_succ hk) hκ hs
  obtain ⟨a, ha, hsub⟩ := hr j (Subtype.val ⁻¹' s)
    (hs.preimage Subtype.val_injective)
  refine ⟨_, mem_iUnion.mpr ⟨j, mem_image_of_mem _ ha⟩, fun x hx ↦ ?_⟩
  exact ⟨⟨x, hj hx⟩, hsub hx, rfl⟩

theorem CountableCover.alephOne (hx : #X ≤ ℵ₁) : CountableCover X ℵ₁ := by
  rw [← succ_aleph0] at hx ⊢
  exact CountableCover.succ le_rfl (fun _ h ↦ small h) hx

theorem CountableCover.alephTwo (hx : #X ≤ aleph 2) : CountableCover X (aleph 2) := by
  rw [← one_add_one_eq_two, ← succ_aleph] at hx ⊢
  exact CountableCover.succ aleph0_lt_aleph_one.le (fun _ h ↦ alephOne h) hx

end TopologyByExample.Cardinals.Standard
