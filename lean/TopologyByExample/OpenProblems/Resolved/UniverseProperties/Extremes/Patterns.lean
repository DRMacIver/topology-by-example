/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finset.Max
public import Mathlib.Tactic.DeriveFintype

/-!
# The two frontiers of sixteen topological questions

Order sets of affirmative answers by inclusion. We use just enough implications to
bound every set above and below. The other modules prove these implications for the
topological statements and supply a model of the joint hypotheses for each bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.TopologicalExtremes

/-- The codes of the sixteen statements in the essay on topological extremes. -/
inductive Question
  | W | D | C | E | R | Z | T | K | O | M | BN | X | Hu | Me | Co | Pa
  deriving DecidableEq, Fintype

open Question

/-- An answer set lists exactly the laws that hold. -/
abbrev Answers := Finset Question

/-- The answer set given by Martin's axiom at ℵ₁ with continuum ℵ₂. -/
def martin : Answers := {W, C, R, T, K, O, M, Hu, Me, Co}

/-- With a power gap we can choose one of W and D and one of R and Z. -/
def gap (a b : Question) : Answers := {a, E, b, T, K, O, M, X, Hu, Me}

/-- With a closed partition we can retain either BN or M. -/
def paths (a : Question) : Answers := {D, E, T, O, a, X, Pa}

/-- The seven candidates for inclusion-maximal sets. -/
def nice : Finset Answers :=
  {martin, gap W R, gap W Z, gap D R, gap D Z, paths BN, paths M}

/-- The two candidates for inclusion-minimal sets. -/
def nasty : Finset Answers := {{D}, {W, M, Me}}

/-- Necessary conditions. Only implications used to obtain the bounds are imposed. -/
def Admissible (s : Answers) : Prop :=
  (W ∈ s ↔ D ∉ s) ∧
  (W ∈ s → M ∈ s ∧ Me ∈ s) ∧
  (C ∈ s → W ∈ s ∧ R ∈ s ∧ E ∉ s) ∧
  (X ∈ s → E ∈ s) ∧
  (Co ∈ s → C ∈ s) ∧
  (R ∈ s → Me ∈ s ∧ Z ∉ s) ∧
  (Z ∈ s → Hu ∈ s) ∧
  (K ∈ s → Hu ∈ s) ∧
  (Hu ∈ s → Me ∈ s) ∧
  (Pa ∈ s → Me ∉ s) ∧
  (BN ∈ s → Pa ∈ s ∧ M ∉ s)

variable {s : Answers}

/-- The only unavoidable choice is between D and W, with M and Me following W. -/
theorem Admissible.lower (h : Admissible s) : ∃ a ∈ nasty, a ⊆ s := by
  by_cases hd : D ∈ s
  · exact ⟨{D}, by decide, Finset.singleton_subset_iff.mpr hd⟩
  have hw := h.1.mpr hd
  obtain ⟨hm, he⟩ := h.2.1 hw
  exact ⟨{W, M, Me}, by decide, by simp [Finset.insert_subset_iff, hw, hm, he]⟩

/-- Split first on C, then on Pa. In the remaining case only two binary choices matter. -/
theorem Admissible.upper (h : Admissible s) : ∃ a ∈ nice, s ⊆ a := by
  obtain ⟨wd, w, c, x, co, r, z, k, hu, pa, bn⟩ := h
  by_cases hc : C ∈ s
  · obtain ⟨hw, hr, he⟩ := c hc
    have hd := wd.mp hw
    have hx := mt x he
    have hz := (r hr).2
    have hp : Pa ∉ s := fun h ↦ pa h (w hw).2
    have hb : BN ∉ s := fun h ↦ hp (bn h).1
    refine ⟨martin, by decide, ?_⟩
    intro q hq
    cases q <;> first | decide | contradiction
  have hco := mt co hc
  by_cases hp : Pa ∈ s
  · have hm := pa hp
    have hw : W ∉ s := fun h ↦ hm (w h).2
    have hr : R ∉ s := fun h ↦ hm (r h).1
    have hh := mt hu hm
    have hz := mt z hh
    have hk := mt k hh
    by_cases hb : BN ∈ s
    · have hn := (bn hb).2
      refine ⟨paths BN, by decide, ?_⟩
      intro q hq
      cases q <;> first | decide | contradiction
    · refine ⟨paths M, by decide, ?_⟩
      intro q hq
      cases q <;> first | decide | contradiction
  have hb : BN ∉ s := fun h ↦ hp (bn h).1
  refine ⟨gap (if W ∈ s then W else D) (if R ∈ s then R else Z), by split_ifs <;> decide, ?_⟩
  have hd : D ∈ s → W ∉ s := fun hD hW ↦ wd.mp hW hD
  have hz : Z ∈ s → R ∉ s := fun hZ hR ↦ (r hR).2 hZ
  clear wd
  intro q hq
  cases q <;> first | contradiction | simp [gap, *]

