/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalTests

/-!
# Continuous maps detecting a small diagonal

A countable system of separating maps into spaces with small
diagonals suffices when each map either has countable fibres
or takes values in a T₁ space. For a sum, the tests on the
summands suffice together with the mixed rectangles.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.SmallDiagonal

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Test all pairs distinguished by a continuous map. -/
theorem on_preimage {f : X → Y} (hf : Continuous f) (h : SmallDiagonal Y)
    (hc : T1Space Y ∨ ∀ y, (f ⁻¹' {y}).Countable) :
    On (Prod.map f f ⁻¹' (diagonal Y)ᶜ) := by
  intro S hs hu
  let g := Prod.map f f
  by_cases he : (g '' S).Countable
  · obtain ⟨p, hp, hq⟩ : ∃ p ∈ g '' S, ¬(S ∩ g ⁻¹' {p}).Countable := by
      by_contra! hn
      have hc : (⋃ p ∈ g '' S, S ∩ g ⁻¹' {p}).Countable := he.biUnion hn
      refine hu (hc.mono fun x hx ↦ ?_)
      exact mem_iUnion₂.mpr ⟨g x, mem_image_of_mem _ hx, hx, rfl⟩
    rcases hc with h₁ | h₂
    · refine ⟨S ∩ g ⁻¹' {p}, inter_subset_left, hq, ?_⟩
      intro q hq heq
      have hm := closure_minimal (inter_subset_right (s := S))
        (isClosed_singleton.preimage (show Continuous g from hf.prodMap hf)) hq
      have hn : p ∈ (diagonal Y)ᶜ := image_subset_iff.mpr hs hp
      rw [← show g q = p from hm] at hn
      exact hn (congrArg f heq)
    refine (hq (((h₂ p.1).prod (h₂ p.2)).mono ?_)).elim
    intro q hq
    exact ⟨congrArg Prod.fst (show g q = p from hq.2),
      congrArg Prod.snd (show g q = p from hq.2)⟩
  exact of_uncountable_projection hf h hs he

/-- A countable family of separating maps suffices if each target is T₁
or the corresponding fibres are countable. -/
theorem of_separating {ι : Type*} [Countable ι] {A : ι → Type*}
    [∀ i, TopologicalSpace (A i)] {f : ∀ i, X → A i} (hf : ∀ i, Continuous (f i))
    (ha : ∀ i, SmallDiagonal (A i))
    (hc : ∀ i, T1Space (A i) ∨ ∀ y, (f i ⁻¹' {y}).Countable)
    (hs : ∀ x y : X, x ≠ y → ∃ i, f i x ≠ f i y) : SmallDiagonal X := by
  refine iff_on.mpr ((On.biUnion (countable_univ (α := ι))
    (fun i _ ↦ on_preimage (hf i) (ha i) (hc i))).mono ?_)
  intro p hp
  obtain ⟨i, hi⟩ := hs p.1 p.2 hp
  exact mem_iUnion₂.mpr ⟨i, trivial, hi⟩

/-- Taking a sum preserves and reflects the small diagonal condition. -/
theorem sum_iff : SmallDiagonal (X ⊕ Y) ↔ SmallDiagonal X ∧ SmallDiagonal Y := by
  refine ⟨fun h ↦ ⟨of_injective continuous_inl Sum.inl_injective h,
    of_injective continuous_inr Sum.inr_injective h⟩, ?_⟩
  rintro ⟨hx, hy⟩
  let l : X → X ⊕ Y := Sum.inl
  let r : Y → X ⊕ Y := Sum.inr
  have hl : On (range l ×ˢ range r) := by
    refine On.of_closed (isClosed_range_inl.prod isClosed_range_inr) ?_
    rintro ⟨x, y⟩ ⟨⟨u, rfl⟩, ⟨v, rfl⟩⟩
    exact Sum.inl_ne_inr
  have hr : On (range r ×ˢ range l) := by
    refine On.of_closed (isClosed_range_inr.prod isClosed_range_inl) ?_
    rintro ⟨x, y⟩ ⟨⟨u, rfl⟩, ⟨v, rfl⟩⟩
    exact Sum.inr_ne_inl
  refine iff_on.mpr ((((iff_on.mp hx).image (f := l) IsClosedEmbedding.inl).union
    ((iff_on.mp hy).image (f := r) IsClosedEmbedding.inr)).union (hl.union hr) |>.mono ?_)
  rintro ⟨x | y, x' | y'⟩ he
  · exact .inl (.inl ⟨(x, x'), fun h ↦ he (congrArg l h), rfl⟩)
  · exact .inr (.inl ⟨mem_range_self x, mem_range_self y'⟩)
  · exact .inr (.inr ⟨mem_range_self y, mem_range_self x'⟩)
  · exact .inl (.inr ⟨(y, y'), fun h ↦ he (congrArg r h), rfl⟩)

end TopologyByExample.SmallDiagonal
