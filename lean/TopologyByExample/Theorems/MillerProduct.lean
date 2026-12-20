/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerProductBound
import Mathlib.Topology.Separation.Regular
import Mathlib.SetTheory.Cardinal.Arithmetic
import Mathlib.Tactic.TypeStar

/-!
# Menger products from simultaneous approximation

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.SelectionPrinciples.Miller

open CoverGames Cardinal Set TopologicalSpace Topology

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A countable base together with the positions assigned to its bits. -/
private structure Code (X : Type*) [TopologicalSpace X] where
  U : ℕ → Set X
  position : ℕ → ℕ
  isOpen : ∀ i, IsOpen (U i)
  basis : ∀ x : X, ∀ v ∈ 𝓝 x, ∃ i, x ∈ U i ∧ closure (U i) ⊆ v

private theorem code_exists [RegularSpace X] [SecondCountableTopology X] (p : ℕ → ℕ) :
    ∃ c : Code X, c.position = p := by
  obtain ⟨U, hu⟩ := ((countable_countableBasis X).insert ∅).exists_eq_range
    (insert_nonempty _ _)
  refine ⟨⟨U, p, fun i ↦ ?_, fun x v hv ↦ ?_⟩, rfl⟩
  · have hi : U i ∈ insert ∅ (countableBasis X) := hu ▸ mem_range_self i
    rcases hi with h | h
    · rw [h]
      exact isOpen_empty
    exact isOpen_of_mem_countableBasis h
  obtain ⟨u, h, hx, hs⟩ := (isBasis_countableBasis X).exists_closure_subset hv
  obtain ⟨i, rfl⟩ : u ∈ range U := hu ▸ mem_insert_of_mem _ h
  exact ⟨i, hx, hs⟩

namespace Code

open scoped Classical in
private noncomputable def cell (c : Code X) (a : Set ℕ) (r : ℕ) : Set X :=
  ⋂ i : ℕ, ⋂ _h : c.position i < r,
    if c.position i ∈ a then closure (c.U i) else (c.U i)ᶜ

variable (c : Code X)

private theorem closed_cell (a : Set ℕ) (r : ℕ) : IsClosed (c.cell a r) := by
  unfold cell
  refine isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦ ?_
  split
  · exact isClosed_closure
  exact (c.isOpen i).isClosed_compl

private theorem anti (a : Set ℕ) : Antitone (c.cell a) := by
  intro i j hij x hx
  exact mem_iInter₂.mpr fun l hl ↦ mem_iInter₂.mp hx l (lt_of_lt_of_le hl hij)

private theorem match_mem {a : Set ℕ} {r : ℕ} {x : X}
    (h : ∀ i, c.position i < r → (c.position i ∈ a ↔ x ∈ c.U i)) : x ∈ c.cell a r := by
  unfold cell
  refine mem_iInter₂.mpr fun i hi ↦ ?_
  split
  · exact subset_closure ((h i hi).mp ‹_›)
  exact fun hx ↦ ‹c.position i ∉ a› ((h i hi).mpr hx)

private theorem shrink {a : Set ℕ} {x : X} (hx : ∀ r, x ∈ c.cell a r)
    {v : Set X} (hv : v ∈ 𝓝 x) : ∃ r, c.cell a r ⊆ v := by
  classical
  obtain ⟨i, hi, hs⟩ := c.basis x v hv
  let r := c.position i + 1
  have h := mem_iInter₂.mp (hx r) i (Nat.lt_succ_self _)
  refine ⟨r, fun y hy ↦ hs ?_⟩
  have hy' := mem_iInter₂.mp hy i (Nat.lt_succ_self _)
  by_cases hp : c.position i ∈ a
  · rw [ite_eq_left hp] at hy'
    exact hy'
  rw [ite_eq_right hp] at h
  exact (h hi).elim

private def Realized (a : Set ℕ) : Prop := ∃ x, ∀ r, x ∈ c.cell a r

