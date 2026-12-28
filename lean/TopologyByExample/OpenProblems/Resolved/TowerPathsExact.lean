/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TowerPathsShift

/-!
# An exact block tower from the growth extension

Restrict to the labels occurring in the walks and put all unused labels in
the bottom level. The growth property passes to this set of labels because
a finite set of labels meets only finitely many active walks.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.MaximalTraces

open Set Forcing Forcing.Dow.IntervalOrder Forcing.UniverseCode


open Filter GammaNSpace

namespace Walks

variable {A L : OmegaOne → Set ℕ} (P : Walks A)

private theorem spread {S J : Set ℕ} (hj : J.Infinite)
    (h : ∀ k ∈ J, k ∈ P.C ∧ ∃ n ∈ P.W k, n ∈ S) : S.Infinite := by
  intro hs
  refine hj ((hs.biUnion fun n _ ↦ P.high n).subset ?_)
  intro k hk
  obtain ⟨hc, n, hn, hs⟩ := h k hk
  exact mem_iUnion₂.mpr ⟨n, hs, hc, hn⟩

private theorem crosses (x : OmegaOne) :
    (P.labels ∩ (A (Order.succ x) \ A x)).Infinite := by
  refine P.spread ((P.maximal.1 x).sdiff (P.good x)) fun k hk ↦ ?_
  have hc := hk.1.1
  have hg : Aligned A (P.W k) x := by_contra fun hn ↦ hk.2 ⟨hc, hn⟩
  obtain ⟨b, hb, h⟩ := hg.resolve_right fun h ↦ hk.1.2 h.1
  exact ⟨hc, b, hb, ⟨k, hc, hb⟩, (h b hb).2.mpr le_rfl, fun he ↦
    lt_irrefl _ ((h b hb).1.mp he)⟩

private theorem maximal_labels : MaximalOn A P.labels := by
  refine ⟨fun x ↦ Set.Infinite.mono ?_ (P.crosses x), fun X hx hi ↦ ?_⟩
  · exact fun _ h ↦ ⟨h.1, h.2.2⟩
  let J := {k | k ∈ P.C ∧ ∃ n ∈ P.W k, n ∈ X}
  have hj : J.Infinite := by
    intro h
    refine hi ((h.biUnion fun k _ ↦ P.finite k).subset fun n hn ↦ ?_)
    obtain ⟨k, hk, hn'⟩ := hx hn
    exact mem_iUnion₂.mpr ⟨k, ⟨hk, n, hn', hn⟩, hn'⟩
  obtain ⟨x, h⟩ := P.maximal.2 J (fun _ h ↦ h.1) hj
  refine ⟨x, P.spread h ?_⟩
  rintro k ⟨⟨hc, n, hn, hx⟩, hs⟩
  exact ⟨hc, n, hn, hx, hs hn⟩

private def errors (P : Walks A) (L : OmegaOne → Set ℕ) (x : OmegaOne) :=
  {n | ¬ (n ∈ L x ↔ n ∈ A x ∨ n ∉ P.labels)}

private theorem moved (_hL : ∀ x, (P.errors L x).Finite) (x : OmegaOne)
    {n : ℕ} (hn : n ∉ P.errors L x) : n ∈ L x ↔ n ∈ A x ∨ n ∉ P.labels :=
  not_not.mp hn

private theorem maximal_corrected (hL : ∀ x, (P.errors L x).Finite) : MaximalOn L P.labels := by
  constructor
  · intro x
    refine Set.Infinite.mono ?_ ((P.maximal_labels.1 x).sdiff (hL x))
    exact fun _ hn ↦ ⟨hn.1.1, fun h ↦
      ((P.moved hL x hn.2).mp h).elim hn.1.2 (fun he ↦ he hn.1.1)⟩
  intro X hx hi
  obtain ⟨x, hh⟩ := P.maximal_labels.2 _ hx hi
  refine ⟨x, Set.Infinite.mono ?_ (hh.sdiff (hL x))⟩
  exact fun _ hn ↦ ⟨hn.1.1, (P.moved hL x hn.2).mpr (.inl hn.1.2)⟩

