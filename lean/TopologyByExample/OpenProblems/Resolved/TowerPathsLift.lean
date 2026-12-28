/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TowerPathsDecode

/-!
# From separated lists of intervals to complete normality

Cut off the first level separately. Above it, disjointness of the two
families of intervals follows from their endpoints. Use the club of
common accumulation points in the unbounded case.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.MaximalTraces

open Set Forcing Forcing.Dow.IntervalOrder Forcing.UniverseCode


namespace Read

open GammaNSpace Cardinal

variable {A : OmegaOne → Set ℕ} {E F : Set OmegaOne} {T : ZFSet.{0}}

private def pieces (E F : Set OmegaOne) : Set (OmegaOne × OmegaOne) :=
  {i | i.2 ∈ E ∧ i.1 < i.2 ∧ Disjoint (Ioc i.1 i.2) F}

private theorem piece (h : Avoids E F) {a : OmegaOne} (ha : a ∈ E) (hne : a ≠ ⊥) :
    ∃ x, (x, a) ∈ pieces E F := by
  obtain ⟨g, hg, h⟩ := h a ha
  cases g with
  | bot => exact ⟨⊥, ha, bot_lt_iff_ne_bot.mpr hne, disjoint_left.mpr fun b hb hb' ↦
      (h b hb' (WithBot.bot_lt_coe _)).not_ge hb.2⟩
  | coe x => exact ⟨x, ha, WithBot.coe_lt_coe.mp hg, disjoint_left.mpr fun b hb hb' ↦
      (h b hb' (WithBot.coe_lt_coe.mpr hb.1)).not_ge hb.2⟩

private theorem opposite (h : OrdinalCombinatorics.IsIncreasingOmega1Tower A)
    (i) (hi : i ∈ pieces E F) (j) (hj : j ∈ pieces F E) :
    ((A i.2 \ A i.1) ∩ (A j.2 \ A j.1)).Finite := by
  rcases le_total i.2 j.2 with hl | hl
  · have le : i.2 ≤ j.1 := le_of_not_gt fun hu ↦ disjoint_left.mp hj.2.2 ⟨hu, hl⟩ hi.1
    exact (tower_almostSubset_le h le).subset fun _ hn ↦ ⟨hn.1.1, hn.2.2⟩
  have le : j.2 ≤ i.1 := le_of_not_gt fun hu ↦ disjoint_left.mp hi.2.2 ⟨hu, hl⟩ hj.1
  exact (tower_almostSubset_le h le).subset fun _ hn ↦ ⟨hn.2.1, hn.1.2⟩

private theorem cover (h : OrdinalCombinatorics.IsIncreasingOmega1Tower A)
    (he : Avoids E F) {U V : Set ℕ}
    (hu : ∀ i ∈ pieces E F, ((A i.2 \ A i.1) \ U).Finite)
    (hb : ⊥ ∈ E → A ⊥ ⊆ V) (hv : U \ A ⊥ ⊆ V) : Covers A E V := by
  intro a ha
  by_cases heq : a = ⊥
  · subst a
    exact ⟨⊥, WithBot.bot_lt_coe _, (finite_empty.subset fun _ hn ↦
      (hn.2 (hb ha hn.1.1)).elim)⟩
  obtain ⟨x, hx⟩ := piece he ha heq
  refine ⟨x, WithBot.coe_lt_coe.mpr hx.2.1,
    ((hu _ hx).union (tower_almostSubset_le h (show ⊥ ≤ x from bot_le))).subset ?_⟩
  intro n hn
  by_cases hnu : n ∈ U
  · exact .inr ⟨by_contra fun hn' ↦ hn.2 (hv ⟨hnu, hn'⟩), hn.1.2⟩
  exact .inl ⟨hn.1, hnu⟩

private theorem on_club (h : Split Set.univ ZFSet.omega O T)
    (ht : OrdinalCombinatorics.IsIncreasingOmega1Tower (levels T))
    (he : Avoids E F) (hf : Avoids F E) {C : Set OmegaOne} (hc : IsClub C)
    (hx : ∀ i ∈ pieces E F, Disjoint (Ioc i.1 i.2) C)
    (hy : ∀ i ∈ pieces F E, Disjoint (Ioc i.1 i.2) C) :
    ∃ U, Covers (levels T) E U ∧ Covers (levels T) F Uᶜ := by
  obtain ⟨U, hu, hv⟩ := split h hc (X := pieces E F) (Y := pieces F E)
    (fun i hi ↦ ⟨hi.2.1, hx i hi⟩)
    (fun i hi ↦ ⟨hi.2.1, hy i hi⟩) (opposite ht)
  by_cases h0 : ⊥ ∈ E
  · have hn : ⊥ ∉ F := by
      obtain ⟨g, hg, h⟩ := he _ h0
      exact fun h' ↦ (lt_irrefl _ (h _ h' hg))
    refine ⟨U ∪ levels T ⊥, cover ht he hu (fun _ ↦ subset_union_right)
      (fun _ hn ↦ .inl hn.1), cover ht hf hv (fun h ↦ (hn h).elim) ?_⟩
    exact fun _ hn he ↦ he.elim hn.1 hn.2
  exact ⟨U \ levels T ⊥, cover ht he hu (fun h ↦ (h0 h).elim) Subset.rfl,
    cover ht hf hv (fun _ _ hn he ↦ he.2 hn) (fun _ hn he ↦ hn.1 he.1)⟩

