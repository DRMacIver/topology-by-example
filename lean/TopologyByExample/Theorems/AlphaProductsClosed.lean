/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Operators.Wedge
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Selection of convergent sets from two closed pieces

For α₃ and α₄ one piece has infinite traces on infinitely many rows.
For α₂ we combine the selections for the two pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology Filter

namespace TopologyByExample.Alpha

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  {f : Y → X} {g : Z → X} {x : X} {s : ℕ → Set X} {k : Kind}

/-- A trace in an embedded space converges at the corresponding point. -/
theorem Converges.trace {T : Set X} {y : Y} (h : Converges (f y) T) (hf : IsEmbedding f) :
    Converges y (f ⁻¹' T) := by
  intro U hu
  rw [hf.isInducing.nhds_eq_comap] at hu
  obtain ⟨V, hv, hV⟩ := mem_comap.mp hu
  exact ((h V hv).preimage hf.injective.injOn).subset fun _ hy ↦ ⟨hy.1, fun he ↦ hy.2 (hV he)⟩

/-- The image under a continuous map still has finite exceptions. -/
theorem Converges.map {T : Set Y} {y : Y} (h : Converges y T) (hf : Continuous f) :
    Converges (f y) (f '' T) := by
  intro U hu
  refine ((h _ (hf.continuousAt.preimage_mem_nhds hu)).image f).subset ?_
  rintro _ ⟨⟨z, hz, rfl⟩, he⟩
  exact ⟨z, ⟨hz, he⟩, rfl⟩

omit [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z] in
private theorem one_trace (hu : range f ∪ range g = univ) {T : Set X} (hi : T.Infinite) :
    (f ⁻¹' T).Infinite ∨ (g ⁻¹' T).Infinite := by
  by_contra! h
  apply hi
  apply ((h.1.image f).union (h.2.image g)).subset
  intro z hz
  rcases hu.symm.subset (mem_univ z) with ⟨y, rfl⟩ | ⟨y, rfl⟩
  · exact .inl ⟨y, hz, rfl⟩
  exact .inr ⟨y, hz, rfl⟩

private theorem select_trace (hk : k = .two ∨ k = .three ∨ k = .four)
    (hf : IsClosedEmbedding f) (h : Space k Y)
    (hs : ∀ n, (s n).Countable ∧ (s n).Infinite ∧ Converges x (s n))
    {e : ℕ → ℕ} (hi : ∀ n, (f ⁻¹' s (e n)).Infinite) :
    ∃ A ⊆ ⋃ n, s n, A.Infinite ∧ Converges x A ∧ Captures (s ∘ e) A k := by
  have hx : x ∈ range f := by
    by_contra hn
    have he := (hs (e 0)).2.2 _ (hf.isClosed_range.isOpen_compl.mem_nhds hn)
    exact hi 0 ((he.preimage hf.injective.injOn).subset fun y hy ↦
      ⟨hy, fun h ↦ h (mem_range_self y)⟩)
  obtain ⟨y, rfl⟩ := hx
  let t (n) := f ⁻¹' s (e n)
  obtain ⟨A, ha, -, hi, ht, hc⟩ := h.out y t
    (fun n ↦ ⟨(hs _).1.preimage hf.injective, hi n, (hs _).2.2.trace hf.isEmbedding⟩)
    (by rintro rfl; simp at hk)
  refine ⟨f '' A, ?_, hi.image hf.injective.injOn, ht.map hf.continuous, ?_⟩
  · rintro _ ⟨z, hz, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp (ha hz)
    exact mem_iUnion.mpr ⟨e n, hn⟩
  have he (n) : (s ∘ e) n ∩ f '' A = f '' (t n ∩ A) := (image_preimage_inter _ _ _).symm
  rcases hk with rfl | rfl | rfl <;> simp only [Captures, he] at hc ⊢
  · exact fun n ↦ (hc n).image hf.injective.injOn
  · exact hc.mono fun _ hn ↦ Set.Infinite.image hf.injective.injOn hn
  exact hc.mono fun _ hn ↦ Set.Nonempty.image f hn

private theorem select_many (hk : k = .three ∨ k = .four)
    (hf : IsClosedEmbedding f) (h : Space k Y)
    (hs : ∀ n, (s n).Countable ∧ (s n).Infinite ∧ Converges x (s n))
    (hi : {n | (f ⁻¹' s n).Infinite}.Infinite) :
    ∃ A ⊆ ⋃ n, s n, A.Countable ∧ A.Infinite ∧ Converges x A ∧ Captures s A k := by
  let u := hi.natEmbedding _
  let e n := (u n).val
  have he : Injective e := Subtype.val_injective.comp u.injective
  obtain ⟨A, ha, hi, ht, hc⟩ := select_trace (.inr hk) hf h hs
    (e := e) (fun n ↦ (u n).property)
  refine ⟨A, ha, (countable_iUnion fun n ↦ (hs n).1).mono ha, hi, ht, ?_⟩
  rcases hk with rfl | rfl <;> simp only [Captures] at hc ⊢
  · apply (hc.image he.injOn).mono
    rintro _ ⟨n, hn, rfl⟩
    exact hn
  apply (hc.image he.injOn).mono
  rintro _ ⟨n, hn, rfl⟩
  exact hn

/-- Selection on a closed cover by two spaces for α₃ and α₄. -/
theorem three_four_closed (hk : k = .three ∨ k = .four) (hf : IsClosedEmbedding f)
    (hg : IsClosedEmbedding g) (hu : range f ∪ range g = univ)
    (hy : Space k Y) (hz : Space k Z) : Space k X := by
  constructor
  intro x s hs _
  by_cases hi : {n | (f ⁻¹' s n).Infinite}.Infinite
  · exact select_many hk hf hy hs hi
  apply select_many hk hg hz hs
  by_contra hn
  apply infinite_univ (α := ℕ)
  exact ((not_infinite.mp hi).union (not_infinite.mp hn)).subset fun n _ ↦
    one_trace hu (hs n).2.1

private theorem select_all (hf : IsClosedEmbedding f) (h : Space .two Y)
    (hs : ∀ n, (s n).Countable ∧ (s n).Infinite ∧ Converges x (s n)) :
    ∃ A ⊆ ⋃ n, s n, Converges x A ∧ ∀ n, (f ⁻¹' s n).Infinite → (s n ∩ A).Infinite := by
  classical
  by_cases hi : ∃ m, (f ⁻¹' s m).Infinite
  · obtain ⟨m, hm⟩ := hi
    let e n := if (f ⁻¹' s n).Infinite then n else m
    have he (n) : (f ⁻¹' s (e n)).Infinite := by
      unfold e
      split
      · assumption
      exact hm
    obtain ⟨A, ha, -, ht, hc⟩ := select_trace (k := .two) (.inl rfl) hf h hs he
    exact ⟨A, ha, ht, fun n hn ↦ by simpa only [comp_apply, e, ite_eq_left hn] using hc n⟩
  exact ⟨∅, empty_subset _, fun _ _ ↦ finite_empty.sdiff, fun n hn ↦ (hi ⟨n, hn⟩).elim⟩

/-- A union of two closed α₂ spaces has α₂. -/
theorem two_closed (hf : IsClosedEmbedding f) (hg : IsClosedEmbedding g)
    (hu : range f ∪ range g = univ) (hy : Space .two Y) (hz : Space .two Z) :
    Space .two X := by
  constructor
  intro x s hs _
  obtain ⟨A, ha, ht, hA⟩ := select_all hf hy hs
  obtain ⟨B, hb, hu', hB⟩ := select_all hg hz hs
  have hit (n) : (s n ∩ (A ∪ B)).Infinite := by
    rcases one_trace hu (hs n).2.1 with h | h
    · exact (hA n h).mono (inter_subset_inter Subset.rfl subset_union_left)
    exact (hB n h).mono (inter_subset_inter Subset.rfl subset_union_right)
  have hsub := union_subset ha hb
  refine ⟨A ∪ B, hsub, (countable_iUnion fun n ↦ (hs n).1).mono hsub,
    (hit 0).mono inter_subset_right, ?_, hit⟩
  intro U hm
  refine ((ht U hm).union (hu' U hm)).subset fun _ hz ↦ ?_
  exact hz.1.imp (fun h ↦ ⟨h, hz.2⟩) fun h ↦ ⟨h, hz.2⟩

/-- The wedge at any pair of closed points preserves and reflects α₂, α₃ and α₄. -/
theorem wedgeAt_iff (hk : k = .two ∨ k = .three ∨ k = .four) {y : Y} {z : Z}
    (hy : IsClosed ({y} : Set Y)) (hz : IsClosed ({z} : Set Z)) :
    Space k (WedgeAt Y Z y z) ↔ Space k Y ∧ Space k Z := by
  have hf := WedgeAt.isClosedEmbedding_inl (x₀ := y) hz
  have hg := WedgeAt.isClosedEmbedding_inr (y₀ := z) hy
  refine ⟨fun _ ↦ ⟨of_embedding hf.isEmbedding, of_embedding hg.isEmbedding⟩, fun h ↦ ?_⟩
  rcases hk with rfl | hk
  · exact two_closed hf hg WedgeAt.range_inl_union_range_inr h.1 h.2
  exact three_four_closed hk hf hg WedgeAt.range_inl_union_range_inr h.1 h.2

open ClosedPointWedge in
/-- The closed-point wedge has each property exactly when both summands do. -/
theorem wedge_iff [hy : HasClosedPoint Y] [hz : HasClosedPoint Z]
    (hk : k = .two ∨ k = .three ∨ k = .four) :
    Space k (ClosedPointWedge Y Z) ↔ Space k Y ∧ Space k Z :=
  (space_iff equivWedgeAt).trans (wedgeAt_iff hk (isClosed_canonicalBasepoint hy)
    (isClosed_canonicalBasepoint hz))

end TopologyByExample.Alpha
