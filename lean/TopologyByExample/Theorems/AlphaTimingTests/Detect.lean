/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTimingTests.Third

/-!
# Families of timing ideals that detect α₂

A family suffices exactly when every maximal ideal reduces to one
of its members. The criterion is the same for replies by points as
for infinite intersections. For tests by free ultrafilters this
becomes cofinality in the Rudin–Keisler order.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set TallIdeal
open scoped Cardinal

namespace TopologyByExample.Alpha.Timing.Ultra

open CardinalCharacteristics SetTheory Triple Choice

variable {F : Set (Set (Set ℕ))} {X : Type*} [TopologicalSpace X] {x : X}

/-- Every maximal ideal is below some member of F in the Katětov order. -/
def Covers (F : Set (Set (Set ℕ))) : Prop :=
  ∀ q, IsFreeUltrafilter q → ∃ J ∈ F, Below (dual q) J

/-- Any point satisfying such a family of static rules has α₂. -/
theorem Covers.two (hc : Covers F) (hf : ∀ J ∈ F, Law J)
    (h : ∀ J ∈ F, Static x (· ∉ J)) : Selects .two x := by
  apply two_iff_hit_full.mpr
  intro s hs _
  by_contra he
  obtain ⟨q, hq, ha⟩ := extend (rowIdeal.law hs (mt rowIdeal.full_iff.mpr he))
  obtain ⟨J, hj, hb⟩ := hc q hq
  have h₁ : Below (rowIdeal .hit x s) (dual q) := ⟨id, fun _ hm ↦ ha hm⟩
  exact (Timing.static_iff (hf _ hj)).mp (h _ hj) s hs (h₁.trans hb)

/-- Infinite intersections on a positive set suffice as well. -/
theorem Covers.two_of_infinite (hc : Covers F) (hf : ∀ J ∈ F, Law J)
    (h : ∀ J ∈ F, InfiniteHits x (· ∉ J)) : Selects .two x := by
  refine hc.two hf fun J hj ↦ (Choice.static_iff (hf _ hj).proper).mpr fun s hs _ ↦ ?_
  obtain ⟨E, he, hp⟩ := h _ hj s hs
  exact ⟨E, rowIdeal.infinite_subset he, hp⟩

/-- If some maximal ideal escapes all reductions, even simultaneous
success at both kinds of timing rule can occur in the third gap. -/
theorem countermodel (h : pseudoIntersectionNumber = 𝔠) (hf : ∀ J ∈ F, Law J)
    (hn : ¬ Covers F) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (y : Y), Model y ∧ Space .three Y ∧
      ¬ Space .two Y ∧ ∀ J ∈ F, Static y (· ∉ J) ∧ InfiniteHits y (· ∉ J) := by
  unfold Covers at hn
  push Not at hn
  obtain ⟨q, hq, hn⟩ := hn
  obtain ⟨Y, t, y, hm, h₃, h₂, ho⟩ := third_model h hq
  refine ⟨Y, t, y, hm, h₃, h₂, fun J hj ↦ ?_⟩
  have he := third_iff hq ho (hf J hj)
  exact ⟨he.1.mpr (hn J hj), he.2.mpr (hn J hj)⟩

/-- The exact criteria for testing α₂ by arbitrary ideal timing rules. -/
theorem detects_iff (h : pseudoIntersectionNumber = 𝔠) (hf : ∀ J ∈ F, Law J) :
    ((∀ (Y : Type) [TopologicalSpace Y] (y : Y),
      (∀ J ∈ F, Static y (· ∉ J)) → Selects .two y) ↔ Covers F) ∧
    ((∀ (Y : Type) [TopologicalSpace Y] (y : Y),
      (∀ J ∈ F, InfiniteHits y (· ∉ J)) → Selects .two y) ↔ Covers F) := by
  refine ⟨⟨fun he ↦ ?_, fun hc _ _ _ ↦ hc.two hf⟩,
    ⟨fun he ↦ ?_, fun hc _ _ _ ↦ hc.two_of_infinite hf⟩⟩
  · by_contra hn
    obtain ⟨Y, _, y, hm, -, h₂, hs⟩ := countermodel h hf hn
    exact h₂ ((space_iff_at hm.isolated _).mpr (he Y y fun J hj ↦ (hs J hj).1))
  by_contra hn
  obtain ⟨Y, _, y, hm, -, h₂, hs⟩ := countermodel h hf hn
  exact h₂ ((space_iff_at hm.isolated _).mpr (he Y y fun J hj ↦ (hs J hj).2))

/-- For tests by free ultrafilters the condition reads as ordinary
Rudin–Keisler cofinality. -/
theorem covers_image (S : Set (Ultrafilter ℕ)) :
    Covers (dual '' S) ↔ ∀ q, IsFreeUltrafilter q → ∃ p ∈ S, RK q p := by
  simp only [Covers, exists_mem_image, below_iff]

end TopologyByExample.Alpha.Timing.Ultra
