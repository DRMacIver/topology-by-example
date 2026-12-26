/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.Diamond
import TopologyByExample.OpenProblems.Resolved.LadderSystem
import TopologyByExample.OpenProblems.Resolved.LongTrees

/-!
# Coherent countable-to-one functions

Let `L` be a well-ordered set whose proper initial segments have at most `ℵ₁` elements. There are
functions `a β` from the initial segments below `β` to the countable ordinals, with countable sets
`{ξ < β | a β ξ ≤ ν}`, such that for `α < β` and all large `ν` the set for `α` is the part of the
set for `β` below `α`. Functions with stronger properties are due to S. Todorčević.
This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CoherentCountable

/-- The set of countable ordinals. -/
local notation "Ω₁" => OrdinalCombinatorics.OmegaOne

variable {L : Type} [LinearOrder L] [WellFoundedLT L]

/-- The value `m = n β ξ` is the element of `[ξ, β)` at which the injection `e β` is least, and
`a β` is defined from `a m` and `e β`. -/
private structure System (e : L → L → Ω₁) (n : L → L → L) (a : L → L → Ω₁) : Prop where
  inj : ∀ β, InjOn (e β) (Iio β)
  le : ∀ β, ∀ ξ < β, ξ ≤ n β ξ
  lt : ∀ β, ∀ ξ < β, n β ξ < β
  min : ∀ β, ∀ ξ < β, ∀ γ, ξ ≤ γ → γ < β → e β (n β ξ) ≤ e β γ
  eq : ∀ β, ∀ ξ < β, a β ξ = if n β ξ = ξ then e β ξ else max (a (n β ξ) ξ) (e β (n β ξ))

