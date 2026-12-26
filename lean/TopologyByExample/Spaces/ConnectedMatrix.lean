/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Spaces.RealRows
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# A matrix with connected range under CH

Adapt the Boolean matrix of Deklan Webster's solution to TBE-OP-2585 to
rows in a product of intervals. Keep the prescribed tail that separates
each point from countable sets of other points. On the free coordinates
use Baire category to meet the requirements given by countable sequences
of boxes with disjoint supports.

Each row is also assigned a pair of countable unions of boxes, with each
pair occurring cofinally often. Reserve finitely many coordinates on
that row for preventing a separation by the two unions. A sequence of
boxes with disjoint supports can still be met outside any finite set.

The earlier proof was written by Codex under the direction of Deklan Webster.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.ConnectedRows

/-- A sequence of nonempty boxes with pairwise disjoint supports. -/
abbrev Requirement := {p : Code //
  (Pairwise fun n m ↦ Disjoint (dom (p n)) (dom (p m))) ∧ ∀ n, (box (p n)).Nonempty}

/-- Conditions on the matrix ensuring closed countable sets, hereditary
Lindelöfness and connectedness, respectively. -/
structure Matrix (f : OmegaOne → Point) : Prop where
  /-- On late columns a row is identified by a Kronecker delta. -/
  tail : ∀ a b c, a ≤ b → f a (b, c) = if a = c then 1 else 0
  /-- All sufficiently late rows meet one box of any given requirement. -/
  meets : ∀ p : Requirement, ∃ b, ∀ a, b < a → f a ∈ boxes p.val
  /-- Two open sets given by countable unions of boxes cannot separate a tail. -/
  cuts : ∀ p q, (boxes p).Nonempty → (boxes q).Nonempty → ∀ b : OmegaOne,
    ∃ a, b < a ∧ (f a ∈ boxes p ↔ f a ∈ boxes q)

private def accepts (p : Requirement) (F : Finset Index) :=
  ⋃ n, ⋃ (_ : Disjoint F (dom (p.val n))), box (p.val n)

private theorem accepts_open (p : Requirement) (F : Finset Index) :
    IsOpen (accepts p F) := isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ open_box _

