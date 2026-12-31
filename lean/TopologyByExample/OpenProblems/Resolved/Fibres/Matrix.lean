/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Fibres.Dense

/-!
# Realising countably many values in either direction

Use two dense families, one for each direction of the matrix. A row
carries a countable list of tags and a column carries a single tag.
Use the first matrix when the tag appears on the list and the second
otherwise. Countably many tags fit on a single list and countably many
lists omit some tag.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.Fibres

variable {I A : Type} {κ : Cardinal.{0}}

/-- Each row carries a list of column tags. -/
abbrev Row (κ : Cardinal.{0}) := (ℕ → Set ℕ) × κ.out

/-- Each column has a single tag. -/
abbrev Column (κ : Cardinal.{0}) := Set ℕ × ((2 : Cardinal) ^ κ).out

theorem rows_le (hκ : 𝔠 ≤ κ) : #(Row κ) ≤ κ := by
  unfold Row
  rw [mk_prod, lift_id, lift_id, mk_arrow, lift_id, lift_id, mk_out, mk_set, mk_nat,
    two_power_aleph0, continuum_power_aleph0]
  exact mul_le_of_le (aleph0_le_continuum.trans hκ) hκ le_rfl

theorem columns_le (hκ : 𝔠 ≤ κ) : #(Column κ) ≤ 2 ^ κ := by
  unfold Column
  rw [mk_prod, lift_id, lift_id, mk_out, mk_set, mk_nat, two_power_aleph0]
  have h := hκ.trans (cantor _).le
  exact mul_le_of_le (aleph0_le_continuum.trans h) h le_rfl

theorem matrix [Nonempty A] (hc : 𝔠 ≤ κ) (hk : κ ^ ℵ₀ ≤ κ)
    (hi : #I ≤ capacity κ) (ha : #A ≤ κ) (u : Row κ ↪ I) :
    ∃ F : Column κ → I → A,
      (∀ Z : Set (Column κ), Z.Countable → ∀ v : Column κ → A,
        ∃ l, ∀ z ∈ Z, F z (u l) = v z) ∧
      (∀ S : Set I, S.Countable → ∀ v : I → A, ∃ z, ∀ i ∈ S, F z i = v i) := by
  classical
  obtain ⟨f, hf⟩ := dense hc hk (columns_le hc) ha
  have hl := hc.trans (cantor _).le
  have ht : ((2 : Cardinal) ^ κ) ^ ℵ₀ ≤ 2 ^ κ := by
    rw [← power_mul, mul_aleph0_eq (aleph0_le_continuum.trans hc)]
  obtain ⟨g, hg⟩ := dense hl ht hi (ha.trans (cantor _).le)
  have : Infinite κ.out := aleph0_le_mk_iff.mp
    ((aleph0_le_continuum.trans hc).trans_eq (mk_out _).symm)
  let r := invFun u
  have hr (j) : r (u j) = j := leftInverse_invFun u.injective _
  let F (z : Column κ) (i : I) := if z.1 ∈ range (r i).1 then f (r i).2 z else g z.2 i
  refine ⟨F, ?_, ?_⟩
  · intro Z hZ v
    rcases Z.eq_empty_or_nonempty with rfl | hn
    · exact ⟨Classical.arbitrary _, by simp⟩
    have : Countable Z := hZ.to_subtype
    have : Nonempty Z := hn.to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat Z
    obtain ⟨b, hb⟩ := hf Z hZ v
    let a (n : ℕ) := (e n).val.1
    refine ⟨(a, b), fun z hz ↦ ?_⟩
    obtain ⟨n, h⟩ := he ⟨z, hz⟩
    have he' : z.1 ∈ range a := ⟨n, by simp [a, h]⟩
    simp only [F, hr, ite_eq_left he', hb z hz]
  intro S hS v
  obtain ⟨b, hb⟩ := hg S hS v
  let T := ⋃ i ∈ S, range (r i).1
  have hT : T.Countable := hS.biUnion fun _ _ ↦ countable_range _
  have hn : T ≠ Set.univ := by
    intro hu
    have he := le_aleph0_iff_set_countable.mpr hT
    rw [hu, mk_univ, mk_set, mk_nat, two_power_aleph0] at he
    exact aleph0_lt_continuum.not_ge he
  obtain ⟨a, ha⟩ : ∃ a, a ∉ T := by
    by_contra! h
    exact hn (eq_univ_of_forall h)
  refine ⟨(a, b), fun i hi ↦ ?_⟩
  have he : a ∉ range (r i).1 := fun h ↦ ha (mem_iUnion₂.mpr ⟨i, hi, h⟩)
  simp only [F, ite_eq_right he, hb i hi]

end TopologyByExample.OpenProblems.Resolved.Fibres