private theorem exists_system (hL : ∀ β : L, #(Iio β) ≤ aleph 1) :
    ∃ (e : L → L → Ω₁) (n : L → L → L) (a : L → L → Ω₁), System e n a := by
  classical
  have h1 : #Ω₁ = aleph 1 := by
    change #(RudinDowker.Index 0) = _
    rw [RudinDowker.cardinal_index, Nat.cast_zero, zero_add]
  have h2 (β : L) : ∃ e : L → Ω₁, InjOn e (Iio β) := by
    obtain ⟨⟨i, hi⟩⟩ : #(Iio β) ≤ #Ω₁ := (hL β).trans h1.ge
    refine ⟨fun ξ ↦ if h : ξ < β then i ⟨ξ, h⟩ else Classical.arbitrary _, fun x hx y hy h ↦ ?_⟩
    dsimp only at h
    rw [dite_eq_left (mem_Iio.1 hx), dite_eq_left (mem_Iio.1 hy)] at h
    exact congrArg Subtype.val (hi h)
  choose e he using h2
  have h3 (β ξ : L) : ∃ m, ξ < β → ξ ≤ m ∧ m < β ∧ ∀ γ, ξ ≤ γ → γ < β → e β m ≤ e β γ := by
    by_cases h : ξ < β
    · obtain ⟨m, hm, hmin⟩ := (InvImage.wf (e β) (wellFounded_lt (α := Ω₁))).has_min (Ico ξ β)
        ⟨ξ, le_rfl, h⟩
      exact ⟨m, fun _ ↦ ⟨hm.1, hm.2, fun γ h4 h5 ↦ not_lt.1 (hmin γ ⟨h4, h5⟩)⟩⟩
    · exact ⟨ξ, fun h' ↦ (h h').elim⟩
  choose n hn using h3
  obtain ⟨a, ha⟩ := LadderSystem.exists_rec (D := L → Ω₁)
    (fun f β g ↦ ∀ ξ < β, g ξ = if n β ξ = ξ then e β ξ else max (f (n β ξ) ξ) (e β (n β ξ)))
    (fun f f' β g h hg ξ hξ ↦ by rw [hg ξ hξ, h _ (hn β ξ hξ).2.1])
    (fun f β _ ↦ ⟨_, fun _ _ ↦ rfl⟩)
  exact ⟨e, n, a, he, fun β ξ h ↦ (hn β ξ h).1, fun β ξ h ↦ (hn β ξ h).2.1,
    fun β ξ h ↦ (hn β ξ h).2.2, ha⟩

variable {e : L → L → Ω₁} {n : L → L → L} {a : L → L → Ω₁}

private theorem countable_small (h : System e n a) (β : L) :
    ∀ ν, {ξ | ξ < β ∧ a β ξ ≤ ν}.Countable := by
  induction β using WellFoundedLT.induction with
  | ind β ih =>
    intro ν
    have h1 : {γ | γ < β ∧ e β γ ≤ ν}.Countable :=
      MapsTo.countable_of_injOn (f := e β) (t := Iic ν) (fun γ hγ ↦ mem_Iic.2 hγ.2)
        ((h.inj β).mono fun γ hγ ↦ hγ.1) (LongTrees.countable_Iic ν)
    refine (h1.biUnion (t := fun γ hγ ↦ insert γ {ξ | ξ < γ ∧ a γ ξ ≤ ν})
      fun γ hγ ↦ (ih γ hγ.1 ν).insert γ).mono ?_
    rintro ξ ⟨hξ, h2⟩
    rw [h.eq β ξ hξ] at h2
    split_ifs at h2 with h3
    · exact mem_iUnion₂.2 ⟨ξ, ⟨hξ, h2⟩, Or.inl rfl⟩
    · exact mem_iUnion₂.2 ⟨n β ξ, ⟨h.lt β ξ hξ, (le_max_right _ _).trans h2⟩,
        Or.inr ⟨(h.le β ξ hξ).lt_of_ne (Ne.symm h3), (le_max_left _ _).trans h2⟩⟩

omit [WellFoundedLT L] in
private theorem n_n (h : System e n a) {β ξ : L} (hξ : ξ < β) : n β (n β ξ) = n β ξ := by
  have h1 := h.lt β ξ hξ
  exact h.inj β (h.lt β _ h1) h1 ((h.min β _ h1 _ le_rfl h1).antisymm
    (h.min β ξ hξ _ ((h.le β ξ hξ).trans (h.le β _ h1)) (h.lt β _ h1)))

omit [WellFoundedLT L] in
private theorem n_le (h : System e n a) {β α ξ : L} (hα : α < β) (hn : n β α = α) (hξ : ξ ≤ α) :
    n β ξ ≤ α := by
  by_contra h1
  have h2 := h.lt β ξ (hξ.trans_lt hα)
  have h3 := h.min β α hα _ (not_le.1 h1).le h2
  rw [hn] at h3
  exact h1 (h.inj β h2 hα ((h.min β ξ (hξ.trans_lt hα) α hξ hα).antisymm h3)).le

/-- The set for `α` is the part of the set for `β` below `α`. -/
private def Coh (a : L → L → Ω₁) (α β : L) (ν : Ω₁) : Prop :=
  a β α ≤ ν ∧ ∀ ξ < α, (a β ξ ≤ ν ↔ a α ξ ≤ ν)

omit [WellFoundedLT L] in
private theorem Coh.trans {α γ β : L} {ν : Ω₁} (h : Coh a α γ ν) (h' : Coh a γ β ν) (hα : α < γ) :
    Coh a α β ν :=
  ⟨(h'.2 α hα).2 h.1, fun ξ hξ ↦ (h'.2 ξ (hξ.trans hα)).trans (h.2 ξ hξ)⟩

private theorem exists_coh (h : System e n a) (β : L) :
    ∀ α < β, ∃ d, ∀ ν, d ≤ ν → Coh a α β ν := by
  classical
  induction β using WellFoundedLT.induction with
  | ind β ih =>
    -- first the elements which are values of `n`
    have key (α : L) (hα : α < β) (hn : n β α = α) : ∃ d, ∀ ν, d ≤ ν → Coh a α β ν := by
      let C : Set L := {γ | γ < α ∧ n β γ = γ}
      have hCe : ∀ γ ∈ C, e β γ ≤ e β α := fun γ hγ ↦ by
        have h1 := h.min β γ (hγ.1.trans hα) α hγ.1.le hα
        rwa [hγ.2] at h1
      have hC : C.Countable :=
        MapsTo.countable_of_injOn (f := e β) (t := Iic (e β α)) (fun γ hγ ↦ mem_Iic.2 (hCe γ hγ))
          ((h.inj β).mono fun γ hγ ↦ hγ.1.trans hα) (LongTrees.countable_Iic _)
      choose d hd using fun γ : C ↦ ih α hα γ.val γ.property.1
      have := hC.to_subtype
      obtain ⟨δ, hδ⟩ := OrdinalCombinatorics.exists_bound_of_countable
        ((countable_range d).insert (e β α))
      refine ⟨δ, fun ν hν ↦ ⟨?_, fun ξ hξ ↦ ?_⟩⟩
      · rw [h.eq β α hα, ite_eq_left hn]
        exact (mem_Iio.1 (hδ (Or.inl rfl))).le.trans hν
      · have h0 : e β α ≤ ν := (mem_Iio.1 (hδ (Or.inl rfl))).le.trans hν
        have hξβ := hξ.trans hα
        rw [h.eq β ξ hξβ]
        rcases (n_le h hα hn hξ.le).eq_or_lt with h1 | h1
        · rw [h1, ite_eq_right hξ.ne', max_le_iff]
          exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, h0⟩⟩
        · have h2 : n β ξ ∈ C := ⟨h1, n_n h hξβ⟩
          have h3 : Coh a (n β ξ) α ν := hd ⟨_, h2⟩ ν
            ((mem_Iio.1 (hδ (Or.inr (mem_range_self _)))).le.trans hν)
          have h4 : e β (n β ξ) ≤ ν := (hCe _ h2).trans h0
          split_ifs with h5
          · rw [h5] at h3 h4
            exact ⟨fun _ ↦ h3.1, fun _ ↦ h4⟩
          · rw [h3.2 ξ ((h.le β ξ hξβ).lt_of_ne (Ne.symm h5)), max_le_iff]
            exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, h4⟩⟩
    intro α hα
    obtain ⟨d, hd⟩ := key (n β α) (h.lt β α hα) (n_n h hα)
    rcases (h.le β α hα).eq_or_lt with h1 | h1
    · rw [← h1] at hd
      exact ⟨d, hd⟩
    · obtain ⟨d', hd'⟩ := ih _ (h.lt β α hα) α h1
      exact ⟨max d d', fun ν hν ↦ (hd' ν ((le_max_right _ _).trans hν)).trans
        (hd ν ((le_max_left _ _).trans hν)) h1⟩

/-- There are coherent functions with countable small parts. -/
theorem exists_coherent (hL : ∀ β : L, #(Iio β) ≤ aleph 1) : ∃ a : L → L → Ω₁,
    (∀ β ν, {ξ | ξ < β ∧ a β ξ ≤ ν}.Countable) ∧
    ∀ β, ∀ α < β, ∃ d, ∀ ν, d ≤ ν → a β α ≤ ν ∧ ∀ ξ < α, (a β ξ ≤ ν ↔ a α ξ ≤ ν) := by
  obtain ⟨e, n, a, h⟩ := exists_system hL
  exact ⟨a, countable_small h, exists_coh h⟩

end TopologyByExample.OpenProblems.Resolved.CoherentCountable
