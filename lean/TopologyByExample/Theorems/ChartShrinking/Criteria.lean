/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartShrinking.Selection
public import TopologyByExample.Theorems.ChartShrinking.Ranked

/-!
# Shrinking and Lindelöf covers of length ω₁

A normal T₁ countably paracompact space of countable extent shrinks
every open cover if it is countably tight and covered by ℵ₁ Lindelöf
subspaces. For an increasing open exhaustion with Lindelöf closures
we can drop the tightness assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartShrinking

variable {X : Type*} [TopologicalSpace X]

/-- Adding members to a cover preserves shrinkability over a given
subset. -/
theorem ShrinksOn.mono {U V : Set (Set X)} {Z : Set X} (h : ShrinksOn V Z)
    (hs : V ⊆ U) : ShrinksOn U Z := by
  classical
  obtain ⟨W, hw, hc⟩ := h
  refine ⟨fun u ↦ if u ∈ V then W u else ∅, fun u _ ↦ ?_, fun x hx ↦ ?_⟩
  · by_cases h : u ∈ V
    · simpa [h] using hw u h
    simp [h]
  · obtain ⟨u, hu, hxu⟩ := hc x hx
    exact ⟨u, hs hu, by simpa [hu] using hxu⟩

variable [NormalSpace X] [T1Space X] [CountablyParacompactSpace X]

/-- It suffices to locate a closed subset of the countable multiplicity
locus outside which each piece can use only high ranks. -/
theorem shrinking_of_ranks
    (he : ∀ A : Set X, ¬ A.Countable → ∃ x, AccPt x (𝓟 A))
    (K : OmegaOne → Set X) (hk : ∀ a, IsLindelof (K a)) (hK : ∀ x, ∃ a, x ∈ K a)
    (hr : ∀ V : Set (Set X), (∀ v ∈ V, IsOpen v) → ⋃₀ V = univ →
      ∀ r : Set X → OmegaOne, (∀ a, {v ∈ V | r v < a}.Countable) →
      ∃ Z ⊆ low V, IsClosed Z ∧
        ∀ a x, x ∈ K a → x ∉ Z → ∃ v ∈ V, a ≤ r v ∧ x ∈ v) :
    ShrinkingSpace X := by
  apply shrinking_of_sigma
  intro U ho hc
  obtain ⟨V, hs, hv, r, hn⟩ := cover_rank K hk hK ho hc
  have hvo (v) (hv : v ∈ V) := ho v (hs hv)
  obtain ⟨Z, hl, hz, ht⟩ := hr V hvo hv r hn
  refine ranked_sigma K hk hK ho r ((shrink_low he hvo hv hl hz).mono hs) ?_
  intro a x hx h
  obtain ⟨v, hv, hxr⟩ := ht a x hx h
  exact ⟨v, hs hv, hxr⟩

/-- A countably tight space covered by ℵ₁ Lindelöf subspaces needs
only countable extent, normality, T₁ and countable paracompactness to
shrink all open covers. -/
theorem shrinking_of_tight [CountablyTightSpace X]
    (he : ∀ A : Set X, ¬ A.Countable → ∃ x, AccPt x (𝓟 A))
    (K : OmegaOne → Set X) (hk : ∀ a, IsLindelof (K a)) (hK : ∀ x, ∃ a, x ∈ K a) :
    ShrinkingSpace X := by
  refine shrinking_of_ranks he K hk hK fun V ho _ r hn ↦
    ⟨low V, subset_rfl, isClosed_low ho, fun a x _ hx ↦ ?_⟩
  by_contra! h
  refine hx ((hn a).mono ?_)
  rintro v ⟨hv, hxv⟩
  exact ⟨hv, lt_of_not_ge fun ha ↦ h v hv ha hxv⟩

/-- For an increasing open exhaustion by sets with Lindelöf closures
the conclusion does not require tightness, continuity of the exhaustion
or inclusion of each closure in the next open set. -/
theorem shrinking_of_exhaustion
    (he : ∀ A : Set X, ¬ A.Countable → ∃ x, AccPt x (𝓟 A))
    (G : OmegaOne → Set X) (hg : ∀ a, IsOpen (G a)) (hm : Monotone G)
    (hl : ∀ a, IsLindelof (closure (G a))) (hG : ∀ x, ∃ a, x ∈ G a) :
    ShrinkingSpace X := by
  let K (a : OmegaOne) := closure (G a) ∩ (⋃ b ∈ Iio a, G b)ᶜ
  have hk (a) : IsLindelof (K a) :=
    (hl a).inter_right (isOpen_biUnion fun b _ ↦ hg b).isClosed_compl
  have hK (x) : ∃ a, x ∈ K a := by
    let S := {a | x ∈ G a}
    have hs : S.Nonempty := hG x
    refine ⟨wellFounded_lt.min S hs, subset_closure (wellFounded_lt.min_mem S hs), ?_⟩
    intro h
    obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.mp h
    exact wellFounded_lt.not_lt_min S (show b ∈ S from hxb) hb
  refine shrinking_of_ranks he K hk hK fun V ho _ r hn ↦ ?_
  let Z := (⋃ v ∈ V, v ∩ G (r v))ᶜ
  have hz : IsClosed Z := (isOpen_biUnion fun v hv ↦ (ho v hv).inter (hg _)).isClosed_compl
  refine ⟨Z, ?_, hz, fun a x hx h ↦ ?_⟩
  · intro x hx
    obtain ⟨a, ha⟩ := hG x
    refine (hn a).mono ?_
    rintro v ⟨hv, hxv⟩
    exact ⟨hv, lt_of_not_ge fun hr ↦ hx (mem_iUnion₂.mpr ⟨v, hv, hxv, hm hr ha⟩)⟩
  · obtain ⟨v, hv, hxv, hxr⟩ := mem_iUnion₂.mp (notMem_compl_iff.mp h)
    exact ⟨v, hv, le_of_not_gt (fun hr ↦ hx.2 (mem_iUnion₂.mpr ⟨r v, hr, hxr⟩)), hxv⟩

end TopologyByExample.ChartShrinking
