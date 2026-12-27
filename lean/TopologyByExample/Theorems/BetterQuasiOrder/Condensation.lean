/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Interval.Set.OrdConnected
public import Mathlib.Basic.Countable.Basic
import Mathlib.Order.Lattice.Nat

/-!
# Convex equivalence classes in countable orders

If a property of sets of positions is closed under countable sums in
both directions, it holds on every convex subset of a class obtained
by identifying two points when all intervals between them have the property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.BetterQuasiOrder

variable {I : Type*} [LinearOrder I]

/-- Every member of A is strictly earlier than every member of B. -/
def Before (A B : Set I) : Prop := ∀ x ∈ A, ∀ y ∈ B, x < y

/-- Closure under the elementary operations on intervals. -/
structure SumClosed (H : Set I → Prop) : Prop where
  /-- Include the empty set and singletons. -/
  small : ∀ {S}, S.Subsingleton → H S
  /-- Concatenate two separated pieces. -/
  pair : ∀ {S T}, Before S T → H S → H T → H (S ∪ T)
  /-- Concatenate a sequence. -/
  forward : ∀ (f : ℕ → Set I), (∀ ⦃i j⦄, i < j → Before (f i) (f j)) →
    (∀ i, H (f i)) → H (⋃ i, f i)
  /-- Concatenate a reversed sequence. -/
  backward : ∀ (f : ℕ → Set I), (∀ ⦃i j⦄, i < j → Before (f j) (f i)) →
    (∀ i, H (f i)) → H (⋃ i, f i)

namespace SumClosed

variable {H : Set I → Prop} {x y z : I}

/-- The equivalence identifying a pair when every convex subset between them
has the given property. -/
def Near (H : Set I → Prop) (x y : I) : Prop :=
  ∀ S : Set I, OrdConnected S → S ⊆ uIcc x y → H S

/-- Both orientations give the same test. -/
theorem Near.symm (h : Near H x y) : Near H y x := by
  unfold Near
  rwa [uIcc_comm]

/-- Restriction to a smaller interval. -/
theorem Near.left (h : Near H x y) (hz : z ∈ uIcc x y) : Near H x z :=
  fun S hs hsub ↦ h S hs (hsub.trans (uIcc_subset_uIcc_left hz))

variable (h : SumClosed H)

include h

/-- Each singleton passes the test. -/
theorem refl (x : I) : Near H x x := by
  intro S _ hs
  rw [uIcc_self] at hs
  exact h.small (fun _ hx _ hy ↦ subsingleton_singleton (hs hx) (hs hy))

private theorem trans_between (hx : x ≤ y) (hy : y ≤ z)
    (hxy : Near H x y) (hyz : Near H y z) : Near H x z := by
  intro S hs ht
  rw [uIcc_of_le (hx.trans hy)] at ht
  have l : H (S ∩ Iio y) := hxy _ (hs.inter ordConnected_Iio)
    fun _ hp ↦ mem_uIcc_of_le (ht hp.1).1 (le_of_lt hp.2)
  have r : H (S ∩ Ici y) := hyz _ (hs.inter ordConnected_Ici)
    fun _ hp ↦ mem_uIcc_of_le hp.2 (ht hp.1).2
  have he : S = S ∩ Iio y ∪ S ∩ Ici y := by
    ext t
    exact ⟨fun ht ↦ (lt_or_ge t y).imp (fun h ↦ ⟨ht, h⟩) (fun h ↦ ⟨ht, h⟩),
      fun h ↦ h.elim And.left And.left⟩
  rw [he]
  exact h.pair (fun _ ha _ hb ↦ lt_of_lt_of_le ha.2 hb.2) l r

