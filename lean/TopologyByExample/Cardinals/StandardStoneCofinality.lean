/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal
public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.Cardinals.Bases
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Spaces.StoneCechRemainder

/-!
# `TopologyByExample.Cardinals.StandardStoneCofinality`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.StandardStoneMatrix
section _Consolidated_001

/-!
# An independent matrix of clopen sets in the natural number remainder

For each length use all maps from binary strings of that length to themselves.
A pair of infinite strings selects those maps taking the first prefix to the
second. In a fixed row distinct columns have only finitely many codes in
common. Finitely many choices in distinct rows admit a common code at every
sufficiently large length.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace Matrix

open Filter StoneCechRemainder

private abbrev Bits := ℕ → Bool
private abbrev Block (n : ℕ) := Fin n → Bool
private abbrev Code := Σ n : ℕ, Block n → Block n

private def initialBits (n : ℕ) (x : Bits) : Block n := fun i ↦ x i.val

private def code : Code → ℕ := (Countable.exists_injective_nat Code).choose

private theorem code_inj : Function.Injective code :=
  (Countable.exists_injective_nat Code).choose_spec

private def entry (x y : Bits) : Set ℕ :=
  code '' {p | p.2 (initialBits p.1 x) = initialBits p.1 y}

private theorem disjoint {x y z : Bits} (h : y ≠ z) :
    Disjoint (basicSet (entry x y)) (basicSet (entry x z)) := by
  obtain ⟨k, hk⟩ := Function.ne_iff.mp h
  apply disjoint_basic_of_finite_inter
  have hf : (⋃ n ∈ Iic k, range (fun f ↦ code ⟨n, f⟩)).Finite :=
    (finite_Iic k).biUnion fun n _ ↦ finite_range _
  apply hf.subset
  rintro _ ⟨⟨⟨n, f⟩, hn, rfl⟩, p, hp, he⟩
  obtain rfl := code_inj he
  have heq : initialBits n y = initialBits n z := Eq.trans (Eq.symm hn) hp
  have hnk : n ≤ k := le_of_not_gt fun hkn ↦ hk (congrFun heq ⟨k, hkn⟩)
  exact mem_iUnion₂.mpr ⟨n, hnk, f, rfl⟩

private theorem intersect {I : Type} (x y : I → Bits) (hx : Function.Injective x)
    (F : Finset I) : (⋂ i ∈ F, basicSet (entry (x i) (y i))).Nonempty := by
  classical
  have he : ∀ᶠ n in atTop, ∀ i j : F, initialBits n (x i) = initialBits n (x j) → i = j := by
    refine eventually_all.mpr fun i ↦ eventually_all.mpr fun j ↦ ?_
    by_cases h : i = j
    · exact Eventually.of_forall fun _ _ ↦ h
    obtain ⟨k, hk⟩ := Function.ne_iff.mp (hx.ne (Subtype.val_injective.ne h))
    exact (eventually_gt_atTop k).mono fun n hn hpre ↦
      (hk (congrFun hpre ⟨k, hn⟩)).elim
  obtain ⟨N, hN⟩ := eventually_atTop.mp he
  let f (k : ℕ) : Block (N + k) → Block (N + k) :=
    Function.extend (fun i : F ↦ initialBits (N + k) (x i))
      (fun i ↦ initialBits (N + k) (y i)) id
  let g := fun k ↦ code ⟨N + k, f k⟩
  have hg : Function.Injective g := fun _ _ h ↦
    Nat.add_left_cancel (congrArg Sigma.fst (code_inj h))
  obtain ⟨u, hu⟩ := basic_nonempty_of_infinite (infinite_range_of_injective hg)
  refine ⟨u, mem_iInter₂.mpr fun i hi ↦ ?_⟩
  apply Filter.mem_of_superset hu
  rintro _ ⟨k, rfl⟩
  refine ⟨⟨N + k, f k⟩, ?_, rfl⟩
  have h : Function.Injective (fun j : F ↦ initialBits (N + k) (x j)) :=
    fun a b ↦ hN _ (Nat.le_add_right _ _) a b
  exact h.extend_apply (fun i ↦ initialBits (N + k) (y i)) id ⟨i, hi⟩

/-- Each row consists of continuum many disjoint clopens. Every transversal
has a common point by compactness. -/
theorem exists_matrix {I : Type} (hi : #I = 𝔠) :
    ∃ U : I → I → Set StoneCechRemainder, (∀ i j, IsOpen (U i j)) ∧
      (∀ i, Pairwise (fun j k ↦ Disjoint (U i j) (U i k))) ∧
      ∀ f : I → I, ∃ x, ∀ i, x ∈ U i (f i) := by
  obtain ⟨e⟩ : Nonempty (I ≃ Bits) := Cardinal.eq.mp (by
    rw [hi, show Bits = (ℕ → Bool) from rfl, mk_arrow, lift_id, lift_id, mk_bool, mk_nat,
      two_power_aleph0])
  refine ⟨fun i j ↦ basicSet (entry (e i) (e j)), fun _ _ ↦ (isClopen_basicSet _).isOpen,
    fun _ _ _ h ↦ disjoint (e.injective.ne h), fun f ↦ ?_⟩
  obtain ⟨x, hx⟩ := CompactSpace.iInter_nonempty (fun i ↦
    (isClopen_basicSet (entry (e i) (e (f i)))).isClosed)
    (intersect e (e ∘ f) e.injective)
  exact ⟨x, mem_iInter.mp hx⟩

assert_standard_axioms exists_matrix

end Matrix

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.StandardStoneCofinality
section _Consolidated_002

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

end
end _Consolidated_002
