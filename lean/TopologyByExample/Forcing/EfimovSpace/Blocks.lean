/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovTree.StagedStationary

/-!
# Splitting families of finite sets of places

A family of sets is thick if every set meeting all of its members is thick. Its minimum levels
are then unbounded. Splitting whole members on each side allows thickness to be propagated
simultaneously for all these sets, using the ordinary propagation theorem.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.EfimovSpace

open OrdinalCombinatorics SplittingCompacta SplittingCompacta.System EfimovTree

/-! ### Almost all countable ordinals -/

theorem not_isStat_empty : ¬ IsStat ∅ := fun h ↦ h.exists_mem.elim fun _ h ↦ h

/-- The filter of the sets whose complement is not stationary. -/
@[expose] def clubs : Filter OmegaOne where
  sets := {B | ¬ IsStat Bᶜ}
  univ_sets := by
    rw [mem_ofPred_eq, compl_univ]
    exact not_isStat_empty
  sets_of_superset h hB h' := h (h'.mono (compl_subset_compl.mpr hB))
  inter_sets {B C} hB hC h := hC ((h.diff hB).mono fun _ hu ↦
    fun hC ↦ hu.1 ⟨not_not.mp hu.2, hC⟩)

theorem eventually_clubs {P : OmegaOne → Prop} : (∀ᶠ u in clubs, P u) ↔ ¬ IsStat {u | ¬ P u} :=
  Iff.rfl

theorem not_eventually_clubs {P : OmegaOne → Prop} :
    ¬ (∀ᶠ u in clubs, P u) ↔ IsStat {u | ¬ P u} := not_not

theorem _root_.TopologyByExample.EfimovTree.IsStat.exists_of_eventually {A : Set OmegaOne}
    {P : OmegaOne → Prop} (hA : IsStat A) (h : ∀ᶠ u in clubs, P u) : ∃ u ∈ A, P u :=
  let ⟨u, hu, h⟩ := (hA.diff h).exists_mem
  ⟨u, hu, not_not.mp h⟩

/-- Diagonal intersections. -/
theorem eventually_diagonal {P : OmegaOne → OmegaOne → Prop} (h : ∀ w, ∀ᶠ u in clubs, P w u) :
    ∀ᶠ u in clubs, ∀ w < u, P w u := by
  refine eventually_clubs.mpr fun hs ↦ ?_
  obtain ⟨w, hw⟩ := IsStat.exists_of_diagonal (N := fun w ↦ {u | ¬ P w u}) (hs.mono fun u hu ↦ by
    simpa only [mem_ofPred_eq, not_forall, exists_prop] using hu)
  exact h w hw

theorem eventually_gt (b : OmegaOne) : ∀ᶠ u in clubs, b < u := eventually_clubs.mpr fun h ↦
  let ⟨_, hu, h⟩ := h.exists_gt b
  hu h

theorem eventually_notMem {A : Set OmegaOne} (hA : A.Countable) : ∀ᶠ u in clubs, u ∉ A :=
  let ⟨b, hb⟩ := exists_forall_lt hA
  (eventually_gt b).mono fun _ hu h ↦ (hb _ h).not_gt hu

instance : clubs.NeBot := ⟨fun h ↦ (empty_mem_iff_bot.mpr h) (by
  rw [compl_empty]
  exact isStat_univ)⟩

variable {S : System} {stage : OmegaOne → Branch → Ordinal.{0}} {A T Δ : Set OmegaOne}
  {x : OmegaOne → Branch} {D l : OmegaOne → OmegaOne} {γ δ : OmegaOne}

/-! ### Thick sets of places -/

/-- The set `H` of places is not covered by the places which finitely many nodes of `z` of length
less than `c` put on the wrong side. -/
@[expose] def Thick (S : System) (H : Set OmegaOne) (z : Branch) (c : OmegaOne) : Prop :=
  S.IsLimitAt (flip z '' H) z c

section Thick

