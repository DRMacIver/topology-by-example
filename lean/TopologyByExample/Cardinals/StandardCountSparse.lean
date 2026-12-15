/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardCountArens
public import TopologyByExample.Spaces.SparseGapGrid
import all TopologyByExample.Spaces.SparseGapGrid
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The sparse gap grid

Independent tail thresholds above a point give a base of size at
most the dominating number. For the reverse inequality delete one
point in each row, placing it so far to the right that diagonal rays
eventually pass to its left. Reading out horizontal thresholds of
a π-base yields a dominating family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open CardinalCharacteristics Filter Spaces Spaces.SparseGapGrid

/-- The pointwise order on sequences on any countable index set
has a cofinal family of size at most the dominating number. -/
theorem pointwise_cofinal (I : Type) [Countable I] :
    ∃ F : Set (I → ℕ), #F ≤ dominatingNumber ∧ ∀ g, ∃ f ∈ F, g ≤ f := by
  classical
  have hk := aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber
  obtain ⟨e, he⟩ := Countable.exists_injective_nat I
  obtain ⟨D, hd, hm⟩ := exists_dominating_cardinal_eq
  let b (p : ℕ × D) (i : I) := max p.1 (p.2.val (e i))
  refine ⟨range b, mk_range_le.trans ?_, ?_⟩
  · rw [mk_prod, lift_id, lift_id, mk_nat, hm, aleph0_mul_eq hk]
  intro g
  let G := Function.extend e g (fun _ ↦ 0)
  obtain ⟨f, hf, hh⟩ := hd G
  obtain ⟨j, hj⟩ := eventually_atTop.mp hh
  let m := (Finset.range j).sup G
  refine ⟨_, mem_range_self (m, ⟨f, hf⟩), fun i ↦ ?_⟩
  have hg : G (e i) = g i := he.extend_apply _ _ _
  rw [← hg]
  rcases lt_or_ge (e i) j with h | h
  · exact le_max_of_le_left (Finset.le_sup (f := G) (Finset.mem_range.mpr h))
  exact le_max_of_le_right (hj _ h)

private def upperTail (x : X) (g : X → ℕ) : Set X :=
  insert x {z | ∃ y : X, x.val ≤ y.val ∧ y.val ≤ z.val ∧ ∃ n : ℕ, g y ≤ n ∧
    (z = shift y n 0 ∨ z = shift y 0 n ∨ z = shift y (t n) (t n))}

private theorem upperTail_open (x : X) (g : X → ℕ) : IsOpen (upperTail x g) := by
  intro z hz y hy
  have hxy : x.val ≤ y.val := by
    rcases hz with rfl | ⟨w, hxw, hwz, -⟩
    · exact hy
    exact hxw.trans (hwz.trans hy)
  filter_upwards [eventually_ge_atTop (g y), tails_upper y] with n hn h
  exact ⟨Or.inr ⟨y, hxy, h.1, n, hn, .inl rfl⟩, Or.inr ⟨y, hxy, h.2.1, n, hn, .inr (.inl rfl)⟩,
    Or.inr ⟨y, hxy, h.2.2, n, hn, .inr (.inr rfl)⟩⟩

theorem sparse_character : character X ≤ dominatingNumber := by
  have hk := aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber
  rw [character_le_iff hk]
  intro x
  obtain ⟨F, hF, hcof⟩ := pointwise_cofinal X
  refine ⟨upperTail x '' F, ?_, ?_, mk_image_le.trans hF⟩
  · rintro _ ⟨g, -, rfl⟩
    exact ⟨upperTail_open _ _, mem_insert _ _⟩
  intro U hu hx
  choose! g hg using fun y hy ↦ eventually_atTop.mp (hu x hx y hy)
  obtain ⟨f, hf, hfg⟩ := hcof g
  refine ⟨_, mem_image_of_mem _ hf, ?_⟩
  rintro z (rfl | ⟨y, hy, -, n, hn, he⟩)
  · exact hx
  have h := hg y hy n ((hfg y).trans hn)
  rcases he with rfl | rfl | rfl
  · exact h.1
  · exact h.2.1
  exact h.2.2

private def avoidGraph (g : ℕ → ℕ) : Set X :=
  {p | p.val.i ≠ 2 * p.val.j + g p.val.j.toNat}

private theorem avoidGraph_open (g : ℕ → ℕ) : IsOpen (avoidGraph g) := by
  intro _ _ y _
  filter_upwards [eventually_ge_atTop (2 * y.val.j + g y.val.j.toNat - y.val.i + 1).toNat,
    eventually_ge_atTop (y.val.i - 2 * y.val.j + 1).toNat] with n hn hm
  have := t_large n
  simp only [avoidGraph, mem_ofPred_eq, shift, add_zero]
  omega

private theorem row_thresholds {U : Set X} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ f : ℕ → ℕ, ∀ᶠ j : ℕ in atTop, ∀ i : ℕ, f j ≤ i → (⟨⟨i, j⟩⟩ : X) ∈ U := by
  obtain ⟨x, hx⟩ := hn
  let y (j : ℕ) : X := ⟨⟨x.val.i, j⟩⟩
  choose! f hf using fun j hj ↦ eventually_atTop.mp (ho x hx (y j) hj)
  refine ⟨fun j ↦ (x.val.i + f j).toNat, ?_⟩
  filter_upwards [eventually_ge_atTop (x.val.j + 2).toNat] with j hj
  intro i hi
  have hxy : x.val ≤ (y j).val := ⟨le_rfl, Or.inr (by simp [y]; omega)⟩
  have he : (⟨⟨i, j⟩⟩ : X) = shift (y j) (i - x.val.i).toNat 0 := by
    simp [X.ext_iff, GapGrid.X.ext_iff, shift, y]
    omega
  rw [he]
  exact (hf j hxy _ (by omega)).1

theorem sparse_piWeight : dominatingNumber ≤ piWeight X := by
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := exists_piBase_mk_le_piWeight X
  choose f hf using fun b : B ↦ row_thresholds (ho _ b.property).1 (ho _ b.property).2
  refine le_trans (b := #(range f)) (IsDominating.dominatingNumber_le ?_) (mk_range_le.trans hb)
  intro g
  obtain ⟨V, hv, hs⟩ := hr _ (avoidGraph_open g)
    ⟨⟨⟨-1, 0⟩⟩, by simp [avoidGraph]⟩
  let b : B := ⟨V, hv⟩
  refine ⟨_, mem_range_self b, ?_⟩
  filter_upwards [hf b] with j hj
  by_contra hn
  have h := hs (hj (2 * j + g j) (by omega))
  simp [avoidGraph] at h

assert_standard_axioms sparse_character
assert_standard_axioms sparse_piWeight

end TopologyByExample.Cardinals.Standard
