/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerSingularScheme
public import TopologyByExample.Cardinals.LargePowerLayerSpaceRank

/-!
# Isolating ordinary labels

One layer suffices to make the cellularity large. Keep the special points as
limits, but isolate all ordinary points. This retains the covering bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals

namespace Layers

variable {κ μ : Cardinal.{0}}

/-- A single layer with all ordinary points isolated. -/
structure Cells (s : Scheme κ μ) where
  /-- The label of the point. -/
  val : s.A ⊕ s.S

namespace Cells

variable {s : Scheme κ μ}

/-- At the special points, allow ordinary labels that can pass the current test. -/
def basic (x : Cells s) (n : ℕ) : Set (Cells s) :=
  {y | y = x ∨ (∃ t, x.val = Sum.inr t) ∧ (∃ a, y.val = Sum.inl a) ∧
    ∃ m, s.test x.val n ≤ s.test y.val m}

theorem self_mem (x : Cells s) (n : ℕ) : x ∈ x.basic n := Or.inl rfl

theorem basic_mono (x : Cells s) {n m : ℕ} (h : n ≤ m) : x.basic m ⊆ x.basic n := by
  rintro y (rfl | ⟨hx, hy, k, hk⟩)
  · exact self_mem _ _
  · exact Or.inr ⟨hx, hy, k, (s.mono _ h).trans hk⟩

instance : TopologicalSpace (Cells s) where
  IsOpen U := ∀ x ∈ U, ∃ n, x.basic n ⊆ U
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter _ _ hu hv x hx := by
    obtain ⟨m, hm⟩ := hu x hx.1
    obtain ⟨n, hn⟩ := hv x hx.2
    exact ⟨max m n, subset_inter ((basic_mono x (le_max_left _ _)).trans hm)
      ((basic_mono x (le_max_right _ _)).trans hn)⟩
  isOpen_sUnion _ hu x hx := by
    obtain ⟨V, hv, hxv⟩ := mem_sUnion.mp hx
    obtain ⟨n, hn⟩ := hu V hv x hxv
    exact ⟨n, hn.trans (subset_sUnion_of_mem hv)⟩

theorem open_iff {U : Set (Cells s)} :
    IsOpen U ↔ ∀ x ∈ U, ∃ n, x.basic n ⊆ U := Iff.rfl

theorem open_basic (x : Cells s) (n : ℕ) : IsOpen (x.basic n) := by
  apply open_iff.mpr
  rintro y (rfl | h)
  · exact ⟨n, Subset.rfl⟩
  refine ⟨0, ?_⟩
  rintro z (rfl | ⟨⟨t, ht⟩, _⟩)
  · exact Or.inr h
  obtain ⟨a, ha⟩ := h.2.1
  exact absurd (ht.symm.trans ha) (by simp)

theorem extends_test {x y : Cells s} {n : ℕ} (h : y ∈ x.basic n) :
    ∃ m, s.test x.val n ≤ s.test y.val m := by
  rcases h with rfl | h
  · exact ⟨n, le_rfl⟩
  · exact h.2.2

instance : T2Space (Cells s) where
  t2 x y h := by
    obtain ⟨n, hn⟩ := s.separate x.val y.val (fun he ↦ h (by cases x; cases y; cases he; rfl))
    refine ⟨_, _, open_basic x n, open_basic y n, self_mem x n, self_mem y n,
      disjoint_left.mpr ?_⟩
    intro z hx hy
    obtain ⟨a, ha⟩ := extends_test hx
    obtain ⟨b, hb⟩ := extends_test hy
    exact hn (s.test z.val (max a b)) (ha.trans (s.mono _ (le_max_left _ _)))
      (hb.trans (s.mono _ (le_max_right _ _)))

theorem character_eq (s : Scheme κ μ) : character (Cells s) = ℵ₀ := by
  refine le_antisymm ((character_le_iff le_rfl).mpr ?_) (aleph0_le_character _)
  intro x
  refine ⟨range x.basic, ?_, ?_, mk_range_le.trans_eq mk_nat⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨open_basic x n, self_mem x n⟩
  · intro U hu hx
    obtain ⟨n, hn⟩ := open_iff.mp hu x hx
    exact ⟨_, mem_range_self n, hn⟩

/-- The isolated point carrying the given ordinary label. -/
def ordinary (a : s.A) : Cells s := ⟨.inl a⟩

theorem open_ordinary (a : s.A) : IsOpen ({ordinary a} : Set (Cells s)) := by
  apply open_iff.mpr
  rintro _ (rfl : _ = ordinary a)
  refine ⟨0, ?_⟩
  rintro y (rfl | ⟨⟨_, h⟩, _⟩)
  · rfl
  · cases h

instance : Infinite (Cells s) := by
  have : Infinite s.A := aleph0_le_mk_iff.mp ((s.countable_le.trans s.le).trans_eq s.mk_A.symm)
  exact Infinite.of_injective (ordinary (s := s))
    (fun _ _ he ↦ Sum.inl.inj (congrArg Cells.val he))