/-- The interval test defines an equivalence relation. -/
theorem trans (hxy : Near H x y) (hyz : Near H y z) : Near H x z := by
  rcases le_total x y with hx | hx <;> rcases le_total y z with hy | hy
  · exact h.trans_between hx hy hxy hyz
  · rcases le_total x z with hz | hz
    · exact hxy.left (mem_uIcc_of_le hz hy)
    · exact (hyz.symm.left (mem_uIcc_of_le hz hx)).symm
  · rcases le_total x z with hz | hz
    · exact (hyz.symm.left (mem_uIcc_of_ge hx hz)).symm
    · exact hxy.left (mem_uIcc_of_ge hy hz)
  · exact (h.trans_between hy hx hyz.symm hxy.symm).symm

/-- Every convex subset of one class has the property. -/
theorem class_part [Countable I] {S : Set I} (hs : OrdConnected S)
    (hc : ∀ x ∈ S, ∀ y ∈ S, Near H x y) : H S := by
  rcases S.eq_empty_or_nonempty with he | ⟨a, ha⟩
  · exact h.small (he ▸ subsingleton_empty)
  have : Nonempty S := ⟨⟨a, ha⟩⟩
  obtain ⟨f, hf⟩ := exists_surjective_nat S
  let l (n : ℕ) := {x | x ∈ S ∧ x < a ∧ (f n).val ≤ x ∧ ∀ m < n, x < (f m).val}
  let r (n : ℕ) := {x | x ∈ S ∧ a ≤ x ∧ x ≤ (f n).val ∧ ∀ m < n, (f m).val < x}
  have hl (n) : H (l n) := by
    refine hc _ (f n).property _ ha _ ⟨?_⟩ fun _ hx ↦ mem_uIcc_of_le hx.2.2.1 hx.2.1.le
    intro x hx y hy z hz
    exact ⟨hs.out hx.1 hy.1 hz, hz.2.trans_lt hy.2.1, hx.2.2.1.trans hz.1,
      fun m hm ↦ hz.2.trans_lt (hy.2.2.2 m hm)⟩
  have hr (n) : H (r n) := by
    refine hc _ ha _ (f n).property _ ⟨?_⟩ fun _ hx ↦ mem_uIcc_of_le hx.2.1 hx.2.2.1
    intro x hx y hy z hz
    exact ⟨hs.out hx.1 hy.1 hz, hx.2.1.trans hz.1, hz.2.trans hy.2.2.1,
      fun m hm ↦ (hx.2.2.2 m hm).trans_le hz.1⟩
  have hleft : H (⋃ i, l i) := h.backward l
    (fun i _ hij _ hx _ hy ↦ (hx.2.2.2 i hij).trans_le hy.2.2.1) hl
  have hright : H (⋃ i, r i) := h.forward r
    (fun i _ hij _ hx _ hy ↦ hx.2.2.1.trans_lt (hy.2.2.2 i hij)) hr
  have hsep : Before (⋃ i, l i) (⋃ i, r i) := by
    intro x hx y hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp hy
    exact hi.2.1.trans_le hj.2.1
  have he : S = (⋃ i, l i) ∪ (⋃ i, r i) := by
    refine Subset.antisymm (fun x hx ↦ ?_)
      (union_subset (iUnion_subset fun _ _ h ↦ h.1) (iUnion_subset fun _ _ h ↦ h.1))
    obtain ⟨n, hn⟩ := hf ⟨x, hx⟩
    have he : (f n).val = x := congrArg Subtype.val hn
    rcases lt_or_ge x a with hlt | hge
    · have hne : {i | (f i).val ≤ x}.Nonempty := ⟨n, he.le⟩
      exact .inl (mem_iUnion.mpr ⟨_, hx, hlt, Nat.sInf_mem hne,
        fun m hm ↦ lt_of_not_ge fun h ↦ (Nat.sInf_le h).not_gt hm⟩)
    · have hne : {i | x ≤ (f i).val}.Nonempty := ⟨n, he.ge⟩
      exact .inr (mem_iUnion.mpr ⟨_, hx, hge, Nat.sInf_mem hne,
        fun m hm ↦ lt_of_not_ge fun h ↦ (Nat.sInf_le h).not_gt hm⟩)
  rw [he]
  exact h.pair hsep hleft hright

end SumClosed

end TopologyByExample.BetterQuasiOrder
