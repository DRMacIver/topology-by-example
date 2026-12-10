/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Data.Set.Card
public import Mathlib.Order.WellFounded
public import Mathlib.Order.WellFoundedSet

/-!
# Walks along a ladder system and the number of steps `ρ₁`

For a well-ordered type `I` and a *ladder system* `C` (each `C β` is a subset of `Iio β` meeting
every `[α, β)` and with only finitely many points below each `α < β`), the walk from `β` down to
`α < β` steps to `next C α β`, the least point of `C β` that is at least `α`. The characteristic
`rho s C α β` is the maximum, over the steps of this walk, of the number of points of the current
`C`-set below `α`, counted strictly (`s = true`, Todorčević's `ρ₁`) or including `α` itself
(`s = false`).

Main results:
* `rho_of_lt`: the walk recurrence;
* `finite_rho_le`: `ρ(·, α)` is finite-to-one;
* `finite_rho_ne`: coherence, `ρ(·, α)` and `ρ(·, β)` differ at only finitely many points below
  `α ≤ β`.

These are standard facts about Todorčević's walks on countable ordinals; the proofs here are the
agents' own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.Walks

variable {I : Type*} [LinearOrder I] [WellFoundedLT I]

/-- A ladder system on a well order: `C β ⊆ Iio β`, every `α < β` has a point of `C β` above or
equal to it, and only finitely many points of `C β` lie below any `α < β`. -/
structure IsLadder (C : I → Set I) : Prop where
  /-- Every ladder point lies below its index. -/
  subset : ∀ β, C β ⊆ Iio β
  /-- The ladder reaches every point below its index. -/
  exists_ge : ∀ α β, α < β → ∃ γ ∈ C β, α ≤ γ
  /-- Only finitely many ladder points lie below a point below the index. -/
  finite_lt : ∀ α β, α < β → (C β ∩ Iio α).Finite

/-- The number of points of `C β` below `α`, strictly (`s = true`) or including `α`
(`s = false`). -/
noncomputable def cnt (s : Bool) (C : I → Set I) (β α : I) : ℕ :=
  if s then (C β ∩ Iio α).ncard else (C β ∩ Iic α).ncard

open Classical in
/-- The first step of the walk from `β` to `α`: the least point of `C β` that is at least `α`
(or `α` itself if there is none). -/
noncomputable def next (C : I → Set I) (α β : I) : I :=
  if h : {γ | γ ∈ C β ∧ α ≤ γ}.Nonempty then wellFounded_lt.min _ h else α

variable {C : I → Set I}

theorem next_spec (hC : IsLadder C) {α β : I} (h : α < β) :
    next C α β ∈ C β ∧ α ≤ next C α β := by
  have hne : {γ | γ ∈ C β ∧ α ≤ γ}.Nonempty := hC.exists_ge α β h
  rw [next, dite_eq_left hne]
  exact wellFounded_lt.min_mem _ hne

theorem next_mem (hC : IsLadder C) {α β : I} (h : α < β) : next C α β ∈ C β :=
  (next_spec hC h).1

theorem le_next (hC : IsLadder C) {α β : I} (h : α < β) : α ≤ next C α β :=
  (next_spec hC h).2

theorem next_lt (hC : IsLadder C) {α β : I} (h : α < β) : next C α β < β :=
  hC.subset β (next_mem hC h)

theorem next_le (hC : IsLadder C) {α β γ : I} (h : α < β) (hγ : γ ∈ C β) (hαγ : α ≤ γ) :
    next C α β ≤ γ := by
  have hne : {γ | γ ∈ C β ∧ α ≤ γ}.Nonempty := hC.exists_ge α β h
  rw [next, dite_eq_left hne]
  exact not_lt.1 (wellFounded_lt.not_lt_min _ (show γ ∈ {γ | γ ∈ C β ∧ α ≤ γ} from ⟨hγ, hαγ⟩))

/-- `next` is characterised as the least point of `C β` above or equal to `α`. -/
theorem next_eq (hC : IsLadder C) {α β γ : I} (h : α < β) (hγ : γ ∈ C β) (hαγ : α ≤ γ)
    (hmin : ∀ δ ∈ C β, α ≤ δ → γ ≤ δ) : next C α β = γ :=
  le_antisymm (next_le hC h hγ hαγ) (hmin _ (next_mem hC h) (le_next hC h))

/-- The step function of the walk recursion. -/
noncomputable def rhoStep (s : Bool) (C : I → Set I) (α β : I) (IH : ∀ γ, γ < β → ℕ) : ℕ :=
  if h : α < β ∧ next C α β < β then max (cnt s C β α) (IH _ h.2) else 0

/-- The walk characteristic: `ρ(α, β) = max (cnt β α) (ρ(α, next α β))` for `α < β`, and `0`
otherwise. -/
noncomputable def rho (s : Bool) (C : I → Set I) (α : I) : I → ℕ :=
  wellFounded_lt.fix (rhoStep s C α)

theorem rho_eq (s : Bool) (C : I → Set I) (α β : I) :
    rho s C α β = rhoStep s C α β (fun γ _ ↦ rho s C α γ) :=
  wellFounded_lt.fix_eq _ _

theorem rho_self (s : Bool) (C : I → Set I) (α : I) : rho s C α α = 0 := by
  rw [rho_eq, rhoStep, dite_eq_right (fun h ↦ lt_irrefl _ h.1)]

theorem rho_of_not_lt (s : Bool) (C : I → Set I) {α β : I} (h : ¬ α < β) : rho s C α β = 0 := by
  rw [rho_eq, rhoStep, dite_eq_right (fun h' ↦ h h'.1)]

/-- The walk recurrence. -/
theorem rho_of_lt (s : Bool) (hC : IsLadder C) {α β : I} (h : α < β) :
    rho s C α β = max (cnt s C β α) (rho s C α (next C α β)) := by
  rw [rho_eq, rhoStep, dite_eq_left ⟨h, next_lt hC h⟩]

theorem cnt_le_rho (s : Bool) (hC : IsLadder C) {α β : I} (h : α < β) :
    cnt s C β α ≤ rho s C α β := by
  rw [rho_of_lt s hC h]; exact le_max_left _ _

theorem rho_next_le (s : Bool) (hC : IsLadder C) {α β : I} (h : α < β) :
    rho s C α (next C α β) ≤ rho s C α β := by
  rw [rho_of_lt s hC h (β := β)]; exact le_max_right _ _

omit [WellFoundedLT I] in
theorem finite_le (hC : IsLadder C) {α β : I} (h : α < β) : (C β ∩ Iic α).Finite := by
  have : C β ∩ Iic α ⊆ insert α (C β ∩ Iio α) := by
    intro x ⟨hx, hxα⟩
    rcases hxα.lt_or_eq with hlt | rfl
    · exact Or.inr ⟨hx, hlt⟩
    · exact Or.inl rfl
  exact ((hC.finite_lt α β h).insert α).subset this

omit [WellFoundedLT I] in
/-- The strict count is at most the non-strict one. -/
theorem cnt_true_le (hC : IsLadder C) {α β : I} (h : α < β) (s : Bool) :
    cnt true C β α ≤ cnt s C β α := by
  cases s
  · exact ncard_le_ncard (inter_subset_inter_right _ Iio_subset_Iic_self) (finite_le hC h)
  · exact le_rfl

omit [WellFoundedLT I] in
/-- The count below `α` is at most the number of points of `C β` below `α`, plus one. -/
theorem cnt_le_succ (hC : IsLadder C) {α β : I} (h : α < β) (s : Bool) :
    cnt s C β α ≤ (C β ∩ Iio α).ncard + 1 := by
  cases s
  · simp only [cnt, Bool.false_eq_true, ite_false]
    have : C β ∩ Iic α ⊆ insert α (C β ∩ Iio α) := by
      intro x ⟨hx, hxα⟩
      rcases hxα.lt_or_eq with hlt | rfl
      · exact Or.inr ⟨hx, hlt⟩
      · exact Or.inl rfl
    exact (ncard_le_ncard this ((hC.finite_lt α β h).insert α)).trans (ncard_insert_le _ _)
  · simp [cnt]

omit [WellFoundedLT I] in
/-- If no point of `C β` lies in `[ξ, α)`, the counts below `ξ` and below `α` agree (strictly), and
the non-strict count below `ξ` is the strict one below `α` when `ξ ∉ C β`. -/
theorem cnt_eq_of_gap (s : Bool) {α β ξ : I} (hξα : ξ < α)
    (hgap : ∀ c ∈ C β, ξ ≤ c → α ≤ c) : cnt s C β ξ = (C β ∩ Iio α).ncard := by
  have h1 : C β ∩ Iio ξ = C β ∩ Iio α := by
    ext c; constructor
    · rintro ⟨hc, hcξ⟩; exact ⟨hc, hcξ.trans hξα⟩
    · rintro ⟨hc, hcα⟩
      refine ⟨hc, lt_of_not_ge fun hξc ↦ ?_⟩
      exact absurd (hgap c hc hξc) (not_le.2 hcα)
  have h2 : C β ∩ Iic ξ = C β ∩ Iio α := by
    ext c; constructor
    · rintro ⟨hc, hcξ⟩; exact ⟨hc, hcξ.trans_lt hξα⟩
    · rintro ⟨hc, hcα⟩
      refine ⟨hc, le_of_not_gt fun hξc ↦ ?_⟩
      exact absurd (hgap c hc hξc.le) (not_le.2 hcα)
  cases s
  · simp [cnt, h2]
  · simp [cnt, h1]

omit [WellFoundedLT I] in
/-- In a ladder, the points with at most `n` predecessors in the ladder form a finite set. -/
theorem finite_ncard_le (hC : IsLadder C) (β : I) (n : ℕ) :
    {c | c ∈ C β ∧ (C β ∩ Iio c).ncard ≤ n}.Finite := by
  set S := {c | c ∈ C β ∧ (C β ∩ Iio c).ncard ≤ n}
  have hmono : StrictMonoOn (fun c ↦ (C β ∩ Iio c).ncard) S := by
    intro a ha b hb hab
    have hfin : (C β ∩ Iio b).Finite := hC.finite_lt b β (hC.subset β hb.1)
    refine ncard_lt_ncard ?_ hfin
    refine ⟨inter_subset_inter_right _ (Iio_subset_Iio hab.le), fun h ↦ ?_⟩
    exact lt_irrefl a (h ⟨ha.1, hab⟩).2
  have hinj := hmono.injOn
  refine Set.Finite.of_finite_image (f := fun c ↦ (C β ∩ Iio c).ncard) ?_ hinj
  exact (Set.finite_Iic n).subset (by rintro _ ⟨c, hc, rfl⟩; exact hc.2)

/-- **Finite-to-one.** For each `n`, only finitely many `ξ < α` have `ρ(ξ, α) ≤ n`. -/
theorem finite_rho_le (s : Bool) (hC : IsLadder C) (α : I) (n : ℕ) :
    {ξ | ξ < α ∧ rho s C ξ α ≤ n}.Finite := by
  induction α using WellFoundedLT.induction with
  | _ α IH =>
  set S := {c | c ∈ C α ∧ (C α ∩ Iio c).ncard ≤ n}
  have hS : S.Finite := finite_ncard_le hC α n
  have hsub : {ξ | ξ < α ∧ rho s C ξ α ≤ n} ⊆
      ⋃ c ∈ S, insert c {ξ | ξ < c ∧ rho s C ξ c ≤ n} := by
    rintro ξ ⟨hξ, hle⟩
    set c := next C ξ α
    have hc : c ∈ C α := next_mem hC hξ
    have hξc : ξ ≤ c := le_next hC hξ
    have hgap : ∀ d ∈ C α, ξ ≤ d → c ≤ d := fun d hd hξd ↦ next_le hC hξ hd hξd
    have hcntc : (C α ∩ Iio c).ncard ≤ n := by
      rcases hξc.lt_or_eq with hlt | heq
      · rw [← cnt_eq_of_gap true hlt hgap]
        exact (cnt_true_le hC hξ s).trans ((cnt_le_rho s hC hξ).trans hle)
      · have : C α ∩ Iio c = C α ∩ Iio ξ := by rw [heq]
        rw [this]
        exact (cnt_true_le hC hξ s).trans ((cnt_le_rho s hC hξ).trans hle)
    refine mem_biUnion (x := c) ⟨hc, hcntc⟩ ?_
    rcases hξc.lt_or_eq with hlt | heq
    · exact Or.inr ⟨hlt, (rho_next_le s hC hξ).trans hle⟩
    · exact Or.inl heq
  refine Set.Finite.subset (hS.biUnion fun c hc ↦ ?_) hsub
  exact (IH c (hC.subset α hc.1)).insert c

/-- **Coherence.** For `α ≤ β`, `ρ(·, α)` and `ρ(·, β)` differ at only finitely many points below
`α`. -/
theorem finite_rho_ne (s : Bool) (hC : IsLadder C) (β : I) :
    ∀ α ≤ β, {ξ | ξ < α ∧ rho s C ξ α ≠ rho s C ξ β}.Finite := by
  induction β using WellFoundedLT.induction with
  | _ β IH =>
  intro α hαβ
  rcases hαβ.lt_or_eq with hlt | rfl
  swap
  · simp
  set F := C β ∩ Iio α
  have hF : F.Finite := hC.finite_lt α β hlt
  set m := F.ncard
  set c₀ := next C α β
  have hc₀ : c₀ < β := next_lt hC hlt
  have hαc₀ : α ≤ c₀ := le_next hC hlt
  have hsub : {ξ | ξ < α ∧ rho s C ξ α ≠ rho s C ξ β} ⊆
      F ∪ (⋃ c ∈ F, ({ξ | ξ < c ∧ rho s C ξ c ≤ m} ∪
        {ξ | ξ < c ∧ rho s C ξ c ≠ rho s C ξ α})) ∪
      ({ξ | ξ < α ∧ rho s C ξ α ≤ m} ∪ {ξ | ξ < α ∧ rho s C ξ α ≠ rho s C ξ c₀}) := by
    rintro ξ ⟨hξα, hne⟩
    by_cases hξF : ξ ∈ F
    · exact Or.inl (Or.inl hξF)
    have hξβ : ξ < β := hξα.trans hlt
    set c := next C ξ β
    have hc : c ∈ C β := next_mem hC hξβ
    have hξc : ξ ≤ c := le_next hC hξβ
    have hgap : ∀ d ∈ C β, ξ ≤ d → c ≤ d := fun d hd hξd ↦ next_le hC hξβ hd hξd
    have hξnot : ξ ∉ C β := fun h ↦ hξF ⟨h, hξα⟩
    have hξc' : ξ < c := lt_of_le_of_ne hξc fun h ↦ hξnot (h ▸ hc)
    -- the count at the first step is at most `m`
    have hcnt : cnt s C β ξ ≤ m := by
      have hsubF : C β ∩ Iic ξ ⊆ F := fun d ⟨hd, hdξ⟩ ↦
        ⟨hd, lt_of_le_of_ne hdξ (fun h ↦ hξnot (h ▸ hd)) |>.trans hξα⟩
      cases s
      · exact ncard_le_ncard hsubF hF
      · exact ncard_le_ncard (fun d ⟨hd, hdξ⟩ ↦ ⟨hd, hdξ.trans hξα⟩) hF
    have hrho : rho s C ξ β = max (cnt s C β ξ) (rho s C ξ c) := rho_of_lt s hC hξβ
    rcases lt_or_ge c α with hcα | hαc
    · -- the walk to `ξ` passes through a ladder point `c < α`
      refine Or.inl (Or.inr (mem_biUnion (x := c) ⟨hc, hcα⟩ ?_))
      by_cases h1 : rho s C ξ c ≤ m
      · exact Or.inl ⟨hξc', h1⟩
      · refine Or.inr ⟨hξc', fun h2 ↦ hne ?_⟩
        rw [hrho, max_eq_right (hcnt.trans (not_le.1 h1).le), h2]
    · -- the walk to `ξ` passes through `c₀ = next α β`
      have hcc₀ : c = c₀ := by
        refine le_antisymm (next_le hC hξβ (next_mem hC hlt) (hξα.le.trans hαc₀)) ?_
        exact next_le hC hlt hc hαc
      refine Or.inr ?_
      by_cases h1 : rho s C ξ α ≤ m
      · exact Or.inl ⟨hξα, h1⟩
      · refine Or.inr ⟨hξα, fun h2 ↦ hne ?_⟩
        rw [hrho, hcc₀, ← h2, max_eq_right (hcnt.trans (not_le.1 h1).le)]
  refine Set.Finite.subset ?_ hsub
  refine (hF.union (hF.biUnion fun c hc ↦ ?_)).union ?_
  · refine (finite_rho_le s hC c m).union ?_
    have hcα : c < α := hc.2
    have := IH α hlt c hcα.le
    refine this.subset fun ξ ⟨hξ, h⟩ ↦ ⟨hξ, h⟩
  · exact (finite_rho_le s hC α m).union (IH c₀ hc₀ α hαc₀)

end TopologyByExample.Walks
