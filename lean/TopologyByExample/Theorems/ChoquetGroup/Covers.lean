/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChoquetGroup.Kernels
public import TopologyByExample.Theorems.SparseTwin021

/-!
# Complete covers and Čech completeness of Lindelöf strongly Choquet groups

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ChoquetGroup

noncomputable section

variable {G : Type*} [TopologicalSpace G] [Group G]
  [IsTopologicalGroup G] [LindelofSpace G] [StronglyChoquetSpace G]

namespace Series

variable (s : Series G)

/-- The stage at j fixes the coordinates of that system for all later points. -/
@[expose] def Coherent (i : OmegaOne) (t : ∀ j : OmegaOne, j < i → G) : Prop :=
  ∀ j k : Iio i, j ≤ k → Near (s.system j) (t k k.property) (t j j.property)

/-- Glue a coherent sequence at its next stage using completeness of the
preceding system. No compactness of the kernels is required. -/
theorem glue (i : OmegaOne) (t : ∀ j : OmegaOne, j < i → G) (h : s.Coherent i t) :
    ∃ y, ∀ j (hj : j < i), Near (s.system j) y (t j hj) := by
  rcases isEmpty_or_nonempty (Iio i) with he | he
  · exact ⟨1, fun j hj => isEmptyElim (⟨j, hj⟩ : Iio i)⟩
  let f (j : Iio i) := t j j.property
  let F := Filter.map f atTop
  have evt (j : Iio i) : ∀ᶠ y in F, Near (s.system j) y (f j) :=
    eventually_map.mpr ((eventually_ge_atTop j).mono fun k hk => h j k hk)
  have sub (V : Window G) (hv : V ∈ s.prior i) : ∃ j : Iio i, V ∈ (s.system j) := by
    rw [s.limit] at hv
    exact mem_iUnion.mp hv
  have ok : Both (s.prior i) F := by
    constructor
    · intro V hv
      obtain ⟨j, hj⟩ := sub V hv
      refine ⟨{y | Near (s.system j) y (f j)}, evt j, fun a ha b hb => ?_⟩
      exact Near.trans ha (Near.symm hb) (s.good j) V hj
    · intro V hv
      obtain ⟨j, hj⟩ := sub V hv
      refine ⟨{y | Near (s.system j) y (f j)}, evt j, fun a ha b hb => ?_⟩
      rw [div_eq_mul_inv, inv_inv]
      exact Near.mem_left (Near.trans hb (Near.symm ha) (s.good j)) (s.good j) hj
  obtain ⟨z, hz⟩ := (s.before i).complete ok
  refine ⟨z, fun j hj V hv => ?_⟩
  have hd := (s.good j).down hv
  obtain ⟨y, hy, hy'⟩ := ((evt ⟨j, hj⟩).and (hz (half V) (s.earlier hj hd))).exists
  exact right_trans (hy _ hd) hy'

/-- Every assignment of colours on a countable initial segment is realised. -/
theorem realise (l : OmegaOne → ℕ) (b : OmegaOne) :
    ∃ z : G, ∀ i ≤ b, z ∈ s.closedSet i ∩ s.colours i (l i) := by
  classical
  let ok (i : OmegaOne) (t : ∀ j : OmegaOne, j < i → G) (y : G) :=
    (∀ j (hj : j < i), Near (s.system j) y (t j hj)) ∧
    left y (s.scale i) ⊆ s.closedSet i ∩ s.colours i (l i)
  have go (i : OmegaOne) (t : ∀ j : OmegaOne, j < i → G) : ∃ y, s.Coherent i t → ok i t y := by
    by_cases h : s.Coherent i t
    · obtain ⟨z, hz⟩ := s.glue i t h
      obtain ⟨y, hy, hsafe⟩ := (s.label i).force z (l i)
      refine ⟨y, fun _ => ⟨?_, hsafe⟩⟩
      intro j hj
      exact Near.trans (fun _ hv => hy _ (s.earlier hj hv)) (hz j hj) (s.good j)
    exact ⟨1, fun hh => (h hh).elim⟩
  choose p hp using go
  let y : OmegaOne → G := wellFounded_lt.fix p
  have out (i) : ok i (fun j _ => y j) (y i) := by
    induction i using WellFoundedLT.induction with
    | _ i ih =>
      rw [show y i = p i (fun j _ => y j) from WellFounded.fix_eq _ _ _]
      apply hp
      intro j k hjk
      rcases lt_or_eq_of_le hjk with h | h
      · exact (ih _ k.property).1 j h
      subst k
      exact Near.refl _ _
  refine ⟨y b, fun i hi => (out i).2 ?_⟩
  rcases lt_or_eq_of_le hi with h | rfl
  · exact ((out b).1 _ h).mem_left (s.good i) (s.chosen i)
  exact mem_left _ _

