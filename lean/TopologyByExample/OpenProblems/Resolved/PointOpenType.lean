/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CantorTree
public import TopologyByExample.OpenProblems.Resolved.PointOpenTree
public import TopologyByExample.Theorems.BorelSelection
import Mathlib.Order.WithBotTop

/-!
# The point-open type of a set of reals

Assuming ◇ there is an infinite set of real numbers on which the second player of the Rothberger
game wins in `ω² + 1` innings and in no smaller number. So the point-open type of an infinite set
of reals need not be a limit ordinal, and the Rothberger spectrum of the line can contain an
infinite successor ordinal. Under Borel's conjecture, on the other hand, the point-open type of an
infinite set of reals is `ω` or `ω₁`, a limit ordinal.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.PointOpenType

open OrdinalCombinatorics LongGame PointOpenTree SelectionPrinciples

/-- The set of countable ordinals. -/
local notation "Ω₁" => OrdinalCombinatorics.OmegaOne

/-- Under ◇ some infinite set of reals carries a tree of closed sets. -/
theorem exists_set (h : Diamond) : ∃ A : Set ℝ, A.Infinite ∧ Nonempty (PointOpenTree.Tree A) := by
  obtain ⟨K, E, hK, hE, hsub, hdisj, hsmall⟩ := CantorTree.exists_tree h.continuum_hypothesis
  obtain ⟨L⟩ := h.guessing_ladders
  have hz : ∀ a : LimitStage, ∃ x, ∀ n, x ∈ K (node (L.ladder a).point n) := fun a => by
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun n => K (node (L.ladder a).point n)) (fun n => hsub _ _) (fun n => (hK _).2) (hK _).1
      fun n => (hK _).1.isClosed
    exact ⟨x, mem_iInter.1 hx⟩
  choose z hz using hz
  have hEne : ∀ s, (E s).Nonempty := fun s => by
    by_contra hne
    have := hsmall s ∅ isOpen_empty (not_nonempty_iff_eq_empty.1 hne).subset
    obtain ⟨b, hb⟩ := exists_bound_of_countable this
    have hbs : b ∈ {α | ¬ K (α :: s) ⊆ ∅} := fun hs =>
      (hK (b :: s)).2.ne_empty (subset_empty_iff.1 hs)
    exact lt_irrefl _ (mem_Iio.1 (hb hbs))
  refine ⟨(⋃ s, E s) ∪ range z, ?_, ⟨?_⟩⟩
  · refine infinite_of_injective_forall_mem (f := fun α : Ω₁ => (hEne [α]).some) ?_
      fun α => Or.inl (mem_iUnion.2 ⟨[α], (hEne [α]).some_mem⟩)
    intro α β hαβ
    by_contra hne
    refine disjoint_left.1 (hdisj α β [] hne) ((hE _).2 (hEne [α]).some_mem) ?_
    change (hEne [α]).some = (hEne [β]).some at hαβ
    rw [hαβ]
    exact (hE _).2 (hEne [β]).some_mem
  · exact
      { K := fun s => Subtype.val ⁻¹' K s
        E := fun s => Subtype.val ⁻¹' E s
        L := L
        z := fun a => ⟨z a, Or.inr (mem_range_self a)⟩
        isClosed := fun s => (hK s).1.isClosed.preimage continuous_subtypeVal
        sub := fun α s => preimage_mono (hsub α s)
        disj := fun α β s hne => (hdisj α β s hne).preimage _
        countable := fun s => (hE s).1.preimage Subtype.val_injective
        E_sub := fun s => preimage_mono (hE s).2
        small := by
          rintro s _ ⟨O, hO, rfl⟩ hs
          have h := hsmall s O hO fun x hx =>
            hs (a := ⟨x, Or.inl (mem_iUnion.2 ⟨s, hx⟩)⟩) hx
          refine h.mono ?_
          intro α hα hc
          exact hα (preimage_mono hc)
        mem := fun a n => hz a n
        cover := by
          rintro ⟨x, hx | ⟨a, rfl⟩⟩
          · obtain ⟨s, hs⟩ := mem_iUnion.1 hx
            exact Or.inl ⟨s, hs⟩
          · exact Or.inr ⟨a, rfl⟩ }

/-- Under ◇ some infinite set of reals has a win in `ω² + 1` innings and in no fewer. -/
theorem exists_set_win (h : Diamond) : ∃ A : Set ℝ, A.Infinite ∧
    Win (WithTop (ℕ ×ₗ ℕ)) A ∧
    Win (Ordinal.omega0.{0} * Ordinal.omega0 + 1).ToType A ∧
    ∀ α : Ordinal.{0}, α ≤ Ordinal.omega0 * Ordinal.omega0 → ¬ Win α.ToType A := by
  obtain ⟨A, hA, ⟨𝒯⟩⟩ := exists_set h
  have : Infinite A := hA.to_subtype
  have ht : Ordinal.type (α := ℕ ×ₗ ℕ) (· < ·) = Ordinal.omega0 * Ordinal.omega0 := by
    rw [Ordinal.type_lt_prod_lex, Ordinal.type_nat_lt]
  have hw := PointOpenTree.win 𝒯
  refine ⟨A, hA, hw, win_ordinal_of_type_le hw ?_, fun α hα hwin => ?_⟩
  · rw [Ordinal.type_lt_withTop, ht]
  · exact PointOpenTree.not_win 𝒯 (win_of_type_le hwin (hα.trans_eq ht.symm))

