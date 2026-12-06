/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch21

/-!
# Halbeisen 21.16: a large family with a common kernel

The item takes a family `A` of countably infinite subsets of `ω₂` with `|A| = ω₂` such that, for each
`α < ω₂`, the traces `x ∩ α` for `x ∈ A` form fewer than `ω₂` sets. It concludes that some subfamily
`B ⊆ A` of size `ω₂` and some set `Δ` of countable size satisfy `x ∩ y = Δ` for all distinct `x, y ∈ B`.
The ordinal `ω₂` is `Ordinal.omega 2` (the least ordinal of cardinality `ℵ₂`), and the set of ordinals
below `α` is `Set.Iio α`. The family `[ω₂]^ω` is the glossary's `infSubsets`, which asks for countably
infinite subsets. The item is a generalisation of the Δ-system lemma of Chapter 14, which it cites in its
text; the statement here does not use that lemma.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

section Proof

open Cardinal Ordinal Set

-- Strategy of the argument. Order types of the countable members give a uniform index: for each
-- member `x` of a large subfamily the enumeration `enAt x` of its elements is indexed by a countable
-- ordinal. A least index `ξ0` at which the values are unbounded splits off a bound `α0` below which all
-- earlier values lie. A transfinite recursion then picks members whose `ξ0`-th elements increase, so
-- any two chosen members meet only below `α0`, and a pigeonhole on the traces at `α0` gives the kernel.

private noncomputable def enAt (x : Set Ordinal.{0}) (ξ : Ordinal.{0}) : Ordinal.{0} :=
  if h : Ordinal.lift.{1} ξ < typeLT x then
    (Ordinal.enum (α := x) (· < ·) ⟨Ordinal.lift.{1} ξ, h⟩).1 else 0

private theorem enAt_mem {x : Set Ordinal.{0}} {ξ : Ordinal.{0}} (h : Ordinal.lift.{1} ξ < typeLT x) :
    enAt x ξ ∈ x := by
  have key : enAt x ξ = (Ordinal.enum (α := x) (· < ·) ⟨Ordinal.lift.{1} ξ, h⟩).1 := by
    unfold enAt
    simp only [h, ↓reduceDIte]
  rw [key]
  exact (Ordinal.enum (α := x) (· < ·) ⟨Ordinal.lift.{1} ξ, h⟩).2