private theorem accepts_dense (p : Requirement) (F : Finset Index) :
    Dense (accepts p F) := by
  rw [dense_iff_inter_open]
  rintro U ho ⟨f, hf⟩
  obtain ⟨u, hu, hs⟩ := exists_box ho hf
  let D := F ∪ dom u
  have hex : ∃ n, Disjoint D (dom (p.val n)) := by
    by_contra! h
    choose x hx hy using fun n ↦ Finset.not_disjoint_iff.mp (h n)
    have he : Function.Injective (fun n ↦ (⟨x n, hx n⟩ : D)) := by
      intro n m he
      have hx' : x n = x m := congrArg Subtype.val he
      exact of_not_not fun hne ↦
        Finset.disjoint_left.mp (p.prop.1 hne) (hy n) (hx'.symm ▸ hy m)
    exact (Finite.of_injective _ he).false
  obtain ⟨n, hn⟩ := hex
  obtain ⟨g, hg⟩ := p.prop.2 n
  let h (i : Index) := if i ∈ D then f i else g i
  refine ⟨h, hs (mem_box_of_eq hu fun _ hi ↦ ite_eq_left (Finset.mem_union_right _ hi)),
    mem_iUnion₂.mpr ⟨n, hn.mono_left Finset.subset_union_left,
      mem_box_of_eq hg fun _ hi ↦ ?_⟩⟩
  exact ite_eq_right (fun hd ↦ Finset.disjoint_left.mp hn hd hi)

private theorem schedule (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ (_ : Code ≃ OmegaOne) (s : OmegaOne → Code × Code), ∀ p q b,
      ∃ a, b < a ∧ s a = (p, q) := by
  have ho : #OmegaOne = 𝔠 := by
    change #(Ordinal.omega 1 : Ordinal.{0}).ToType = 𝔠
    rw [mk_toType, Ordinal.card_omega, ch]
  have hcode : #Code = #OmegaOne := by
    simp only [Code, Box, Index, mk_arrow, lift_id, mk_prod, mk_finset_of_infinite,
      mk_nat, ho, mul_eq_self aleph0_le_continuum, mul_aleph0_eq aleph0_le_continuum,
      continuum_power_aleph0]
  obtain ⟨e⟩ := Cardinal.eq.mp hcode
  obtain ⟨d⟩ := Cardinal.eq.mp (show #(Code × Code × OmegaOne) = #OmegaOne by
    simp only [mk_prod, hcode, ho, lift_id, mul_eq_self aleph0_le_continuum])
  refine ⟨e, fun a ↦ ((d.symm a).1, (d.symm a).2.1), fun p q b ↦ ?_⟩
  have hex : ∃ c, b < d (p, q, c) := by
    by_contra! h
    have : Countable (Iic b) := (OmegaOne.countable_Iic b).to_subtype
    apply not_countable (α := OmegaOne)
    exact Function.Injective.countable (f := fun c ↦ (⟨d (p, q, c), h c⟩ : Iic b))
      fun _ _ he ↦ (Prod.mk.inj (Prod.mk.inj (d.injective (congrArg Subtype.val he))).2).2
  obtain ⟨c, hc⟩ := hex
  exact ⟨_, hc, by simp⟩

/-- Under CH, construct a matrix satisfying all three conditions. -/
theorem exists_matrix (ch : (𝔠 : Cardinal.{0}) = ℵ₁) : ∃ f : OmegaOne → Point, Matrix f := by
  obtain ⟨e, s, htask⟩ := schedule ch
  choose F hF using fun a ↦ finite_change (s a).1 (s a).2
  let J (a : OmegaOne) := {p : Requirement | e p.val < a}
  have hc (a : OmegaOne) : Countable (J a) := by
    have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    exact Function.Injective.countable (f := fun p : J a ↦ (⟨e p.val.val, p.prop⟩ : Iio a))
      fun _ _ h ↦ Subtype.ext (Subtype.ext (e.injective (congrArg Subtype.val h)))
  choose g hg using fun a ↦ (dense_iInter_of_isOpen
    (fun p : J a ↦ accepts_open p.val (F a)) (fun p ↦ accepts_dense p.val (F a))).nonempty
  choose r hr hr' using fun a ↦ hF a (g a)
  let f (a : OmegaOne) (i : Index) :=
    if i.1 < a then r a i else if a = i.2 then 1 else 0
  have hsame (p : Code) : ∃ b, ∀ a, b < a → (f a ∈ boxes p ↔ r a ∈ boxes p) := by
    obtain ⟨b, hb⟩ := bounded p
    refine ⟨b, fun a ha ↦ ?_⟩
    have he (n) (i) (hi : i ∈ dom (p n)) : f a i = r a i :=
      ite_eq_left ((hb n i hi).trans_lt ha)
    constructor
    · intro h
      obtain ⟨n, hn⟩ := mem_iUnion.mp h
      exact mem_iUnion.mpr ⟨n, mem_box_of_eq hn fun i hi ↦ (he n i hi).symm⟩
    · intro h
      obtain ⟨n, hn⟩ := mem_iUnion.mp h
      exact mem_iUnion.mpr ⟨n, mem_box_of_eq hn (he n)⟩
  refine ⟨f, fun _ _ _ h ↦ ite_eq_right (not_lt.mpr h), fun p ↦ ?_, fun p q hp hq d ↦ ?_⟩
  · obtain ⟨b, hb⟩ := hsame p.val
    refine ⟨max b (e p.val), fun a ha ↦ (hb a (max_lt_iff.mp ha).1).mpr ?_⟩
    have hm : g a ∈ accepts p (F a) := mem_iInter.mp (hg a) ⟨p, (max_lt_iff.mp ha).2⟩
    obtain ⟨n, hn, hbox⟩ := mem_iUnion₂.mp hm
    exact mem_iUnion.mpr ⟨n, mem_box_of_eq hbox fun i hi ↦
      hr a i fun h ↦ Finset.disjoint_left.mp hn h hi⟩
  · obtain ⟨b, hb⟩ := hsame p
    obtain ⟨c, hc⟩ := hsame q
    obtain ⟨a, ha, hs⟩ := htask p q (max d (max b c))
    obtain ⟨had, habc⟩ := max_lt_iff.mp ha
    have he := hr' a
    rw [hs] at he
    exact ⟨a, had, (hb a (max_lt_iff.mp habc).1).trans ((he hp hq).trans
      (hc a (max_lt_iff.mp habc).2).symm)⟩

end TopologyByExample.ConnectedRows