variable {H H' : Set OmegaOne} {z : Branch} {c e : OmegaOne}

theorem Thick.mono (h : Thick S H z c) (hH : H ⊆ H') : Thick S H' z c :=
  IsLimitAt.mono h (image_mono hH)

private theorem not_agreeBelow_flip (hH : ∀ d ∈ H, d < e) :
    ∀ w ∈ flip z '' H, ¬ AgreeBelow z w e := by
  rintro _ ⟨d, hd, rfl⟩
  exact not_agreeBelow_iff.mpr ⟨d, hH d hd, isDiff_flip z d⟩

theorem thick_of_cofinal (hH : ∀ d ∈ H, d < e) (h : ∀ ξ < e, ∃ d ∈ H, ξ < d)
    (hne : (Iio e).Nonempty) : Thick S H z e :=
  isLimitAt_flip hH h hne (fun _ h₁ h₂ ↦ (h₁.not_gt h₂).elim) le_rfl

/-- A thick set remains thick beyond the nodes which split it. -/
theorem Thick.propagate (h : Thick S H z e) (hH : ∀ d ∈ H, d < e)
    (hg : ∀ b, e ≤ b → b < c → GoodOn S H z b) (hc : e ≤ c) : Thick S H z c := by
  refine isLimitAt_of_good h (not_agreeBelow_flip hH) le_rfl (fun b h₁ h₂ ↦ ?_) hc
  have := hg b h₁ h₂
  unfold GoodOn at this
  rwa [GoodAt, levels_flip hH]

theorem Thick.infinite (h : Thick S H z c) (hH : ∀ d ∈ H, d < e) (hc : e ≤ c) :
    (S.level z c '' H).Infinite := by
  rw [← levels_flip hH]
  exact IsLimitAt.infinite_levels h (not_agreeBelow_flip hH) hc

/-- For a thick set and a neighbourhood of `z` given by nodes of smaller length, all branches which
leave `z` at some place of the set belong to the neighbourhood. -/
theorem Thick.exists_hood (h : Thick S H z c) (F : Finset OmegaOne) (hF : ∀ b ∈ F, b < c) :
    ∃ d ∈ H, ∀ y : Branch, IsDiff z y d → y ∈ hood S z F := by
  obtain ⟨_, ⟨d, hd, rfl⟩, -, h⟩ := h F hF
  exact ⟨d, hd, fun y hy b hb ↦ (side_congr_of_isDiff hy (isDiff_flip _ d)).trans (h b hb)⟩

end Thick

/-! ### Simultaneous splitting -/

/-- The minimum levels of the members of `J` are unbounded. -/
@[expose] def High (S : System) (J : Set (Set OmegaOne)) (z : Branch) (c : OmegaOne) : Prop :=
  ∀ k : ℕ, ∃ L ∈ J, ∀ q ∈ L, k < S.level z c q

/-- On either side there are whole members of `J` with all their levels arbitrarily high,
whenever the minimum levels are unbounded. -/
@[expose] def SplitsFamily (S : System) (J : Set (Set OmegaOne)) (z : Branch)
    (c : OmegaOne) : Prop :=
  High S J z c → ∀ i : Bool, ∀ k : ℕ, ∃ L ∈ J, ∀ q ∈ L,
    k < S.level z c q ∧ S.real c z (S.level z c q) = i

/-- Every set of places below `e` which meets each member of `J` is thick at `c`. -/
@[expose] def ThickFamily (S : System) (J : Set (Set OmegaOne)) (z : Branch)
    (e c : OmegaOne) : Prop :=
  ∀ H ⊆ Iio e, (∀ L ∈ J, ∃ q ∈ L, q ∈ H) → Thick S H z c

variable {J J' : Set (Set OmegaOne)} {H : Set OmegaOne} {z : Branch} {c e : OmegaOne}

theorem ThickFamily.mono (h : ThickFamily S J z e c) (hJ : J ⊆ J') :
    ThickFamily S J' z e c := fun H hH hhit ↦ h H hH fun L hL ↦ hhit L (hJ hL)

theorem ThickFamily.high (h : ThickFamily S J z e c) (hb : ∀ L ∈ J, L ⊆ Iio e)
    (he : e ≤ c) : High S J z c := by
  intro k
  by_contra! hno
  let H := {q | q < e ∧ S.level z c q ≤ k}
  have hh : H ⊆ Iio e := fun _ hq ↦ hq.1
  have ht := h H hh fun L hL ↦ by
    obtain ⟨q, hq, h⟩ := hno L hL
    exact ⟨q, hq, hb L hL hq, h⟩
  obtain ⟨_, ⟨q, hq, rfl⟩, hlt⟩ := (ht.infinite (fun _ h ↦ hh h) he).exists_gt k
  exact hq.2.not_gt hlt

theorem SplitsFamily.goodOn (h : SplitsFamily S J z c) (hh : High S J z c)
    (hH : ∀ L ∈ J, ∃ q ∈ L, q ∈ H) : GoodOn S H z c := by
  intro _ i hfin
  obtain ⟨k, hk⟩ := hfin.bddAbove
  obtain ⟨L, hL, h⟩ := h hh i k
  obtain ⟨q, hq, hqH⟩ := hH L hL
  exact (hk ⟨⟨q, hqH, rfl⟩, (h q hq).2⟩).not_gt (h q hq).1

/-- Propagation for the family is ordinary propagation for all the sets meeting its members.
The induction supplies unbounded minimum levels at every intermediate node. -/
theorem ThickFamily.propagate (h : ThickFamily S J z e e) (hb : ∀ L ∈ J, L ⊆ Iio e)
    (hg : ∀ b, e ≤ b → b < c → SplitsFamily S J z b) (he : e ≤ c) :
    ThickFamily S J z e c := by
  induction c using WellFoundedLT.induction with
  | ind c ih =>
    intro H hH hh
    refine (h H hH hh).propagate (fun _ h ↦ hH h) (fun b heb hbc ↦ ?_) he
    have ht := ih b hbc (fun a hea hab ↦ hg a hea (hab.trans hbc)) heb
    exact (hg b heb hbc).goodOn (ht.high hb heb) hh

theorem thickFamily_of_cofinal (h : ∀ ξ < e, ∃ L ∈ J, ∀ q ∈ L, ξ < q) (hne : (Iio e).Nonempty) :
    ThickFamily S J z e e := by
  intro H hb hh
  refine thick_of_cofinal (fun _ h ↦ hb h) (fun ξ hξ ↦ ?_) hne
  obtain ⟨L, hL, hl⟩ := h ξ hξ
  obtain ⟨q, hq, hqH⟩ := hh L hL
  exact ⟨q, hqH, hl q hq⟩

end TopologyByExample.EfimovSpace