/-- A code with no realization has a first cell excluding each fixed point.
The resulting heights have open sublevels. -/
private theorem height (a : Set ℕ) :
    ∃ h : X → ℕ, OpenSublevels h ∧
      ∀ x r, h x ≤ r → x ∈ c.cell a r → c.Realized a := by
  classical
  by_cases hc : c.Realized a
  · exact ⟨fun _ ↦ 0, fun _ ↦ isOpen_const, fun _ _ _ _ ↦ hc⟩
  unfold Realized at hc
  push Not at hc
  refine ⟨fun x ↦ Nat.find (hc x), fun r ↦ ?_, fun x r hl hx ↦ ?_⟩
  · have he : {x | Nat.find (hc x) ≤ r} = (c.cell a r)ᶜ := by
      ext x
      exact ⟨fun h hx ↦ Nat.find_spec (hc x) (c.anti a h hx),
        fun h ↦ Nat.find_min' (hc x) h⟩
    rw [he]
    exact (c.closed_cell a r).isOpen_compl
  exact (Nat.find_spec (hc x) (c.anti a hl hx)).elim

private theorem bounds (hr : MillerReaping) (hg : MillerGrouping)
    (hx : Wins .point .fin .sequence X) (a : ℕ → Set ℕ) :
    ∃ F : Set (ℕ → ℕ), #F ≤ ℵ₁ ∧ ∀ x, ∃ b ∈ F,
      ∀ n r, b n ≤ r → x ∈ c.cell (a n) r → c.Realized (a n) := by
  choose h ho hreal using fun n ↦ c.height (a n)
  obtain ⟨F, hF, hcover⟩ := exists_pointwise_bounds hr hg hx (fun x n ↦ h n x) ho
  refine ⟨F, hF, fun x ↦ ?_⟩
  obtain ⟨b, hb, hbx⟩ := hcover x
  exact ⟨b, hb, fun n r he ↦ hreal n x r ((hbx n).trans he)⟩

end Code

