/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlap.Universal
public import TopologyByExample.Theorems.AlphaOverlap.Spectrum
import all TopologyByExample.Theorems.AlphaInjection

/-!
# All hereditary tests are comparable

A family is persistent on an initial segment of the ordinals.
Inclusion of these segments implies the corresponding implication
at every point in every space. For α₁.₅ points only positive
countable powers of ω and ω₁ need be retained. The comparison is
then exact under 𝔭 = 𝔠, already on countable first-gap examples.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter
open scoped Ordinal

namespace TopologyByExample.Alpha.Overlap

open Cardinal CardinalCharacteristics

universe u

variable {R S : Family} {κ β : Ordinal.{0}}

/-- Persistence passes to smaller ordinals. -/
theorem Persistent.mono (h : Persistent R κ) (hb : β ≤ κ) : Persistent R β := by
  obtain ⟨M, hi, hm⟩ := h
  exact ⟨M, hi, hm.mono hb⟩

/-- The critical ordinals of two points are ordered exactly as
the sets of hereditary tests that succeed there. -/
theorem Critical.le_iff {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {x : X} {y : Y} (hx : Critical κ x) (hy : Critical β y) :
    κ ≤ β ↔ ∀ R : Family, Antitone R → R ∅ →
      HalfFor x (OnFamily R) → HalfFor y (OnFamily R) := by
  constructor
  · intro h R hr h0 hp
    exact (hy.test hr h0).mpr fun he ↦ (hx.test hr h0).mp hp (he.mono h)
  intro h
  by_contra! hl
  have hk : κ ≤ ω₁ := hx.elim (fun hf ↦ hf.countable.le) (fun he ↦ he.1.le)
  obtain ⟨R, hu⟩ := exists_universal (hl.trans_le hk)
  have hn : ¬ Persistent R κ := by
    rintro ⟨M, hi, hm⟩
    exact hm M Subset.rfl hi β hl (nerveRank_antitone β (fun _ h ↦ h.2) hu.upper)
  have hp := h R hu.hereditary hu.empty ((hx.test hu.hereditary hu.empty).mpr hn)
  exact (hy.test hu.hereditary hu.empty).mp hp ⟨_, infinite_univ, hu.lower⟩

/-- Every two hereditary families are comparable by the selection
conditions they impose. The direction works uniformly for all points
of all spaces. -/
theorem comparable (hr : Antitone R) (hr0 : R ∅) (hs : Antitone S) (hs0 : S ∅) :
    (∀ {X : Type u} [TopologicalSpace X] (x : X),
      HalfFor x (OnFamily R) → HalfFor x (OnFamily S)) ∨
    (∀ {X : Type u} [TopologicalSpace X] (x : X),
      HalfFor x (OnFamily S) → HalfFor x (OnFamily R)) := by
  by_cases h : ∀ κ, Persistent S κ → Persistent R κ
  · left
    intro X t x hx
    by_cases hy : Selects .one x
    · exact hy.halfFor
    obtain ⟨κ, hk, -⟩ := existsUnique_critical hy
    exact (hk.test hs hs0).mpr fun he ↦ (hk.test hr hr0).mp hx (h κ he)
  right
  push Not at h
  obtain ⟨β, hb, hn⟩ := h
  intro X t x hx
  by_cases hy : Selects .one x
  · exact hy.halfFor
  obtain ⟨κ, hk, -⟩ := existsUnique_critical hy
  refine (hk.test hr hr0).mpr fun he ↦ ?_
  rcases le_total β κ with hl | hl
  · exact hn (he.mono hl)
  exact (hk.test hs hs0).mp hx (hb.mono hl)

/-- The possible critical ordinals at α₁.₅ points failing α₁. -/
def GapLevel (κ : Ordinal.{0}) : Prop :=
  κ = ω₁ ∨ ∃ ξ : Ordinal.{0}, 0 < ξ ∧ ξ < ω₁ ∧ ω ^ ξ = κ

/-- No other critical ordinals occur in the first gap. -/
theorem Critical.level {X : Type*} [TopologicalSpace X] {x : X} (h : Critical κ x)
    (hx : Selects .half x) : GapLevel κ :=
  h.elim (fun hf ↦ .inr (hf.exponent hx)) (fun hc ↦ .inl hc.1)

/-- The sufficient direction of the first-gap comparison is unconditional. -/
theorem compare_families {X : Type*} [TopologicalSpace X] {x : X} (hx : Selects .half x)
    (hr : Antitone R) (hr0 : R ∅) (hs : Antitone S) (hs0 : S ∅)
    (h : ∀ κ, GapLevel κ → Persistent S κ → Persistent R κ) :
    HalfFor x (OnFamily R) → HalfFor x (OnFamily S) := by
  by_cases hy : Selects .one x
  · exact fun _ ↦ hy.halfFor
  obtain ⟨κ, hk, -⟩ := existsUnique_critical hy
  exact fun hh ↦ (hk.test hs hs0).mpr fun he ↦
    (hk.test hr hr0).mp hh (h κ (hk.level hx) he)

/-- Realize each critical ordinal, including the endpoint ω₁.
All lower ranks work throughout the example. -/
theorem realize_level (h : pseudoIntersectionNumber = 𝔠) (hk : GapLevel κ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Witness X ∧
      (∀ x : X, ∀ β < κ, HalfFor x (Ranked β)) ∧ ∃ x : X, Critical κ x := by
  rcases hk with rfl | ⟨ξ, hξ, hc, rfl⟩
  · obtain ⟨X, t, hw, hp⟩ := upper_separation h
    have hn : ∃ x : X, ¬ Selects .one x := by
      by_contra! h
      exact hw.not_one ⟨h⟩
    obtain ⟨x, hx⟩ := hn
    exact ⟨X, t, hw, fun y ↦ halfFor_compact_iff.mp (hp y), x, .inr ⟨rfl, hp x, hx⟩⟩
  obtain ⟨X, t, hw, hp, x, hx⟩ := realize_power h hξ hc
  exact ⟨X, t, hw, hp, x, .inl hx⟩

/-- Under 𝔭 = 𝔠, the exact criterion for implication throughout the
first gap is inclusion of the indicated persistence spectra. It is
enough to test countable Hausdorff almost discrete spaces in this gap
having a strongly Fréchet countable power. -/
theorem comparison_iff (h : pseudoIntersectionNumber = 𝔠)
    (hr : Antitone R) (hr0 : R ∅) (hs : Antitone S) (hs0 : S ∅) :
    (∀ (X : Type) [TopologicalSpace X], Witness X →
      (∀ x : X, HalfFor x (OnFamily R)) → ∀ x : X, HalfFor x (OnFamily S)) ↔
      ∀ κ, GapLevel κ → Persistent S κ → Persistent R κ := by
  constructor
  · intro ha κ hk he
    by_contra hn
    obtain ⟨X, t, hw, hp, x, hx⟩ := realize_level h hk
    have hm := ha X hw (fun y ↦ halfFor_of_not_persistent hn (hp y)) x
    exact (hx.test hs hs0).mp hm he
  intro he X t hw hp x
  exact compare_families (hw.half.out x) hr hr0 hs hs0 he (hp x)

end TopologyByExample.Alpha.Overlap
