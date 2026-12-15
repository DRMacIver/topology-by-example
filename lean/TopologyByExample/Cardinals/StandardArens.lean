/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardOnePoint
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.MengerNonSigmaCompactRealSet
public import TopologyByExample.Theorems.EventualBounds

/-!
# The dominating number as the character of Arens–Fort

A neighbourhood of the exceptional point contains a tail of every
sufficiently late column. The lengths of the deleted initial segments
can be chosen from a dominating family, after moving past finitely many
more columns. Conversely any local basis gives a dominating family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open ArensFort CardinalCharacteristics Filter

private def tailSet (i : ℕ) (f : ℕ → ℕ) : Set ArensFort :=
  {x | x = basePoint ∨ i ≤ (equivProd x).1 ∧ f (equivProd x).1 ≤ (equivProd x).2}

private theorem tailSet_open (i : ℕ) (f : ℕ → ℕ) : IsOpen (tailSet i f) := by
  apply ArensFort.isOpen_iff.mpr
  intro _
  rw [Nat.cofinite_eq_atTop]
  exact (eventually_ge_atTop i).mono fun m hm ↦
    (eventually_ge_atTop (f m)).mono fun _ hn ↦ Or.inr ⟨hm, hn⟩

private theorem tailSet_subset {U : Set ArensFort} (ho : IsOpen U) (hx : basePoint ∈ U) :
    ∃ (i : ℕ) (f : ℕ → ℕ), tailSet i f ⊆ U := by
  have hh := ArensFort.isOpen_iff.mp ho hx
  rw [Nat.cofinite_eq_atTop] at hh
  obtain ⟨i, hi⟩ := eventually_atTop.1 hh
  choose! f hf using fun m hm ↦ eventually_atTop.1 (hi m hm)
  refine ⟨i, f, fun x h ↦ ?_⟩
  rcases h with rfl | ⟨hm, hn⟩
  · exact hx
  exact hf _ hm _ hn

private theorem tailSet_mono {i j : ℕ} {f g : ℕ → ℕ} (hs : tailSet i f ⊆ tailSet j g) :
    g ≤ᶠ[atTop] f := by
  filter_upwards [eventually_ge_atTop i, eventually_gt_atTop 0] with m hm hp
  have h : equivProd.symm (m, f m) ∈ tailSet i f := Or.inr ⟨hm, le_rfl⟩
  rcases hs h with he | he
  · exact (hp.ne' (congrArg Prod.fst (equivProd.symm.injective he))).elim
  exact he.2

private theorem dominating_le_character : dominatingNumber ≤ character ArensFort := by
  obtain ⟨B, ho, hr, hb⟩ := (character_le_iff (X := ArensFort)
    (aleph0_le_character _)).mp le_rfl basePoint
  choose i f hf using fun b : B ↦ tailSet_subset (ho _ b.property).1 (ho _ b.property).2
  refine le_trans (b := #(range f)) (IsDominating.dominatingNumber_le ?_) (mk_range_le.trans hb)
  intro g
  obtain ⟨b, hB, hs⟩ := hr _ (tailSet_open 0 g) (Or.inl rfl)
  exact ⟨_, mem_range_self ⟨b, hB⟩, tailSet_mono ((hf ⟨b, hB⟩).trans hs)⟩

private theorem character_le_dominating : character ArensFort ≤ dominatingNumber := by
  have hk := aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber
  rw [character_le_iff hk]
  intro x
  by_cases he : x = basePoint
  · subst x
    obtain ⟨F, hd, hm⟩ := exists_dominating_cardinal_eq
    let b (p : ℕ × F) := tailSet p.1 p.2.val
    refine ⟨range b, ?_, ?_, mk_range_le.trans ?_⟩
    · rintro _ ⟨p, rfl⟩
      exact ⟨tailSet_open _ _, Or.inl rfl⟩
    · intro U ho hx
      obtain ⟨i, f, hs⟩ := tailSet_subset ho hx
      obtain ⟨g, hg, h⟩ := hd f
      obtain ⟨j, hj⟩ := eventually_atTop.1 h
      refine ⟨_, mem_range_self (max i j, ⟨g, hg⟩), fun y hy ↦ hs ?_⟩
      rcases hy with rfl | ⟨hm, hn⟩
      · exact Or.inl rfl
      exact Or.inr ⟨(le_max_left i j).trans hm, (hj _ ((le_max_right i j).trans hm)).trans hn⟩
    rw [mk_prod, lift_id, lift_id, mk_nat, hm, aleph0_mul_eq hk]
  exact ⟨{{x}}, by simpa using isOpen_singleton_of_ne he,
    fun _ _ hx ↦ ⟨_, mem_singleton _, singleton_subset_iff.mpr hx⟩,
    (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans hk⟩

theorem arensFort_character : character ArensFort = dominatingNumber :=
  le_antisymm character_le_dominating dominating_le_character

theorem opc_arensFort_character : character (OnePoint ArensFort) = dominatingNumber :=
  (character_onePoint_of_finite_compacts fun _ ↦ ArensFort.finite_of_isCompact).trans
    arensFort_character

end TopologyByExample.Cardinals.Standard
