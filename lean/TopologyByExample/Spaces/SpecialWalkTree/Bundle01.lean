/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import Mathlib.Data.Set.Card
public import Mathlib.Order.WellFounded
public import Mathlib.Order.WellFoundedSet
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.Separation.Bundle02

/-!
# `TopologyByExample.Spaces.SpecialWalkTree.Bundle01`

Consolidated from 5 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.SpecialWalkTree.Classes
section _Consolidated_001

/-!
# Arithmetic classes of countable limit ordinals

Writing a countable ordinal as `o = ω² · q + r` with `r < ω²`, we use:
* `Z n`: the ordinals with `r = ω · (n + 1)` (pairwise disjoint classes of limit ordinals `≥ ω`);
* `D`: the ordinals with `r = 0` and `q` a limit (limit ordinals, disjoint from every `Z n`, and
  every `Z n` is cofinal below every element of `D`);
* `F₀`: on limit ordinals outside `D`, a regressive map whose fibres are countable.

`IsLim β` is the notion of limit used in the catalogue statement: `β` has something below it and no
immediate predecessor. These classes replace the nonstationary set and club of Inamdar–Rinot's
Lemma 6.5 in the case `µ = ω`; the arithmetic choice is the agents' own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Ordinal Order

namespace TopologyByExample.SpecialWalk

open OmegaOne

/-- `ω²`. -/
noncomputable abbrev w2 : Ordinal.{0} := ω * ω

theorem w2_pos : 0 < w2 := mul_pos omega0_pos omega0_pos

theorem w2_ne_zero : w2 ≠ 0 := w2_pos.ne'

/-- `ω · (n + 1) < ω²`. -/
theorem omega_mul_lt_w2 (n : ℕ) : ω * ((n : Ordinal.{0}) + 1) < w2 := by
  rw [w2, mul_lt_mul_iff_of_pos_left omega0_pos]
  exact_mod_cast natCast_lt_omega0 (n + 1)

theorem omega_mul_pos (n : ℕ) : 0 < ω * ((n : Ordinal.{0}) + 1) :=
  mul_pos omega0_pos (by positivity)

/-- The class `Z n`: countable ordinals `ω² · q + ω · (n + 1)`. -/
def Z (n : ℕ) : Set OmegaOne := {x | toOrd x % w2 = ω * ((n : Ordinal.{0}) + 1)}

/-- The class `D`: countable ordinals `ω² · q` with `q` a limit ordinal. -/
def D : Set OmegaOne := {x | toOrd x % w2 = 0 ∧ IsSuccLimit (toOrd x / w2)}

/-- The notion of limit used in the catalogue statement. -/
def IsLim (β : OmegaOne) : Prop := (Iio β).Nonempty ∧ ∀ α < β, ∃ γ, α < γ ∧ γ < β

theorem toOrd_bot : toOrd (⊥ : OmegaOne) = 0 := by
  change toOrd (mk ⟨0, _⟩) = 0
  simp

/-- An ordinal below `ω₁`, as an element of `OmegaOne`. -/
noncomputable def ofOrd (o : Ordinal.{0}) (h : o < ω₁) : OmegaOne := mk ⟨o, h⟩

@[simp] theorem toOrd_ofOrd (o : Ordinal.{0}) (h : o < ω₁) : toOrd (ofOrd o h) = o := by
  simp [ofOrd]

theorem isLim_of_isSuccLimit {β : OmegaOne} (h : IsSuccLimit (toOrd β)) : IsLim β := by
  refine ⟨⟨⊥, ?_⟩, fun α hα ↦ ?_⟩
  · rw [mem_Iio, ← toOrd_lt_toOrd, toOrd_bot]
    exact pos_iff_ne_zero.2 h.ne_bot
  · have hs : succ (toOrd α) < toOrd β := h.succ_lt (toOrd_lt_toOrd.2 hα)
    have hs' : succ (toOrd α) < ω₁ := hs.trans (toOrd_lt_omega_one β)
    refine ⟨ofOrd _ hs', ?_, ?_⟩
    · rw [← toOrd_lt_toOrd, toOrd_ofOrd]; exact lt_succ _
    · rw [← toOrd_lt_toOrd, toOrd_ofOrd]; exact hs

