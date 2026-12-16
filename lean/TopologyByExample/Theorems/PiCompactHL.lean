/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Compactness
import TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Sequential compactness without separation assumptions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.SequenceLimits

open CardinalCharacteristics

variable {X : Type*} [TopologicalSpace X]

private abbrev Indices := {s : Set ℕ // s.Infinite}

private def omitted (u : ℕ → X) (s : Indices) : Set X :=
  {x | ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ s.val ⊆* (u ⁻¹' W)ᶜ}

private theorem omitted_open (u : ℕ → X) (s : Indices) : IsOpen (omitted u s) := by
  apply isOpen_iff_forall_mem_open.mpr
  rintro x ⟨W, hw, hx, hs⟩
  exact ⟨W, fun y hy ↦ ⟨W, hw, hy, hs⟩, hw, hx⟩

private theorem omitted_mono (u : ℕ → X) {s t : Indices} (h : t.val ⊆* s.val) :
    omitted u s ⊆ omitted u t := by
  rintro x ⟨W, hw, hx, hs⟩
  exact ⟨W, hw, hx, h.trans hs⟩

private theorem omitted_proper [CompactSpace X] (u : ℕ → X) (s : Indices) :
    ∃ x, x ∉ omitted u s := by
  by_contra! h
  unfold omitted at h
  simp only [mem_ofPred_eq] at h
  choose W ho hx ha using h
  obtain ⟨F, hf⟩ := isCompact_univ.elim_finite_subcover W ho fun x _ ↦
    mem_iUnion.mpr ⟨x, hx x⟩
  have hi := (almostSubset_biInter F.finite_toSet fun x _ ↦ ha x).infinite s.property
  obtain ⟨n, hn⟩ := hi.nonempty
  obtain ⟨x, hx, hw⟩ := mem_iUnion₂.mp (hf (mem_univ (u n)))
  exact mem_iInter₂.mp hn x hx hw

private def refines (u : ℕ → X) (s t : Indices) : Prop :=
  t.val ⊆* s.val ∧ omitted u s ⊂ omitted u t

private theorem below_chain (u : ℕ → X) (C : Set Indices) (hc : IsChain (refines u) C)
    (f : ℕ → C) : ∃ t : Indices, ∀ n, t.val ⊆* (f n).val.val := by
  classical
  let g (n : ℕ) := (f n).val.val
  have hd (s t : C) : s.val.val ⊆* t.val.val ∨ t.val.val ⊆* s.val.val := by
    by_cases he : s.val = t.val
    · rw [he]
      exact Or.inl .rfl
    exact (hc s.property t.property he).elim (fun h ↦ .inr h.1) (fun h ↦ .inl h.1)
  have hmin (F : Finset (Set ℕ)) (hf : ↑F ⊆ range g) :
      ∃ s : C, ∀ a ∈ F, s.val.val ⊆* a := by
    induction F using Finset.induction_on with
    | empty => exact ⟨f 0, by simp⟩
    | @insert a F _ ih =>
      obtain ⟨n, rfl⟩ := hf (Finset.mem_insert_self a F)
      obtain ⟨s, hs⟩ := ih (fun _ h ↦ hf (Finset.mem_insert_of_mem h))
      rcases hd s (f n) with h | h
      · exact ⟨s, (Finset.forall_mem_insert _ _ _).mpr ⟨h, hs⟩⟩
      exact ⟨f n, (Finset.forall_mem_insert _ _ _).mpr ⟨.rfl, fun b hb ↦ h.trans (hs b hb)⟩⟩
  have hi : HasSFIP (range g) := by
    intro F hf
    obtain ⟨s, hs⟩ := hmin F hf
    exact (almostSubset_biInter F.finite_toSet hs).infinite s.val.property
  obtain ⟨t, ht, ht'⟩ := hasPseudoIntersection_of_countable hi (countable_range g)
  exact ⟨⟨t, ht⟩, fun n ↦ ht' _ (mem_range_self n)⟩

private theorem minimal [HereditarilyLindelofSpace X] (u : ℕ → X) :
    ∃ s : Indices, ∀ t : Indices, t.val ⊆* s.val → omitted u t ⊆ omitted u s := by
  have : Nonempty Indices := ⟨⟨univ, infinite_univ⟩⟩
  by_contra! h
  have hb (C : Set Indices) (hc : IsChain (refines u) C) (hne : C.Nonempty) :
      ∃ t, ∀ s ∈ C, refines u s t := by
    have := hne.to_subtype
    let U (s : C) := omitted u s.val
    obtain ⟨f, hf⟩ := (HereditarilyLindelofSpace.isLindelof (⋃ s, U s)).indexed_countable_subcover
      U (fun _ ↦ omitted_open _ _) Subset.rfl
    obtain ⟨t, ht⟩ := below_chain u C hc f
    have hsub (s) (hs : s ∈ C) : omitted u s ⊆ omitted u t :=
      (subset_iUnion U (⟨s, hs⟩ : C)).trans (hf.trans
        (iUnion_subset fun n ↦ omitted_mono u (ht n)))
    by_cases he : ∃ a ∈ C, ∀ z ∈ C, omitted u z ⊆ omitted u a
    · obtain ⟨a, ha, ha'⟩ := he
      obtain ⟨d, hd, hd'⟩ := h a
      refine ⟨d, fun z hz ↦ ⟨hd.trans ?_, (ha' z hz).trans (omitted_mono u hd),
        fun h ↦ hd' (h.trans (ha' z hz))⟩⟩
      by_cases hza : z = a
      · rw [hza]
      exact (hc hz ha hza).elim (fun h ↦ h.1)
        (fun h ↦ (h.2.2 (ha' z hz)).elim)
    push Not at he
    refine ⟨t, fun s hs ↦ ⟨?_, hsub s hs, ?_⟩⟩
    · obtain ⟨z, hz, hn⟩ := he s hs
      obtain ⟨x, hx, hx'⟩ := not_subset.mp hn
      obtain ⟨n, hn⟩ := mem_iUnion.mp (hf (mem_iUnion.mpr ⟨⟨z, hz⟩, hx⟩))
      have hne : s ≠ (f n).val := by
        intro e
        rw [e] at hx'
        exact hx' hn
      exact (ht n).trans ((hc hs (f n).property hne).elim (fun h ↦ h.1)
        (fun h ↦ (hx' (h.2.1 hn)).elim))
    obtain ⟨z, hz, hn⟩ := he s hs
    exact fun h ↦ hn ((hsub z hz).trans h)
  obtain ⟨s, hs⟩ := exists_maximal_of_nonempty_chains_bounded hb
    (fun h k ↦ ⟨k.1.trans h.1, h.2.trans k.2⟩)
  obtain ⟨b, hb, hb'⟩ := h s
  exact hb' (hs b ⟨hb, omitted_mono u hb, hb'⟩).2.1

/-- A compact hereditarily Lindelöf space is sequentially compact. -/
theorem compactHL [CompactSpace X] [HereditarilyLindelofSpace X] : SeqCompactSpace X := by
  refine ⟨fun u _ ↦ ?_⟩
  obtain ⟨s, hs⟩ := minimal u
  obtain ⟨x, hx⟩ := omitted_proper u s
  refine ⟨x, mem_univ _, exists_strictMono_tendsto_of_finite s.property ?_⟩
  intro W hw hxw
  by_contra hn
  let t : Indices := ⟨{n | n ∈ s.val ∧ u n ∉ W}, hn⟩
  exact hx (hs t (almostSubset_of_subset (fun _ h ↦ h.1))
    ⟨W, hw, hxw, almostSubset_of_subset (fun _ h ↦ h.2)⟩)

end TopologyByExample.SequenceLimits