private theorem sq_lt_omega_one :
    Ordinal.omega0.{0} * Ordinal.omega0 + 1 < Ordinal.omega 1 := by
  have h0 : Ordinal.omega0.{0} < Ordinal.omega 1 := Ordinal.omega0_lt_omega_one
  exact (isSuccLimit_omega 1).add_one_lt
    ((Ordinal.isPrincipal_mul_omega 1) h0 h0)

/-- Under ◇ the point-open type of an infinite set of reals can be `ω² + 1`. -/
theorem not_op3428_of_diamond (h : Diamond) :
    ¬ EncyclopediaAndHandbook.PointOpenTypeInfiniteRealSetLimitOrdinal := by
  intro hyp
  obtain ⟨A, hA, -, hwin, hno⟩ := exists_set_win h
  have := (hyp A hA _ sq_lt_omega_one.le hwin fun β hβ =>
    hno β (Order.lt_add_one_iff.1 hβ)).2 _ (Order.lt_add_one_iff.2 le_rfl)
  exact lt_irrefl _ this

/-- Under ◇ the Rothberger spectrum of the line contains `ω² + 1`. -/
theorem not_op1317_of_diamond (h : Diamond) :
    ¬ Opit2Ch01To17.ScheepersRothbergerSpectrumRealsUpperBound := by
  intro hyp
  obtain ⟨A, hA, hw, hwin, hno⟩ := exists_set_win h
  have : Infinite A := hA.to_subtype
  have hne : Ordinal.omega0.{0} * Ordinal.omega0 + 1 ≠ 0 := by simp
  have : Denumerable (WithTop (ℕ ×ₗ ℕ)) := by
    have : Countable (WithTop (ℕ ×ₗ ℕ)) := inferInstanceAs (Countable (Option (ℕ × ℕ)))
    have : Infinite (WithTop (ℕ ×ₗ ℕ)) := inferInstanceAs (Infinite (Option (ℕ × ℕ)))
    exact Classical.choice (nonempty_denumerable _)
  have hmin : ∀ β < Ordinal.omega0.{0} * Ordinal.omega0 + 1,
      ¬ Opit2Ch01To17.TwoWinsG1Ord β (openCovers A) (openCovers A) := by
    intro β hβ hβw
    rcases eq_or_ne β 0 with rfl | h0
    · obtain ⟨τ, hτ⟩ := hβw
      obtain ⟨_, ⟨i, -⟩⟩ := (hτ (fun _ => ∅) fun i => isEmptyElim i).2.nonempty
      exact isEmptyElim i
    · exact hno β (Order.lt_add_one_iff.1 hβ) ((twoWinsG1Ord_iff h0).1 hβw)
  rcases hyp A _ (isRothbergerSpace_of_win hw) ((twoWinsG1Ord_iff hne).2 hwin) hmin
    with hlt | ⟨-, -, hlim⟩
  · refine hlt.not_ge ((Ordinal.le_mul_left _ Ordinal.omega0_pos).trans ?_)
    exact (Order.lt_add_one_iff.2 le_rfl).le
  · exact lt_irrefl _ (hlim _ (Order.lt_add_one_iff.2 le_rfl))

