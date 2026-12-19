/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScatterQuotients
import Mathlib.Tactic.TypeStar

/-!
# Simultaneous reflection to the real line

A section of the label map can be chosen on which any prescribed countable
family of open sets has open trace. In particular, composing a continuous
map into a second countable target with a suitable section gives a
continuous map on the real line.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal TopologicalSpace

namespace TopologyByExample.Scatter

/-- A countable family of opens is simultaneously open along a section
of the label map. The section may depend on the family. -/
public theorem exists_section_open {S : Set (Set Space)} (hs : S.Countable)
    (ho : ∀ A ∈ S, IsOpen A) :
    ∃ b : ℝ → Space, (∀ t, h (b t) = t) ∧ ∀ A ∈ S, IsOpen (b ⁻¹' A) := by
  classical
  have : Countable S := hs.to_subtype
  choose stage hstage using fun A : S ↦ (show finalOpen A.val from ho _ A.property)
  have hb : ∃ ξ : Stage, ∀ A : S, stage A < ξ := by
    by_contra! hn
    have hc : IsCofinal (range stage) := by
      intro ξ
      obtain ⟨A, hA⟩ := hn ξ
      exact ⟨_, mem_range_self A, hA⟩
    have hle := (Order.cof_le hc).trans
      (mk_range_le.trans (mk_le_aleph0.trans aleph0_le_continuum))
    rw [Ordinal.cof_toType, (isRegular_succ aleph0_le_continuum).cof_ord] at hle
    exact (Order.lt_succ _).not_ge hle
  obtain ⟨ξ, hξ⟩ := hb
  let tag (A : S) : Tag := ⟨stage A, A.val, none⟩
  obtain ⟨p, _, hp, hroot⟩ := (Cond.empty_legal ξ).add_tags (range tag) (countable_range tag)
  obtain ⟨b, hl, hr⟩ := reflect_root hp
  refine ⟨b, hl, fun A hA ↦ ?_⟩
  let a : S := ⟨A, hA⟩
  obtain ⟨P, hP⟩ := hroot _ (mem_range_self a) (hstage a) (hξ a)
  change IsOpen (b ⁻¹' (tag a).input)
  rw [hr _ _ hP (hξ a), ← (hp.root_iff hP (hξ a)).2.2]
  exact p.trace_open _ _

/-- A map to a second countable space is continuous along some section. -/
public theorem exists_section_continuous {Y : Type*} [TopologicalSpace Y]
    [SecondCountableTopology Y] {f : Space → Y} (hf : Continuous f) :
    ∃ b : ℝ → Space, (∀ t, h (b t) = t) ∧ Continuous (f ∘ b) := by
  obtain ⟨b, hb, ho⟩ := exists_section_open
    ((countable_countableBasis Y).image (preimage f)) (by
      rintro _ ⟨U, hU, rfl⟩
      exact (isOpen_of_mem_countableBasis hU).preimage hf)
  exact ⟨b, hb, (isBasis_countableBasis Y).continuous_iff.mpr fun U hU ↦
    ho _ (mem_image_of_mem _ hU)⟩

/-- Every member of a prescribed countable family of clopens is constant
in membership along a single section. -/
public theorem exists_section_clopen {S : Set (Set Space)} (hs : S.Countable)
    (ho : ∀ A ∈ S, IsClopen A) :
    ∃ b : ℝ → Space, (∀ t, h (b t) = t) ∧ ∀ A ∈ S, ∀ s t, b s ∈ A → b t ∈ A := by
  obtain ⟨b, hb, hU⟩ := exists_section_open (hs.union (hs.image (fun C ↦ Cᶜ))) (by
    rintro A (hA | ⟨C, hC, rfl⟩)
    · exact (ho A hA).isOpen
    · exact (ho C hC).isClosed.isOpen_compl)
  refine ⟨b, hb, fun A hA s t hs' ↦ ?_⟩
  have hc : IsClopen (b ⁻¹' A) := ⟨isOpen_compl_iff.mp (hU _ (.inr ⟨A, hA, rfl⟩)),
    hU _ (.inl hA)⟩
  exact show t ∈ b ⁻¹' A by rw [hc.eq_univ ⟨s, hs'⟩]; trivial

/-- A clopen set containing a full fibre meets every other fibre. -/
public theorem no_clopen_between_fibres (s t : ℝ) :
    ¬ ∃ U : Set Space, IsClopen U ∧ fibre s ⊆ U ∧ Disjoint U (fibre t) := by
  rintro ⟨U, hU, hs, ht⟩
  obtain ⟨b, hb, hc⟩ := exists_section_clopen (countable_singleton U) (by
    rintro _ rfl
    exact hU)
  exact disjoint_left.mp ht (hc U rfl s t (hs (hb s))) (hb t)

end TopologyByExample.Scatter