private theorem increasing (hL : ∀ x, (P.errors L x).Finite)
    (h : OrdinalCombinatorics.IsIncreasingOmega1Tower A) :
    OrdinalCombinatorics.IsIncreasingOmega1Tower L := by
  constructor
  · intro x
    refine Set.Infinite.mono ?_ ((h.1 x).sdiff (hL x))
    exact fun _ hn ↦ (P.moved hL x hn.2).mpr (.inl hn.1)
  intro x y hxy
  constructor
  · refine (((hL x).union (hL y)).union (h.2 x y hxy).1).subset fun n hn ↦ ?_
    by_cases he : n ∈ P.errors L x ∪ P.errors L y
    · exact .inl he
    obtain ⟨hx, hy⟩ := not_or.mp he
    have hu := mt (P.moved hL y hy).mpr hn.2
    exact .inr ⟨((P.moved hL x hx).mp hn.1).resolve_right (fun h ↦ hu (.inr h)),
      fun h ↦ hu (.inl h)⟩
  have hfin := ((hL x).union (hL y)).union (tower_almostSubset_le h (Order.succ_le_of_lt hxy))
  refine Set.Infinite.mono ?_ ((P.crosses x).sdiff hfin)
  rintro n ⟨⟨hc, hs, hn⟩, he⟩
  obtain ⟨h₁, h₂⟩ := not_or.mp he
  obtain ⟨hx, hy⟩ := not_or.mp h₁
  exact ⟨(P.moved hL y hy).mpr (.inl (by_contra fun h ↦ h₂ ⟨hs, h⟩)),
    fun h ↦ ((P.moved hL x hx).mp h).elim hn (fun h ↦ h hc)⟩

private theorem covered (hL : ∀ x, (P.errors L x).Finite) {E : Set OmegaOne} {U V : Set ℕ}
    (h : Covers A E U) (hu : U ∩ P.labels ⊆ V) (hb : ⊥ ∈ E → P.labelsᶜ ⊆ V) :
    Covers L E V := by
  intro x hx
  obtain ⟨g, hg, hf⟩ := h x hx
  by_cases he : x = ⊥
  · subst x
    have he : g = ⊥ := by
      cases g with
      | bot => rfl
      | coe y => exact ((WithBot.coe_lt_coe.mp hg).not_ge bot_le).elim
    subst g
    refine ⟨⊥, hg, ((hL ⊥).union hf).subset fun n hn ↦ ?_⟩
    by_cases he : n ∈ P.errors L ⊥
    · exact .inl he
    have hc : n ∈ P.labels := by_contra fun h ↦ hn.2 (hb hx h)
    exact .inr ⟨⟨((P.moved hL _ he).mp hn.1.1).resolve_right (not_not.mpr hc), by simp⟩,
      fun h ↦ hn.2 (hu ⟨h, hc⟩)⟩
  obtain ⟨y, hy, hs⟩ : ∃ y : OmegaOne, y < x ∧ lowA A g ⊆ A y := by
    cases g with
    | bot => exact ⟨⊥, bot_lt_iff_ne_bot.mpr he, by simp⟩
    | coe y => exact ⟨y, WithBot.coe_lt_coe.mp hg, Subset.rfl⟩
  refine ⟨y, WithBot.coe_lt_coe.mpr hy, (((hL x).union (hL y)).union hf).subset fun n hn ↦ ?_⟩
  by_cases he : n ∈ P.errors L x ∪ P.errors L y
  · exact .inl he
  obtain ⟨h₁, h₂⟩ := not_or.mp he
  have hu' := mt (P.moved hL y h₂).mpr hn.1.2
  have hc : n ∈ P.labels := by_contra fun hh ↦ hu' (.inr hh)
  exact .inr ⟨⟨((P.moved hL x h₁).mp hn.1.1).resolve_right (not_not.mpr hc),
    fun h ↦ hu' (.inl (hs h))⟩, fun h ↦ hn.2 (hu ⟨h, hc⟩)⟩

private theorem separates (hL : ∀ x, (P.errors L x).Finite) (h : Separates A) : Separates L := by
  intro E F he hf
  obtain ⟨U, hu, hv⟩ := h E F he hf
  by_cases h0 : ⊥ ∈ E
  · have hn : ⊥ ∉ F := by
      obtain ⟨g, hg, h⟩ := he _ h0
      exact fun h' ↦ lt_irrefl _ (h _ h' hg)
    exact ⟨U ∪ P.labelsᶜ, P.covered hL hu (fun _ h ↦ .inl h.1) (fun _ ↦ subset_union_right),
      P.covered hL hv (fun _ h hh ↦ hh.elim h.1 fun hn ↦ hn h.2) (fun h ↦ (hn h).elim)⟩
  exact ⟨U ∩ P.labels, P.covered hL hu Subset.rfl (fun h ↦ (h0 h).elim),
    P.covered hL hv (fun _ h hh ↦ h.1 hh.1) (fun _ _ h hh ↦ h hh.2)⟩

end Walks

/-- The growth model realizes the exact predecessor rule, separation and a
maximal trace on a single strictly increasing tower. -/
theorem blockTower (H : Forcing.Dow.Walk.Hypothesis) : BlockTower := by
  obtain ⟨T, -, h, hs, hr⟩ := H.1
  obtain ⟨P⟩ := Read.walks hr
  obtain ⟨L, hL, hprev⟩ := P.corrected
  have ht := Read.increasing h
  exact ⟨L, P.increasing hL ht, P.separates hL (Read.separates hs ht),
    ⟨_, P.maximal_corrected hL⟩, hprev⟩

end TopologyByExample.OpenProblems.Resolved.MaximalTraces
