/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.SmallDiagonalTests
public import TopologyByExample.Theorems.SeparationMore

/-!
# Small diagonals in first-countable hereditarily Lindelöf spaces

Following Gruenhage, *Spaces having a small diagonal*, Theorem 3.6,
we extract countably many open sets separating ordered pairs. When all
closed sets are Gδ this gives a Gδ diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.SmallDiagonal

variable {X : Type*} [TopologicalSpace X]

omit [TopologicalSpace X] in
private theorem pairs_avoiding_earlier_bases (B : X → ℕ → Set X)
    (hn : ¬ ∃ D : Set X, D.Countable ∧ ∀ x y : X, x ≠ y →
      ∃ z ∈ D, ∃ n, x ∈ B z n ∧ y ∉ B z n) :
    ∃ q : OmegaOne → X × X, (∀ i, (q i).1 ≠ (q i).2) ∧
      ∀ i j, i < j → ∀ n, (q j).1 ∈ B (q i).1 n → (q j).2 ∈ B (q i).1 n := by
  push Not at hn
  have step (j : OmegaOne) (old : ∀ i, i < j → X × X) :
      ∃ p : X × X, p.1 ≠ p.2 ∧
        ∀ i (hi : i < j) n, p.1 ∈ B (old i hi).1 n → p.2 ∈ B (old i hi).1 n := by
    have := (OmegaOne.countable_Iio j).to_subtype
    obtain ⟨x, y, hxy, he⟩ := hn _ (countable_range fun i : Iio j ↦ (old i.val i.property).1)
    exact ⟨(x, y), hxy, fun i hi ↦ he _ ⟨⟨i, hi⟩, rfl⟩⟩
  let q : OmegaOne → X × X := wellFounded_lt.fix fun j old ↦ (step j old).choose
  have hq (j : OmegaOne) : (q j).1 ≠ (q j).2 ∧
      ∀ i < j, ∀ n, (q j).1 ∈ B (q i).1 n → (q j).2 ∈ B (q i).1 n := by
    have he : q j = (step j fun i _ ↦ q i).choose := by
      dsimp only [q]
      rw [WellFounded.fix_eq]
    rw [he]
    exact (step j fun i _ ↦ q i).choose_spec
  exact ⟨q, fun i ↦ (hq i).1, fun i j ↦ (hq j).2 i⟩

variable [T1Space X] [FirstCountableTopology X] [HereditarilyLindelofSpace X]

