/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardStoneMatrix
public import TopologyByExample.Cardinals.Bases
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A lower bound for the π-character of the natural number remainder

Bell and Kunen's lower bound uses a diagonal choice of a transversal of
an independent matrix. The initial segments of the chosen enumeration
of the base cannot supply a local π-base at the resulting point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

/-- Each row contains a set avoiding all the earlier nonempty basic
sets as subsets. A point in the intersection of these choices therefore
requires cofinally many basic sets to witness its local π-character. -/
theorem cof_le_piCharacter_of_matrix {X I : Type u} [TopologicalSpace X]
    [LinearOrder I] [WellFoundedLT I] (hi : ord #I = Ordinal.type ((· < ·) : I → I → Prop))
    (B : I → Set X) (hb : ∀ V : Set X, IsOpen V → V.Nonempty →
      ∃ i, (B i).Nonempty ∧ B i ⊆ V)
    (U : I → I → Set X) (ho : ∀ i j, IsOpen (U i j))
    (hd : ∀ i, Pairwise (fun j k ↦ Disjoint (U i j) (U i k)))
    (ht : ∀ f : I → I, ∃ x, ∀ i, x ∈ U i (f i)) :
    Order.cof I ≤ piCharacter X := by
  classical
  have hr (i : I) : ∃ j, ∀ k, (B k).Nonempty → B k ⊆ U i j → i ≤ k := by
    have he (k : Iio i) : ∃ j, ∀ l, (B k).Nonempty → B k ⊆ U i l → l = j := by
      by_cases h : ∃ j, (B k).Nonempty ∧ B k ⊆ U i j
      · obtain ⟨j, ⟨x, hx⟩, hj⟩ := h
        exact ⟨j, fun l _ hl ↦ by_contra fun hne ↦
          disjoint_left.mp (hd i hne) (hl hx) (hj hx)⟩
      · exact ⟨i, fun l hn hs ↦ (h ⟨l, hn, hs⟩).elim⟩
    choose g hg using he
    obtain ⟨j, hj⟩ := not_forall.mp
      (fun h ↦ (mk_Iio_lt i hi).not_ge (mk_le_of_surjective h) : ¬ Function.Surjective g)
    refine ⟨j, fun k hn hs ↦ le_of_not_gt fun hk ↦ ?_⟩
    exact hj ⟨⟨k, hk⟩, (hg ⟨k, hk⟩ _ hn hs).symm⟩
  choose f hf using hr
  obtain ⟨x, hx⟩ := ht f
  obtain ⟨C, ⟨hC, hs⟩, hc⟩ := (piCharacter_le_iff
    (X := X) (aleph0_le_piCharacter _)).mp le_rfl x
  choose k hk hkC using fun c : C ↦ hb c.val (hC _ c.property).1 (hC _ c.property).2
  refine (Order.cof_le (s := range k) ?_).trans (mk_range_le.trans hc)
  intro i
  obtain ⟨c, hm, hsub⟩ := hs _ (ho _ _) (hx i)
  exact ⟨k ⟨c, hm⟩, mem_range_self _, hf i _ (hk _) ((hkC _).trans hsub)⟩

open StoneCechRemainder

/-- Bell and Kunen's lower bound for the π-character of ℕ*. -/
theorem remainder_piCharacter : (𝔠 : Cardinal.{0}).ord.cof ≤ piCharacter StoneCechRemainder := by
  let I := (𝔠 : Cardinal.{0}).ord.ToType
  obtain ⟨e⟩ : Nonempty (I ≃ Set ℕ) := Cardinal.eq.mp (by rw [mk_set_nat, mk_ord_toType])
  obtain ⟨U, ho, hd, ht⟩ := Matrix.exists_matrix (I := I) (mk_ord_toType _)
  rw [← Ordinal.cof_toType]
  refine cof_le_piCharacter_of_matrix (by simp) (basicSet ∘ e) ?_ U ho hd ht
  rintro V hV ⟨x, hx⟩
  obtain ⟨_, ⟨A, rfl⟩, hm, hs⟩ := isTopologicalBasis_basic.exists_subset_of_mem_open hx hV
  exact ⟨e.symm A, by simpa using (show (basicSet A).Nonempty from ⟨x, hm⟩),
    by simpa using hs⟩

/-- For regular continuum the lower bound is attained. -/
theorem remainder_piCharacter_of_regular (h : (𝔠 : Cardinal.{0}).IsRegular) :
    piCharacter StoneCechRemainder = 𝔠 := by
  refine le_antisymm ?_ (h.cof_ord ▸ remainder_piCharacter)
  refine (piCharacter_le_piWeight _).trans ((piWeight_le_weight _).trans ?_)
  rw [weight_le_iff aleph0_le_continuum]
  exact ⟨_, isTopologicalBasis_basic, mk_range_le.trans_eq mk_set_nat⟩

/-- The cofinality of the continuum is uncountable. -/
theorem aleph_one_le_cofContinuum : ℵ₁ ≤ (𝔠 : Cardinal.{0}).ord.cof :=
  aleph_one_le_iff.mpr (lt_cof_ord_power le_rfl (by norm_num : (1 : Cardinal.{0}) < 2))

assert_standard_axioms remainder_piCharacter
assert_standard_axioms remainder_piCharacter_of_regular
assert_standard_axioms aleph_one_le_cofContinuum

end TopologyByExample.Cardinals.Standard
