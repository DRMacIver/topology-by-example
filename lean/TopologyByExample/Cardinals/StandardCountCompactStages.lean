/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardCountCompactCode

/-!
# Compact sets obtained at countable stages

At each countable ordinal we merge all earlier codes, then allow one
further shrinking union about any point. Sets contained in some output
are closed under finite unions and shrinking unions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace CompactCodes

variable {X : Type} [MetricSpace X] [Countable X]

/-- Include all centres and retain previously available outputs. -/
def extendCode (C : Code X) : Code X :=
  combine (fun o : Option X ↦ o.elim C (centres C))

private theorem subset_extend (C : Code X) (f : ℕ → ℕ) :
    ∃ g, C.value f ⊆ (extendCode C).value g :=
  subset_combine (fun o : Option X ↦ o.elim C (centres C)) none f

private theorem centres_extend (C : Code X) (x : X) (f : ℕ → ℕ) :
    ∃ g, (centres C x).value f ⊆ (extendCode C).value g :=
  subset_combine (fun o : Option X ↦ o.elim C (centres C)) (some x) f

/-- Combine an initial segment of codes at a countable stage. -/
def joinEarlier (a : OmegaOne) (D : Iio a → Code X) : Code X :=
  let _ : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  combine D

/-- Codes indexed by countable ordinals. -/
def stage : OmegaOne → Code X :=
  (wellFounded_lt (α := OmegaOne)).fix fun a rec ↦
    extendCode (joinEarlier a (fun i ↦ rec i.val i.property))

private def earlier (a : OmegaOne) : Code X := joinEarlier a (fun i ↦ stage i.val)

private theorem stage_eq (a : OmegaOne) :
    stage (X := X) a = extendCode (earlier a) := by
  unfold stage
  rw [WellFounded.fix_eq]
  rfl

private theorem subset_earlier {a b : OmegaOne} (h : a < b) (f : ℕ → ℕ) :
    ∃ g, (stage (X := X) a).value f ⊆ (earlier b).value g := by
  let _ : Countable (Iio b) := (OmegaOne.countable_Iio b).to_subtype
  exact subset_combine (fun i : Iio b ↦ stage (X := X) i.val) ⟨a, h⟩ f

/-- A set covered by an output at some countable ordinal. -/
def Good (K : Set X) := ∃ a f, K ⊆ (stage a).value f

theorem Good.mono {K L : Set X} (h : Good K) (hs : L ⊆ K) : Good L := by
  obtain ⟨a, f, hf⟩ := h
  exact ⟨a, f, hs.trans hf⟩

theorem Good.union {K L : Set X} (h : Good K) (h' : Good L) : Good (K ∪ L) := by
  obtain ⟨a, f, hf⟩ := h
  obtain ⟨b, g, hg⟩ := h'
  obtain ⟨c, hc⟩ := exists_gt (max a b)
  obtain ⟨u, hu⟩ := subset_earlier (X := X) ((le_max_left _ _).trans_lt hc) f
  obtain ⟨v, hv⟩ := subset_earlier (X := X) ((le_max_right _ _).trans_lt hc) g
  obtain ⟨w, hw⟩ := subset_extend (earlier (X := X) c) (u ⊔ v)
  refine ⟨c, w, ?_⟩
  rw [stage_eq]
  exact (union_subset (hf.trans (hu.trans ((earlier c).monotone le_sup_left)))
    (hg.trans (hv.trans ((earlier c).monotone le_sup_right)))).trans hw

theorem good_finite_union {I : Type} (s : Finset I) {K : I → Set X} (h : ∀ i, Good (K i)) :
    Good (⋃ i ∈ s, K i) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty]
    exact ⟨⊥, fun _ ↦ 0, empty_subset _⟩
  | @insert i s _ ih =>
    rw [Finset.set_biUnion_insert]
    exact (h i).union ih

theorem good_assemble (x : X) {K : ℕ → Set X} (h : ∀ n, Good (K n)) :
    Good (assemble x K) := by
  choose a f hf using h
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  obtain ⟨c, hc⟩ := exists_gt b
  choose u hu using fun n ↦ subset_earlier (X := X)
    ((hb (mem_range_self n)).trans_lt hc) (f n)
  obtain ⟨v, hv⟩ := subset_centres (earlier c) x u
  obtain ⟨w, hw⟩ := centres_extend (earlier c) x v
  refine ⟨c, w, ?_⟩
  rw [stage_eq]
  exact (assemble_mono x fun n ↦ (hf n).trans (hu n)).trans (hv.trans hw)

end CompactCodes

end TopologyByExample.Cardinals.Standard
