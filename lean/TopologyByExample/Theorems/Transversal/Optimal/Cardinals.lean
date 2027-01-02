/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RowBounds.Principle
public import TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Cardinal consequences of the bounds on earlier labels

Every eventual upper bound covers only countably many labels. Thus
any uncountable set of labels gives an unbounded family and a dominating
family must have at least as many members as there are labels.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Cardinal

namespace TopologyByExample.Forcing.RowBounds

open CardinalCharacteristics

/-- There are ℵ₂ labels. -/
theorem mk_index : #Index = ℵ_ 2 := by
  rw [Index, mk_toType, Ordinal.card_omega]

/-- Regularity of the size of the label set. -/
theorem regular_index : Cardinal.IsRegular (ℵ_ 2 : Cardinal.{0}) := by
  simpa only [one_add_one_eq_two] using isRegular_aleph_add_one (1 : Ordinal.{0})

/-- For a fixed function the labels it eventually dominates form a countable set. -/
theorem Bounds.countable_dominated {b : ℕ → Index} {e : Index → ℕ → Index}
    {g : Index → ℕ → ℕ} (hg : Bounds b e g) (f : ℕ → ℕ) :
    {s | g s ≤ᶠ[atTop] f}.Countable := by
  obtain ⟨d, hd⟩ := hg (fun n _ ↦ f n + 1)
  choose n hn A hA using hd
  apply (countable_iUnion fun m ↦ (A m).finite_toSet.countable).mono
  intro s hs
  obtain ⟨r, hr⟩ := eventually_atTop.mp hs
  let m := max r (d s)
  have hrn := (le_max_left r (d s)).trans (hn m).le
  have hdn := (le_max_right r (d s)).trans (hn m).le
  refine mem_iUnion.mpr ⟨m, ?_⟩
  by_contra h
  exact (Nat.not_succ_le_self _) ((hA m s hdn h).2 _ (.inl rfl) |>.trans (hr _ hrn))

/-- An ℵ₁-sized subfamily of the bounds is unbounded. -/
theorem Principle.boundingNumber_eq (h : Principle) : boundingNumber = ℵ₁ := by
  obtain ⟨b, -, e, -, g, hg⟩ := h
  obtain ⟨i⟩ := (Cardinal.le_def OmegaOne Index).mp (by
    rw [OrdinalCardinalities.omegaOne, mk_index]
    exact (aleph_lt_aleph.mpr one_lt_two).le)
  apply boundingNumber_eq_aleph_one_iff.mpr
  refine ⟨g ∘ i, ?_⟩
  rintro ⟨f, hf⟩
  have hc : (range i).Countable := (hg.countable_dominated f).mono (by
    rintro _ ⟨a, rfl⟩
    exact hf _ (mem_range_self a))
  have hle := le_aleph0_iff_set_countable.mpr hc
  rw [mk_range_eq i i.injective, OrdinalCardinalities.omegaOne] at hle
  exact aleph0_lt_aleph_one.not_ge hle

/-- The lower bound on the dominating number needs no upper bound on the continuum. -/
theorem Principle.le_dominatingNumber (h : Principle) : ℵ_ 2 ≤ dominatingNumber := by
  obtain ⟨b, -, e, -, g, hg⟩ := h
  obtain ⟨F, hF, hc⟩ := exists_dominating_cardinal_eq
  by_contra! hn
  let E (f : F) := {s | g s ≤ᶠ[atTop] f.val}
  have hsmall : #(⋃ f, E f) < ℵ_ 2 := by
    apply (card_iUnion_lt_iff_forall_of_isRegular regular_index (hc.trans_lt hn)).mpr
    intro f
    exact (le_aleph0_iff_set_countable.mpr (hg.countable_dominated f.val)).trans_lt
      (aleph0_lt_aleph_one.trans (aleph_lt_aleph.mpr one_lt_two))
  have he : (⋃ f, E f) = Set.univ := by
    apply eq_univ_of_forall
    intro s
    obtain ⟨f, hf, hsf⟩ := hF (g s)
    exact mem_iUnion.mpr ⟨⟨f, hf⟩, hsf⟩
  rw [he, mk_univ, mk_index] at hsmall
  exact (lt_irrefl _) hsmall

/-- The pseudointersection number is minimal. -/
theorem Principle.pseudoIntersectionNumber_eq (h : Principle) :
    pseudoIntersectionNumber = ℵ₁ :=
  (pseudoIntersectionNumber_le_boundingNumber.trans_eq h.boundingNumber_eq).antisymm
    aleph_one_le_pseudoIntersectionNumber

/-- Under the upper bound on the continuum, the dominating number is maximal. -/
theorem Hypothesis.dominatingNumber_eq_continuum (h : Hypothesis) : dominatingNumber = 𝔠 :=
  dominatingNumber_le_continuum.antisymm (h.2.trans h.1.le_dominatingNumber)

/-- The continuum has exactly the size of the label set. -/
theorem Hypothesis.continuum_eq (h : Hypothesis) : 𝔠 = (ℵ_ 2 : Cardinal.{0}) :=
  h.2.antisymm (h.1.le_dominatingNumber.trans dominatingNumber_le_continuum)

/-- The bounds on earlier labels imply that 𝔭 is strictly below the continuum. -/
theorem Hypothesis.pseudoIntersectionNumber_lt_continuum (h : Hypothesis) :
    pseudoIntersectionNumber < 𝔠 := by
  rw [h.1.pseudoIntersectionNumber_eq, h.continuum_eq]
  exact aleph_lt_aleph.mpr one_lt_two

end TopologyByExample.Forcing.RowBounds