end Series

end

noncomputable section

variable {G : Type*} [TopologicalSpace G] [Group G]
  [IsTopologicalGroup G] [LindelofSpace G] [StronglyChoquetSpace G]

/-- At any point, either some closed set misses a neighbourhood or two
coordinates have the same colour throughout a neighbourhood. -/
private theorem Series.repeat_colour (s : Series G) (z : G) :
    ∃ i j : OmegaOne, i ≠ j ∧ ∃ W : Set G, IsOpen W ∧ z ∈ W ∧
      ∀ w ∈ W, ∀ m n, w ∈ s.closedSet i ∩ s.colours i m →
        w ∈ s.closedSet j ∩ s.colours j n → m = n := by
  classical
  by_cases hz : ∀ i, z ∈ s.closedSet i
  · choose l hl using fun i => mem_iUnion.mp ((s.label i).covered (hz i))
    have hne : ¬ Function.Injective l := fun h =>
      not_countable_univ (α := OmegaOne)
        (countable_of_injective_of_countable_image h.injOn (Set.to_countable _))
    unfold Function.Injective at hne
    push Not at hne
    obtain ⟨i, j, he, hij⟩ := hne
    refine ⟨i, j, hij, s.colours i (l i) ∩ s.colours j (l j),
      ((s.label i).opened _).inter ((s.label j).opened _),
      ⟨hl i, hl j⟩, fun w hw m n hm hn => ?_⟩
    have e₁ : m = l i := by_contra fun h =>
      disjoint_left.mp ((s.label i).apart h) hm.2 hw.1
    have e₂ : l j = n := by_contra fun h =>
      disjoint_left.mp ((s.label j).apart h) hw.2 hn.2
    exact e₁.trans (he.trans e₂)
  obtain ⟨i, hi⟩ := not_forall.mp hz
  obtain ⟨j, hj⟩ := exists_ne i
  exact ⟨i, j, hj.symm, (s.closedSet i)ᶜ, (s.label i).closed.isOpen_compl, hi,
    fun _ h _ _ hm _ => (h hm.1).elim⟩

/-- Lindelöfness bounds the indices occurring in a subcover. Choose
distinct colours up to that bound to obtain a contradiction. -/
theorem complete_covers : CompleteCovers G := by
  classical
  by_contra h
  obtain ⟨s⟩ := exists_series (G := G) (fun _ ha => ha.label h)
  choose i j hij W hw hs htest using s.repeat_colour
  obtain ⟨a, ha⟩ := subcover W hw hs
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
    ((countable_range (i ∘ a)).union (countable_range (j ∘ a)))
  let := (OmegaOne.countable_Iic b).to_subtype
  obtain ⟨l, hl⟩ := Countable.exists_injective_nat (Iic b)
  let colour (u : OmegaOne) := if h : u ≤ b then l ⟨u, h⟩ else 0
  obtain ⟨x, hx⟩ := s.realise colour b
  obtain ⟨k, hk⟩ := ha x
  have hi : i (a k) ≤ b := hb (Or.inl (mem_range_self k))
  have hj : j (a k) ≤ b := hb (Or.inr (mem_range_self k))
  have he := htest (a k) x hk _ _ (hx _ hi) (hx _ hj)
  simp only [colour, dite_eq_left hi, dite_eq_left hj] at he
  exact hij (a k) (congrArg Subtype.val (hl he))

end

noncomputable section

variable {G : Type*} [TopologicalSpace G]

/-- Separation is needed only for the Tychonoff part of Čech completeness. -/
theorem cech_complete [T0Space G] [AdmitsTopologicalGroupStructure G]
    [LindelofSpace G] [StronglyChoquetSpace G] : CechCompleteSpace G := by
  have hcr : CompletelyRegularSpace G := completelyRegularSpace_of_admitsGroup
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := G)
  exact ⟨@T35Space.mk _ _ inferInstance hcr, complete_covers⟩

end

end TopologyByExample.ChoquetGroup