private theorem enAt_lt {x : Set Ordinal.{0}} {ξ ξ' : Ordinal.{0}}
    (h : Ordinal.lift.{1} ξ' < typeLT x) (hl : Ordinal.lift.{1} ξ < Ordinal.lift.{1} ξ') :
    enAt x ξ < enAt x ξ' := by
  have hξ : Ordinal.lift.{1} ξ < typeLT x := hl.trans h
  have key : enAt x ξ = (Ordinal.enum (α := x) (· < ·) ⟨Ordinal.lift.{1} ξ, hξ⟩).1 := by
    unfold enAt
    simp only [hξ, ↓reduceDIte]
  have key' : enAt x ξ' = (Ordinal.enum (α := x) (· < ·) ⟨Ordinal.lift.{1} ξ', h⟩).1 := by
    unfold enAt
    simp only [h, ↓reduceDIte]
  rw [key, key']
  exact (Subtype.coe_lt_coe).2 ((Ordinal.enum_lt_enum (α := x) (r := (· < ·))
    (o₁ := ⟨Ordinal.lift.{1} ξ, hξ⟩) (o₂ := ⟨Ordinal.lift.{1} ξ', h⟩)).2 hl)

private theorem enAt_surj {x : Set Ordinal.{0}} {ρ : Ordinal.{0}} (hρ : typeLT x = Ordinal.lift.{1} ρ)
    {β : Ordinal.{0}} (hβ : β ∈ x) :
    ∃ ξ < ρ, enAt x ξ = β := by
  have h1 : Ordinal.typein (α := x) (· < ·) ⟨β, hβ⟩ < typeLT x := Ordinal.typein_lt_type _ _
  obtain ⟨ξ, hξ⟩ := Ordinal.mem_range_lift_of_le (a := ρ) (b := Ordinal.typein (α := x) (· < ·) ⟨β, hβ⟩)
    (by rw [← hρ]; exact h1.le)
  have hl : Ordinal.lift.{1} ξ < typeLT x := by rw [hξ]; exact h1
  refine ⟨ξ, Ordinal.lift_lt.1 (by rw [hξ, ← hρ]; exact h1), ?_⟩
  have key : enAt x ξ = (Ordinal.enum (α := x) (· < ·) ⟨Ordinal.lift.{1} ξ, hl⟩).1 := by
    unfold enAt
    simp only [hl, ↓reduceDIte]
  rw [key]
  have key2 : (⟨Ordinal.lift.{1} ξ, hl⟩ : Set.Iio (typeLT x)) =
      ⟨Ordinal.typein (α := x) (· < ·) ⟨β, hβ⟩, h1⟩ := Subtype.ext hξ
  rw [key2]
  exact congrArg Subtype.val (Ordinal.enum_typein (α := x) (· < ·) ⟨β, hβ⟩)

private theorem hb_reg1 : (aleph.{1} 2).IsRegular := by
  have h := Cardinal.isRegular_aleph_add_one.{1} 1
  rwa [one_add_one_eq_two] at h

private theorem hb_reg0 : (aleph.{0} 2).IsRegular := by
  have h := Cardinal.isRegular_aleph_add_one.{0} 1
  rwa [one_add_one_eq_two] at h

private theorem hb_lim : Order.IsSuccLimit (Ordinal.omega.{0} 2) := by
  rw [← Cardinal.ord_aleph]
  exact Cardinal.isSuccLimit_ord (Cardinal.aleph0_le_aleph _)

private theorem hb_cof : (Ordinal.lift.{1} (Ordinal.omega.{0} 2)).cof = aleph.{1} 2 := by
  rw [← Ordinal.lift_cof, hb_reg0.cof_omega_eq, Cardinal.lift_aleph]
  simp

private theorem hb_aleph0_lt : aleph0.{1} < aleph.{1} 2 :=
  Cardinal.aleph0_lt_aleph_one.trans (Cardinal.aleph_lt_aleph.2 one_lt_two)

private theorem hb_Iio_le_aleph0 (ρ : Ordinal.{0}) (hρ : ρ < Ordinal.omega.{0} 1) :
    Cardinal.mk (Set.Iio ρ) ≤ aleph0.{1} := by
  rw [← Cardinal.ord_aleph] at hρ
  have hc : card ρ < aleph.{0} 1 := Cardinal.lt_ord.1 hρ
  have hc' : card ρ ≤ aleph0.{0} := Cardinal.lt_aleph_one_iff.1 hc
  rw [Ordinal.cardinalMk_Iio]
  calc Cardinal.lift.{1} (card ρ) ≤ Cardinal.lift.{1} aleph0.{0} := Cardinal.lift_le.2 hc'
    _ = aleph0.{1} := by simp

private theorem hb_Iio_lt (ν : Ordinal.{0}) (hν : ν < Ordinal.omega.{0} 2) :
    Cardinal.mk (Set.Iio ν) < aleph.{1} 2 := by
  rw [← Cardinal.ord_aleph] at hν
  have hc : card ν < aleph.{0} 2 := Cardinal.lt_ord.1 hν
  rw [Ordinal.cardinalMk_Iio]
  calc Cardinal.lift.{1} (card ν) < Cardinal.lift.{1} (aleph.{0} 2) := Cardinal.lift_lt.2 hc
    _ = aleph.{1} 2 := by rw [Cardinal.lift_aleph]; simp

private theorem hb_index (x : Set Ordinal.{0}) (hx : x.Countable) :
    ∃ ρ : Ordinal.{0}, typeLT x = Ordinal.lift.{1} ρ ∧ ρ < Ordinal.omega.{0} 1 := by
  have hcard : Cardinal.mk x ≤ aleph0.{1} := by
    have := hx.to_subtype
    exact Cardinal.mk_le_aleph0
  have hc : card (typeLT x) ≤ aleph0.{1} := by
    rw [show typeLT x = Ordinal.type ((· < ·) : x → x → Prop) from rfl, Ordinal.card_type]
    exact hcard
  have hl : card (typeLT x) ≤ Cardinal.lift.{1, 0} aleph0.{0} := by
    rw [Cardinal.lift_aleph0]; exact hc
  obtain ⟨ρ, hρ⟩ := Ordinal.mem_range_lift_of_card_le hl
  refine ⟨ρ, hρ.symm, ?_⟩
  have hcρ : card ρ ≤ aleph0.{0} := by
    have h2 : Cardinal.lift.{1} (card ρ) ≤ Cardinal.lift.{1} aleph0.{0} := by
      rw [Ordinal.lift_card, hρ, Cardinal.lift_aleph0]; exact hc
    exact Cardinal.lift_le.1 h2
  rw [← Cardinal.ord_aleph]
  exact Cardinal.lt_ord.2 (lt_of_le_of_lt hcρ Cardinal.aleph0_lt_aleph_one)

private theorem hb_prod_card (s t : Set Ordinal.{0}) :
    Cardinal.mk (s ×ˢ t : Set (Ordinal.{0} × Ordinal.{0})) = Cardinal.mk s * Cardinal.mk t := by
  rw [Cardinal.mk_congr (Equiv.Set.prod s t), Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]

private theorem hb_bound {ι : Type 1} (I : Set ι) (g : ι → Ordinal.{0}) (hI : Cardinal.mk I < aleph.{1} 2) :
    ∃ δ < Ordinal.omega.{0} 2, ∀ i ∈ I, g i < Ordinal.omega.{0} 2 → g i < δ := by
  set S : Set Ordinal.{0} := g '' (I ∩ {i | g i < Ordinal.omega.{0} 2}) with hS
  have hSsub : S ⊆ Set.Iio (Ordinal.omega.{0} 2) := by
    rintro _ ⟨i, hi, rfl⟩
    exact hi.2
  have hcard : Cardinal.mk S < aleph.{1} 2 :=
    lt_of_le_of_lt (Cardinal.mk_image_le.trans (Cardinal.mk_le_mk_of_subset Set.inter_subset_left)) hI
  have hS' : Cardinal.mk S < (Ordinal.lift.{1} (Ordinal.omega.{0} 2)).cof := by
    rw [hb_cof]
    exact hcard
  have hlt := Ordinal.sSup_add_one_lt_of_lt_cof hS' (by
    intro s hs
    exact hSsub hs)
  have hbdd : BddAbove ((fun x => x + 1) '' S) := by
    refine ⟨Ordinal.omega.{0} 2, ?_⟩
    rintro _ ⟨s, hs, rfl⟩
    exact (hb_lim.succ_lt (hSsub hs)).le
  refine ⟨sSup ((fun x => x + 1) '' S), hlt, fun i hi hgi => ?_⟩
  have hmem : g i ∈ S := ⟨i, ⟨hi, hgi⟩, rfl⟩
  have h1 : g i + 1 ≤ sSup ((fun x => x + 1) '' S) :=
    le_csSup hbdd ⟨g i, hmem, rfl⟩
  exact lt_of_lt_of_le (lt_add_one _) h1

private theorem hb_pigeon (A : Set (Set Ordinal.{0}))
    (hA : A ⊆ infSubsets (Set.Iio (Ordinal.omega.{0} 2)))
    (hcard : Cardinal.mk ↥A = Cardinal.aleph 2) :
    ∃ ρ : Ordinal.{0}, ρ < Ordinal.omega.{0} 1 ∧ ∃ Aρ ⊆ A, aleph.{1} 2 ≤ Cardinal.mk Aρ ∧
      ∀ x ∈ Aρ, typeLT x = Ordinal.lift.{1} ρ := by
  have hidx : ∀ x ∈ A, ∃ ρ : Ordinal.{0}, typeLT x = Ordinal.lift.{1} ρ ∧ ρ < Ordinal.omega.{0} 1 :=
    fun x hx => hb_index x (hA hx).2.2
  choose! ind hind using hidx
  let f : ↥A → ↥(Set.Iio (Ordinal.omega.{0} 1)) := fun p => ⟨ind p.1, (hind p.1 p.2).2⟩
  have hθ : aleph.{1} 2 ≤ Cardinal.mk ↥A := le_of_eq hcard.symm
  have hcod : Cardinal.mk ↥(Set.Iio (Ordinal.omega.{0} 1)) < aleph.{1} 2 := by
    rw [Ordinal.cardinalMk_Iio, ← Cardinal.ord_aleph, Cardinal.card_ord, Cardinal.lift_aleph]
    simp only [Ordinal.lift_one]
    exact Cardinal.aleph_lt_aleph.2 one_lt_two
  obtain ⟨a, ha⟩ := Cardinal.infinite_pigeonhole_card f (aleph.{1} 2) hθ
    (Cardinal.aleph0_le_aleph _) (by rw [hb_reg1.cof_ord]; exact hcod)
  refine ⟨a.1, a.2, Subtype.val '' (f ⁻¹' {a}), ?_, ?_, ?_⟩
  · rintro _ ⟨p, _, rfl⟩
    exact p.2
  · rw [Cardinal.mk_image_eq Subtype.val_injective]
    exact ha
  · rintro _ ⟨p, hp, rfl⟩
    have hp' : f p = a := hp
    have h1 : ind p.1 = a.1 := congrArg Subtype.val hp'
    rw [(hind p.1 p.2).1, h1]

private theorem hb_enAt_lt_omega {x : Set Ordinal.{0}} (hx : x ⊆ Set.Iio (Ordinal.omega.{0} 2))
    (ξ : Ordinal.{0}) : enAt x ξ < Ordinal.omega.{0} 2 := by
  by_cases h : Ordinal.lift.{1} ξ < typeLT x
  · exact hx (enAt_mem h)
  · unfold enAt
    simp only [h, ↓reduceDIte]
    exact Ordinal.omega_pos 2

private theorem hb_enAt_lt_iff {x : Set Ordinal.{0}} {ρ : Ordinal.{0}}
    (hρ : typeLT x = Ordinal.lift.{1} ρ) {ξ ξ' : Ordinal.{0}} (hξ : ξ < ρ) (hξ' : ξ' < ρ) :
    enAt x ξ < enAt x ξ' ↔ ξ < ξ' := by
  have hl' : Ordinal.lift.{1} ξ' < typeLT x := by rw [hρ]; exact Ordinal.lift_lt.2 hξ'
  have hl : Ordinal.lift.{1} ξ < typeLT x := by rw [hρ]; exact Ordinal.lift_lt.2 hξ
  constructor
  · intro h
    by_contra hc
    rw [not_lt] at hc
    rcases hc.eq_or_lt with rfl | hlt
    · exact lt_irrefl _ h
    · exact lt_asymm h (enAt_lt hl (Ordinal.lift_lt.2 hlt))
  · intro h
    exact enAt_lt hl' (Ordinal.lift_lt.2 h)

private theorem hb_unb (A : Set (Set Ordinal.{0}))
    (htrace : ∀ α ∈ Set.Iio (Ordinal.omega.{0} 2),
      Cardinal.mk ↥((fun x : Set Ordinal.{0} => x ∩ Set.Iio α) '' A) < Cardinal.aleph 2)
    (Aρ : Set (Set Ordinal.{0})) (hAρA : Aρ ⊆ A) (hAρc : aleph.{1} 2 ≤ Cardinal.mk Aρ)
    (ρ : Ordinal.{0}) (hρ : ∀ x ∈ Aρ, typeLT x = Ordinal.lift.{1} ρ) (hρω : ρ < Ordinal.omega.{0} 1) :
    ∃ ξ < ρ, ∀ γ < Ordinal.omega.{0} 2, ∃ x ∈ Aρ, γ ≤ enAt x ξ := by
  by_contra H
  push Not at H
  choose! g hgω hg using H
  obtain ⟨δ, hδ, hgδ⟩ := hb_bound (Set.Iio ρ) g
    (lt_of_le_of_lt (hb_Iio_le_aleph0 ρ hρω) hb_aleph0_lt)
  have hsub : ∀ x ∈ Aρ, x ⊆ Set.Iio δ := by
    intro x hx β hβ
    obtain ⟨ζ, hζ, rfl⟩ := enAt_surj (hρ x hx) hβ
    exact (hg ζ hζ x hx).trans (hgδ ζ (Set.mem_Iio.2 hζ) (hgω ζ hζ))
  have hle : Cardinal.mk Aρ ≤ Cardinal.mk ↥((fun x : Set Ordinal.{0} => x ∩ Set.Iio δ) '' A) := by
    refine Cardinal.mk_le_of_injective (f := fun x : ↥Aρ =>
      (⟨x.1 ∩ Set.Iio δ, ⟨x.1, hAρA x.2, rfl⟩⟩ :
        ↥((fun x : Set Ordinal.{0} => x ∩ Set.Iio δ) '' A))) ?_
    rintro ⟨x, hx⟩ ⟨y, hy⟩ hxy
    have hxy' : x ∩ Set.Iio δ = y ∩ Set.Iio δ := congrArg Subtype.val hxy
    apply Subtype.ext
    calc x = x ∩ Set.Iio δ := (Set.inter_eq_left.2 (hsub x hx)).symm
      _ = y ∩ Set.Iio δ := hxy'
      _ = y := Set.inter_eq_left.2 (hsub y hy)
  exact absurd (lt_of_le_of_lt hle (htrace δ hδ)) (not_lt.2 hAρc)

private theorem hb_first (A : Set (Set Ordinal.{0}))
    (htrace : ∀ α ∈ Set.Iio (Ordinal.omega.{0} 2),
      Cardinal.mk ↥((fun x : Set Ordinal.{0} => x ∩ Set.Iio α) '' A) < Cardinal.aleph 2)
    (Aρ : Set (Set Ordinal.{0})) (hAρA : Aρ ⊆ A) (hAρc : aleph.{1} 2 ≤ Cardinal.mk Aρ)
    (ρ : Ordinal.{0}) (hρ : ∀ x ∈ Aρ, typeLT x = Ordinal.lift.{1} ρ) (hρω : ρ < Ordinal.omega.{0} 1) :
    ∃ ξ0 < ρ, (∀ γ < Ordinal.omega.{0} 2, ∃ x ∈ Aρ, γ ≤ enAt x ξ0) ∧
      ∃ α0 < Ordinal.omega.{0} 2, ∀ ξ < ξ0, ∀ x ∈ Aρ, enAt x ξ < α0 := by
  have hne := hb_unb A htrace Aρ hAρA hAρc ρ hρ hρω
  set S : Set Ordinal.{0} := {ξ | ξ < ρ ∧ ∀ γ < Ordinal.omega.{0} 2, ∃ x ∈ Aρ, γ ≤ enAt x ξ} with hS
  have hSne : S.Nonempty := by
    obtain ⟨ξ, h1, h2⟩ := hne
    exact ⟨ξ, h1, h2⟩
  obtain ⟨hξ0ρ, hξ0u⟩ := csInf_mem hSne
  set ξ0 := sInf S with hξ0
  refine ⟨ξ0, hξ0ρ, hξ0u, ?_⟩
  have hbd : ∀ ξ < ξ0, ∃ γ < Ordinal.omega.{0} 2, ∀ x ∈ Aρ, enAt x ξ < γ := by
    intro ξ hξ
    have hξρ : ξ < ρ := hξ.trans hξ0ρ
    have hnot : ¬ (∀ γ < Ordinal.omega.{0} 2, ∃ x ∈ Aρ, γ ≤ enAt x ξ) := fun h =>
      absurd (csInf_le' (show ξ ∈ S from ⟨hξρ, h⟩)) (not_le.2 hξ)
    push Not at hnot
    exact hnot
  choose! g hgω hg using hbd
  have hIξ : Cardinal.mk (Set.Iio ξ0) < aleph.{1} 2 :=
    lt_of_le_of_lt (Cardinal.mk_le_mk_of_subset (Set.Iio_subset_Iio hξ0ρ.le))
      (lt_of_le_of_lt (hb_Iio_le_aleph0 ρ hρω) hb_aleph0_lt)
  obtain ⟨α0, hα0, hgα⟩ := hb_bound (Set.Iio ξ0) g hIξ
  exact ⟨α0, hα0, fun ξ hξ x hx => (hg ξ hξ x hx).trans (hgα ξ (Set.mem_Iio.2 hξ) (hgω ξ hξ))⟩

private theorem hb_next (A : Set (Set Ordinal.{0}))
    (hA : A ⊆ infSubsets (Set.Iio (Ordinal.omega.{0} 2)))
    (Aρ : Set (Set Ordinal.{0})) (hAρA : Aρ ⊆ A) (ρ : Ordinal.{0}) (hρω : ρ < Ordinal.omega.{0} 1)
    (ξ0 : Ordinal.{0}) (hunb : ∀ γ < Ordinal.omega.{0} 2, ∃ x ∈ Aρ, γ ≤ enAt x ξ0)
    (ν : Ordinal.{0}) (hν : ν < Ordinal.omega.{0} 2) (ih : (μ : Ordinal.{0}) → μ < ν → Set Ordinal.{0})
    (hih : ∀ μ (hμ : μ < ν), ih μ hμ ∈ Aρ) :
    ∃ x ∈ Aρ, ∀ μ (hμ : μ < ν), ∀ ζ < ρ, enAt (ih μ hμ) ζ < enAt x ξ0 := by
  set f : Ordinal.{0} → Set Ordinal.{0} := fun μ => if h : μ < ν then ih μ h else ∅ with hf
  have hfsub : ∀ μ, f μ ⊆ Set.Iio (Ordinal.omega.{0} 2) := by
    intro μ
    by_cases h : μ < ν
    · have hf' : f μ = ih μ h := by simp only [hf, h, ↓reduceDIte]
      rw [hf']
      exact (hA (hAρA (hih μ h))).1
    · have hf' : f μ = ∅ := by simp only [hf, h, ↓reduceDIte]
      rw [hf']
      exact Set.empty_subset _
  have hI : Cardinal.mk (Set.Iio ν ×ˢ Set.Iio ρ : Set (Ordinal.{0} × Ordinal.{0})) < aleph.{1} 2 := by
    rw [hb_prod_card]
    exact Cardinal.mul_lt_of_lt (Cardinal.aleph0_le_aleph _) (hb_Iio_lt ν hν)
      (lt_of_le_of_lt (hb_Iio_le_aleph0 ρ hρω) hb_aleph0_lt)
  obtain ⟨δ, hδ, hδb⟩ := hb_bound (Set.Iio ν ×ˢ Set.Iio ρ) (fun p => enAt (f p.1) p.2) hI
  obtain ⟨x, hxA, hxδ⟩ := hunb δ hδ
  refine ⟨x, hxA, fun μ hμ ζ hζ => ?_⟩
  have hfμ : f μ = ih μ hμ := by simp only [hf, hμ, ↓reduceDIte]
  have hlt : enAt (f μ) ζ < δ :=
    hδb (μ, ζ) ⟨Set.mem_Iio.2 hμ, Set.mem_Iio.2 hζ⟩ (hb_enAt_lt_omega (hfsub μ) ζ)
  rw [← hfμ]
  exact lt_of_lt_of_le hlt hxδ

private theorem hb_sequence (A : Set (Set Ordinal.{0}))
    (hA : A ⊆ infSubsets (Set.Iio (Ordinal.omega.{0} 2)))
    (Aρ : Set (Set Ordinal.{0})) (hAρA : Aρ ⊆ A) (ρ : Ordinal.{0}) (hρω : ρ < Ordinal.omega.{0} 1)
    (ξ0 : Ordinal.{0}) (hunb : ∀ γ < Ordinal.omega.{0} 2, ∃ x ∈ Aρ, γ ≤ enAt x ξ0) :
    ∃ seq : Ordinal.{0} → Set Ordinal.{0}, ∀ ν < Ordinal.omega.{0} 2, seq ν ∈ Aρ ∧
      ∀ μ < ν, ∀ ζ < ρ, enAt (seq μ) ζ < enAt (seq ν) ξ0 := by
  classical
  let G : (ν : Ordinal.{0}) → ((μ : Ordinal.{0}) → μ < ν → Set Ordinal.{0}) → Set Ordinal.{0} :=
    fun ν ih => if h : ν < Ordinal.omega.{0} 2 ∧ ∀ μ (hμ : μ < ν), ih μ hμ ∈ Aρ then
      Classical.choose (hb_next A hA Aρ hAρA ρ hρω ξ0 hunb ν h.1 ih h.2) else ∅
  obtain ⟨seq, hfix⟩ : ∃ seq : Ordinal.{0} → Set Ordinal.{0},
      ∀ ν, seq ν = G ν (fun μ _ => seq μ) :=
    ⟨WellFounded.fix wellFounded_lt G, fun ν => WellFounded.fix_eq _ _ _⟩
  refine ⟨seq, ?_⟩
  intro ν
  induction ν using WellFoundedLT.induction with
  | _ ν ihν =>
    intro hν
    have hguard : ν < Ordinal.omega.{0} 2 ∧ ∀ μ (hμ : μ < ν), seq μ ∈ Aρ :=
      ⟨hν, fun μ hμ => (ihν μ hμ (hμ.trans hν)).1⟩
    have hex := hb_next A hA Aρ hAρA ρ hρω ξ0 hunb ν hν (fun μ _ => seq μ) hguard.2
    have hG : seq ν = Classical.choose hex := by
      rw [hfix ν]
      exact dite_eq_left hguard
    have hspec := Classical.choose_spec hex
    rw [hG]
    exact ⟨hspec.1, fun μ hμ ζ hζ => hspec.2 μ hμ ζ hζ⟩

private theorem hb_main
    (A : Set (Set Ordinal.{0}))
    (hA : A ⊆ infSubsets (Set.Iio (Ordinal.omega 2)))
    (hcard : Cardinal.mk ↥A = Cardinal.aleph 2)
    (htrace : ∀ α ∈ Set.Iio (Ordinal.omega 2),
      Cardinal.mk ↥((fun x : Set Ordinal.{0} => x ∩ Set.Iio α) '' A) < Cardinal.aleph 2) :
    ∃ B ⊆ A, Cardinal.mk ↥B = Cardinal.aleph 2 ∧
      ∃ Δ : Set Ordinal.{0}, Δ ⊆ Set.Iio (Ordinal.omega 2) ∧ Cardinal.mk ↥Δ ≤ Cardinal.aleph0 ∧
        ∀ x ∈ B, ∀ y ∈ B, x ≠ y → x ∩ y = Δ := by
  obtain ⟨ρ, hρω, Aρ, hAρA, hAρc, hρ⟩ := hb_pigeon A hA hcard
  obtain ⟨ξ0, hξ0, hunb, α0, hα0, hbelow⟩ := hb_first A htrace Aρ hAρA hAρc ρ hρ hρω
  obtain ⟨seq, hinv⟩ := hb_sequence A hA Aρ hAρA ρ hρω ξ0 hunb
  have hmem : ∀ ν, ν < Ordinal.omega.{0} 2 → seq ν ∈ A := fun ν hν => hAρA (hinv ν hν).1
  have hdisj : ∀ μ ν, μ < ν → ν < Ordinal.omega.{0} 2 → seq μ ∩ seq ν ⊆ Set.Iio α0 := by
    intro μ ν hμν hν β hβ
    have hμ : μ < Ordinal.omega.{0} 2 := hμν.trans hν
    obtain ⟨ζ', hζ', hζ'eq⟩ := enAt_surj (hρ (seq μ) (hinv μ hμ).1) hβ.1
    have h1 : β < enAt (seq ν) ξ0 := by
      rw [← hζ'eq]
      exact (hinv ν hν).2 μ hμν ζ' hζ'
    obtain ⟨ζ, hζ, hζeq⟩ := enAt_surj (hρ (seq ν) (hinv ν hν).1) hβ.2
    have h2 : ζ < ξ0 := (hb_enAt_lt_iff (hρ (seq ν) (hinv ν hν).1) hζ hξ0).1
      (by rw [hζeq]; exact h1)
    rw [Set.mem_Iio, ← hζeq]
    exact hbelow ζ h2 (seq ν) (hinv ν hν).1
  have hseqinj : ∀ μ ν, μ < Ordinal.omega.{0} 2 → ν < Ordinal.omega.{0} 2 → seq μ = seq ν → μ = ν := by
    intro μ ν hμ hν heq
    rcases lt_trichotomy μ ν with h | h | h
    · have := (hinv ν hν).2 μ h ξ0 hξ0
      rw [heq] at this
      exact absurd this (lt_irrefl _)
    · exact h
    · have := (hinv μ hμ).2 ν h ξ0 hξ0
      rw [heq] at this
      exact absurd this (lt_irrefl _)
  have hcardω : Cardinal.mk ↥(Set.Iio (Ordinal.omega.{0} 2)) = aleph.{1} 2 := by
    rw [Ordinal.cardinalMk_Iio, ← Cardinal.ord_aleph, Cardinal.card_ord, Cardinal.lift_aleph]
    simp
  let f : ↥(Set.Iio (Ordinal.omega.{0} 2)) →
      ↥((fun x : Set Ordinal.{0} => x ∩ Set.Iio α0) '' A) :=
    fun ν => ⟨seq ν.1 ∩ Set.Iio α0, ⟨seq ν.1, hmem ν.1 ν.2, rfl⟩⟩
  obtain ⟨a, ha⟩ := Cardinal.infinite_pigeonhole_card f (aleph.{1} 2) (le_of_eq hcardω.symm)
    (Cardinal.aleph0_le_aleph _) (by rw [hb_reg1.cof_ord]; exact htrace α0 hα0)
  set Fib := f ⁻¹' {a} with hFib
  have hfib : ∀ ν ∈ Fib, seq ν.1 ∩ Set.Iio α0 = a.1 := fun ν hν =>
    congrArg Subtype.val (show f ν = a from hν)
  have hinj : Function.Injective (fun ν : ↥(Set.Iio (Ordinal.omega.{0} 2)) => seq ν.1) :=
    fun μ ν heq => Subtype.ext (hseqinj μ.1 ν.1 μ.2 ν.2 heq)
  have hBsub : (fun ν : ↥(Set.Iio (Ordinal.omega.{0} 2)) => seq ν.1) '' Fib ⊆ A := by
    rintro _ ⟨ν, _, rfl⟩
    exact hmem ν.1 ν.2
  obtain ⟨x0, hx0A, hx0⟩ := a.2
  refine ⟨(fun ν : ↥(Set.Iio (Ordinal.omega.{0} 2)) => seq ν.1) '' Fib, hBsub, ?_, ?_⟩
  · refine le_antisymm ((Cardinal.mk_le_mk_of_subset hBsub).trans hcard.le) ?_
    rw [Cardinal.mk_image_eq hinj]
    exact ha
  · have hΔsub : a.1 ⊆ x0 := by
      intro β hβ
      rw [← hx0] at hβ
      exact hβ.1
    have hΔc : a.1.Countable := Set.Countable.mono hΔsub (hA hx0A).2.2
    refine ⟨a.1, ?_, Cardinal.mk_le_aleph0_iff.2 hΔc.to_subtype, ?_⟩
    · intro β hβ
      exact (hA hx0A).1 (hΔsub hβ)
    · have hpair : ∀ p q : ↥(Set.Iio (Ordinal.omega.{0} 2)), p.1 < q.1 → p ∈ Fib → q ∈ Fib →
          seq p.1 ∩ seq q.1 = a.1 := by
        intro p q hpq hp hq
        have hp' := hfib p hp
        have hq' := hfib q hq
        ext β
        constructor
        · intro hβ
          have hlt : β ∈ Set.Iio α0 := hdisj p.1 q.1 hpq q.2 hβ
          rw [← hp']
          exact ⟨hβ.1, hlt⟩
        · intro hβ
          have h1 : β ∈ seq p.1 ∩ Set.Iio α0 := by rw [hp']; exact hβ
          have h2 : β ∈ seq q.1 ∩ Set.Iio α0 := by rw [hq']; exact hβ
          exact ⟨h1.1, h2.1⟩
      rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩ hne
      dsimp only
      rcases lt_trichotomy p.1 q.1 with h | h | h
      · exact hpair p q h hp hq
      · exact absurd (congrArg (fun ν : ↥(Set.Iio (Ordinal.omega.{0} 2)) => seq ν.1) (Subtype.ext h)) hne
      · rw [Set.inter_comm]
        exact hpair q p h hq hp

end Proof

/-- Halbeisen 21.16. If a family `A` of countably infinite subsets of `ω₂` has size `ℵ₂` and every
initial segment of `ω₂` meets fewer than `ℵ₂` of its members in a trace, then there are a subfamily
`B` of size `ℵ₂` and a set `Δ` of ordinals below `ω₂`, of cardinality at most `ℵ₀`, such that any two
distinct members of `B` intersect exactly in `Δ`. -/
theorem exists_large_subfamily_with_countable_kernel
    (A : Set (Set Ordinal.{0}))
    (hA : A ⊆ infSubsets (Set.Iio (Ordinal.omega 2)))
    (hcard : Cardinal.mk ↥A = Cardinal.aleph 2)
    (htrace : ∀ α ∈ Set.Iio (Ordinal.omega 2),
      Cardinal.mk ↥((fun x : Set Ordinal.{0} => x ∩ Set.Iio α) '' A) < Cardinal.aleph 2) :
    ∃ B ⊆ A, Cardinal.mk ↥B = Cardinal.aleph 2 ∧
      ∃ Δ : Set Ordinal.{0}, Δ ⊆ Set.Iio (Ordinal.omega 2) ∧ Cardinal.mk ↥Δ ≤ Cardinal.aleph0 ∧
        ∀ x ∈ B, ∀ y ∈ B, x ≠ y → x ∩ y = Δ := by
  exact hb_main A hA hcard htrace

end Halbeisen
