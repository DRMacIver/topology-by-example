/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Exact Borel order three on a Luzin set

On a Luzin set, every Borel set differs from an open set by a countable set.
The complement of a countable dense set witnesses that order two does not suffice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LuzinOrder

open PorterWoodsMonkSetTheory

variable {X : Type} [TopologicalSpace X]

private theorem approximation (h : ∀ F : Set X, IsNowhereDense F → F.Countable)
    {B : Set X} (hb : IsBorelSet B) :
    ∃ U : Set X, IsOpen U ∧ (U \ B).Countable ∧ (B \ U).Countable := by
  let S := {A : Set X | ∃ U : Set X, IsOpen U ∧ (U \ A).Countable ∧ (A \ U).Countable}
  refine hb S ?_ ?_ ?_
  · exact fun U hu ↦ ⟨U, hu, by simp, by simp⟩
  · rintro A ⟨U, hu, h₁, h₂⟩
    have hf := h (frontier Uᶜ) (isClosed_frontier.isNowhereDense_iff.mpr
      (interior_frontier hu.isClosed_compl))
    rw [hu.isClosed_compl.frontier_eq] at hf
    refine ⟨interior Uᶜ, isOpen_interior, h₂.mono ?_, (h₁.union hf).mono ?_⟩
    · exact fun x hx ↦ ⟨not_not.mp hx.2, interior_subset hx.1⟩
    · intro x hx
      by_cases hxU : x ∈ U
      · exact Or.inl ⟨hxU, hx.1⟩
      exact Or.inr ⟨hxU, hx.2⟩
  · intro f hf
    choose U hu h₁ h₂ using hf
    refine ⟨⋃ i, U i, isOpen_iUnion hu, (countable_iUnion h₁).mono ?_,
      (countable_iUnion h₂).mono ?_⟩
    · rintro x ⟨hx, hn⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      exact mem_iUnion.mpr ⟨i, hi, fun h ↦ hn (mem_iUnion.mpr ⟨i, h⟩)⟩
    · rintro x ⟨hx, hn⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      exact mem_iUnion.mpr ⟨i, hi, fun h ↦ hn (mem_iUnion.mpr ⟨i, h⟩)⟩

private theorem level_one {A : Set X} (h : IsGδ Aᶜ) : A ∈ BorelLevelNat 1 := by
  obtain ⟨U, hu, he⟩ := h.eq_iInter_nat
  refine ⟨fun n ↦ (U n)ᶜ, ?_, ?_⟩
  · intro n
    rw [compl_compl]
    exact hu n
  · rw [← compl_iInter, ← he, compl_compl]

private theorem level_two [MetrizableSpace X]
    (h : ∀ F : Set X, IsNowhereDense F → F.Countable) {B : Set X} (hb : IsBorelSet B) :
    B ∈ BorelLevelNat 2 := by
  obtain ⟨U, hu, h₁, h₂⟩ := approximation h hb
  have hi : IsGδ (U ∩ B) := by
    have he : U ∩ B = U ∩ (U \ B)ᶜ := by ext; simp; tauto
    rw [he]
    exact hu.isGδ.inter h₁.isGδ_compl
  obtain ⟨f, hf, he⟩ := level_one h₂.isGδ_compl
  refine ⟨fun n ↦ U ∩ B ∪ f n, ?_, ?_⟩
  · intro n
    apply level_one
    rw [compl_compl]
    have hc : IsClosed (f n) := isOpen_compl_iff.mp (hf n)
    exact hi.union hc.isGδ
  · rw [← union_iUnion, ← he]
    ext
    simp
    tauto

private theorem exact_three [MetrizableSpace X] [SeparableSpace X] (hun : ¬ Countable X)
    (h : ∀ F : Set X, IsNowhereDense F → F.Countable) : HasExactFiniteBorelOrder X 3 := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  have hb : IsBorelSet Dᶜ := by
    intro S ho hcomp hu
    obtain ⟨f, hf, he⟩ := level_one hc.isGδ_compl
    refine hcomp D ?_
    rw [he]
    apply hu
    intro n
    simpa using hcomp _ (ho _ (show IsOpen (f n)ᶜ from hf n))
  have hn : Dᶜ ∉ BorelLevelNat 1 := by
    rintro ⟨f, hf, he⟩
    have hs (n : ℕ) : (f n).Countable := by
      apply h
      apply (isClosed_isNowhereDense_iff_compl.mpr ⟨hf n, hd.mono ?_⟩).2
      intro x hx hx'
      exact (show x ∈ Dᶜ by rw [he]; exact mem_iUnion.mpr ⟨n, hx'⟩) hx
    apply hun
    rw [← countable_univ_iff, ← union_compl_self D, he]
    exact hc.union (countable_iUnion hs)
  refine ⟨by decide, fun _ ↦ level_two h, fun m hm ↦ ⟨Dᶜ, hb, ?_⟩⟩
  interval_cases m
  · intro ho
    exact hn (level_one ((show IsOpen Dᶜ from ho).isClosed_compl.isGδ))
  · exact hn

/-- Under CH, a Luzin set witnesses TBE-OP-2612. -/
public theorem order_three_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    SierpinskiSetImpliesSeparableMetricOfBorelOrderThree := by
  obtain ⟨L, hl, hs⟩ := SetTheory.exists_luzinSet_real_of_ch hch
  refine ⟨L, inferInstance, inferInstance, inferInstance, exact_three (fun _ ↦ hl
    (Set.to_countable _)) ?_⟩
  intro F hf
  have hc := hs _ hf.image_val.isMeagre
  refine countable_of_injective_of_countable_image Subtype.val_injective.injOn (hc.mono ?_)
  rintro _ ⟨x, hx, rfl⟩
  exact ⟨x.property, x, hx, rfl⟩

/-- The omission of order three in TBE-OP-1319 fails under CH. -/
public theorem no_omission_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ BorelOrderSpectrumOmitsThreeWhileAttainingFour := by
  obtain ⟨X, t, hs, hm, h⟩ := order_three_ch hch
  exact fun h' ↦ h'.2 X hs hm h

end TopologyByExample.OpenProblems.Resolved.LuzinOrder