theorem isSuccLimit_of_isLim {β : OmegaOne} (h : IsLim β) : IsSuccLimit (toOrd β) := by
  rw [Ordinal.isSuccLimit_iff, isSuccPrelimit_iff_succ_lt]
  obtain ⟨⟨α, hα⟩, hlim⟩ := h
  refine ⟨(lt_of_le_of_lt zero_le (toOrd_lt_toOrd.2 hα)).ne', fun a ha ↦ ?_⟩
  have ha' : a < ω₁ := ha.trans (toOrd_lt_omega_one β)
  obtain ⟨γ, h1, h2⟩ := hlim (ofOrd a ha') (by rw [← toOrd_lt_toOrd, toOrd_ofOrd]; exact ha)
  rw [← toOrd_lt_toOrd, toOrd_ofOrd] at h1
  exact lt_of_le_of_lt (succ_le_of_lt h1) (toOrd_lt_toOrd.2 h2)

theorem isLim_iff {β : OmegaOne} : IsLim β ↔ IsSuccLimit (toOrd β) :=
  ⟨isSuccLimit_of_isLim, isLim_of_isSuccLimit⟩

/-- Every element of `OmegaOne` is `⊥`, a successor, or a limit. -/
theorem bot_or_covBy_or_isLim (β : OmegaOne) : β = ⊥ ∨ (∃ α, α ⋖ β) ∨ IsLim β := by
  by_cases hb : β = ⊥
  · exact Or.inl hb
  by_cases hc : ∃ α, α ⋖ β
  · exact Or.inr (Or.inl hc)
  refine Or.inr (Or.inr ⟨⟨⊥, bot_lt_iff_ne_bot.2 hb⟩, fun α hα ↦ ⟨succ α, lt_succ α, ?_⟩⟩)
  refine lt_of_le_of_ne (succ_le_of_lt hα) fun h ↦ hc ⟨α, ?_⟩
  rw [← h]; exact covBy_succ α

theorem not_isLim_of_covBy {α β : OmegaOne} (h : α ⋖ β) : ¬ IsLim β := fun hl ↦ by
  obtain ⟨γ, h1, h2⟩ := hl.2 α h.lt
  exact h.2 h1 h2

theorem not_isLim_bot : ¬ IsLim (⊥ : OmegaOne) := fun hl ↦ by
  obtain ⟨α, hα⟩ := hl.1
  exact not_lt_bot (show α < ⊥ from hα)

/-- Decomposition `toOrd x = ω² · q + r`. -/
theorem toOrd_eq (x : OmegaOne) : toOrd x = w2 * (toOrd x / w2) + toOrd x % w2 :=
  (div_add_mod _ _).symm

theorem omega_le_of_mem_Z {n : ℕ} {x : OmegaOne} (hx : x ∈ Z n) : ω ≤ toOrd x := by
  have h1 : ω ≤ ω * ((n : Ordinal.{0}) + 1) := by
    conv_lhs => rw [← mul_one ω]
    exact mul_le_mul_right (by simp) _
  exact h1.trans (hx ▸ mod_le _ _)

theorem isLim_of_mem_Z {n : ℕ} {x : OmegaOne} (hx : x ∈ Z n) : IsLim x := by
  refine isLim_of_isSuccLimit ?_
  rw [toOrd_eq x, show toOrd x % w2 = ω * ((n : Ordinal.{0}) + 1) from hx, mul_add, mul_one,
    ← add_assoc]
  exact isSuccLimit_add _ isSuccLimit_omega0

theorem isLim_of_mem_D {x : OmegaOne} (hx : x ∈ D) : IsLim x := by
  refine isLim_of_isSuccLimit ?_
  rw [toOrd_eq x, hx.1, add_zero]
  exact isSuccLimit_mul_right w2_pos hx.2

theorem eq_of_mem_Z {n m : ℕ} {x : OmegaOne} (hn : x ∈ Z n) (hm : x ∈ Z m) : n = m := by
  have h : ω * ((n : Ordinal.{0}) + 1) = ω * ((m : Ordinal.{0}) + 1) := hn.symm.trans hm
  rw [mul_left_cancel_iff_of_pos omega0_pos] at h
  have h' : n + 1 = m + 1 := by exact_mod_cast h
  omega

theorem not_mem_Z_of_mem_D {n : ℕ} {x : OmegaOne} (hx : x ∈ D) : x ∉ Z n := fun hz ↦ by
  have : (0 : Ordinal.{0}) = ω * ((n : Ordinal.{0}) + 1) := hx.1.symm.trans hz
  exact (omega_mul_pos n).ne this

/-- Every class `Z n` is cofinal below every element of `D`. -/
theorem exists_mem_Z_between {δ : OmegaOne} (hδ : δ ∈ D) (n : ℕ) {α : OmegaOne} (hα : α < δ) :
    ∃ z ∈ Z n, α < z ∧ z < δ := by
  set q := toOrd δ / w2
  have hδq : toOrd δ = w2 * q := by rw [toOrd_eq δ, hδ.1, add_zero]
  have hαδ : toOrd α < w2 * q := hδq ▸ toOrd_lt_toOrd.2 hα
  have hdiv : toOrd α / w2 < q := (lt_mul_iff_div_lt w2_ne_zero).1 hαδ
  set q' := succ (toOrd α / w2)
  have hq' : q' < q := hδ.2.succ_lt hdiv
  set z := w2 * q' + ω * ((n : Ordinal.{0}) + 1)
  have hz_lt : z < toOrd δ := by
    have h1 : z < w2 * succ q' := by
      rw [mul_succ]; exact add_lt_add_right (omega_mul_lt_w2 n) _
    have h2 : w2 * succ q' ≤ w2 * q := by
      have : succ q' < q := hδ.2.succ_lt hq'
      replace this := this.le
      exact mul_le_mul_right this _
    exact hδq ▸ h1.trans_le h2
  have hzω : z < ω₁ := hz_lt.trans (toOrd_lt_omega_one δ)
  refine ⟨ofOrd z hzω, ?_, ?_, ?_⟩
  · change toOrd (ofOrd z hzω) % w2 = _
    rw [toOrd_ofOrd, mul_add_mod_self, mod_eq_of_lt (omega_mul_lt_w2 n)]
  · rw [← toOrd_lt_toOrd, toOrd_ofOrd]
    exact (lt_mul_succ_div _ w2_ne_zero).trans_le le_self_add
  · rw [← toOrd_lt_toOrd, toOrd_ofOrd]; exact hz_lt

/-- `o + ω² < ω₁` for countable `o`. -/
theorem add_w2_lt_omega_one {o : Ordinal.{0}} (h : o < ω₁) : o + w2 < ω₁ := by
  rw [Cardinal.lt_omega_iff_card_lt] at h ⊢
  rw [card_add, card_mul, card_omega0, Cardinal.aleph0_mul_aleph0]
  have h1 : o.card ≤ Cardinal.aleph0 := Cardinal.lt_aleph_one_iff.1 h
  calc o.card + Cardinal.aleph0 ≤ Cardinal.aleph0 + Cardinal.aleph0 := by gcongr
    _ = Cardinal.aleph0 := Cardinal.aleph0_add_aleph0
    _ < Cardinal.aleph 1 := Cardinal.aleph0_lt_aleph_one

open Classical in
/-- The regressive map on ordinals used off `D`: the largest multiple of `ω²` below `o` when
`o` is not itself a multiple of `ω²` by a limit (and `0` in degenerate cases). -/
noncomputable def f0 (o : Ordinal.{0}) : Ordinal.{0} :=
  if o % w2 ≠ 0 then w2 * (o / w2)
  else if h : ∃ q', o / w2 = succ q' then w2 * Classical.choose h else 0

theorem f0_le (o : Ordinal.{0}) : f0 o ≤ o := by
  unfold f0
  split_ifs with h1 h2
  · exact mul_div_le o w2
  · have hq := Classical.choose_spec h2
    generalize Classical.choose h2 = c at hq ⊢
    calc w2 * c ≤ w2 * succ c := mul_le_mul_right (le_succ _) _
      _ = w2 * (o / w2) := by rw [hq]
      _ ≤ o := mul_div_le o w2
  · exact zero_le

/-- Off `D`, `f0` is regressive on limits and `o ≤ f0 o + ω²`. -/
theorem f0_spec {o : Ordinal.{0}} (hl : IsSuccLimit o)
    (hD : ¬ (o % w2 = 0 ∧ IsSuccLimit (o / w2))) : f0 o < o ∧ o ≤ f0 o + w2 := by
  have ho : o = w2 * (o / w2) + o % w2 := (div_add_mod _ _).symm
  unfold f0
  by_cases h1 : o % w2 ≠ 0
  · rw [ite_eq_left h1]
    refine ⟨?_, ?_⟩
    · conv_rhs => rw [ho]
      exact lt_add_of_pos_right _ (pos_iff_ne_zero.2 h1)
    · conv_lhs => rw [ho]
      exact (add_lt_add_right (mod_lt o w2_ne_zero) _).le
  · rw [ite_eq_right h1]
    simp only [ne_eq, not_not] at h1
    have hq0 : o / w2 ≠ 0 := by
      intro h0; rw [h0, h1, mul_zero, add_zero] at ho; exact hl.ne_bot ho
    have hqs : ∃ q', o / w2 = succ q' := by
      rcases zero_or_succ_or_isSuccLimit (o / w2) with h | ⟨b, hb⟩ | h
      · exact absurd h hq0
      · exact ⟨b, hb.symm⟩
      · exact absurd ⟨h1, h⟩ hD
    rw [dite_eq_left hqs]
    have hq := Classical.choose_spec hqs
    generalize Classical.choose hqs = c at hq ⊢
    have ho' : o = w2 * c + w2 := by
      calc o = w2 * (o / w2) + o % w2 := ho
        _ = w2 * c + w2 := by rw [h1, add_zero, hq, mul_succ]
    refine ⟨?_, ho'.le⟩
    conv_rhs => rw [ho']
    exact lt_add_of_pos_right _ w2_pos

/-- The regressive map `F₀` on `OmegaOne`. -/
noncomputable def F₀ (γ : OmegaOne) : OmegaOne :=
  ofOrd (f0 (toOrd γ)) ((f0_le _).trans_lt (toOrd_lt_omega_one γ))

theorem F₀_lt {γ : OmegaOne} (hl : IsLim γ) (hD : γ ∉ D) : F₀ γ < γ := by
  rw [← toOrd_lt_toOrd, F₀, toOrd_ofOrd]
  exact (f0_spec (isSuccLimit_of_isLim hl) hD).1

/-- The fibres of `F₀` on limits outside `D` are countable. -/
theorem countable_F₀_fibre (μ : OmegaOne) :
    {γ | IsLim γ ∧ γ ∉ D ∧ F₀ γ = μ}.Countable := by
  set b := ofOrd (toOrd μ + w2) (add_w2_lt_omega_one (toOrd_lt_omega_one μ))
  refine (countable_Iic b).mono fun γ ⟨hl, hD, hμ⟩ ↦ ?_
  rw [mem_Iic, ← toOrd_le_toOrd, toOrd_ofOrd, ← hμ, F₀, toOrd_ofOrd]
  exact (f0_spec (isSuccLimit_of_isLim hl) hD).2

end TopologyByExample.SpecialWalk

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.SpecialWalkTree.Walk
section _Consolidated_002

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

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.SpecialWalkTree.Ladder
section _Consolidated_003

/-!
# A C-sequence on `ω₁` adapted to the classes `Z n` and `D`

The C-sequence `C` on `OmegaOne`:
* `C ⊥ = ∅` and `C β = {α}` when `α ⋖ β`;
* for `δ ∈ D`, `C δ` is the range of a strictly increasing cofinal sequence whose `n`-th term
  lies in `Z n` (`lad_mem_Z`);
* for `β ∈ Z i`, `C β` is the range of a strictly increasing cofinal sequence starting with the
  natural numbers `0, 1, …, i + 2` (`lad_eq_nat`);
* for the other limits, any strictly increasing cofinal sequence.

This is the case `µ = ω` of the C-sequence of Inamdar–Rinot (arXiv:2410.08757, Lemma 6.5), in an
explicit form of the agents' own. Its key property: for `β ∈ Z i` and `ω ≤ α < β`, `C β` has at
least `i + 3` points below `α` (`le_ncard_inter_Iio`), while the `k`-th point of a ladder at a
point of `D` lies in `Z k` and has exactly `k` points of that ladder below it.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Ordinal Order

namespace TopologyByExample.SpecialWalk

open OmegaOne Walks

/-- The natural number `n` as an element of `OmegaOne`. -/
noncomputable def nat (n : ℕ) : OmegaOne :=
  ofOrd n ((natCast_lt_omega0 n).trans omega0_lt_omega_one)

@[simp] theorem toOrd_nat (n : ℕ) : toOrd (nat n) = n := toOrd_ofOrd _ _

theorem nat_strictMono : StrictMono nat := fun a b h ↦ by
  rw [← toOrd_lt_toOrd, toOrd_nat, toOrd_nat]; exact_mod_cast h

theorem nat_lt_of_omega_le {β : OmegaOne} (h : ω ≤ toOrd β) (n : ℕ) : nat n < β := by
  rw [← toOrd_lt_toOrd, toOrd_nat]; exact (natCast_lt_omega0 n).trans_le h

/-- A ladder for `β` starting with the natural numbers `0, …, m - 1`, then cofinal. -/
noncomputable def ladP (β : OmegaOne) (m : ℕ) : ℕ → OmegaOne
  | 0 => if 0 < m then nat 0 else succ (enumIio β 0)
  | n + 1 => if n + 1 < m then nat (n + 1) else succ (max (ladP β m n) (enumIio β (n + 1 - m)))

open Classical in
/-- A point of `Z n` strictly between `α` and `δ` (when there is one). -/
noncomputable def pickZ (δ : OmegaOne) (n : ℕ) (α : OmegaOne) : OmegaOne :=
  if h : ∃ z ∈ Z n, α < z ∧ z < δ then Classical.choose h else α

theorem pickZ_spec {δ : OmegaOne} (hδ : δ ∈ D) (n : ℕ) {α : OmegaOne} (hα : α < δ) :
    pickZ δ n α ∈ Z n ∧ α < pickZ δ n α ∧ pickZ δ n α < δ := by
  have h := exists_mem_Z_between hδ n hα
  rw [pickZ, dite_eq_left h]
  exact Classical.choose_spec h

/-- The ladder for `δ ∈ D`: its `n`-th term lies in `Z n`. -/
noncomputable def ladD (δ : OmegaOne) : ℕ → OmegaOne
  | 0 => pickZ δ 0 (enumIio δ 0)
  | n + 1 => pickZ δ (n + 1) (max (ladD δ n) (enumIio δ (n + 1)))

open Classical in
/-- The length of the natural-number prefix of the ladder at `β`: `i + 3` for `β ∈ Z i`. -/
noncomputable def pre (β : OmegaOne) : ℕ :=
  if h : ∃ i, β ∈ Z i then Classical.choose h + 3 else 0

open Classical in
/-- The ladder at a limit `β`. -/
noncomputable def lad (β : OmegaOne) : ℕ → OmegaOne :=
  if β ∈ D then ladD β else ladP β (pre β)

open Classical in
/-- The C-sequence. -/
noncomputable def C (β : OmegaOne) : Set OmegaOne :=
  if IsLim β then range (lad β) else if h : ∃ α, α ⋖ β then {Classical.choose h} else ∅

/-! ### The D-ladders -/

theorem ladD_spec {δ : OmegaOne} (hδ : δ ∈ D) (n : ℕ) :
    ladD δ n ∈ Z n ∧ enumIio δ n < ladD δ n ∧ ladD δ n < δ := by
  have hne : (Iio δ).Nonempty := (isLim_of_mem_D hδ).1
  induction n with
  | zero => exact pickZ_spec hδ 0 (enumIio_lt hne 0)
  | succ n IH =>
    have hlt : max (ladD δ n) (enumIio δ (n + 1)) < δ := max_lt IH.2.2 (enumIio_lt hne _)
    obtain ⟨h1, h2, h3⟩ := pickZ_spec hδ (n + 1) hlt
    exact ⟨h1, (le_max_right _ _).trans_lt h2, h3⟩

theorem ladD_lt_succ {δ : OmegaOne} (hδ : δ ∈ D) (n : ℕ) : ladD δ n < ladD δ (n + 1) := by
  have hne : (Iio δ).Nonempty := (isLim_of_mem_D hδ).1
  have hlt : max (ladD δ n) (enumIio δ (n + 1)) < δ :=
    max_lt (ladD_spec hδ n).2.2 (enumIio_lt hne _)
  exact (le_max_left _ _).trans_lt (pickZ_spec hδ (n + 1) hlt).2.1

/-! ### The prefixed ladders -/

theorem ladP_lt {β : OmegaOne} (hβ : IsLim β) {m : ℕ} (hm : m = 0 ∨ ω ≤ toOrd β) (n : ℕ) :
    ladP β m n < β := by
  have hl := isSuccLimit_of_isLim hβ
  have hsucc : ∀ x, x < β → succ x < β := fun x hx ↦ by
    obtain ⟨γ, h1, h2⟩ := hβ.2 x hx
    exact (succ_le_of_lt h1).trans_lt h2
  induction n with
  | zero =>
    simp only [ladP]
    split_ifs with h
    · rcases hm with rfl | hm
      · omega
      · exact nat_lt_of_omega_le hm 0
    · exact hsucc _ (enumIio_lt hβ.1 0)
  | succ n IH =>
    simp only [ladP]
    split_ifs with h
    · rcases hm with rfl | hm
      · omega
      · exact nat_lt_of_omega_le hm _
    · exact hsucc _ (max_lt IH (enumIio_lt hβ.1 _))

theorem ladP_lt_succ (β : OmegaOne) (m n : ℕ) : ladP β m n < ladP β m (n + 1) := by
  rcases lt_or_ge (n + 1) m with h | h
  · have h' : n < m := by omega
    have e1 : ladP β m (n + 1) = nat (n + 1) := by simp [ladP, h]
    have e0 : ladP β m n = nat n := by
      cases n with
      | zero => simp [ladP, h']
      | succ k => simp [ladP, h']
    rw [e1, e0]; exact nat_strictMono (Nat.lt_succ_self n)
  · have e1 : ladP β m (n + 1) = succ (max (ladP β m n) (enumIio β (n + 1 - m))) := by
      simp [ladP, not_lt.2 h]
    rw [e1]; exact (le_max_left _ _).trans_lt (lt_succ _)

theorem lt_ladP {β : OmegaOne} (m j : ℕ) : enumIio β j < ladP β m (j + m) := by
  rcases Nat.eq_zero_or_pos (j + m) with h0 | hpos
  · have hj : j = 0 := by omega
    have hm : m = 0 := by omega
    subst hj hm
    simp [ladP]
  · obtain ⟨k, hk⟩ : ∃ k, j + m = k + 1 := ⟨j + m - 1, by omega⟩
    rw [hk]
    have hnot : ¬ k + 1 < m := by omega
    have hidx : k + 1 - m = j := by omega
    simp only [ladP, hnot, ite_false, hidx]
    exact (le_max_right _ _).trans_lt (lt_succ _)

theorem ladP_eq_nat (β : OmegaOne) {m n : ℕ} (h : n < m) : ladP β m n = nat n := by
  cases n with
  | zero => simp [ladP, h]
  | succ k => simp [ladP, h]

/-! ### The ladder at a limit -/

theorem pre_spec {β : OmegaOne} {i : ℕ} (hβ : β ∈ Z i) : pre β = i + 3 := by
  have h : ∃ i, β ∈ Z i := ⟨i, hβ⟩
  rw [pre, dite_eq_left h, eq_of_mem_Z (Classical.choose_spec h) hβ]

theorem pre_cond (β : OmegaOne) : pre β = 0 ∨ ω ≤ toOrd β := by
  by_cases h : ∃ i, β ∈ Z i
  · exact Or.inr (omega_le_of_mem_Z (Classical.choose_spec h))
  · left; rw [pre, dite_eq_right h]

theorem lad_strictMono (β : OmegaOne) : StrictMono (lad β) := by
  refine strictMono_nat_of_lt_succ fun n ↦ ?_
  by_cases hD : β ∈ D
  · simp only [lad, hD, ite_true]; exact ladD_lt_succ hD n
  · simp only [lad, hD, ite_false]; exact ladP_lt_succ β _ n

theorem lad_lt {β : OmegaOne} (hβ : IsLim β) (n : ℕ) : lad β n < β := by
  by_cases hD : β ∈ D
  · simp only [lad, hD, ite_true]; exact (ladD_spec hD n).2.2
  · simp only [lad, hD, ite_false]; exact ladP_lt hβ (pre_cond β) n

theorem exists_lt_lad {β : OmegaOne} {α : OmegaOne} (hα : α < β) :
    ∃ n, α < lad β n := by
  obtain ⟨j, rfl⟩ := exists_enumIio_eq hα
  by_cases hD : β ∈ D
  · exact ⟨j, by simp only [lad, hD, ite_true]; exact (ladD_spec hD j).2.1⟩
  · exact ⟨j + pre β, by simp only [lad, hD, ite_false]; exact lt_ladP _ j⟩

theorem lad_mem_Z {δ : OmegaOne} (hδ : δ ∈ D) (n : ℕ) : lad δ n ∈ Z n := by
  simp only [lad, hδ, ite_true]; exact (ladD_spec hδ n).1

theorem lad_eq_nat {β : OmegaOne} {i : ℕ} (hβ : β ∈ Z i) {n : ℕ} (hn : n < i + 3) :
    lad β n = nat n := by
  have hD : β ∉ D := fun h ↦ not_mem_Z_of_mem_D h hβ
  simp only [lad, hD, ite_false]
  exact ladP_eq_nat β (by rw [pre_spec hβ]; exact hn)

/-! ### The C-sequence -/

theorem C_of_isLim {β : OmegaOne} (hβ : IsLim β) : C β = range (lad β) := by
  rw [C, ite_eq_left hβ]

theorem C_of_covBy {α β : OmegaOne} (h : α ⋖ β) : C β = {α} := by
  have hn : ¬ IsLim β := not_isLim_of_covBy h
  have he : ∃ α, α ⋖ β := ⟨α, h⟩
  rw [C, ite_eq_right hn, dite_eq_left he]
  congr 1
  have hc := Classical.choose_spec he
  exact le_antisymm (h.le_of_lt hc.lt) (hc.le_of_lt h.lt)

theorem C_bot : C ⊥ = ∅ := by
  have hn : ¬ IsLim (⊥ : OmegaOne) := not_isLim_bot
  have he : ¬ ∃ α : OmegaOne, α ⋖ ⊥ := fun ⟨α, h⟩ ↦ not_lt_bot h.lt
  rw [C, ite_eq_right hn, dite_eq_right he]

theorem C_subset (β : OmegaOne) : C β ⊆ Iio β := by
  rcases bot_or_covBy_or_isLim β with rfl | ⟨α, h⟩ | hl
  · rw [C_bot]; exact empty_subset _
  · rw [C_of_covBy h]; simpa using h.lt
  · rw [C_of_isLim hl]; rintro _ ⟨n, rfl⟩; exact lad_lt hl n

theorem isLadder_C : IsLadder C where
  subset := C_subset
  exists_ge α β h := by
    rcases bot_or_covBy_or_isLim β with rfl | ⟨γ, hγ⟩ | hl
    · exact absurd h not_lt_bot
    · exact ⟨γ, by rw [C_of_covBy hγ]; rfl, hγ.le_of_lt h⟩
    · obtain ⟨n, hn⟩ := exists_lt_lad h
      exact ⟨lad β n, by rw [C_of_isLim hl]; exact mem_range_self n, hn.le⟩
  finite_lt α β h := by
    rcases bot_or_covBy_or_isLim β with rfl | ⟨γ, hγ⟩ | hl
    · rw [C_bot]; simp
    · rw [C_of_covBy hγ]; exact (finite_singleton γ).subset inter_subset_left
    · obtain ⟨N, hN⟩ := exists_lt_lad h
      rw [C_of_isLim hl]
      refine ((finite_Iio N).image (lad β)).subset ?_
      rintro _ ⟨⟨n, rfl⟩, hn⟩
      refine ⟨n, ?_, rfl⟩
      exact (lad_strictMono β).lt_iff_lt.1 (lt_trans (show lad β n < α from hn) hN)

/-- The points of `C γ` below the `k`-th point are the first `k` points. -/
theorem ncard_inter_Iio_lad {γ : OmegaOne} (hγ : IsLim γ) (k : ℕ) :
    (C γ ∩ Iio (lad γ k)).ncard = k := by
  have hmono := lad_strictMono γ
  have h : C γ ∩ Iio (lad γ k) = lad γ '' Iio k := by
    rw [C_of_isLim hγ]
    ext x; constructor
    · rintro ⟨⟨n, rfl⟩, hn⟩; exact ⟨n, hmono.lt_iff_lt.1 hn, rfl⟩
    · rintro ⟨n, hn, rfl⟩; exact ⟨mem_range_self n, hmono hn⟩
  rw [h, ncard_image_of_injective _ hmono.injective, ncard_eq_toFinset_card']
  simp

/-- The points of `C γ` up to and including the `k`-th point are the first `k + 1` points. -/
theorem ncard_inter_Iic_lad {γ : OmegaOne} (hγ : IsLim γ) (k : ℕ) :
    (C γ ∩ Iic (lad γ k)).ncard = k + 1 := by
  have hmono := lad_strictMono γ
  have h : C γ ∩ Iic (lad γ k) = lad γ '' Iic k := by
    rw [C_of_isLim hγ]
    ext x; constructor
    · rintro ⟨⟨n, rfl⟩, hn⟩; exact ⟨n, hmono.le_iff_le.1 hn, rfl⟩
    · rintro ⟨n, hn, rfl⟩; exact ⟨mem_range_self n, hmono.monotone hn⟩
  rw [h, ncard_image_of_injective _ hmono.injective, ncard_eq_toFinset_card']
  simp

/-- For `β ∈ Z i` and `α ≥ ω`, `C β` has at least `i + 3` points below `α`. -/
theorem le_ncard_inter_Iio {β : OmegaOne} {i : ℕ} (hβ : β ∈ Z i) {α : OmegaOne}
    (hα : ω ≤ toOrd α) (hαβ : α < β) : i + 3 ≤ (C β ∩ Iio α).ncard := by
  have hl : IsLim β := isLim_of_mem_Z hβ
  have hsub : lad β '' Iio (i + 3) ⊆ C β ∩ Iio α := by
    rintro _ ⟨n, hn, rfl⟩
    refine ⟨by rw [C_of_isLim hl]; exact mem_range_self n, ?_⟩
    rw [lad_eq_nat hβ hn]; exact nat_lt_of_omega_le hα n
  have hfin : (C β ∩ Iio α).Finite := isLadder_C.finite_lt α β hαβ
  have := ncard_le_ncard hsub hfin
  rwa [ncard_image_of_injective _ (lad_strictMono β).injective, ncard_eq_toFinset_card',
    Set.toFinset_Iio, Nat.card_Iio] at this

end TopologyByExample.SpecialWalk

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.SpecialWalkTree.Special
section _Consolidated_004

/-!
# The walk tree `T(ρ₁)` of the C-sequence `C` is special

For the C-sequence `C` of `TopologyByExample.SpecialWalk.C` and either way of counting
(`s = true`: Todorčević's `ρ₁`; `s = false`: counting `α` itself), the tree of restrictions
`ρ(·, δ) ↾ γ` (`γ ≤ δ`) admits a colouring by natural numbers that is injective on strictly
comparable nodes (`col_ne`).

* `lad_zero_ne` is the case `µ = ω` of Inamdar–Rinot's Lemma 6.4 (arXiv:2410.08757): for
  `γ < δ` in `D` with `ρ(·, γ) = ρ(·, δ)` below `γ`, the least points of `C γ` and `C δ` differ.
  The proof follows the source.
* `countable_level`: every level of the tree is countable (from coherence).
* `code`: each node is coded by a finite list of natural numbers, following a descending path
  through the tree: through the immediate predecessor at successor levels; at levels in `D`, to a
  level bounding the least point of the ladder and the disagreement with `ρ(·, γ)`, recording
  these data; at other limit levels, to the level `F₀ γ`, recording the node in a countable set.
  `code_ne`: strictly comparable nodes have different codes. This coding argument replaces the
  source's Lemma 2.8 and Todorčević's Fact 2.6 and is the agents' own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Order Ordinal

namespace TopologyByExample.SpecialWalk

open OmegaOne Walks

variable (s : Bool)

/-! ### The analogue of Inamdar–Rinot's Lemma 6.4 -/

/-- The walk to a point of a ladder takes one step. -/
theorem rho_lad (γ : OmegaOne) (hγ : IsLim γ) (k : ℕ) :
    rho s C (lad γ k) γ = cnt s C γ (lad γ k) := by
  have hlt : lad γ k < γ := lad_lt hγ k
  have hmem : lad γ k ∈ C γ := by rw [C_of_isLim hγ]; exact mem_range_self k
  rw [rho_of_lt s isLadder_C hlt, next_eq isLadder_C hlt hmem le_rfl fun _ _ h ↦ h, rho_self,
    max_eq_left (Nat.zero_le _)]

theorem rho_lad_le (γ : OmegaOne) (hγ : IsLim γ) (k : ℕ) : rho s C (lad γ k) γ ≤ k + 1 := by
  rw [rho_lad s γ hγ k]
  have h1 := cnt_le_succ isLadder_C (lad_lt hγ k) s
  have h2 := ncard_inter_Iio_lad hγ k
  omega

/-- If the ladders of `γ, δ ∈ D` agree below `k` and `lad γ k < lad δ k`, then the walk from `δ`
to `lad γ k` has more than `k + 1` points. -/
theorem lt_rho_of_agree {γ δ : OmegaOne} (hγ : γ ∈ D) (hδ : δ ∈ D) {k : ℕ}
    (hagree : ∀ j < k, lad γ j = lad δ j) (hlt : lad γ k < lad δ k) :
    k + 1 < rho s C (lad γ k) δ := by
  have hlδ : IsLim δ := isLim_of_mem_D hδ
  set a := lad γ k
  set b := lad δ k
  have hbδ : b < δ := lad_lt hlδ k
  have haδ : a < δ := hlt.trans hbδ
  have hbmem : b ∈ C δ := by rw [C_of_isLim hlδ]; exact mem_range_self k
  have hnext : next C a δ = b := by
    refine next_eq isLadder_C haδ hbmem hlt.le fun d hd had ↦ ?_
    rw [C_of_isLim hlδ] at hd
    obtain ⟨i, rfl⟩ := hd
    rcases lt_or_ge i k with hik | hik
    · rw [← hagree i hik] at had
      exact absurd ((lad_strictMono γ) hik) (not_lt.2 had)
    · exact (lad_strictMono δ).monotone hik
  have hZ : b ∈ Z k := lad_mem_Z hδ k
  have hω : ω ≤ toOrd a := omega_le_of_mem_Z (lad_mem_Z hγ k)
  have h1 : k + 3 ≤ (C b ∩ Iio a).ncard := le_ncard_inter_Iio hZ hω hlt
  have h2 : (C b ∩ Iio a).ncard ≤ cnt s C b a := cnt_true_le isLadder_C hlt s
  have h3 : cnt s C b a ≤ rho s C a b := cnt_le_rho s isLadder_C hlt
  have h4 : rho s C a b ≤ rho s C a δ := hnext ▸ rho_next_le s isLadder_C haδ
  omega

/-- **Lemma 6.4 analogue.** -/
theorem lad_zero_ne {γ δ : OmegaOne} (hγ : γ ∈ D) (hδ : δ ∈ D) (hγδ : γ < δ)
    (hcoh : ∀ ξ < γ, rho s C ξ γ = rho s C ξ δ) : lad γ 0 ≠ lad δ 0 := by
  classical
  intro h0
  have hlγ : IsLim γ := isLim_of_mem_D hγ
  have hlδ : IsLim δ := isLim_of_mem_D hδ
  have hex : ∃ n, lad γ n ≠ lad δ n := by
    obtain ⟨n, hn⟩ := exists_lt_lad hγδ
    exact ⟨n, fun h ↦ absurd (h ▸ lad_lt hlγ n) (not_lt.2 hn.le)⟩
  set k := Nat.find hex
  have hk : lad γ k ≠ lad δ k := Nat.find_spec hex
  have hagree : ∀ j < k, lad γ j = lad δ j := fun j hj ↦ not_not.1 (Nat.find_min hex hj)
  rcases lt_or_gt_of_ne hk with hlt | hlt
  · have h1 := lt_rho_of_agree s hγ hδ hagree hlt
    have h2 := rho_lad_le s γ hlγ k
    have h3 := hcoh (lad γ k) (lad_lt hlγ k)
    omega
  · have h1 := lt_rho_of_agree s hδ hγ (fun j hj ↦ (hagree j hj).symm) hlt
    have h2 := rho_lad_le s δ hlδ k
    have h3 := hcoh (lad δ k) (hlt.trans (lad_lt hlγ k))
    omega

/-! ### Nodes of the walk tree -/

/-- Nodes: a level together with a function on the points below it. -/
abbrev Node : Type := Σ γ : OmegaOne, (Iio γ → ℕ)

/-- The value of a node at `ξ` (`0` at or above its level). -/
def ev (x : Node) (ξ : OmegaOne) : ℕ := if h : ξ < x.1 then x.2 ⟨ξ, h⟩ else 0

/-- The node of `ρ(·, δ)` at level `γ`. -/
noncomputable def nd (δ γ : OmegaOne) : Node := ⟨γ, fun ξ ↦ rho s C ξ.val δ⟩

/-- The walk tree `T(ρ)`: the nodes `ρ(·, δ) ↾ γ` with `γ ≤ δ`. -/
def T : Set Node := {x | ∃ δ, x.1 ≤ δ ∧ ∀ ξ : Iio x.1, x.2 ξ = rho s C ξ.val δ}

/-- The restriction of a node to level `μ`. -/
def res (x : Node) (μ : OmegaOne) : Node := ⟨μ, fun ξ ↦ ev x ξ.val⟩

/-- Strict comparability in the tree. -/
def Below (x y : Node) : Prop := x.1 < y.1 ∧ res y x.1 = x

theorem ev_mk (x : Node) (ξ : Iio x.1) : ev x ξ.val = x.2 ξ := by
  have h : ξ.val < x.1 := ξ.property
  simp [ev, h]

theorem node_ext {x y : Node} (h1 : x.1 = y.1) (h2 : ∀ ξ < x.1, ev x ξ = ev y ξ) : x = y := by
  obtain ⟨γ, f⟩ := x
  obtain ⟨γ', g⟩ := y
  simp only at h1
  subst h1
  congr 1
  funext ξ
  have := h2 ξ.val ξ.property
  rwa [ev_mk ⟨γ, f⟩ ξ, ev_mk ⟨γ, g⟩ ξ] at this

theorem ev_res (x : Node) {μ ξ : OmegaOne} (h : ξ < μ) : ev (res x μ) ξ = ev x ξ := by
  simp [ev, res, h]

theorem ev_of_below {x y : Node} (h : Below x y) (ξ : OmegaOne) (hξ : ξ < x.1) :
    ev x ξ = ev y ξ := by
  conv_lhs => rw [← h.2]
  exact ev_res y hξ

theorem ev_nd {δ γ ξ : OmegaOne} (h : ξ < γ) : ev (nd s δ γ) ξ = rho s C ξ δ := by
  simp [ev, nd, h]

theorem ev_of_mem_T {x : Node} (hx : x ∈ T s) :
    ∃ δ, x.1 ≤ δ ∧ ∀ ξ < x.1, ev x ξ = rho s C ξ δ := by
  obtain ⟨δ, hδ, h⟩ := hx
  exact ⟨δ, hδ, fun ξ hξ ↦ by rw [ev, dite_eq_left hξ]; exact h ⟨ξ, hξ⟩⟩

theorem nd_mem_T {δ γ : OmegaOne} (h : γ ≤ δ) : nd s δ γ ∈ T s := ⟨δ, h, fun _ ↦ rfl⟩

theorem res_res (x : Node) {a b : OmegaOne} (h : b ≤ a) : res (res x a) b = res x b :=
  node_ext rfl fun ξ hξ ↦ by
    change ξ < b at hξ
    rw [ev_res _ hξ, ev_res _ hξ, ev_res _ (lt_of_lt_of_le hξ h)]

theorem res_mem_T {x : Node} (hx : x ∈ T s) {μ : OmegaOne} (h : μ ≤ x.1) : res x μ ∈ T s := by
  obtain ⟨δ, hδ, hx'⟩ := ev_of_mem_T s hx
  refine ⟨δ, h.trans hδ, fun ξ ↦ ?_⟩
  change ev x ξ.val = _
  exact hx' ξ.val (lt_of_lt_of_le ξ.property h)

/-- Two restrictions of the same node are equal or comparable. -/
theorem below_or_eq_or_below (y : Node) (a b : OmegaOne) :
    Below (res y a) (res y b) ∨ res y a = res y b ∨ Below (res y b) (res y a) := by
  rcases lt_trichotomy a b with h | rfl | h
  · exact Or.inl ⟨h, res_res y h.le⟩
  · exact Or.inr (Or.inl rfl)
  · exact Or.inr (Or.inr ⟨h, res_res y h.le⟩)

theorem below_res {x : Node} {μ : OmegaOne} (h : μ < x.1) : Below (res x μ) x := by
  refine ⟨h, node_ext rfl fun ξ hξ ↦ rfl⟩

theorem Below.trans {x y z : Node} (h1 : Below x y) (h2 : Below y z) : Below x z := by
  refine ⟨h1.1.trans h2.1, ?_⟩
  rw [← res_res z h1.1.le, h2.2, h1.2]

/-! ### Countability of levels -/

/-- Every level of the tree is countable. -/
theorem countable_level (γ : OmegaOne) : {x | x ∈ T s ∧ x.1 = γ}.Countable := by
  classical
  -- a node is determined by its finitely many disagreements with `ρ(·, x.1)`
  set dis : Node → Set OmegaOne := fun x ↦ {ξ | ξ < x.1 ∧ ev x ξ ≠ rho s C ξ x.1}
  have key : ∀ x ∈ T s, (dis x).Finite := by
    intro x hx
    obtain ⟨δ, hδ, hx'⟩ := ev_of_mem_T s hx
    refine (finite_rho_ne s isLadder_C δ x.1 hδ).subset fun ξ ⟨hξ, hne⟩ ↦ ⟨hξ, fun h ↦ hne ?_⟩
    rw [hx' ξ hξ, h]
  let F : Node → Set (OmegaOne × ℕ) := fun x ↦ (fun ξ ↦ (ξ, ev x ξ)) '' dis x
  have memF : ∀ x ∈ T s, ∀ η n, (η, n) ∈ F x ↔ (η ∈ dis x ∧ ev x η = n) := by
    intro x _ η n
    simp only [F, mem_image, Prod.mk.injEq]
    constructor
    · rintro ⟨η', hη', rfl, rfl⟩; exact ⟨hη', rfl⟩
    · rintro ⟨hη, rfl⟩; exact ⟨η, hη, rfl, rfl⟩
  have hmaps : MapsTo F {x | x ∈ T s ∧ x.1 = γ}
      {t | t.Finite ∧ t ⊆ Iio γ ×ˢ (univ : Set ℕ)} := by
    rintro x ⟨hx, hxγ⟩
    refine ⟨(key x hx).image _, ?_⟩
    rintro _ ⟨ξ, hξ, rfl⟩
    exact ⟨hxγ ▸ hξ.1, mem_univ _⟩
  refine hmaps.countable_of_injOn ?_
    (countable_ofPred_finite_subset ((countable_Iio γ).prod countable_univ))
  · intro x hx y hy hxy
    have hγ : x.1 = y.1 := hx.2.trans hy.2.symm
    refine node_ext hγ fun ξ hξx ↦ ?_
    have hξy : ξ < y.1 := hγ ▸ hξx
    by_cases hdx : ξ ∈ dis x
    · have hmem : (ξ, ev x ξ) ∈ F x := (memF x hx.1 _ _).2 ⟨hdx, rfl⟩
      rw [hxy, memF y hy.1] at hmem
      exact hmem.2.symm
    · by_contra hne
      have hdy : ξ ∈ dis y := by
        refine ⟨hξy, fun h ↦ hdx ⟨hξx, fun h' ↦ hne ?_⟩⟩
        rw [h', h, hγ]
      have hmem : (ξ, ev y ξ) ∈ F y := (memF y hy.1 _ _).2 ⟨hdy, rfl⟩
      rw [← hxy, memF x hx.1] at hmem
      exact hdx hmem.1

/-- The nodes of the tree at levels in a countable set form a countable set. -/
theorem countable_levels {S : Set OmegaOne} (hS : S.Countable) :
    {x | x ∈ T s ∧ x.1 ∈ S}.Countable := by
  have : {x | x ∈ T s ∧ x.1 ∈ S} ⊆ ⋃ γ ∈ S, {x | x ∈ T s ∧ x.1 = γ} := by
    rintro x ⟨hx, hxS⟩
    exact mem_biUnion hxS ⟨hx, rfl⟩
  exact (hS.biUnion fun γ _ ↦ countable_level s γ).mono this

/-! ### The code of a node -/

open Classical in
/-- The bound of the disagreement of a node `x` with `ρ(·, x.1)`. -/
noncomputable def bnd (x : Node) : OmegaOne :=
  if h : ∃ β < x.1, ∀ ξ < x.1, β ≤ ξ → ev x ξ = rho s C ξ x.1 then Classical.choose h else ⊥

theorem bnd_spec {x : Node} (hx : x ∈ T s) (hl : IsLim x.1) :
    bnd s x < x.1 ∧ ∀ ξ < x.1, bnd s x ≤ ξ → ev x ξ = rho s C ξ x.1 := by
  have hex : ∃ β < x.1, ∀ ξ < x.1, β ≤ ξ → ev x ξ = rho s C ξ x.1 := by
    obtain ⟨δ, hδ, hx'⟩ := ev_of_mem_T s hx
    have hfin := finite_rho_ne s isLadder_C δ x.1 hδ
    obtain ⟨a, ha⟩ := hl.1
    obtain ⟨β₀, hβ₀, hle⟩ := exists_lt_forall_le_of_finite (bot_le.trans_lt ha) hfin
      fun ξ hξ ↦ hξ.1
    obtain ⟨γ, h1, h2⟩ := hl.2 β₀ hβ₀
    refine ⟨succ β₀, (succ_le_of_lt h1).trans_lt h2, fun ξ hξ hβξ ↦ ?_⟩
    rw [hx' ξ hξ]
    by_contra hne
    exact absurd (hle ξ ⟨hξ, fun h ↦ hne h.symm⟩) (not_le.2 (succ_le_iff.1 hβξ))
  rw [bnd, dite_eq_left hex]
  exact Classical.choose_spec hex

open Classical in
/-- The immediate predecessor (when there is one). -/
noncomputable def pr (γ : OmegaOne) : OmegaOne := if h : ∃ α, α ⋖ γ then Classical.choose h else γ

theorem pr_covBy {γ : OmegaOne} (h : ∃ α, α ⋖ γ) : pr γ ⋖ γ := by
  rw [pr, dite_eq_left h]; exact Classical.choose_spec h

/-- The level reached from a level in `D`. -/
noncomputable def μD (x : Node) : OmegaOne := max (lad x.1 0) (bnd s x)

/-- The data recorded at a level in `D`. -/
noncomputable def dataD (x : Node) : OmegaOne × OmegaOne × Node :=
  (lad x.1 0, bnd s x, nd s x.1 (bnd s x))

/-- The countable set in which the data at level `μ` lie. -/
def SD (μ : OmegaOne) : Set (OmegaOne × OmegaOne × Node) :=
  {p | p.1 ≤ μ ∧ p.2.1 ≤ μ ∧ p.2.2 ∈ T s ∧ p.2.2.1 ∈ Iic μ}

theorem countable_SD (μ : OmegaOne) : (SD s μ).Countable :=
  ((countable_Iic μ).prod ((countable_Iic μ).prod (countable_levels s (countable_Iic μ)))).mono
    fun p (hp : p ∈ SD s μ) ↦ mem_prod.2 ⟨hp.1, mem_prod.2 ⟨hp.2.1,
      show p.2.2 ∈ {x | x ∈ T s ∧ x.1 ∈ Iic μ} from ⟨hp.2.2.1, hp.2.2.2⟩⟩⟩

/-- An injection of `SD μ` into `ℕ`. -/
noncomputable def ιD (μ : OmegaOne) : OmegaOne × OmegaOne × Node → ℕ :=
  Classical.choose (countable_iff_exists_injOn.1 (countable_SD s μ))

theorem ιD_injOn (μ : OmegaOne) : InjOn (ιD s μ) (SD s μ) :=
  Classical.choose_spec (countable_iff_exists_injOn.1 (countable_SD s μ))

/-- The countable set of nodes at limit levels outside `D` sent to `μ` by `F₀`. -/
def SN (μ : OmegaOne) : Set Node := {x | x ∈ T s ∧ x.1 ∈ {γ | IsLim γ ∧ γ ∉ D ∧ F₀ γ = μ}}

theorem countable_SN (μ : OmegaOne) : (SN s μ).Countable :=
  countable_levels s (countable_F₀_fibre μ)

/-- An injection of `SN μ` into `ℕ`. -/
noncomputable def ιN (μ : OmegaOne) : Node → ℕ :=
  Classical.choose (countable_iff_exists_injOn.1 (countable_SN s μ))

theorem ιN_injOn (μ : OmegaOne) : InjOn (ιN s μ) (SN s μ) :=
  Classical.choose_spec (countable_iff_exists_injOn.1 (countable_SN s μ))

open Classical in
/-- The label of the first step of the descending path from a node (`0`: no step). -/
noncomputable def tag (x : Node) : ℕ :=
  if x.1 = ⊥ then 0
  else if ∃ α, α ⋖ x.1 then Nat.pair 0 0 + 1
  else if x.1 ∈ D then Nat.pair 1 (ιD s (μD s x) (dataD s x)) + 1
  else Nat.pair 2 (ιN s (F₀ x.1) x) + 1

open Classical in
/-- The next node on the descending path. -/
noncomputable def nxt (x : Node) : Node :=
  if x.1 = ⊥ then x
  else if ∃ α, α ⋖ x.1 then res x (pr x.1)
  else if x.1 ∈ D then res x (μD s x)
  else res x (F₀ x.1)

/-- The code of a node: the labels along its descending path. -/
noncomputable def code : Node → List ℕ :=
  (InvImage.wf (fun x : Node ↦ x.1) wellFounded_lt).fix fun x IH ↦
    if h : tag s x ≠ 0 ∧ (nxt s x).1 < x.1 then tag s x :: IH (nxt s x) h.2 else []

theorem code_eq (x : Node) :
    code s x = if _ : tag s x ≠ 0 ∧ (nxt s x).1 < x.1 then tag s x :: code s (nxt s x) else [] :=
  (InvImage.wf (fun x : Node ↦ x.1) wellFounded_lt).fix_eq _ x

theorem tag_bot {x : Node} (h : x.1 = ⊥) : tag s x = 0 := by simp [tag, h]

theorem code_bot {x : Node} (h : x.1 = ⊥) : code s x = [] := by
  rw [code_eq, dite_eq_right (fun h' ↦ h'.1 (tag_bot s h))]

/-- Off `⊥`, the descending path takes a step down, inside the tree. -/
theorem nxt_spec {x : Node} (hx : x ∈ T s) (hb : x.1 ≠ ⊥) :
    tag s x ≠ 0 ∧ (nxt s x).1 < x.1 ∧ nxt s x = res x (nxt s x).1 := by
  rcases bot_or_covBy_or_isLim x.1 with h | ⟨α, hα⟩ | hl
  · exact absurd h hb
  · have he : ∃ α, α ⋖ x.1 := ⟨α, hα⟩
    simp only [tag, nxt, hb, he, ite_false, ite_true]
    exact ⟨by omega, (pr_covBy he).lt, rfl⟩
  · have hne : ¬ ∃ α, α ⋖ x.1 := fun ⟨α, hα⟩ ↦ not_isLim_of_covBy hα hl
    by_cases hD : x.1 ∈ D
    · simp only [tag, nxt, hb, hne, hD, ite_false, ite_true]
      exact ⟨by omega, max_lt (lad_lt hl 0) (bnd_spec s hx hl).1, rfl⟩
    · simp only [tag, nxt, hb, hne, hD, ite_false]
      exact ⟨by omega, F₀_lt hl hD, rfl⟩

theorem code_cons {x : Node} (hx : x ∈ T s) (hb : x.1 ≠ ⊥) :
    code s x = tag s x :: code s (nxt s x) := by
  have h := nxt_spec s hx hb
  rw [code_eq, dite_eq_left ⟨h.1, h.2.1⟩]

/-- **Separation.** Strictly comparable nodes with the same label take different steps. -/
theorem nxt_ne {x y : Node} (hx : x ∈ T s) (hy : y ∈ T s) (hxy : Below x y) (hb : x.1 ≠ ⊥)
    (htag : tag s x = tag s y) : nxt s x ≠ nxt s y := by
  intro hn
  have hyb : y.1 ≠ ⊥ := ne_bot_of_gt hxy.1
  have hlev : (nxt s x).1 = (nxt s y).1 := congrArg Sigma.fst hn
  -- the three kinds of steps
  rcases bot_or_covBy_or_isLim x.1 with h | ⟨α, hα⟩ | hlx
  · exact hb h
  · -- successor step at `x`
    have hex : ∃ α, α ⋖ x.1 := ⟨α, hα⟩
    have tx : tag s x = Nat.pair 0 0 + 1 := by simp [tag, hb, hex]
    rcases bot_or_covBy_or_isLim y.1 with h | ⟨β, hβ⟩ | hly
    · exact hyb h
    · have hey : ∃ α, α ⋖ y.1 := ⟨β, hβ⟩
      have hpx : (nxt s x).1 = pr x.1 := by simp [nxt, hb, hex, res]
      have hpy : (nxt s y).1 = pr y.1 := by simp [nxt, hyb, hey, res]
      have hc1 := pr_covBy hex
      have hc2 := pr_covBy hey
      rw [hpx, hpy] at hlev
      rw [hlev] at hc1
      exact hc2.2 hc1.lt hxy.1
    · have hney : ¬ ∃ α, α ⋖ y.1 := fun ⟨α, hα⟩ ↦ not_isLim_of_covBy hα hly
      by_cases hD : y.1 ∈ D
      · have ty : tag s y = Nat.pair 1 (ιD s (μD s y) (dataD s y)) + 1 := by
          simp [tag, hyb, hney, hD]
        rw [tx, ty, add_left_inj, Nat.pair_eq_pair] at htag
        omega
      · have ty : tag s y = Nat.pair 2 (ιN s (F₀ y.1) y) + 1 := by simp [tag, hyb, hney, hD]
        rw [tx, ty, add_left_inj, Nat.pair_eq_pair] at htag
        omega
  · have hnex : ¬ ∃ α, α ⋖ x.1 := fun ⟨α, hα⟩ ↦ not_isLim_of_covBy hα hlx
    rcases bot_or_covBy_or_isLim y.1 with h | ⟨β, hβ⟩ | hly
    · exact hyb h
    · have hey : ∃ α, α ⋖ y.1 := ⟨β, hβ⟩
      have ty : tag s y = Nat.pair 0 0 + 1 := by simp [tag, hyb, hey]
      by_cases hD : x.1 ∈ D
      · have tx : tag s x = Nat.pair 1 (ιD s (μD s x) (dataD s x)) + 1 := by
          simp [tag, hb, hnex, hD]
        rw [tx, ty, add_left_inj, Nat.pair_eq_pair] at htag
        omega
      · have tx : tag s x = Nat.pair 2 (ιN s (F₀ x.1) x) + 1 := by simp [tag, hb, hnex, hD]
        rw [tx, ty, add_left_inj, Nat.pair_eq_pair] at htag
        omega
    · have hney : ¬ ∃ α, α ⋖ y.1 := fun ⟨α, hα⟩ ↦ not_isLim_of_covBy hα hly
      by_cases hDx : x.1 ∈ D <;> by_cases hDy : y.1 ∈ D
      · -- both levels in `D`: the recorded data coincide, contradicting `lad_zero_ne`
        have tx : tag s x = Nat.pair 1 (ιD s (μD s x) (dataD s x)) + 1 := by
          simp [tag, hb, hnex, hDx]
        have ty : tag s y = Nat.pair 1 (ιD s (μD s y) (dataD s y)) + 1 := by
          simp [tag, hyb, hney, hDy]
        have hμx : (nxt s x).1 = μD s x := by simp [nxt, hb, hnex, hDx, res]
        have hμy : (nxt s y).1 = μD s y := by simp [nxt, hyb, hney, hDy, res]
        have hμ : μD s x = μD s y := hμx.symm.trans (hlev.trans hμy)
        rw [tx, ty, add_left_inj, Nat.pair_eq_pair] at htag
        have hbx := bnd_spec s hx hlx
        have hby := bnd_spec s hy hly
        have memx : dataD s x ∈ SD s (μD s y) := by
          rw [← hμ]
          exact ⟨le_max_left _ _, le_max_right _ _, nd_mem_T s hbx.1.le,
            (le_max_right _ _ : bnd s x ≤ μD s x)⟩
        have memy : dataD s y ∈ SD s (μD s y) :=
          ⟨le_max_left _ _, le_max_right _ _, nd_mem_T s hby.1.le,
            (le_max_right _ _ : bnd s y ≤ μD s y)⟩
        have hdata : dataD s x = dataD s y := ιD_injOn s _ memx memy (hμ ▸ htag.2)
        simp only [dataD, Prod.mk.injEq] at hdata
        obtain ⟨hlad, hbnd, hnd⟩ := hdata
        refine lad_zero_ne s hDx hDy hxy.1 (fun ξ hξ ↦ ?_) hlad
        rcases lt_or_ge ξ (bnd s x) with h1 | h1
        · have := congrArg (fun z ↦ ev z ξ) hnd
          rwa [ev_nd s h1, ev_nd s (hbnd ▸ h1)] at this
        · rw [← hbx.2 ξ hξ h1, ← hby.2 ξ (hξ.trans hxy.1) (hbnd ▸ h1)]
          exact ev_of_below hxy ξ hξ
      · have tx : tag s x = Nat.pair 1 (ιD s (μD s x) (dataD s x)) + 1 := by
          simp [tag, hb, hnex, hDx]
        have ty : tag s y = Nat.pair 2 (ιN s (F₀ y.1) y) + 1 := by simp [tag, hyb, hney, hDy]
        rw [tx, ty, add_left_inj, Nat.pair_eq_pair] at htag
        omega
      · have tx : tag s x = Nat.pair 2 (ιN s (F₀ x.1) x) + 1 := by simp [tag, hb, hnex, hDx]
        have ty : tag s y = Nat.pair 1 (ιD s (μD s y) (dataD s y)) + 1 := by
          simp [tag, hyb, hney, hDy]
        rw [tx, ty, add_left_inj, Nat.pair_eq_pair] at htag
        omega
      · -- both levels outside `D`: the recorded nodes coincide
        have tx : tag s x = Nat.pair 2 (ιN s (F₀ x.1) x) + 1 := by simp [tag, hb, hnex, hDx]
        have ty : tag s y = Nat.pair 2 (ιN s (F₀ y.1) y) + 1 := by simp [tag, hyb, hney, hDy]
        have hμx : (nxt s x).1 = F₀ x.1 := by simp [nxt, hb, hnex, hDx, res]
        have hμy : (nxt s y).1 = F₀ y.1 := by simp [nxt, hyb, hney, hDy, res]
        have hμ : F₀ x.1 = F₀ y.1 := hμx.symm.trans (hlev.trans hμy)
        rw [tx, ty, add_left_inj, Nat.pair_eq_pair] at htag
        have memx : x ∈ SN s (F₀ y.1) := ⟨hx, hlx, hDx, hμ⟩
        have memy : y ∈ SN s (F₀ y.1) := ⟨hy, hly, hDy, rfl⟩
        have := ιN_injOn s _ memx memy (hμ ▸ htag.2)
        exact absurd (congrArg Sigma.fst this) hxy.1.ne

/-- **Strictly comparable nodes have different codes.** -/
theorem code_ne : ∀ (γ : OmegaOne) (y : Node), y.1 = γ → y ∈ T s →
    ∀ x ∈ T s, Below x y → code s x ≠ code s y := by
  intro γ
  induction γ using WellFoundedLT.induction with
  | _ γ IH =>
  intro y hyγ hy x hx hxy hcode
  have hyb : y.1 ≠ ⊥ := ne_bot_of_gt hxy.1
  rw [code_cons s hy hyb] at hcode
  by_cases hxb : x.1 = ⊥
  · rw [code_bot s hxb] at hcode; exact List.cons_ne_nil _ _ hcode.symm
  rw [code_cons s hx hxb, List.cons.injEq] at hcode
  obtain ⟨htag, htail⟩ := hcode
  have hsx := nxt_spec s hx hxb
  have hsy := nxt_spec s hy hyb
  have hne := nxt_ne s hx hy hxy hxb htag
  have hmx : nxt s x ∈ T s := hsx.2.2 ▸ res_mem_T s hx hsx.2.1.le
  have hmy : nxt s y ∈ T s := hsy.2.2 ▸ res_mem_T s hy hsy.2.1.le
  -- both next nodes are restrictions of `y`
  have hrx : nxt s x = res y (nxt s x).1 :=
    calc nxt s x = res x (nxt s x).1 := hsx.2.2
      _ = res (res y x.1) (nxt s x).1 := by rw [hxy.2]
      _ = res y (nxt s x).1 := res_res y hsx.2.1.le
  have hry : nxt s y = res y (nxt s y).1 := hsy.2.2
  rcases below_or_eq_or_below y (nxt s x).1 (nxt s y).1 with h | h | h
  · rw [← hrx, ← hry] at h
    exact IH _ (hyγ ▸ hsy.2.1) (nxt s y) rfl hmy (nxt s x) hmx h htail
  · rw [← hrx, ← hry] at h
    exact hne h
  · rw [← hrx, ← hry] at h
    exact IH _ (hyγ ▸ hsx.2.1.trans hxy.1) (nxt s x) rfl hmx (nxt s y) hmy h htail.symm

/-- **Specialness.** A colouring of nodes by natural numbers, injective on strictly comparable
nodes of the walk tree. -/
noncomputable def col (x : Node) : ℕ := Encodable.encode (code s x)

theorem col_ne {γ₁ γ₂ δ₁ δ₂ : OmegaOne} (h12 : γ₁ < γ₂) (h1 : γ₁ ≤ δ₁) (h2 : γ₂ ≤ δ₂)
    (hagree : ∀ α < γ₁, rho s C α δ₁ = rho s C α δ₂) :
    col s (nd s δ₁ γ₁) ≠ col s (nd s δ₂ γ₂) := by
  intro h
  have hcode := Encodable.encode_injective h
  have hbelow : Below (nd s δ₁ γ₁) (nd s δ₂ γ₂) := by
    refine ⟨h12, node_ext rfl fun ξ hξ ↦ ?_⟩
    change ξ < γ₁ at hξ
    change ev (res (nd s δ₂ γ₂) γ₁) ξ = _
    rw [ev_res _ hξ, ev_nd s (hξ.trans h12), ev_nd s hξ]
    exact (hagree ξ hξ).symm
  exact code_ne s γ₂ _ rfl (nd_mem_T s h2) _ (nd_mem_T s h1) hbelow hcode

end TopologyByExample.SpecialWalk

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.SpecialWalkTree.Tree
section _Consolidated_005

/-!
# The walk tree as a special Aronszajn tree

`SpecialWalk.WalkTree` is the walk tree `T(ρ)` of `TopologyByExample.SpecialWalk` (with
`s = false`), ordered by restriction. It is a special `ω₁`-tree in the sense of
`SpecialAronszajn.IsSpecialTree` (`isSpecialTree`), with every level nonempty, and carries the tree
topology (`isTreeTopology`). By Fleissner's theorem it is countably paracompact under `MA(ℵ₁)`
(`countablyParacompactSpace_of_martinsAxiom`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.SpecialWalk

open SpecialAronszajn

/-- The nodes of the walk tree `T(ρ)` (counting `α` itself). -/
def WalkTree : Type := {x : Node // x ∈ T false}

namespace WalkTree

instance : PartialOrder WalkTree where
  le x y := x = y ∨ Below x.val y.val
  lt x y := Below x.val y.val
  le_refl x := Or.inl rfl
  le_trans x y z hxy hyz := by
    rcases hxy with rfl | hxy
    · exact hyz
    rcases hyz with rfl | hyz
    · exact Or.inr hxy
    · exact Or.inr (hxy.trans hyz)
  lt_iff_le_not_ge x y := by
    refine ⟨fun h ↦ ⟨Or.inr h, ?_⟩, ?_⟩
    · rintro (rfl | h')
      · exact lt_irrefl _ h.1
      · exact lt_asymm h.1 h'.1
    · rintro ⟨rfl | h, h'⟩
      · exact absurd (Or.inl rfl) h'
      · exact h
  le_antisymm x y hxy hyx := by
    rcases hxy with rfl | hxy
    · rfl
    rcases hyx with rfl | hyx
    · rfl
    · exact absurd hxy.1 (lt_asymm hyx.1)

theorem lt_iff {x y : WalkTree} : x < y ↔ Below x.val y.val := Iff.rfl

/-- The height of a node. -/
def ht (x : WalkTree) : OmegaOne := x.val.1

/-- The colouring of the walk tree. -/
def colour (x : WalkTree) : ℕ := col false x.val

/-- The restriction of a node to a lower level. -/
def restrict (x : WalkTree) (μ : OmegaOne) (h : μ ≤ ht x) : WalkTree :=
  ⟨res x.val μ, res_mem_T false x.property h⟩

theorem restrict_lt (x : WalkTree) {μ : OmegaOne} (h : μ < ht x) :
    restrict x μ h.le < x :=
  below_res h

theorem eq_restrict_of_lt {x y : WalkTree} (h : x < y) : x = restrict y (ht x) h.1.le :=
  Subtype.ext h.2.symm

theorem lin ⦃t a b : WalkTree⦄ (ha : a < t) (hb : b < t) : a ≤ b ∨ b ≤ a := by
  rw [eq_restrict_of_lt ha, eq_restrict_of_lt hb]
  rcases below_or_eq_or_below t.val (ht a) (ht b) with h | h | h
  · exact Or.inl (Or.inr h)
  · exact Or.inl (Or.inl (Subtype.ext h))
  · exact Or.inr (Or.inr h)

theorem isSpecialTree : IsSpecialTree ht colour where
  ht_lt _ _ h := h.1
  exists_pred t β hβ := ⟨restrict t β hβ.le, restrict_lt t hβ, rfl⟩
  lin := lin
  countable_level α := by
    have hinj : Function.Injective (fun x : WalkTree ↦ x.val) := Subtype.val_injective
    refine ((countable_level false α).preimage hinj).mono fun x hx ↦ ?_
    exact ⟨x.property, hx⟩
  col_ne s t h hst := code_ne false (ht t) t.val rfl t.property s.val s.property h
    (Encodable.encode_injective hst)
  eq_of_pred x y hxy hpred _ hlim := by
    refine Subtype.ext (node_ext hxy fun ξ hξ ↦ ?_)
    obtain ⟨z, hz, hzx⟩ := hlim _ (restrict_lt x hξ)
    have hξz : ξ < ht z := hz.1
    exact (ev_of_below hzx ξ hξz).symm.trans (ev_of_below (hpred z hzx) ξ hξz)

theorem nonempty_level (α : OmegaOne) : (ht ⁻¹' {α}).Nonempty :=
  ⟨⟨nd false α α, nd_mem_T false le_rfl⟩, rfl⟩

theorem lin' : ∀ ⦃t a b : WalkTree⦄, a < t → b < t → a ≤ b ∨ b ≤ a := lin

/-- The tree topology on the walk tree. -/
instance : TopologicalSpace WalkTree := treeTopology WalkTree lin'

theorem isTreeTopology : IsTreeTopology WalkTree := isTreeTopology_treeTopology WalkTree lin'

/-- The walk tree is a union of countably many antichains. -/
theorem exists_antichains : ∃ A : ℕ → Set WalkTree, (⋃ n, A n = univ) ∧
    ∀ n, ∀ x ∈ A n, ∀ y ∈ A n, x ≤ y → x = y := by
  refine ⟨fun n ↦ colour ⁻¹' {n}, eq_univ_of_forall fun x ↦ mem_iUnion.2 ⟨colour x, rfl⟩,
    fun n x hx y hy hxy ↦ ?_⟩
  rcases hxy.eq_or_lt with h | h
  · exact h
  · exact absurd (hx.trans hy.symm) (isSpecialTree.col_ne h)

/-- **Fleissner.** Under `MA(ℵ₁)` the walk tree is countably paracompact. -/
theorem countablyParacompactSpace_of_martinsAxiom
    (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) : CountablyParacompactSpace WalkTree :=
  isSpecialTree.countablyParacompactSpace_of_martinsAxiom isTreeTopology hMA

end WalkTree

end TopologyByExample.SpecialWalk

end

end _Consolidated_005
