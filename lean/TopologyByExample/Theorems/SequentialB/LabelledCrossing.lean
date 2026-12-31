/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SequentialB.CountableSpread
import TopologyByExample.Axioms.PseudoIntersectionAlephOne
import TopologyByExample.Spaces.OmegaAxes
import TopologyByExample.Theorems.SequentialB.Szentmiklossy

/-!
# A sufficient condition for sequential compactness using labelled pairs

Label disjoint pairs of sets of integers by reals. Suppose that for every family of at most
`ℵ₁` potential separators there are uncountably many labels carrying a pair missed by the family.
The crossing principle asks for uncountably many pairs, all with different labels, any two
meeting crosswise.

Given a sequence with no convergent subsequence, each infinite set of indices contains two
infinite subsets with disjoint cluster sets. This supplies the pairs even when we first
require that none of the proposed separators splits the set of indices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal Set Topology

namespace TopologyByExample

open CardinalCharacteristics

/-- A labelled family which defeats every collection of at most `ℵ₁` separators on uncountably
many labels has an uncountable subfamily with distinct labels meeting pairwise crosswise. -/
@[expose] def LabelledCrossing : Prop :=
  ∀ {I : Type} (p a b : I → Set ℕ), (∀ i, Disjoint (a i) (b i)) →
    (∀ W : Set (Set ℕ), #W ≤ ℵ₁ → ∃ T : Set I, ¬ T.Countable ∧ InjOn p T ∧
      ∀ i ∈ T, ∀ w ∈ W, ¬ (a i ⊆ w ∧ Disjoint (b i) w)) →
    ∃ H : Set I, ¬ H.Countable ∧ ∀ i ∈ H, ∀ j ∈ H, i ≠ j →
      p i ≠ p j ∧ ((a i ∩ b j) ∪ (a j ∩ b i)).Nonempty

