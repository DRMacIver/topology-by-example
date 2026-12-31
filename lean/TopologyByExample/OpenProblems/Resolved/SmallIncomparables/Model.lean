/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ShortMathias.Model
public import TopologyByExample.Forcing.Certificates.Sentence
import all TopologyByExample.Forcing.ShortMathias.Tower
import TopologyByExample.Forcing.CompactnessFails.ShortHechler
import TopologyByExample.Forcing.Cohen.AlephTwoModel
import TopologyByExample.Forcing.Principles.Sentences

/-!
# A cover by families reaped inside every infinite set

In the short mixed Hechler and Mathias iteration, every set of numbers
occurs at some countable stage. A later unsplit real can be transported
into any given infinite set while still reaping the whole stage.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SmallIncomparables

open TransitiveModel


open CompactnessFails

/-- A level is reaped inside each infinite set. The relation `S` codes the
sets of natural numbers present at each level. -/
def LevelsIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ S ∈ M, (∀ X ∈ M, X ⊆ ZFSet.omega → ∃ a ∈ aleph1In M, ZFSet.pair a X ∈ S) ∧
    ∀ a ∈ aleph1In M, ∀ A ∈ M, IsInfiniteSubOmega A →
      ∃ B ∈ M, B ⊆ A ∧ IsInfiniteSubOmega B ∧
        ∀ X ∈ M, X ⊆ ZFSet.omega → ZFSet.pair a X ∈ S →
          AlmostSubset B X ∨ AlmostSubset B (ZFSet.omega \ X)

theorem levels_sentence : HasSentence LevelsIn.{0} :=
  HasSentence.of_uniform (by
    unfold LevelsIn IsInfiniteSubOmega AlmostSubset
    uform_auto)

theorem levels_of_mixed {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    {V : ZFSet.{u} → Set ZFSet.{u}} (hV : IsLevels M N V)
    (h : ∀ a ∈ aleph1In N, FSFrame.AddsReals (V a) N a) : LevelsIn N := by
  have hu (a) (ha : a ∈ aleph1In N) : ∃ Y ∈ N, ShortMathias.Unsplit (V a) Y := by
    have hs := isLimitOrdinal_aleph1In.2.2 _ ha
    have hn : ¬ FSFrame.LimitStage (insert a a) := by
      intro hl
      obtain ⟨b, hb, hab⟩ := hl _ (ZFSet.mem_insert _ _)
      rcases ZFSet.mem_insert_iff.mp hb with rfl | hb
      · exact ZFSet.mem_irrefl _ hab
      · exact ZFSet.mem_asymm hab hb
    obtain ⟨Y, hY, hi, hr⟩ := (h _ hs).2 hn
    exact ⟨Y, hY, hi, fun X hX ↦ hr X (hV.mono _ hs _ (ZFSet.mem_insert _ _) hX)⟩
  obtain ⟨S, hS, hlevel⟩ := hV.level _ omega_mem (hasInjectionIn_refl omega_mem)
  refine ⟨S, hS, ?_, ?_⟩
  · intro X hX hx
    obtain ⟨a, ha, hx'⟩ := hV.cover _ omega_mem (hasInjectionIn_refl omega_mem) X hX hx
    exact ⟨a, ha, (hlevel _ ha _ hx).mpr hx'⟩
  · intro a ha A hA hi
    obtain ⟨B, hb, hs, hb', hr⟩ := ShortMathias.inside_level hV hu ha hA hi
    exact ⟨B, hb, hs, hb', fun X _ hx hp ↦ hr _ ((hlevel _ ha _ hx).mp hp) hx⟩

/-- The mixed iteration over a model with `𝔠 = 2 ^ ℵ₁ = ℵ₂`. -/
theorem model : ∃ N : CTM.{u}, ¬ CHIn N.carrier ∧ DominatingNumberEqAleph1In N.carrier ∧
    LevelsIn N.carrier := by
  obtain ⟨M, hc, hp, -⟩ := exists_ctm_cohen_aleph2.{u}
  obtain ⟨P, hP, hs, h⟩ := ShortMathias.mixed_poset M hc hp
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  obtain ⟨V, -, hV, hv⟩ := h _ hG
  have hc' := (continuum_of_ccc M P hP hs hc hp hG).1
  exact ⟨M.extend P hG, continuumEqAleph2In_implies_not_chIn hc',
    hV.dominatingNumberEqAleph1In (ShortMathias.cofinal hV hv).1, levels_of_mixed hV hv⟩

end TopologyByExample.Forcing.SmallIncomparables