theorem card_eq (s : Scheme κ μ) : card (Cells s) = μ := by
  let e : Cells s ≃ s.A ⊕ s.S := ⟨Cells.val, Cells.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [card_eq_mk, mk_congr e, mk_sum, lift_id, lift_id, s.mk_A]
  exact le_antisymm ((add_le_add le_rfl (s.mk_S.trans s.le)).trans_eq
    (Cardinal.add_eq_self (s.countable_le.trans s.le))) le_self_add

theorem cellularity_eq (s : Scheme κ μ) : cellularity (Cells s) = μ := by
  refine le_antisymm ((cellularity_le_card _).trans_eq (card_eq s)) ?_
  let f (a : s.A) : Set (Cells s) := {ordinary a}
  have hi : Injective f := fun _ _ h ↦ Sum.inl.inj (congrArg Cells.val (singleton_injective h))
  refine (mk_range_eq f hi |>.trans s.mk_A).ge.trans ?_
  apply mk_le_cellularity
  · rintro _ ⟨a, rfl⟩
    exact ⟨open_ordinary a, singleton_nonempty _⟩
  · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hne
    exact disjoint_singleton.mpr fun he ↦ hne (congrArg singleton he)

theorem density_eq (s : Scheme κ μ) : density (Cells s) = μ :=
  le_antisymm ((density_le_card _).trans_eq (card_eq s))
    ((cellularity_eq s).ge.trans (cellularity_le_density _))

theorem weight_eq (s : Scheme κ μ) : weight (Cells s) = μ := by
  refine le_antisymm ((weight_le_max_card_character _).trans ?_)
    ((density_eq s).ge.trans (density_le_weight _))
  rw [card_eq, character_eq, max_eq_left (s.countable_le.trans s.le)]

theorem lindelofDegree_le (s : Scheme κ μ) : lindelofDegree (Cells s) ≤ κ := by
  rw [lindelofDegree_le_iff s.countable_le]
  intro U ho hcov
  have hp (p : s.S) : ∃ u ∈ U, (⟨.inr p⟩ : Cells s) ∈ u :=
    mem_sUnion.mp (hcov.symm ▸ mem_univ _)
  choose v hv hmem using hp
  let R := {a : s.A | ∀ p, ordinary a ∉ v p}
  have hr : #R ≤ κ := by
    by_contra! h
    obtain ⟨p, ha⟩ := s.capture R h
    obtain ⟨n, hn⟩ := open_iff.mp (ho _ (hv p)) _ (hmem p)
    obtain ⟨a, ha, m, hm⟩ := ha n
    exact ha p (hn (Or.inr ⟨⟨p, rfl⟩, ⟨a, rfl⟩, m, hm⟩))
  have hR (a : R) : ∃ u ∈ U, ordinary a.val ∈ u :=
    mem_sUnion.mp (hcov.symm ▸ mem_univ _)
  choose w hw hbw using hR
  refine ⟨range v ∪ range w, union_subset (range_subset_iff.mpr hv) (range_subset_iff.mpr hw),
    (mk_union_le _ _).trans ((add_le_add (mk_range_le.trans s.mk_S)
      (mk_range_le.trans hr)).trans_eq (Cardinal.add_eq_self s.countable_le)), ?_⟩
  refine eq_univ_of_forall ?_
  rintro ⟨a | p⟩
  · by_cases ha : a ∈ R
    · exact mem_sUnion.mpr ⟨_, Or.inr (mem_range_self (⟨a, ha⟩ : R)), hbw _⟩
    · obtain ⟨p, hvp⟩ := not_forall.mp ha
      exact mem_sUnion.mpr ⟨_, Or.inl (mem_range_self p), not_not.mp hvp⟩
  · exact mem_sUnion.mpr ⟨_, Or.inl (mem_range_self p), hmem p⟩

theorem vec (s : Scheme κ μ) :
    classicSixVec (Cells s ⊕ DiscreteCard κ) =
      ![μ, μ, μ, κ, ℵ₀, μ] := by
  have := DiscreteCard.infinite s.countable_le
  funext i
  rw [classicSixVec_sum]
  fin_cases i <;> simp [classicSixVec, cellularity_eq, density_eq, weight_eq,
    lindelofDegree_le, character_eq, card_eq,
    DiscreteCard.cellularity_eq s.countable_le, DiscreteCard.density_eq s.countable_le,
    DiscreteCard.weight_eq s.countable_le, DiscreteCard.lindelofDegree_eq s.countable_le,
    DiscreteCard.character_eq, DiscreteCard.card_eq s.countable_le, s.le]

end Cells

end Layers

/-- A high-splitting family gives maximal cellularity with small Lindelöf degree. -/
theorem SingularTests.exists_cells {μ : Cardinal.{0}} (f : SingularTests.Family μ)
    (h : aleph 1 ≤ μ) : ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![μ, μ, μ, aleph 1, ℵ₀, μ] := by
  let s := SingularTests.scheme h f
  have := DiscreteCard.infinite (aleph0_le_aleph 1 : ℵ₀ ≤ (aleph.{0} 1))
  exact ⟨Layers.Cells s ⊕ DiscreteCard (aleph 1), inferInstance, inferInstance,
    inferInstance, Layers.Cells.vec s⟩

assert_standard_axioms SingularTests.exists_cells

end TopologyByExample.Cardinals