/-- On an infinite space with closed points finitely many innings are not enough. -/
theorem not_win_of_finite {L X : Type} [LinearOrder L] [Finite L] [TopologicalSpace X]
    [T1Space X] [Infinite X] : ¬ Win L X := by
  classical
  rintro ⟨σ, hσ, hwin⟩
  have := Fintype.ofFinite L
  obtain ⟨F, hF⟩ := Infinite.exists_subset_card_eq X (Fintype.card L + 2)
  let 𝒰 : Set (Set X) := {U | IsOpen U ∧ U ≠ Set.univ ∧ ∀ x ∈ F, ∀ y ∈ F, x ∈ U → y ∈ U → x = y}
  have hcov : ∀ x, ∃ U ∈ 𝒰, x ∈ U := by
    intro x
    refine ⟨(↑(F.erase x))ᶜ, ⟨(F.erase x).finite_toSet.isClosed.isOpen_compl, ?_, ?_⟩, by simp⟩
    · have : (F.erase x).Nonempty := by
        rw [← Finset.card_pos]
        have := Finset.pred_card_le_card_erase (a := x) (s := F)
        omega
      obtain ⟨y, hy⟩ := this
      exact fun h => (h.ge (mem_univ y)) hy
    · intro y hy z hz hyU hzU
      have h1 : ∀ w ∈ F, w ∈ ((↑(F.erase x) : Set X))ᶜ → w = x := fun w hw hwU => by
        by_contra hne
        exact hwU (Finset.mem_coe.2 (Finset.mem_erase.2 ⟨hne, hw⟩))
      rw [h1 y hy hyU, h1 z hz hzU]
  have h𝒰 : IsOpenCover 𝒰 := by
    obtain ⟨x⟩ := (inferInstance : Nonempty X)
    obtain ⟨U, hU, -⟩ := hcov x
    exact ⟨⟨⟨U, hU⟩, hcov, fun h => h.2.1 rfl⟩, fun U h => h.1⟩
  have hU := hwin (fun _ => 𝒰) fun _ => h𝒰
  have hex : ∀ x : X, ∃ i : L, x ∈ σ i fun _ => 𝒰 := fun x => mem_iUnion.1 (hU.ge (mem_univ x))
  choose f hf using hex
  have hle : F.card ≤ (Finset.univ : Finset L).card :=
    Finset.card_le_card_of_injOn f (fun _ _ => Finset.mem_univ _) fun x hx y hy hxy =>
      (hσ (f x) (fun _ => 𝒰) fun _ => h𝒰).2.2 x hx y hy (hf x) (hxy ▸ hf y)
  rw [Finset.card_univ] at hle
  omega

/-- On a countable space `ω` innings are enough. -/
theorem win_of_countable {X : Type} [Countable X] [Nonempty X] [TopologicalSpace X] :
    Win ℕ X := by
  obtain ⟨e, he⟩ := exists_surjective_nat X
  have h : ∀ (i : ℕ) (𝒰 : Set (Set X)), ∃ U, IsOpenCover 𝒰 → U ∈ 𝒰 ∧ e i ∈ U := fun i 𝒰 => by
    by_cases h𝒰 : IsOpenCover 𝒰
    · obtain ⟨U, hU⟩ := h𝒰.covers (e i)
      exact ⟨U, fun _ => hU⟩
    · exact ⟨∅, fun h => absurd h h𝒰⟩
  choose V hV using h
  refine ⟨fun i hist => V i (hist ⟨i, le_rfl⟩), fun i hist hh => (hV i _ (hh _)).1,
    fun play hp => eq_univ_of_forall fun x => ?_⟩
  obtain ⟨i, rfl⟩ := he x
  exact mem_iUnion.2 ⟨i, (hV i _ (hp i)).2⟩

/-- Under Borel's conjecture the point-open type of an infinite set of reals is `ω` or `ω₁`. -/
theorem op3428_of_borelConjecture (h : BorelConjecture) :
    EncyclopediaAndHandbook.PointOpenTypeInfiniteRealSetLimitOrdinal := by
  intro A hA α hα hwin hmin
  have : Infinite A := hA.to_subtype
  have hw : Win α.ToType A := hwin
  have hinf : Infinite α.ToType := by
    rw [← not_finite_iff_infinite]
    exact fun _ => not_win_of_finite hw
  have hωα : Ordinal.omega0 ≤ α := by
    by_contra hlt
    obtain ⟨n, rfl⟩ := Ordinal.lt_omega0.1 (not_le.1 hlt)
    have := Cardinal.aleph0_le_mk (Ordinal.ToType (n : Ordinal.{0}))
    rw [Cardinal.mk_toType, Ordinal.card_nat] at this
    exact (Cardinal.natCast_lt_aleph0).not_ge this
  have hlim : Order.IsSuccLimit α := by
    rcases hα.eq_or_lt with rfl | hlt
    · exact isSuccLimit_omega 1
    have hc : Countable α.ToType := by
      rw [← Cardinal.mk_le_aleph0_iff, Cardinal.mk_toType, ← Order.lt_succ_iff,
        Cardinal.succ_aleph0, ← Cardinal.lt_ord, Cardinal.ord_aleph]
      exact hlt
    have : Denumerable α.ToType := Classical.choice (nonempty_denumerable _)
    have : Countable A := Rothberger.countable (isRothbergerSpace_of_win hw) h
    have hω : Win Ordinal.omega0.{0}.ToType A :=
      win_ordinal_of_type_le win_of_countable Ordinal.type_nat_lt.le
    have : α = Ordinal.omega0 :=
      le_antisymm (le_of_not_gt fun hlt => hmin _ hlt hω) hωα
    rw [this]
    exact Ordinal.isSuccLimit_omega0
  exact ⟨hlim.ne_bot, fun β hβ => hlim.add_one_lt hβ⟩

end TopologyByExample.OpenProblems.Resolved.PointOpenType
