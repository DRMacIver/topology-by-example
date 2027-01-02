/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Profile.Rule
public import TopologyByExample.Theorems.Transversal.Levels.ZFC
public import TopologyByExample.Theorems.Transversal.Stars.Full
public import TopologyByExample.Theorems.Transversal.KNetwork
public import TopologyByExample.Theorems.NetworkValues
import all TopologyByExample.Theorems.AlphaProfile
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The four profiles below the α-hierarchy in ZFC

If even α₄ fails, the two dichotomies behave independently. The
tagged levels can also be used to switch off the full dichotomy in
any profile in which α₂ fails.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.Alpha.Transversal.Profile

/-- The tagged levels realize the third gap without the full dichotomy. -/
theorem levels : Possible (fun k ↦ Kind.three.index ≤ k.index) False True := by
  obtain ⟨X, t, -, -, -, -, -, -, -, hs, -, hb, -, x, ha, hn, -⟩ :=
    TransversalLevels.ZFC.exists_countable
  refine ⟨X, t, x, fun k ↦ ⟨fun h ↦ ?_, fun h ↦ Selects.weaken (hs.out x) h⟩,
    iff_false_intro ha, iff_true_intro (hb.out x)⟩
  by_contra he
  have : k.index ≤ Kind.two.index := by cases k <;> simp only [Kind.index] at he ⊢ <;> omega
  exact hn (h.weaken this)

/-- The sequential fan satisfies both dichotomies and fails even α₄. -/
theorem fan : Possible (fun _ ↦ False) True True := by
  have : CountableKNetwork SequentialFan := SequentialFan.countableKNetwork
  obtain ⟨ha, hb⟩ := CountableCsStar.transversal (CountableKNetwork.csStar (X := SequentialFan))
  obtain ⟨X, t, x, ht, hf, hp⟩ := global_point SequentialFan
  refine ⟨X, t, x, fun k ↦ iff_false_intro fun hk ↦ ?_,
    iff_true_intro (hf.mpr ha), iff_true_intro (hp.mpr hb)⟩
  exact sequentialFan (((ht k).mp hk).weaken (by cases k <;> decide))

/-- The stars have only the full dichotomy. -/
theorem stars : Possible (fun _ ↦ False) True False := by
  refine ⟨_, _, TransversalStars.root, fun k ↦ iff_false_intro fun hk ↦ ?_,
    iff_true_intro TransversalStars.fullAt, iff_false_intro TransversalStars.not_partialAt⟩
  exact TransversalStars.not_selects_four (hk.weaken (by cases k <;> decide))

theorem Possible.drop_full {P : Kind → Prop} {A B : Prop} (h : Possible P A B) (h₂ : ¬P .two) :
    Possible P False B := by
  have he (k : Kind) : (P k ∧ Kind.three.index ≤ k.index) ↔ P k := by
    refine ⟨And.left, fun hk ↦ ⟨hk, ?_⟩⟩
    by_contra hn
    refine h₂ (h.compatible.1 k .two ?_ hk)
    cases k <;> simp only [Kind.index] at hn ⊢ <;> omega
  simpa only [he, and_false, and_true] using h.meet levels

/-- Without any cardinal hypothesis all four choices work on the
empty α-profile. -/
theorem empty (A B : Prop) : Possible (fun _ ↦ False) A B := by
  have h : Possible (fun _ ↦ False) True B := by
    by_cases hb : B
    · rw [propext (iff_true_intro hb)]
      exact fan
    rw [propext (iff_false_intro hb)]
    exact stars
  by_cases ha : A
  · rw [propext (iff_true_intro ha)]
    exact h
  rw [propext (iff_false_intro ha)]
  exact h.drop_full (fun h ↦ h)

end TopologyByExample.Alpha.Transversal.Profile