private theorem bounded (h : Split Set.univ ZFSet.omega O T)
    (ht : OrdinalCombinatorics.IsIncreasingOmega1Tower (levels T))
    (he : Avoids E F) (hf : Avoids F E) (hb : BddAbove E) :
    ∃ U, Covers (levels T) E U ∧ Covers (levels T) F Uᶜ := by
  obtain ⟨b, hb⟩ := hb
  have he' : Avoids E (F ∩ Iic b) := by
    intro a ha
    obtain ⟨g, hg, h⟩ := he a ha
    exact ⟨g, hg, fun x hx ↦ h x hx.1⟩
  have hf' : Avoids (F ∩ Iic b) E := fun a ha ↦ hf a ha.1
  obtain ⟨U, hu, hv⟩ := on_club h ht he' hf' (isClub_Ioi b)
    (fun _ hi ↦ disjoint_left.mpr fun _ hx hy ↦ hy.not_ge (hx.2.trans (hb hi.1)))
    (fun _ hi ↦ disjoint_left.mpr fun _ hx hy ↦ hy.not_ge (hx.2.trans hi.1.2))
  refine ⟨U ∩ levels T b, ?_, ?_⟩
  · intro a ha
    obtain ⟨g, hg, h⟩ := hu _ ha
    refine ⟨g, hg, (h.union (tower_almostSubset_le ht (hb ha))).subset fun n hn ↦ ?_⟩
    by_cases hnu : n ∈ U
    · exact .inr ⟨hn.1.1, fun hn' ↦ hn.2 ⟨hnu, hn'⟩⟩
    exact .inl ⟨hn.1, hnu⟩
  intro a ha
  rcases le_or_gt a b with hl | hl
  · obtain ⟨g, hg, h⟩ := hv a ⟨ha, hl⟩
    exact ⟨g, hg, h.subset fun n hn ↦ ⟨hn.1, fun hnu ↦ hn.2 fun h' ↦ hnu h'.1⟩⟩
  exact ⟨b, WithBot.coe_lt_coe.mpr hl, finite_empty.subset fun _ hn ↦
    (hn.2 fun h' ↦ hn.1.2 h'.2).elim⟩

private theorem club {S : Set OmegaOne} (hs : ¬ BddAbove S) : IsClub (closure S) := by
  refine ⟨fun _ h hn _ _ ha ↦ isClosed_closure.closure_subset
    (closure_mono h (ha.mem_closure hn)), fun a ↦ ?_⟩
  by_contra h
  exact hs ⟨a, fun b hb ↦ le_of_not_ge fun he ↦ h ⟨b, subset_closure hb, he⟩⟩

/-- The separation assertion needed for the tower compactification. -/
theorem separates (h : Split Set.univ ZFSet.omega O T)
    (ht : OrdinalCombinatorics.IsIncreasingOmega1Tower (levels T)) : Separates (levels T) := by
  intro E F he hf
  by_cases hE : BddAbove E
  · exact bounded h ht he hf hE
  by_cases hF : BddAbove F
  · obtain ⟨U, hu, hv⟩ := bounded h ht hf he hF
    exact ⟨Uᶜ, hv, by simpa using hu⟩
  have hcof : Order.cof OmegaOne ≠ ℵ₀ := by
    change Order.cof (Ordinal.omega 1).ToType ≠ ℵ₀
    rw [Ordinal.cof_toType, Cardinal.cof_omega_one]
    exact aleph0_lt_aleph_one.ne'
  refine on_club h ht he hf (IsClub.inter hcof (club hE) (club hF)) ?_ ?_
  · intro i hi
    refine disjoint_left.mpr fun a ha hcl ↦ ?_
    obtain ⟨b, hb, hb'⟩ := mem_closure_iff.mp hcl.2 _ SuccOrder.isOpen_Ioc ha
    exact disjoint_left.mp hi.2.2 hb hb'
  intro i hi
  refine disjoint_left.mpr fun a ha hcl ↦ ?_
  obtain ⟨b, hb, hb'⟩ := mem_closure_iff.mp hcl.1 _ SuccOrder.isOpen_Ioc ha
  exact disjoint_left.mp hi.2.2 hb hb'

end Read

end TopologyByExample.OpenProblems.Resolved.MaximalTraces
