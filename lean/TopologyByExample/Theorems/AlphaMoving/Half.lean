/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMoving.Approach
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Disjoint selection at a whole fibre

For the half level, an arbitrary section transfers success at the
fibre to the image point. In the other direction we need to control
identifications away from that fibre. For the collapse of a single
closed set the two tests agree.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {x : X} {y : Y}

/-- Allow finite rows and restrict to any infinite set of indices. -/
theorem Selects.half_countable (h : Selects .half x) {t : ℕ → Set X}
    (hd : Pairwise (Disjoint on t)) {I : Set ℕ} (hi : I.Infinite)
    (ht : ∀ n ∈ I, (t n).Countable ∧ Converges x (t n)) :
    ∃ A : Set X, Converges x A ∧ {n ∈ I | (t n \ A).Finite}.Infinite := by
  let J := {n ∈ I | (t n).Infinite}
  rcases J.finite_or_infinite with hf | hj
  · refine ⟨∅, fun _ _ ↦ finite_empty.sdiff, (hi.sdiff hf).mono fun n hn ↦ ?_⟩
    exact ⟨hn.1, (not_infinite.mp fun he ↦ hn.2 ⟨hn.1, he⟩).sdiff⟩
  let e (n) := (hj.natEmbedding J n).val
  have he (n) : e n ∈ J := (hj.natEmbedding J n).property
  have hi' : Injective e := Subtype.val_injective.comp (hj.natEmbedding J).injective
  obtain ⟨A, ha, hh⟩ := selects_iff_disjoint.mp h (t ∘ e)
    (fun n ↦ ⟨(ht _ (he n).1).1, (he n).2, (ht _ (he n).1).2⟩)
    (fun _ _ h' ↦ hd (hi'.ne h'))
  refine ⟨A, ha, (Set.Infinite.image hi'.injOn hh).mono ?_⟩
  rintro _ ⟨n, hn, rfl⟩
  exact ⟨(he n).1, hn⟩

namespace Motion

/-- The disjoint selection test for sets approaching K. -/
def Half (K : Set X) : Prop := ∀ t : ℕ → Set X, Pairwise (Disjoint on t) →
  (∀ n, (t n).Countable ∧ Approaches K (t n)) →
    ∃ A, Approaches K A ∧ {n | (t n \ A).Finite}.Infinite

variable {K : Set X} {f : X → Y}

/-- Pass to the image using disjoint lifts. -/
theorem Half.selects (h : Half (f ⁻¹' {y})) (hf : Continuous f) (hc : IsClosedMap f)
    (hs : Surjective f) : Selects .half y := by
  obtain ⟨g, hg⟩ := hs.hasRightInverse
  refine selects_iff_disjoint.mpr fun t ht hd ↦ ?_
  obtain ⟨A, ha, he⟩ := h (fun n ↦ g '' t n)
    (fun _ _ h' ↦ disjoint_image_of_injective hg.injective (hd h'))
    (fun n ↦ ⟨(ht n).1.image g, of_section hc hg (ht n).2.2⟩)
  refine ⟨f '' A, ha.image hf, he.mono fun i hi ↦ ?_⟩
  apply ((show (g '' t i \ A).Finite from hi).image f).subset
  rintro p ⟨hp, hn⟩
  exact ⟨g p, ⟨mem_image_of_mem _ hp, fun h ↦ hn ⟨_, h, hg p⟩⟩, hg p⟩

/-- Lifting disjoint selection works when no additional points are identified. -/
theorem half_of_injOn (hf : Continuous f) (hc : IsClosedMap f)
    (hi : InjOn f (f ⁻¹' {y})ᶜ) (h : Selects .half y) : Half (f ⁻¹' {y}) := by
  intro t hd ht
  let s (n) := f '' (t n \ f ⁻¹' {y})
  have hs : Pairwise (Disjoint on s) := by
    intro i j hij
    apply disjoint_left.mpr
    rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, he⟩
    exact disjoint_left.mp (hd hij) ha.1 ((hi hb.2 ha.2 he) ▸ hb.1)
  have hu (n) : (s n).Countable ∧ Converges y (s n) :=
    ⟨((ht n).1.mono sdiff_subset).image f, ((ht n).2.image hf).subset (image_mono sdiff_subset)⟩
  obtain ⟨A, ha, he⟩ := h.half_countable hs infinite_univ fun n _ ↦ hu n
  refine ⟨f ⁻¹' A ∪ f ⁻¹' {y}, fun W hw hW ↦ ?_, he.mono fun n hn ↦ ?_⟩
  · have hy : y ∉ f '' Wᶜ := by
      rintro ⟨p, hp, h'⟩
      exact hp (hW h')
    have he' := ha _ ((hc _ hw.isClosed_compl).isOpen_compl.mem_nhds hy)
    apply Set.Finite.of_injOn (f := f) _ _ he'
    · rintro p ⟨hp, hn⟩
      exact ⟨hp.resolve_right (fun ht ↦ hn (hW ht)), fun h' ↦ h' ⟨p, hn, rfl⟩⟩
    apply hi.mono
    exact fun _ hp h' ↦ hp.2 (hW h')
  have hf' : (s n \ A).Finite := hn.2
  apply Set.Finite.of_injOn (f := f) _ _ hf'
  · exact fun p hp ↦ ⟨⟨p, ⟨hp.1, fun h' ↦ hp.2 (.inr h')⟩, rfl⟩, fun h' ↦ hp.2 (.inl h')⟩
  apply hi.mono
  exact fun _ hp h' ↦ hp.2 (.inr h')

/-- Exact test at the point collapsing a closed set. -/
theorem half_collapse (hc : IsClosed K) (hx : x ∈ K) :
    Selects .half (Collapse.mk K x) ↔ Half K := by
  have he := collapse_fibre hx
  conv_rhs => rw [← he]
  refine ⟨half_of_injOn Collapse.continuous_mk (Collapse.isClosedMap_mk hc) ?_,
    fun h ↦ h.selects Collapse.continuous_mk (Collapse.isClosedMap_mk hc) Collapse.surjective_mk⟩
  rw [he]
  exact fun _ hp _ _ eq ↦ Collapse.eq_of_mk_eq_mk_of_notMem eq hp

end Motion

end TopologyByExample.Alpha
