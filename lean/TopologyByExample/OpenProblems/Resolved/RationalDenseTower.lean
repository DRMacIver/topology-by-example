/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import Mathlib.SetTheory.Cardinal.Regular

/-!
# A P-ideal extending the nowhere dense ideal on the rationals under CH

Build a decreasing tower modulo finite sets of dense subsets of the rationals.
At a countable limit, meet each basic open set in a suitable finite intersection
of earlier stages. At each step remove the closure of one nowhere dense set.
Sets almost disjoint from a tower member form the desired ideal.

This file was written by GPT-6.3 Astra (OpenAI's AI model) via Codex working under
the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.RationalDenseTower

open SpmAndArxivSurveys

private abbrev D := {A : Set ℚ // Dense A}

private theorem diagonal {J : Type} [LinearOrder J] [Countable J] (P : J → D)
    (hp : ∀ i j, i ≤ j → ((P j).val \ (P i).val).Finite) :
    ∃ B : D, ∀ i, (B.val \ (P i).val).Finite := by
  classical
  obtain ⟨e, he⟩ := Countable.exists_injective_nat J
  let s (n : ℕ) := e ⁻¹' Iic n
  have hs (n) : (s n).Finite := (finite_Iic n).preimage he.injOn
  have hd (n) : Dense (⋂ j ∈ s n, (P j).val) := by
    rcases (s n).eq_empty_or_nonempty with h | h
    · simp [h]
    obtain ⟨k, _, hk⟩ := Set.exists_max_image _ id (hs n) h
    have hf : (⋃ j ∈ s n, (P k).val \ (P j).val).Finite := by
      refine (hs n).biUnion fun j hj => hp j k ?_
      exact hk j hj
    refine ((P k).property.sdiff_finite hf).mono ?_
    rintro x ⟨hx, hn⟩
    exact mem_iInter₂.mpr fun j hj => Classical.byContradiction fun h' =>
      hn (mem_iUnion₂.mpr ⟨j, hj, hx, h'⟩)
  obtain ⟨B, hb, hne, htop⟩ := exists_countable_basis ℚ
  obtain ⟨U, rfl⟩ := hb.exists_eq_range (by
    obtain ⟨V, hv, _⟩ := htop.exists_subset_of_mem_open (mem_univ (0 : ℚ)) isOpen_univ
    exact ⟨V, hv⟩)
  choose f hf hg using fun n => (hd n).inter_open_nonempty (U n)
    (htop.isOpen (mem_range_self n))
    (ne_empty_iff_nonempty.mp (fun h => hne ⟨n, h⟩))
  have hD : Dense (range f) := by
    rw [dense_iff_inter_open]
    rintro V hv ⟨x, hx⟩
    obtain ⟨_, ⟨n, rfl⟩, _, hn⟩ := htop.exists_subset_of_mem_open hx hv
    exact ⟨f n, hn (hf n), mem_range_self n⟩
  refine ⟨⟨_, hD⟩, fun i => ((finite_Iio (e i)).image f).subset ?_⟩
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  exact ⟨n, (show n < e i from lt_of_not_ge (fun h => hn (mem_iInter₂.mp (hg n) i h))), rfl⟩

private abbrev I := (ℵ₁ : Cardinal.{0}).ord.ToType

private theorem tower (X : I → Set ℚ) :
    ∃ T : I → D, (∀ i j, i ≤ j → ((T j).val \ (T i).val).Finite) ∧
      ∀ i, IsNowhereDense (X i) → Disjoint (T i).val (X i) := by
  classical
  have step (i : I) (P : Iio i → D) (hp : ∀ j k, j ≤ k → ((P k).val \ (P j).val).Finite) :
      ∃ A : D, (∀ j, (A.val \ (P j).val).Finite) ∧
        (IsNowhereDense (X i) → Disjoint A.val (X i)) := by
    have h : #I = ℵ₁ := Cardinal.mk_ord_toType _
    have : Countable (Iio i) := Cardinal.mk_le_aleph0_iff.mp
      (Cardinal.lt_aleph_one_iff.mp ((Cardinal.mk_Iio_lt i
        (by rw [h, Ordinal.type_toType])).trans_eq h))
    obtain ⟨B, hb⟩ := diagonal P hp
    by_cases hn : IsNowhereDense (X i)
    · have hd := B.property.inter_of_isOpen_right
        (interior_eq_empty_iff_dense_compl.mp (show interior (closure (X i)) = ∅ from hn))
        isClosed_closure.isOpen_compl
      exact ⟨⟨_, hd⟩, fun j => (hb j).subset (sdiff_subset_sdiff_left inter_subset_left),
        fun _ => disjoint_left.mpr fun _ hx ha => hx.2 (subset_closure ha)⟩
    · exact ⟨B, hb, fun ha => (hn ha).elim⟩
  let F (i : I) (p : ∀ j < i, D) : D :=
    if h : ∀ j k : Iio i, j ≤ k → ((p k k.property).val \ (p j j.property).val).Finite then
      (step i (fun j => p j j.property) h).choose
    else ⟨univ, dense_univ⟩
  let T : I → D := WellFoundedLT.fix F
  have hT (i : I) : (∀ j ≤ i, ((T i).val \ (T j).val).Finite) ∧
      (IsNowhereDense (X i) → Disjoint (T i).val (X i)) := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      have h : ∀ j k : Iio i, j ≤ k → ((T k).val \ (T j).val).Finite :=
        fun j k h => (ih k k.property).1 j h
      have he : T i = F i (fun j _ => T j) := by
        conv_lhs => unfold T
        rw [WellFoundedLT.fix_eq]
      have ht : (∀ j < i, ((T i).val \ (T j).val).Finite) ∧
          (IsNowhereDense (X i) → Disjoint (T i).val (X i)) := by
        rw [he]
        dsimp only [F]
        rw [dite_eq_left h]
        have ha := (step i (fun j => T j) h).choose_spec
        exact ⟨fun j hj => ha.1 ⟨j, hj⟩, ha.2⟩
      refine ⟨fun j hj => ?_, ht.2⟩
      rcases hj.lt_or_eq with hji | rfl
      · exact ht.1 _ hji
      · simp
  exact ⟨T, fun i j hij => (hT j).1 _ hij, fun i => (hT i).2⟩

/-- Under CH the nowhere dense ideal on the rationals extends to a proper
P-ideal (TBE-OP-1747). -/
public theorem extension (hc : (𝔠 : Cardinal.{0}) = ℵ₁) :
    HartVanMillNowhereDenseRatExtendsToPIdealZfc := by
  classical
  have he : #I = #(Set ℚ) := by
    rw [Cardinal.mk_set, Cardinal.mk_eq_aleph0 ℚ, Cardinal.two_power_aleph0, hc]
    exact Cardinal.mk_ord_toType _
  obtain ⟨X⟩ := Cardinal.eq.mp he
  obtain ⟨T, hd, ha⟩ := tower X
  let S := {A : Set ℚ | ∃ i, (A ∩ (T i).val).Finite}
  have grow {A : Set ℚ} {i j : I} (hA : (A ∩ (T i).val).Finite) (h : i ≤ j) :
      (A ∩ (T j).val).Finite := (hA.union (hd i j h)).subset (by grind)
  refine ⟨S, ?_, ?_, ?_, ?_, ?_⟩
  · intro A h
    obtain ⟨i, rfl⟩ := X.surjective A
    exact ⟨i, by rw [(ha i h).symm.inter_eq]; exact finite_empty⟩
  · rintro ⟨i, hi⟩
    rw [univ_inter] at hi
    obtain ⟨_, hm, hn⟩ := ((T i).property.sdiff_finite hi).nonempty
    exact hn hm
  · rintro A ⟨i, hi⟩ B h
    exact ⟨i, hi.subset (inter_subset_inter_left _ h)⟩
  · rintro A ⟨i, hi⟩ B ⟨j, hj⟩
    refine ⟨max i j, ?_⟩
    rw [union_inter_distrib_right]
    exact (grow hi (le_max_left _ _)).union (grow hj (le_max_right _ _))
  · intro A h
    choose f hf using h
    have hb : BddAbove (range f) := by
      apply BddAbove.of_not_isCofinal
      intro hh
      have hl := (Order.cof_le hh).trans (Cardinal.mk_range_le.trans Cardinal.mk_nat.le)
      rw [Ordinal.cof_toType, Cardinal.isRegular_aleph_one.cof_ord] at hl
      exact Cardinal.aleph0_lt_aleph_one.not_ge hl
    obtain ⟨j, hj⟩ := hb
    refine ⟨(T j).valᶜ, ⟨j, by simp⟩, fun n => ?_⟩
    rw [sdiff_compl]
    exact grow (hf n) (hj (mem_range_self n))

end TopologyByExample.OpenProblems.Resolved.RationalDenseTower
