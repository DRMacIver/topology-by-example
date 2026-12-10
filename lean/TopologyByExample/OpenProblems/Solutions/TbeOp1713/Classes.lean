/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.OmegaOne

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
