/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Topology.NoetherianSpace
public import Mathlib.Topology.Sequences

/-!
# `ω₁ + 1` with the upper sets containing a countable ordinal open

The space `TopologyByExample.OmegaOneSuccUpperSets`.

Let `X = ω₁ ∪ {⊤}`, ordered with `⊤` on top, and let the open sets be the upper sets that are
empty or contain a countable ordinal. Every open set is an upper set of a well-order, so it
contains everything above any of its points. Consequently:

* every subset is compact, its least element lying in any open set of a cover which then contains
  the whole subset; so `X` is Noetherian;
* a point in the closure of a set `A` is the limit of `A` itself, indexed by its own well-order:
  any open set around the point meets `A`, and then contains every later element of `A`. So `X` is
  radial;
* the set `ω₁` is not closed, since `{⊤}` is not open, yet it is sequentially closed: a sequence of
  countable ordinals is bounded by some countable ordinal `c`, so it never enters the open set
  `[c, ⊤]` around `⊤`. So `X` is not sequential.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The order `ω₁ + 1`: the countable ordinals with a top element added. -/
def OmegaOneSuccUpperSets : Type := WithTop OmegaOne

namespace OmegaOneSuccUpperSets

/-- The order of `ω₁ + 1`. -/
noncomputable instance : LinearOrder OmegaOneSuccUpperSets :=
    inferInstanceAs (LinearOrder (WithTop OmegaOne))

/-- The top element `ω₁` of `ω₁ + 1`. -/
instance : OrderTop OmegaOneSuccUpperSets := inferInstanceAs (OrderTop (WithTop OmegaOne))

/-- `ω₁ + 1` is well-ordered. -/
instance : WellFoundedLT OmegaOneSuccUpperSets := inferInstanceAs (WellFoundedLT (WithTop OmegaOne))

/-- A countable ordinal as a point of `ω₁ + 1`. -/
def embed (b : OmegaOne) : OmegaOneSuccUpperSets := (b : WithTop OmegaOne)

/-- The embedding of the countable ordinals is an order embedding. -/
theorem embed_le_embed {b c : OmegaOne} : embed b ≤ embed c ↔ b ≤ c := WithTop.coe_le_coe

/-- A countable ordinal is not the top point. -/
theorem embed_ne_top (b : OmegaOne) : embed b ≠ ⊤ := WithTop.coe_ne_top

/-- Every point other than the top is a countable ordinal. -/
theorem exists_embed_eq_of_ne_top {x : OmegaOneSuccUpperSets} (hx : x ≠ ⊤) : ∃ b, embed b = x :=
  WithTop.ne_top_iff_exists.mp hx

/-- The topology whose open sets are the upper sets that are empty or contain a countable
ordinal. -/
instance : TopologicalSpace OmegaOneSuccUpperSets where
  IsOpen s := IsUpperSet s ∧ (s.Nonempty → ∃ b, embed b ∈ s)
  isOpen_univ := ⟨isUpperSet_univ, fun _ ↦ ⟨⊥, mem_univ _⟩⟩
  isOpen_inter s t hs ht := by
    refine ⟨hs.1.inter ht.1, fun hst ↦ ?_⟩
    obtain ⟨b, hb⟩ := hs.2 (hst.mono inter_subset_left)
    obtain ⟨c, hc⟩ := ht.2 (hst.mono inter_subset_right)
    exact ⟨max b c, hs.1 (embed_le_embed.mpr (le_max_left b c)) hb,
      ht.1 (embed_le_embed.mpr (le_max_right b c)) hc⟩
  isOpen_sUnion S hS := by
    refine ⟨isUpperSet_sUnion fun s hs ↦ (hS s hs).1, fun hne ↦ ?_⟩
    obtain ⟨x, s, hs, hx⟩ := hne
    obtain ⟨b, hb⟩ := (hS s hs).2 ⟨x, hx⟩
    exact ⟨b, s, hs, hb⟩

/-- The open sets of `ω₁ + 1`. -/
theorem isOpen_iff {s : Set OmegaOneSuccUpperSets} :
    IsOpen s ↔ IsUpperSet s ∧ (s.Nonempty → ∃ b, embed b ∈ s) :=
  Iff.rfl

/-- Every subset of `ω₁ + 1` is compact. -/
theorem isCompact (s : Set OmegaOneSuccUpperSets) : IsCompact s := by
  rcases s.eq_empty_or_nonempty with rfl | hne
  · exact isCompact_empty
  refine isCompact_of_finite_subcover fun U hUo hsU ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hsU (WellFounded.min_mem wellFounded_lt s hne))
  refine ⟨{i}, fun y hy ↦ ?_⟩
  simp only [Finset.mem_singleton, iUnion_iUnion_eq_left]
  exact (isOpen_iff.mp (hUo i)).1 (WellFoundedLT.min_le hy) hi

/-- `ω₁ + 1` is Noetherian. -/
instance : NoetherianSpace OmegaOneSuccUpperSets := noetherianSpace_iff_isCompact.mpr isCompact

/-- `ω₁ + 1` is radial: a point of the closure of `A` is the limit of `A` in its own order. -/
theorem radialSpace : RadialSpace OmegaOneSuccUpperSets := by
  refine ⟨fun A x hx ↦ ?_⟩
  have hA : A.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty.mp h, closure_empty] at hx
    exact hx
  have := hA.to_subtype
  refine ⟨A, inferInstance, inferInstance, inferInstance, subset_rfl, ?_⟩
  refine tendsto_nhds.mpr fun U hU hxU ↦ ?_
  obtain ⟨y, hyU, hyA⟩ := mem_closure_iff.mp hx U hU hxU
  exact mem_atTop_sets.mpr ⟨⟨y, hyA⟩, fun z hz ↦ (isOpen_iff.mp hU).1 hz hyU⟩

/-- `ω₁ + 1` is not sequential: the countable ordinals form a sequentially closed set that is
not closed. -/
theorem not_sequentialSpace : ¬SequentialSpace OmegaOneSuccUpperSets := by
  intro hseq
  have hseqcl : IsSeqClosed (range embed) := by
    intro u p hu hup
    by_contra hp
    choose v hv using hu
    obtain ⟨c, -, hc⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ v
    have hN : IsOpen {a : OmegaOneSuccUpperSets | embed c ≤ a} :=
      isOpen_iff.mpr ⟨fun _ _ h h' ↦ h'.trans h, fun _ ↦ ⟨c, show embed c ≤ embed c from le_rfl⟩⟩
    have hpN : embed c ≤ p := by
      by_contra hlt
      obtain ⟨b, rfl⟩ := exists_embed_eq_of_ne_top (ne_top_of_lt (not_le.mp hlt))
      exact hp ⟨b, rfl⟩
    obtain ⟨n, hn⟩ := (hup.eventually (hN.mem_nhds hpN)).exists
    rw [← hv n, embed_le_embed] at hn
    exact (hc n).not_ge hn
  have hcl := hseqcl.isClosed
  have hopen := isOpen_compl_iff.mpr hcl
  obtain ⟨b, hb⟩ := (isOpen_iff.mp hopen).2 ⟨⊤, fun ⟨b, hb⟩ ↦ embed_ne_top b hb⟩
  exact hb ⟨b, rfl⟩

end OmegaOneSuccUpperSets

end TopologyByExample