/-- Countably many open sets separate ordered pairs when the space is first countable,
hereditarily Lindelöf and T₁ with a small diagonal. -/
theorem separating_opens (h : SmallDiagonal X) :
    ∃ A : Set (Set X), A.Countable ∧ (∀ U ∈ A, IsOpen U) ∧
      ∀ x y : X, x ≠ y → ∃ U ∈ A, x ∈ U ∧ y ∉ U := by
  classical
  choose B hb hB using fun x : X ↦ (nhds_basis_opens x).exists_antitone_subbasis
  suffices ∃ D : Set X, D.Countable ∧ ∀ x y : X, x ≠ y →
      ∃ z ∈ D, ∃ n, x ∈ B z n ∧ y ∉ B z n by
    obtain ⟨D, hd, hD⟩ := this
    refine ⟨_, hd.biUnion fun z _ ↦ countable_range (B z), ?_, ?_⟩
    · intro U hu
      obtain ⟨z, _, n, rfl⟩ := mem_iUnion₂.mp hu
      exact (hb z n).2
    · intro x y hxy
      obtain ⟨z, hz, n, hx, hy⟩ := hD x y hxy
      exact ⟨B z n, mem_iUnion₂.mpr ⟨z, hz, mem_range_self n⟩, hx, hy⟩
  by_contra hn
  obtain ⟨q, hq, he⟩ := pairs_avoiding_earlier_bases B hn
  have hi : Function.Injective q := by
    have hne (i j) (hij : i < j) : q i ≠ q j := by
      obtain ⟨n, _, hn⟩ := (hB (q i).1).toHasBasis.mem_iff.mp
        (isOpen_compl_singleton.mem_nhds (show (q i).1 ∈ {(q i).2}ᶜ from hq i))
      have hh := he i j hij n
      intro eq
      rw [← eq] at hh
      exact hn (hh (hb _ _).1) rfl
    intro i j eq
    exact le_antisymm (le_of_not_gt fun hg ↦ hne _ _ hg eq.symm)
      (le_of_not_gt fun hg ↦ hne _ _ hg eq)
  have hu : ¬ (range q).Countable := fun hc ↦ not_countable_univ (α := OmegaOne)
    ((hc.preimage hi).mono fun i _ ↦ (show q i ∈ range q from mem_range_self i))
  obtain ⟨T, ht, htu, ho⟩ := iff_on.mp h (range q) (by
    rintro _ ⟨i, rfl⟩
    exact hq i) hu
  let I := q ⁻¹' T
  have hU (i : I) : ∃ n, ∀ p ∈ T,
      p.1 ∈ B (q i).1 n → p.2 ∉ B (q i).1 n := by
    let x := (q i).1
    obtain ⟨A, C, ha, hc, hxa, hxc, hs⟩ := isOpen_prod_iff.mp isClosed_closure.isOpen_compl
      x x (show (x, x) ∈ (closure T)ᶜ from fun h ↦ ho h rfl)
    obtain ⟨n, _, hn⟩ := (hB x).toHasBasis.mem_iff.mp ((ha.inter hc).mem_nhds ⟨hxa, hxc⟩)
    exact ⟨n, fun p hp h₁ h₂ ↦ hs (show p ∈ A ×ˢ C from ⟨(hn h₁).1, (hn h₂).2⟩)
      (subset_closure hp)⟩
  choose n hn using hU
  let U (i : I) := B (q i).1 (n i)
  obtain ⟨J, hj, hJ⟩ := eq_open_union_countable U fun i ↦ (hb _ _).2
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (hj.image Subtype.val)
  apply htu
  refine ((OmegaOne.countable_Iic a).image q).mono ?_
  intro p hp
  obtain ⟨j, rfl⟩ := ht hp
  refine ⟨j, ?_, rfl⟩
  change j ≤ a
  by_contra! hja
  have hjU : (q j).1 ∈ ⋃ i ∈ J, U i := by
    rw [hJ]
    exact mem_iUnion.mpr ⟨⟨j, hp⟩, (hb _ _).1⟩
  obtain ⟨i, hiJ, hiU⟩ := mem_iUnion₂.mp hjU
  exact hn i _ hp hiU (he i j ((ha (mem_image_of_mem _ hiJ)).trans_lt hja) _ hiU)

/-- In a first-countable hereditarily Lindelöf T₁ space with all closed sets Gδ,
a small diagonal is Gδ. -/
theorem isGdelta_of_hereditarilyLindelof [GDeltaSpace X] (h : SmallDiagonal X) :
    IsGδ (diagonal X) := by
  obtain ⟨A, ha, ho, he⟩ := separating_opens h
  have : Countable A := ha
  let R (U : A) : Set (X × X) := Prod.fst ⁻¹' U.valᶜ ∪ Prod.snd ⁻¹' U.val
  have hd : diagonal X = ⋂ U : A, R U := by
    refine Subset.antisymm (subset_iInter fun U ↦ ?_) ?_
    · rintro ⟨x, y⟩ (hxy : x = y)
      subst y
      exact or_iff_not_imp_left.mpr fun hn ↦ by simpa using hn
    · rintro ⟨x, y⟩ hm
      by_contra hxy
      obtain ⟨U, hu, hx, hy⟩ := he x y hxy
      exact (mem_iInter.mp hm ⟨U, hu⟩).elim (fun h ↦ h hx) hy
  rw [hd]
  refine IsGδ.iInter fun U ↦ ?_
  have hu := ho _ U.property
  exact ((GDeltaSpace.out hu.isClosed_compl).preimage continuous_fst).union
    (hu.isGδ.preimage continuous_snd)

end TopologyByExample.SmallDiagonal