private theorem product_cell (c : Code X) (e : Code Y) (a : Set ℕ)
    (W : ℕ → Set (X × Y)) (ho : ∀ i, IsOpen (W i)) (hm : Monotone W)
    (hc : ∀ z, ∃ i, z ∈ W i) :
    ∃ k, c.Realized a → e.Realized a → c.cell a k ×ˢ e.cell a k ⊆ W k := by
  by_cases h : c.Realized a ∧ e.Realized a
  · obtain ⟨⟨x, hx⟩, y, hy⟩ := h
    obtain ⟨j, hj⟩ := hc (x, y)
    obtain ⟨v, hv, w, hw', hs⟩ := mem_nhds_prod_iff.mp ((ho j).mem_nhds hj)
    obtain ⟨r, hr⟩ := c.shrink hx hv
    obtain ⟨s, hs'⟩ := e.shrink hy hw'
    refine ⟨max j (max r s), fun _ _ ↦ ?_⟩
    exact (prod_mono ((c.anti a (show r ≤ max j (max r s) by omega)).trans hr)
      ((e.anti a (show s ≤ max j (max r s) by omega)).trans hs')).trans
      (hs.trans (hm (le_max_left _ _)))
  exact ⟨0, fun hx hy ↦ (h ⟨hx, hy⟩).elim⟩

private theorem bounds_for_codes (hr : MillerReaping) (hg : MillerGrouping)
    (hx : Wins .point .fin .sequence X) (hy : Wins .point .fin .sequence Y)
    (c : Code X) (e : Code Y) (W : ℕ → ℕ → Set (X × Y))
    (ho : ∀ n i, IsOpen (W n i)) (hm : ∀ n, Monotone (W n))
    (hc : ∀ n z, ∃ i, z ∈ W n i) (a : ℕ → Set ℕ) :
    ∃ F : Set (ℕ → ℕ), #F ≤ ℵ₁ ∧ ∀ x y, ∃ b ∈ F, ∀ n,
      x ∈ c.cell (a n) (b n) → y ∈ e.cell (a n) (b n) → (x, y) ∈ W n (b n) := by
  obtain ⟨B, hB, hxb⟩ := c.bounds hr hg hx a
  obtain ⟨D, hD, hyd⟩ := e.bounds hr hg hy a
  choose k hk using fun n ↦ product_cell c e (a n) (W n) (ho n) (hm n) (hc n)
  let b (p : B × D) (n : ℕ) := max (k n) (max (p.1.val n) (p.2.val n))
  refine ⟨range b, mk_range_le.trans ?_, fun x y ↦ ?_⟩
  · rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' hB hD).trans (Cardinal.mul_eq_self (aleph0_le_aleph 1)).le
  obtain ⟨f, hf, hfx⟩ := hxb x
  obtain ⟨g, hgg, hgy⟩ := hyd y
  let p : B × D := (⟨f, hf⟩, ⟨g, hgg⟩)
  refine ⟨b p, mem_range_self p, fun n h₁ h₂ ↦ ?_⟩
  have hl : k n ≤ b p n := le_max_left _ _
  have h₃ := hfx n (b p n) ((le_max_left _ (g n)).trans (le_max_right _ _)) h₁
  have h₄ := hgy n (b p n) ((le_max_right (f n) _).trans (le_max_right _ _)) h₂
  exact hm n hl (hk n h₃ h₄ ⟨c.anti _ hl h₁, e.anti _ hl h₂⟩)

end TopologyByExample.SelectionPrinciples.Miller

namespace TopologyByExample.SelectionPrinciples

open CoverGames TopologicalSpace Miller Set

/-- Under the three combinatorial assumptions, products of second-countable
regular Menger spaces are Menger. Encode the two coordinates using the even
and odd bits of a single subset of the natural numbers. -/
public theorem menger_product_of_miller {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [RegularSpace X] [RegularSpace Y] [SecondCountableTopology X] [SecondCountableTopology Y]
    (hr : MillerReaping) (hg : MillerGrouping) (ha : MillerApproximation)
    (hx : Wins .point .fin .sequence X) (hy : Wins .point .fin .sequence Y) :
    Wins .point .fin .sequence (X × Y) := by
  obtain ⟨c, hc⟩ := code_exists (X := X) (fun i ↦ 2 * i)
  obtain ⟨e, he⟩ := code_exists (X := Y) (fun i ↦ 2 * i + 1)
  apply menger_of_increasing
  intro W ho hm hw
  choose F hF hbound using bounds_for_codes hr hg hx hy c e W ho hm hw
  obtain ⟨d, hd⟩ := ha F hF
  refine ⟨d, ?_⟩
  rintro ⟨x, y⟩
  let z := {n : ℕ | (∃ i, n = 2 * i ∧ x ∈ c.U i) ∨ (∃ i, n = 2 * i + 1 ∧ y ∈ e.U i)}
  obtain ⟨a, hmatch⟩ := hd z
  obtain ⟨b, hb, hhit⟩ := hbound a x y
  obtain ⟨n, hn, hbits⟩ := hmatch b hb
  refine ⟨n, hm n hn.le (hhit n (c.match_mem ?_) (e.match_mem ?_))⟩
  · intro i hi
    rw [← hbits _ hi]
    simp only [hc, z, mem_ofPred_eq]
    refine ⟨?_, fun h ↦ Or.inl ⟨i, rfl, h⟩⟩
    rintro (⟨j, hj, h⟩ | ⟨j, hj, -⟩)
    · exact (show j = i by omega) ▸ h
    omega
  intro i hi
  rw [← hbits _ hi]
  simp only [he, z, mem_ofPred_eq]
  refine ⟨?_, fun h ↦ Or.inr ⟨i, rfl, h⟩⟩
  rintro (⟨j, hj, -⟩ | ⟨j, hj, h⟩)
  · omega
  exact (show j = i by omega) ▸ h

end TopologyByExample.SelectionPrinciples
