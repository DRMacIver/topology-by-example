/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofinalitySpectrum.Interpolation
public import TopologyByExample.Theorems.CofinalitySpectrum.Treetops

/-!
# Cofinality spectra from trees of quadruples

The induction is simultaneous for all distinguished orders. Each stage uses lower-cardinal
interpolation in a possibly different distinguished order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.CofinalitySpectrum

universe u

open Set Cardinal

universe v

variable {A : Type v} (X : A → Type u) [∀ a, LinearOrder (X a)] [∀ a, BoundedOrder (X a)]
  {t : Cardinal.{u}}

/-- Every order has a tree of quadruples whose lengths are measured in another order
of the family, with treetops for regular lengths below the indicated cardinal. -/
def HasTrees (t : Cardinal.{u}) : Prop :=
  ∀ a, ∃ b, ∃ T : Tree (X b) (X a), ∀ κ < t, κ.IsRegular → T.Bounds κ

/-- Simultaneous interpolation throughout the family of orders. -/
theorem interpolate_all (h : HasTrees X t) (a : A) : Below (X a) t := by
  let P (κ : Cardinal.{u}) := ∀ i, ∀ L U : Set (X i), #L ≤ κ → #U ≤ κ →
    (∀ l ∈ L, ∀ b ∈ U, l ≤ b) → Fills L U
  have step (κ : Cardinal.{u}) : κ < t → P κ := by
    refine wellFounded_lt.induction (C := fun κ ↦ κ < t → P κ) κ ?_
    intro κ ih hκ i L U hl hu hsep
    obtain ⟨b, T, ht⟩ := h i
    have hT : T.Treetops κ := Tree.treetops_of_regular
      (fun μ hμ ↦ ht μ (hμ.trans_lt hκ))
    refine Tree.interpolate hT ?_ hl hu hsep
    intro S R hS hR
    have hlt := max_lt hS hR
    exact ih _ hlt (hlt.trans hκ) b S R (le_max_left _ _) (le_max_right _ _)
  intro L U hl hu
  exact step _ (max_lt hl hu) a L U (le_max_left _ _) (le_max_right _ _)

/-- A cut represented by two cofinal sequences of infinite regular lengths. The downward
and upward closures of the sequences cover the order. -/
def HasCut (Y : Type u) [LinearOrder Y] (κ μ : Cardinal.{u}) : Prop :=
  κ.IsRegular ∧ μ.IsRegular ∧ ∃ (l : Stage κ → Y) (b : Stage μ → Y),
    StrictMono l ∧ StrictAnti b ∧ (∀ i j, l i < b j) ∧
      ∀ y, (∃ i, y ≤ l i) ∨ (∃ j, b j ≤ y)

/-- The pairs of regular cardinals occurring as cut cofinalities with sum below t. -/
def cuts (t : Cardinal.{u}) : Set (Cardinal.{u} × Cardinal.{u}) :=
  {p | p.1 + p.2 < t ∧ ∃ a, HasCut (X a) p.1 p.2}

private theorem later {κ : Cardinal.{u}} (hκ : κ.IsRegular) (i : Stage κ) :
    ∃ j, i < j := by
  by_contra! hn
  have he : Iic i = Set.univ := eq_univ_of_forall hn
  have h := stage_closed_small hκ.aleph0_le i
  rw [he, mk_univ, stage_size] at h
  exact lt_irrefl κ h

/-- The cut spectrum below any treetop bound is empty. -/
theorem cuts_empty (h : HasTrees X t) : cuts X t = ∅ := by
  apply eq_empty_iff_forall_notMem.2
  rintro ⟨κ, μ⟩ ⟨hsize, a, hk, hm, l, b, hl, hb, sep, cover⟩
  have hκ : #(range l) < t := mk_range_le.trans_lt
    (((stage_size κ).trans_le le_self_add).trans_lt hsize)
  have hμ : #(range b) < t := mk_range_le.trans_lt
    (((stage_size μ).trans_le le_add_self).trans_lt hsize)
  obtain ⟨x, hx, hy⟩ := interpolate_all X h a _ _ hκ hμ (by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
    exact (sep i j).le)
  rcases cover x with ⟨i, hi⟩ | ⟨i, hi⟩
  · obtain ⟨j, hj⟩ := later hk i
    exact (hl hj).not_ge ((hx _ (mem_range_self j)).trans hi)
  obtain ⟨j, hj⟩ := later hm i
  exact (hb hj).not_ge (hi.trans (hy _ (mem_range_self j)))

end TopologyByExample.CofinalitySpectrum