/-- Each listed set passes the necessary conditions. -/
theorem admissible_of_mem : ∀ a ∈ nice ∪ nasty, Admissible a := by
  unfold Admissible
  decide

private theorem nice_antichain : ∀ a ∈ nice, ∀ b ∈ nice, a ⊆ b → b ⊆ a := by decide

private theorem nasty_antichain : ∀ a ∈ nasty, ∀ b ∈ nasty, a ⊆ b → b ⊆ a := by decide

/-- Even adding further restrictions preserves the upper frontier if it keeps the examples. -/
theorem maximal_iff {P : Answers → Prop} (sound : ∀ a, P a → Admissible a)
    (examples : ∀ a ∈ nice, P a) : Maximal P s ↔ s ∈ nice := by
  constructor
  · rintro ⟨hs, h⟩
    obtain ⟨a, ha, hsa⟩ := (sound s hs).upper
    exact (Finset.Subset.antisymm hsa (h (examples a ha) hsa)).symm ▸ ha
  · refine fun hs ↦ ⟨examples s hs, fun t ht hst ↦ ?_⟩
    obtain ⟨a, ha, hta⟩ := (sound t ht).upper
    exact hta.trans (nice_antichain s hs a ha (hst.trans hta))

/-- The corresponding assertion for the lower frontier. -/
theorem minimal_iff {P : Answers → Prop} (sound : ∀ a, P a → Admissible a)
    (examples : ∀ a ∈ nasty, P a) : Minimal P s ↔ s ∈ nasty := by
  constructor
  · rintro ⟨hs, h⟩
    obtain ⟨a, ha, has⟩ := (sound s hs).lower
    exact (Finset.Subset.antisymm has (h (examples a ha) has)) ▸ ha
  · refine fun hs ↦ ⟨examples s hs, fun t ht hts ↦ ?_⟩
    obtain ⟨a, ha, hat⟩ := (sound t ht).lower
    exact (nasty_antichain a ha s hs (hat.trans hts)).trans hat

/-- Any monotone scoring rule has optimisers among the same nine examples. -/
theorem optimise {α : Type*} [LinearOrder α] {f : Answers → α} (hf : Monotone f) :
    ∃ lo ∈ nasty, ∃ hi ∈ nice, ∀ a, Admissible a → f lo ≤ f a ∧ f a ≤ f hi := by
  obtain ⟨lo, hlo, hl⟩ := nasty.exists_min_image f ⟨{D}, by decide⟩
  obtain ⟨hi, hhi, hh⟩ := nice.exists_max_image f ⟨martin, by decide⟩
  refine ⟨lo, hlo, hi, hhi, fun a ha ↦ ?_⟩
  obtain ⟨l, h₁, h₂⟩ := ha.lower
  obtain ⟨u, h₃, h₄⟩ := ha.upper
  exact ⟨(hl l h₁).trans (hf h₂), (hf h₄).trans (hh u h₃)⟩

/-- Sharp bounds for equal weights, including the two constructions attaining them. -/
theorem score_bounds : nice.card = 7 ∧ nasty.card = 2 ∧ {D} ∈ nasty ∧ martin ∈ nice ∧
    ({D} : Answers).card = 1 ∧ martin.card = 10 ∧ ∀ a, Admissible a → 1 ≤ a.card ∧ a.card ≤ 10 := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, fun a ha ↦ ?_⟩
  obtain ⟨l, hl, hla⟩ := ha.lower
  obtain ⟨u, hu, hau⟩ := ha.upper
  have h₁ : ∀ b ∈ nasty, 1 ≤ b.card := by decide
  have h₂ : ∀ b ∈ nice, b.card ≤ 10 := by decide
  exact ⟨(h₁ l hl).trans (Finset.card_le_card hla), (Finset.card_le_card hau).trans (h₂ u hu)⟩

end TopologyByExample.TopologicalExtremes