/-- The unsplit set can be taken inside any given infinite set. -/
private theorem unsplit_subset {W : Set (Set ℕ)} (hW : #W < splittingNumber)
    {D : Set ℕ} (hD : D.Infinite) :
    ∃ c ⊆ D, c.Infinite ∧ ∀ w ∈ W, ¬ Splits w c := by
  let f := Nat.nth (· ∈ D)
  have hfi : Function.Injective f := (Nat.nth_strictMono hD).injective
  obtain ⟨u, hu, hw⟩ := exists_unsplit_of_cardinal_lt
    ((mk_image_le (f := fun w ↦ f ⁻¹' w)).trans_lt hW)
  refine ⟨f '' u, by rintro _ ⟨k, -, rfl⟩; exact Nat.nth_mem_of_infinite hD k,
    hu.image hfi.injOn, fun w h hsplit ↦ ?_⟩
  rcases hw _ (mem_image_of_mem _ h) with h | h
  · refine hsplit.2 ((h.image f).subset ?_)
    rintro _ ⟨⟨k, hk, rfl⟩, hn⟩
    exact ⟨k, ⟨hk, hn⟩, rfl⟩
  · refine hsplit.1 ((h.image f).subset ?_)
    rintro _ ⟨⟨k, hk, rfl⟩, hn⟩
    exact ⟨k, ⟨hk, fun h ↦ h hn⟩, rfl⟩

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X] {d : ℕ → X}

/-- A pair of disjoint closed neighbourhoods of different cluster points supplies two
infinite sets with disjoint cluster sets. -/
private theorem exists_pair (hd : NoConvergentSubsequence d) {c : Set ℕ} (hc : c.Infinite) :
    ∃ a ⊆ c, ∃ b ⊆ c, a.Infinite ∧ b.Infinite ∧ Disjoint a b ∧
      Disjoint (clusterSet d a) (clusterSet d b) := by
  obtain ⟨x, hx⟩ := clusterSet_nonempty (d := d) hc
  obtain ⟨y, hy, hyx⟩ := not_subset.mp (hd.not_clusterSet_subset hc x)
  obtain ⟨U, hyU, hU, V, hxV, hV, hUV⟩ := exists_open_nhds_disjoint_closure
    (show y ≠ x from hyx)
  have hcl (O : Set X) : clusterSet d {k ∈ c | d k ∈ O} ⊆ closure O :=
    clusterSet_subset_of_isClosed isClosed_closure (finite_empty.subset
      fun _ h ↦ (h.2 (subset_closure h.1.2)).elim)
  exact ⟨_, sep_subset c (fun k ↦ d k ∈ U), _, sep_subset c (fun k ↦ d k ∈ V),
    hy U hU hyU, hx V hV hxV, disjoint_left.mpr fun _ h h' ↦
      disjoint_left.mp hUV (subset_closure h.2) (subset_closure h'.2),
    hUV.mono (hcl U) (hcl V)⟩

/-- The labelled crossing principle and `ℵ₁ < 𝔭` imply countable spread of the closure
of any sequence without convergent subsequences in a completely normal compactum. -/
theorem NoConvergentSubsequence.countableSpread_of_labelledCrossing [CompletelyNormalSpace X]
    (h : LabelledCrossing) (hp : ℵ₁ < pseudoIntersectionNumber) (hd : NoConvergentSubsequence d) :
    CountableSpread (closure (range d)) := by
  apply countableSpread_of_no_separated_family hp
  intro D hD V hV hdV hdis
  let I := {r : OmegaOne × Set ℕ × Set ℕ // r.2.1 ⊆ D r.1 ∧ r.2.2 ⊆ D r.1 ∧
    Disjoint r.2.1 r.2.2 ∧ Disjoint (clusterSet d r.2.1) (clusterSet d r.2.2)}
  let p (i : I) := i.val.1
  let a (i : I) := i.val.2.1
  let b (i : I) := i.val.2.2
  let e := Spaces.Incidence.Axes.Omega.code
  let l (i : I) := {k | e (p i) k = true}
  have hl {i j : I} : l i = l j ↔ p i = p j := by
    refine ⟨fun he ↦ e.injective (funext fun k ↦ ?_), fun he ↦ by simp only [l, he]⟩
    exact Bool.eq_iff_iff.mpr (Set.ext_iff.mp he k)
  have hab (i : I) : Disjoint (a i) (b i) := i.property.2.2.1
  obtain ⟨H, hH, hc⟩ := h l a b hab (fun W hW ↦ by
    have heach (x : OmegaOne) : ∃ i : I, p i = x ∧ ∀ w ∈ W, ¬ (a i ⊆ w ∧ Disjoint (b i) w) := by
      obtain ⟨c, hcD, hc, hw⟩ := unsplit_subset
        (hW.trans_lt (hp.trans_le pseudoIntersectionNumber_le_splittingNumber)) (hD x)
      obtain ⟨A, hA, B, hB, hAi, hBi, hAB, hLL⟩ := exists_pair hd hc
      refine ⟨⟨(x, A, B), hA.trans hcD, hB.trans hcD, hAB, hLL⟩, rfl, fun w h ⟨h1, h2⟩ ↦ ?_⟩
      exact hw w h ⟨hAi.mono (subset_inter hA h1), hBi.mono
        (fun _ hk ↦ ⟨hB hk, disjoint_left.mp h2 hk⟩)⟩
    choose r hr hs using heach
    have hri : Function.Injective r := (show Function.LeftInverse p r from hr).injective
    refine ⟨range r, fun hc ↦ not_countable_univ
      ((hc.preimage hri).mono fun x _ ↦ mem_range_self (f := r) x), ?_, ?_⟩
    · rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ he
      exact congrArg r ((hr x).symm.trans ((hl.mp he).trans (hr y)))
    · rintro _ ⟨x, rfl⟩
      exact hs x)
  exact clusterSet_no_crossings hV hdV hdis p hab
    (fun i ↦ clusterSet_mono i.property.1) (fun i ↦ clusterSet_mono i.property.2.1)
    (fun i ↦ i.property.2.2.2) hH fun i hi j hj hn ↦
      ⟨mt hl.mpr (hc i hi j hj hn).1, (hc i hi j hj hn).2⟩

/-- Martin's axiom at `ℵ₁` together with labelled crossing gives sequential compactness
of every completely normal compact Hausdorff space. -/
theorem seqCompactSpace_of_maAlephOne_of_labelledCrossing [CompletelyNormalSpace X]
    (hMA : SetTheory.MartinsAxiomKappa ℵ₁) (h : LabelledCrossing) : SeqCompactSpace X := by
  refine seqCompactSpace_of_countableSpread_sequence
    (fun _ hd ↦ hd.countableSpread_of_labelledCrossing h
      (aleph_one_lt_pseudoIntersectionNumber_of_maAlephOne hMA)) fun K hK _ _ ↦ ?_
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK.isCompact
  exact CompactHausdorff.hereditarilyLindelofSpace_of_countableSpread_of_maAlephOne hMA

end TopologyByExample
