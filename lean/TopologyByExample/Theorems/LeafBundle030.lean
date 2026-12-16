/-
Copyright (c) 2026 Vinicius de Oliveira Rodrigues, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues, David R. MacIver
-/
module

public import Mathlib.Algebra.BigOperators.Group.Finset.Preimage
public import Mathlib.Analysis.Real.OfDigits
public import Mathlib.Data.Finset.Lattice.Fold
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Data.Set.Countable
public import Mathlib.Logic.Encodable.Lattice
public import Mathlib.Order.Filter.Cofinite
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Tactic
public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Perfect
public import TopologyByExample.Theorems.RearrangementNumber.Catalogue
public import TopologyByExample.Theorems.RearrangementNumber.RiemannBaire
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin087

/-!
# `TopologyByExample.Theorems.LeafBundle030`

Sparse DAG bundle of 13 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.RearrangementNumber.PermutationBounds
section _Consolidated_001

/-!
# A common sparse set ordered eventually by a small family of permutations

An eventually bounded family of permutation controls admits a common increasing
sequence whose tail is preserved in order by the inverse of each permutation.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/PermutationBounds.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Filter Finset Cardinal

namespace TopologyByExample.RearrangementNumber

/-- A cutoff after which all inverse images exceed the inverse images of
`0, ..., n`. -/
def permutationControl (π : Equiv.Perm ℕ) (n : ℕ) : ℕ :=
  (range ((range (n + 1)).sup π.symm + 1)).sup π + 1

theorem permutationControl_separates (π : Equiv.Perm ℕ) {n x y : ℕ}
    (hx : x ≤ n) (hy : permutationControl π n ≤ y) : π.symm x < π.symm y := by
  have hx' : π.symm x ≤ (range (n + 1)).sup π.symm :=
    le_sup (f := π.symm) (mem_range.mpr (by omega))
  by_contra h
  have hy' : π.symm y < (range (n + 1)).sup π.symm + 1 := by omega
  have hy'' := le_sup (f := π) (mem_range.mpr hy')
  rw [π.apply_symm_apply] at hy''
  unfold permutationControl at hy
  omega

/-- Insert enough space after each point to pass the next cutoff. -/
def spacedSequence (g : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | n + 1 => max (spacedSequence g n + 1) (g (spacedSequence g n))

theorem spacedSequence_strictMono (g : ℕ → ℕ) : StrictMono (spacedSequence g) := by
  apply strictMono_nat_of_lt_succ
  intro n
  exact lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_left _ _)

theorem id_le_spacedSequence (g : ℕ → ℕ) (n : ℕ) : n ≤ spacedSequence g n := by
  induction n with
  | zero => exact Nat.zero_le _
  | succ n hn =>
    exact (Nat.add_le_add_right hn 1).trans (le_max_left _ _)

theorem spacedSequence_eventually_ordered (g : ℕ → ℕ) (π : Equiv.Perm ℕ)
    (hπ : EventuallyLE (permutationControl π) g) :
    ∀ᶠ n in atTop, ∀ m, n < m →
      π.symm (spacedSequence g n) < π.symm (spacedSequence g m) := by
  obtain ⟨N, hN⟩ := eventually_atTop.1 hπ
  filter_upwards [eventually_ge_atTop N] with n hn m hnm
  apply permutationControl_separates π le_rfl
  calc
    permutationControl π (spacedSequence g n) ≤ g (spacedSequence g n) :=
      hN _ (hn.trans (id_le_spacedSequence g n))
    _ ≤ spacedSequence g (n + 1) := le_max_right _ _
    _ ≤ spacedSequence g m :=
      (spacedSequence_strictMono g).monotone (by omega)

/-- A family with cardinality below the bounding number has a common eventual
bound for all of its permutation controls. -/
theorem exists_bound_permutationControls (P : Set (Equiv.Perm ℕ))
    (hP : #P < boundingNumber) :
    ∃ g, ∀ π ∈ P, EventuallyLE (permutationControl π) g := by
  classical
  have hb : ∃ g, ∀ f ∈ permutationControl '' P, EventuallyLE f g := by
    by_contra h
    have hd := (dominating_boundingRelation_iff (permutationControl '' P)).2 h
    have hle : boundingNumber ≤ #(permutationControl '' P) :=
      boundingRelation.norm_le hd
    exact (not_le_of_gt hP) (hle.trans Cardinal.mk_image_le)
  obtain ⟨g, hg⟩ := hb
  exact ⟨g, fun π hπ => hg _ (Set.mem_image_of_mem _ hπ)⟩

/-- Every family of fewer than `boundingNumber` permutations has a common
infinite set on which the inverse of each permutation is eventually increasing. -/
theorem exists_common_eventually_ordered_subsequence (P : Set (Equiv.Perm ℕ))
    (hP : #P < boundingNumber) :
    ∃ l : ℕ → ℕ, StrictMono l ∧ ∀ π ∈ P,
      ∀ᶠ n in atTop, ∀ m, n < m → π.symm (l n) < π.symm (l m) := by
  obtain ⟨g, hg⟩ := exists_bound_permutationControls P hP
  exact ⟨spacedSequence g, spacedSequence_strictMono g,
    fun π hπ => spacedSequence_eventually_ordered g π (hg π hπ)⟩

end TopologyByExample.RearrangementNumber

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.RearrangementNumber.Category
section _Consolidated_002

/-!
# The uniformity of the meagre ideal

The definition `nonM` below uses the usual topology on the real numbers.
In particular it does not define this cardinal by means of slaloms.

This file also proves the elementary countable-family slalom avoidance
lemma. The category comparison used in the final proof is developed in
`TopologyByExample.RearrangementNumber.CategoryBound`; the general Bartoszyński
characterization is not assumed.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/Category.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Set Filter Cardinal

namespace TopologyByExample.RearrangementNumber

universe u

/-- The least size of a nonmeagre subset of a topological space. -/
noncomputable def nonMeagreCardinal (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf {κ | ∃ s : Set X, ¬ IsMeagre s ∧ Cardinal.mk s = κ}

/-- The uniformity of the meagre ideal on the real line, as in the manuscript. -/
noncomputable def nonM : Cardinal := nonMeagreCardinal ℝ

/-- The corresponding cardinal for Baire space; no identification is postulated. -/
noncomputable def nonMBaire : Cardinal := nonMeagreCardinal (ℕ → ℕ)

theorem nonMeagreCardinal_le_mk {X : Type u} [TopologicalSpace X]
    {s : Set X} (hs : ¬ IsMeagre s) : nonMeagreCardinal X ≤ Cardinal.mk s := by
  exact csInf_le (OrderBot.bddBelow _) ⟨s, hs, rfl⟩

/-- Every set smaller than the uniformity of the meagre ideal is meagre. -/
theorem isMeagre_of_mk_lt_nonMeagreCardinal {X : Type u} [TopologicalSpace X]
    {s : Set X} (hs : Cardinal.mk s < nonMeagreCardinal X) : IsMeagre s := by
  by_contra h
  exact (not_lt_of_ge (nonMeagreCardinal_le_mk h)) hs

theorem isMeagre_of_mk_lt_nonM {s : Set ℝ} (hs : Cardinal.mk s < nonM) :
    IsMeagre s := isMeagre_of_mk_lt_nonMeagreCardinal hs

/-- In a nonempty Baire space, the defining minimum has an actual witness. -/
theorem exists_nonmeagre_minimizer (X : Type u) [TopologicalSpace X]
    [BaireSpace X] [Nonempty X] :
    ∃ s : Set X, ¬ IsMeagre s ∧ Cardinal.mk s = nonMeagreCardinal X := by
  have hne : {κ : Cardinal.{u} | ∃ s : Set X, ¬ IsMeagre s ∧ Cardinal.mk s = κ}.Nonempty :=
    ⟨Cardinal.mk (univ : Set X), univ,
      not_isMeagre_of_isOpen isOpen_univ univ_nonempty, rfl⟩
  exact csInf_mem hne

theorem nonMeagreCardinal_le_mk_space (X : Type u) [TopologicalSpace X]
    [BaireSpace X] [Nonempty X] : nonMeagreCardinal X ≤ Cardinal.mk X := by
  have h := nonMeagreCardinal_le_mk
    (not_isMeagre_of_isOpen (X := X) isOpen_univ univ_nonempty)
  simpa using h

/-- Countable sets are meagre in a perfect T₁ space. -/
theorem isMeagre_of_countable {X : Type u} [TopologicalSpace X] [T1Space X]
    [PerfectSpace X] {s : Set X} (hs : s.Countable) : IsMeagre s := by
  have hsingle : ∀ x : X, IsMeagre ({x} : Set X) := fun x => by
    apply IsNowhereDense.isMeagre
    simpa only [IsNowhereDense, isClosed_singleton.closure_eq] using interior_singleton x
  simpa only [biUnion_of_singleton] using isMeagre_biUnion hs (fun x _ => hsingle x)

/-- The real uniformity is strictly larger than the countable cardinal. -/
theorem aleph0_lt_nonM : ℵ₀ < nonM := by
  obtain ⟨s, hs, hcard⟩ := exists_nonmeagre_minimizer ℝ
  by_contra h
  have hc : Cardinal.mk s ≤ ℵ₀ := by rw [hcard]; exact le_of_not_gt h
  exact hs (isMeagre_of_countable ((Cardinal.mk_le_aleph0_iff).mp hc))

/-- A countable collection of finite slaloms has a common eventual avoider.
No uniform width bound is needed for this elementary diagonal argument. -/
theorem exists_eventually_avoids_of_countable
    {Φ : Set (ℕ → Finset ℕ)} (hΦ : Φ.Countable) :
    ∃ x : ℕ → ℕ, ∀ φ ∈ Φ, ∀ᶠ n in atTop, x n ∉ φ n := by
  classical
  obtain ⟨f, hf⟩ := Set.countable_iff_exists_subset_range.mp hΦ
  let forbidden (n : ℕ) : Finset ℕ := (Finset.range (n + 1)).biUnion (fun i => f i n)
  let x (n : ℕ) : ℕ := (forbidden n).sup id + 1
  refine ⟨x, ?_⟩
  intro φ hφ
  obtain ⟨i, rfl⟩ := hf hφ
  filter_upwards [eventually_ge_atTop i] with n hn
  intro hmem
  have hin : x n ∈ forbidden n :=
    Finset.mem_biUnion.mpr ⟨i, Finset.mem_range.mpr (by omega), hmem⟩
  have hle : x n ≤ (forbidden n).sup id := Finset.le_sup (f := id) hin
  change (forbidden n).sup id + 1 ≤ (forbidden n).sup id at hle
  omega

/-- Eventual disagreement with a fixed function is a meagre condition
in Baire space. -/
theorem isMeagre_eventually_ne (x : ℕ → ℕ) :
    IsMeagre {f : ℕ → ℕ | ∀ᶠ n in atTop, f n ≠ x n} := by
  classical
  let F (N : ℕ) : Set (ℕ → ℕ) := {f | ∀ n, N ≤ n → f n ≠ x n}
  have hclosed (N : ℕ) : IsClosed (F N) := by
    have heq : F N = ⋂ n, ⋂ (_ : N ≤ n), {f : ℕ → ℕ | f n ≠ x n} := by
      ext f
      simp [F]
    rw [heq]
    apply isClosed_iInter
    intro n
    apply isClosed_iInter
    intro _
    have hc : IsClosed ((fun f : ℕ → ℕ => f n) ⁻¹' ({x n}ᶜ : Set ℕ)) :=
      IsClosed.preimage (continuous_apply n) (isClosed_discrete _)
    convert hc using 1
    ext f
    simp
  have hnowhere (N : ℕ) : IsNowhereDense (F N) := by
    rw [(hclosed N).isNowhereDense_iff]
    apply Set.eq_empty_iff_forall_notMem.mpr
    intro f hf
    obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp isOpen_interior f hf
    let n : ℕ := max N (I.sup id + 1)
    have hnN : N ≤ n := le_max_left _ _
    have hnI : n ∉ I := by
      intro h
      have hle := Finset.le_sup (f := id) h
      change n ≤ I.sup id at hle
      have hgt : I.sup id + 1 ≤ n := le_max_right _ _
      omega
    have hupdated : Function.update f n (x n) ∈ interior (F N) := by
      apply hsub
      intro i hi
      have hin : i ≠ n := by rintro rfl; exact hnI hi
      simpa only [Function.update_of_ne hin] using (hu i hi).2
    have hbad := interior_subset hupdated n hnN
    simp at hbad
  have heq : {f : ℕ → ℕ | ∀ᶠ n in atTop, f n ≠ x n} = ⋃ N, F N := by
    ext f
    simp only [Set.mem_ofPred_eq, eventually_atTop, Set.mem_iUnion, F]
  rw [heq]
  exact isMeagre_iUnion (fun N => (hnowhere N).isMeagre)

/-- Every nonmeagre family in Baire space agrees infinitely often with
each prescribed function somewhere in the family. -/
theorem exists_frequently_eq_of_not_isMeagre {s : Set (ℕ → ℕ)}
    (hs : ¬ IsMeagre s) (x : ℕ → ℕ) :
    ∃ f ∈ s, ∃ᶠ n in atTop, f n = x n := by
  by_contra h
  push Not at h
  apply hs
  apply (isMeagre_eventually_ne x).mono
  intro f hf
  exact h f hf

end TopologyByExample.RearrangementNumber

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.RearrangementNumber.SlalomCoding
section _Consolidated_003

/-!
# Coding a slalom cover into strong infinite coincidence

Finite graphs are coded by natural numbers. Candidate `j` at coordinate `n` is
read at stage `Nat.pair n j`; at each stage the decoder chooses a fresh argument.
A sufficiently large graph coded by a caught value therefore yields a fresh
correct coincidence, even on any prescribed infinite subset of the naturals.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/SlalomCoding.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Finset Filter Cardinal

noncomputable section

namespace TopologyByExample.RearrangementNumber

private def graphDecode (a : ℕ) : Finset (ℕ × ℕ) :=
  (Encodable.decode (α := Finset (ℕ × ℕ)) a).getD ∅

private theorem graphDecode_encode (s : Finset (ℕ × ℕ)) :
    graphDecode (Encodable.encode s) = s := by
  simp [graphDecode]

private def freshPair (s : Finset (ℕ × ℕ)) (u : Finset ℕ) : ℕ × ℕ := by
  classical
  exact if h : ∃ p ∈ s, p.1 ∉ u then h.choose else (u.sup id + 1, 0)

private theorem freshPair_fresh (s : Finset (ℕ × ℕ)) (u : Finset ℕ) :
    (freshPair s u).1 ∉ u := by
  classical
  unfold freshPair
  split_ifs with h
  · exact h.choose_spec.2
  · intro hu
    have hh := le_sup (f := id) hu
    simp only [id_eq] at hh
    omega

private theorem freshPair_mem (s : Finset (ℕ × ℕ)) (u : Finset ℕ)
    (hcard : u.card < (s.image Prod.fst).card) : freshPair s u ∈ s := by
  classical
  have hex : ∃ p ∈ s, p.1 ∉ u := by
    by_contra h
    push Not at h
    have hsub : s.image Prod.fst ⊆ u := by
      intro x hx
      obtain ⟨p, hp, rfl⟩ := mem_image.1 hx
      exact h p hp
    exact (not_le_of_gt hcard) (card_le_card hsub)
  simp only [freshPair, dite_eq_left hex]
  exact hex.choose_spec.1

private def graphHistory (a : ℕ → ℕ) : ℕ → Finset (ℕ × ℕ)
  | 0 => ∅
  | n + 1 => insert (freshPair (graphDecode (a n)) ((graphHistory a n).image Prod.fst))
    (graphHistory a n)

private def graphChoice (a : ℕ → ℕ) (n : ℕ) : ℕ × ℕ :=
  freshPair (graphDecode (a n)) ((graphHistory a n).image Prod.fst)

private theorem graphHistory_card (a : ℕ → ℕ) (n : ℕ) : (graphHistory a n).card ≤ n := by
  induction n with
  | zero => simp [graphHistory]
  | succ n hn => exact (card_insert_le _ _).trans (Nat.add_le_add_right hn 1)

private theorem graphHistory_mono (a : ℕ → ℕ) : Monotone (graphHistory a) := by
  apply monotone_nat_of_le_succ
  intro n
  exact subset_insert _ _

private theorem graphChoice_mem_history (a : ℕ → ℕ) (n : ℕ) :
    graphChoice a n ∈ graphHistory a (n + 1) := mem_insert_self _ _

private theorem graphChoice_fresh (a : ℕ → ℕ) (n : ℕ) :
    (graphChoice a n).1 ∉ (graphHistory a n).image Prod.fst :=
  freshPair_fresh _ _

private theorem graphChoice_injective (a : ℕ → ℕ) :
    Function.Injective (fun n => (graphChoice a n).1) := by
  intro n m hnm
  dsimp only at hnm
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · have hm := graphChoice_fresh a m
    apply hm
    rw [← hnm]
    exact mem_image_of_mem _ ((graphHistory_mono a (by omega)) (graphChoice_mem_history a n))
  · have hn := graphChoice_fresh a n
    apply hn
    rw [hnm]
    exact mem_image_of_mem _ ((graphHistory_mono a (by omega)) (graphChoice_mem_history a m))

private def graphResponse (a : ℕ → ℕ) : ℕ → ℕ :=
  Function.extend (fun n => (graphChoice a n).1) (fun n => (graphChoice a n).2) 0

private theorem graphResponse_choice (a : ℕ → ℕ) (n : ℕ) :
    graphResponse a (graphChoice a n).1 = (graphChoice a n).2 := by
  exact (graphChoice_injective a).extend_apply _ _ n

private def candidateAt (s : Finset ℕ) (j : ℕ) : ℕ :=
  if hj : j < s.card then ((s.orderIsoOfFin rfl) ⟨j, hj⟩).val else 0

private theorem candidateAt_covers (s : Finset ℕ) {a : ℕ} (ha : a ∈ s) :
    ∃ j < s.card, candidateAt s j = a := by
  let e := s.orderIsoOfFin rfl
  let i := e.symm ⟨a, ha⟩
  refine ⟨i.val, i.isLt, ?_⟩
  simp only [candidateAt, dite_eq_left i.isLt]
  exact congrArg Subtype.val (e.apply_symm_apply ⟨a, ha⟩)

private def slalomStages (φ : ℕ → Finset ℕ) (x : ℕ) : ℕ :=
  candidateAt (φ (Nat.unpair x).1) (Nat.unpair x).2

private theorem slalomStages_pair (φ : ℕ → Finset ℕ) (n j : ℕ) :
    slalomStages φ (Nat.pair n j) = candidateAt (φ n) j := by
  simp [slalomStages]

/-- The coincidence response associated with a finite-set-valued slalom. -/
private def slalomCoincidenceResponse (φ : ℕ → Finset ℕ) : ℕ → ℕ :=
  graphResponse (slalomStages φ)

private def graphSize (r : ℕ → ℕ) (n : ℕ) : ℕ :=
  (range (r n)).sup (Nat.pair n) + 1

private theorem pair_lt_graphSize (r : ℕ → ℕ) {n j : ℕ} (hj : j < r n) :
    Nat.pair n j < graphSize r n := by
  have h := le_sup (f := Nat.pair n) (mem_range.2 hj)
  exact Nat.lt_succ_of_le h

private def finiteGraph (w : ℕ ↪ ℕ) (c : ℕ → ℕ) (N : ℕ) : Finset (ℕ × ℕ) :=
  (range N).image (fun i => (w i, c (w i)))

private theorem finiteGraph_domain_card (w : ℕ ↪ ℕ) (c : ℕ → ℕ) (N : ℕ) :
    ((finiteGraph w c N).image Prod.fst).card = N := by
  simp only [finiteGraph, image_image, Function.comp_def]
  rw [card_image_of_injective _ w.injective, card_range]

private theorem graphChoice_of_correct_code (a : ℕ → ℕ) (w : ℕ ↪ ℕ)
    (c : ℕ → ℕ) {x N : ℕ} (hx : x < N)
    (hcode : a x = Encodable.encode (finiteGraph w c N)) :
    ∃ i < N, graphChoice a x = (w i, c (w i)) := by
  have hdecode : graphDecode (a x) = finiteGraph w c N := by
    rw [hcode, graphDecode_encode]
  have hcard : ((graphHistory a x).image Prod.fst).card <
      ((graphDecode (a x)).image Prod.fst).card := by
    rw [hdecode, finiteGraph_domain_card]
    exact (card_image_le.trans (graphHistory_card a x)).trans_lt hx
  have hmem := freshPair_mem (graphDecode (a x)) ((graphHistory a x).image Prod.fst) hcard
  rw [hdecode] at hmem
  obtain ⟨i, hi, hip⟩ := mem_image.1 hmem
  refine ⟨i, mem_range.1 hi, ?_⟩
  simpa only [graphChoice, hdecode] using hip.symm

/-- A dominating family of slaloms can be coded, without increasing its
cardinality, into a family that agrees infinitely often with every prescribed
function on every prescribed infinite set of coordinates. -/
theorem slalom_cover_to_strong_coincidence (r : ℕ → ℕ) (hr : ∀ n, 0 < r n)
    (Φ : Set (Slalom r)) (hΦ : (slalomRelation r hr).Dominating Φ) :
    ∃ F : Set (ℕ → ℕ), #F ≤ #Φ ∧
      ∀ W : Set ℕ, W.Infinite → ∀ c : ℕ → ℕ,
        ∃ f ∈ F, ∃ᶠ n in atTop, n ∈ W ∧ f n = c n := by
  classical
  refine ⟨(fun φ : Slalom r => slalomCoincidenceResponse φ.val) '' Φ,
    Cardinal.mk_image_le, ?_⟩
  intro W hW c
  let w : ℕ ↪ ℕ := (hW.natEmbedding).trans (Function.Embedding.subtype (· ∈ W))
  have hw (i : ℕ) : w i ∈ W := (hW.natEmbedding W i).property
  let e : ℕ → ℕ := fun n => Encodable.encode (finiteGraph w c (graphSize r n))
  obtain ⟨φ, hφ, hcatch⟩ := hΦ e
  refine ⟨slalomCoincidenceResponse φ.val, Set.mem_image_of_mem _ hφ, ?_⟩
  have hc : ∃ᶠ n in atTop, e n ∈ φ.val n := hcatch
  rw [frequently_atTop] at hc ⊢
  intro M
  have ht := (graphChoice_injective (slalomStages φ.val)).nat_tendsto_atTop
  obtain ⟨K, hK⟩ := eventually_atTop.1 ((tendsto_atTop.1 ht) M)
  obtain ⟨n, hn, hcn⟩ := hc K
  obtain ⟨j, hj, hej⟩ := candidateAt_covers (φ.val n) hcn
  have hjr : j < r n := hj.trans_le (φ.property n)
  have hcode : slalomStages φ.val (Nat.pair n j) =
      Encodable.encode (finiteGraph w c (graphSize r n)) := by
    rw [slalomStages_pair, hej]
  obtain ⟨i, _hi, hchoice⟩ := graphChoice_of_correct_code
    (slalomStages φ.val) w c (pair_lt_graphSize r hjr) hcode
  have hM := hK (Nat.pair n j) (hn.trans (Nat.left_le_pair n j))
  refine ⟨w i, ?_, hw i, ?_⟩
  · simpa only [hchoice] using hM
  · change graphResponse (slalomStages φ.val) (w i) = c (w i)
    simpa only [hchoice] using graphResponse_choice (slalomStages φ.val) (Nat.pair n j)

end TopologyByExample.RearrangementNumber

end
end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.RearrangementNumber.Padding
section _Consolidated_004

/-!
# Inserting zero terms along an eventually increasing injection

An arbitrary reordering of finitely many initial terms is harmless. Consequently
an injective placement that is increasing beyond a finite index preserves the
natural sum of a series, and inserting zeros preserves failure of absolute
convergence.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/Padding.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Filter Finset Topology

namespace TopologyByExample.RearrangementNumber

private theorem eq_range_card_of_downward_closed (s : Finset ℕ)
    (hs : ∀ n ∈ s, ∀ m ≤ n, m ∈ s) : s = range s.card := by
  apply eq_of_subset_of_card_le _ (by simp)
  intro n hn
  apply mem_range.mpr
  have hsub : range (n + 1) ⊆ s := by
    intro m hm
    exact hs n hn m (Nat.le_of_lt_succ (mem_range.mp hm))
  have hcard := card_le_card hsub
  simpa using hcard

/-- The finite set of original indices visited before position `j`. -/
noncomputable def paddingPreimage (t : ℕ → ℕ) (ht : Function.Injective t) (j : ℕ) :
    Finset ℕ := (range j).preimage t ht.injOn

@[simp] theorem mem_paddingPreimage (t : ℕ → ℕ) (ht : Function.Injective t) (j n : ℕ) :
    n ∈ paddingPreimage t ht j ↔ t n < j := by
  simp [paddingPreimage]

theorem eventually_range_subset_paddingPreimage
    (t : ℕ → ℕ) (ht : Function.Injective t) (N : ℕ) :
    ∀ᶠ j in atTop, range N ⊆ paddingPreimage t ht j := by
  apply (eventually_all_finset (range N)).mpr
  intro n _
  simpa using (eventually_gt_atTop (t n))

theorem tendsto_card_paddingPreimage (t : ℕ → ℕ) (ht : Function.Injective t) :
    Tendsto (fun j ↦ (paddingPreimage t ht j).card) atTop atTop := by
  apply tendsto_atTop.2
  intro N
  filter_upwards [eventually_range_subset_paddingPreimage t ht N] with j hj
  simpa using card_le_card hj

/-- Beyond the finitely many exceptional positions, the original indices already
visited form an initial segment. -/
theorem eventually_paddingPreimage_eq_range
    (t : ℕ → ℕ) (ht : Function.Injective t) (N : ℕ)
    (hmono : ∀ n ≥ N, ∀ m, n < m → t n < t m) :
    ∀ᶠ j in atTop,
      paddingPreimage t ht j = range (paddingPreimage t ht j).card := by
  filter_upwards [eventually_range_subset_paddingPreimage t ht N] with j hj
  apply eq_range_card_of_downward_closed
  intro n hn m hmn
  by_cases hm : m < N
  · exact hj (mem_range.mpr hm)
  · rcases hmn.eq_or_lt with rfl | hmn
    · exact hn
    · apply (mem_paddingPreimage t ht j m).mpr
      exact lt_trans (hmono m (Nat.le_of_not_lt hm) n hmn)
        ((mem_paddingPreimage t ht j n).mp hn)

theorem partialSum_extend_eq_preimage
    (b : ℕ → ℝ) (t : ℕ → ℕ) (ht : Function.Injective t) (j : ℕ) :
    partialSum (Function.extend t b 0) j = ∑ n ∈ paddingPreimage t ht j, b n := by
  simpa only [partialSum, paddingPreimage, ht.extend_apply] using
    (sum_preimage t (range j) ht.injOn (Function.extend t b 0)
      (fun x _ hx ↦ by
        have hx' : ¬ ∃ n, t n = x := hx
        simp [hx'])).symm

/-- Inserting zeros along an eventually increasing injection preserves the natural sum. -/
theorem tendsto_partialSum_extend
    (b : ℕ → ℝ) (t : ℕ → ℕ) (ht : Function.Injective t) (N : ℕ)
    (hmono : ∀ n ≥ N, ∀ m, n < m → t n < t m)
    (s : ℝ) (hb : Tendsto (partialSum b) atTop (𝓝 s)) :
    Tendsto (partialSum (Function.extend t b 0)) atTop (𝓝 s) := by
  have hbase := hb.comp (tendsto_card_paddingPreimage t ht)
  apply hbase.congr'
  filter_upwards [eventually_paddingPreimage_eq_range t ht N hmono] with j hj
  rw [partialSum_extend_eq_preimage b t ht j, hj]
  rfl

/-- Inserting zeros along an injection preserves failure of absolute convergence. -/
theorem not_summable_abs_extend
    (b : ℕ → ℝ) (t : ℕ → ℕ) (ht : Function.Injective t)
    (hb : ¬ Summable (fun n ↦ |b n|)) :
    ¬ Summable (fun n ↦ |Function.extend t b 0 n|) := by
  intro ha
  apply hb
  simpa only [Function.comp_def, ht.extend_apply] using ha.comp_injective ht

end TopologyByExample.RearrangementNumber

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.RearrangementNumber.LowerBound
section _Consolidated_005

/-!
# The classical lower bound by the bounding number

Every family of fewer than `boundingNumber` permutations preserves a common
conditionally convergent real series. Thus every rearranging family has size at
least the bounding number. This statement does not presume that a rearranging
family has already been constructed.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/LowerBound.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Filter Cardinal Topology

namespace TopologyByExample.RearrangementNumber

/-- Permuting a zero-padded series changes its placement to the inverse-permuted
placement. -/
theorem extend_comp_perm (b : ℕ → ℝ) (l : ℕ → ℕ) (hl : Function.Injective l)
    (π : Equiv.Perm ℕ) :
    Function.extend l b 0 ∘ π = Function.extend (π.symm ∘ l) b 0 := by
  funext i
  by_cases hi : ∃ k, l k = π i
  · obtain ⟨k, hk⟩ := hi
    have hk' : (π.symm ∘ l) k = i := by simp [hk]
    rw [Function.comp_apply, ← hk, hl.extend_apply, ← hk', (π.symm.injective.comp hl).extend_apply]
  · have hi' : ¬ ∃ k, (π.symm ∘ l) k = i :=
      fun ⟨k, hk⟩ ↦ hi ⟨k, by simpa using congrArg π hk⟩
    rw [Function.comp_apply, Function.extend_apply' _ _ _ hi, Function.extend_apply' _ _ _ hi']
    rfl

/-- A small family of permutations cannot rearrange every conditionally
convergent real series. -/
theorem not_isRearranging_of_cardinal_lt_boundingNumber
    (P : Set (Equiv.Perm ℕ)) (hP : #P < boundingNumber) : ¬ IsRearranging P := by
  classical
  obtain ⟨l, hl, horder⟩ := exists_common_eventually_ordered_subsequence P hP
  let b : ConditionalSeries := Classical.choice conditionalSeries_nonempty
  have hb : Tendsto (partialSum b.term) atTop (𝓝 b.sum) :=
    hasSum_conditional_iff.mp b.converges
  let a : ConditionalSeries := {
    term := Function.extend l b.term 0
    sum := b.sum
    converges := hasSum_conditional_iff.mpr
      (tendsto_partialSum_extend b.term l hl.injective 0
        (fun _ _ _ hnm ↦ hl hnm) b.sum hb)
    not_absolute := not_summable_abs_extend b.term l hl.injective b.not_absolute }
  apply not_isRearranging_of_preserves a
  intro π hπ
  obtain ⟨N, hN⟩ := eventually_atTop.1 (horder π hπ)
  apply hasSum_conditional_iff.mpr
  change Tendsto (partialSum (Function.extend l b.term 0 ∘ π)) atTop (𝓝 b.sum)
  rw [extend_comp_perm b.term l hl.injective π]
  exact tendsto_partialSum_extend b.term (π.symm ∘ l)
    (π.symm.injective.comp hl.injective) N hN b.sum hb

/-- Every rearranging family has cardinality at least the bounding number. -/
theorem boundingNumber_le_cardinal_of_isRearranging
    {P : Set (Equiv.Perm ℕ)} (hP : IsRearranging P) : boundingNumber ≤ #P := by
  by_contra h
  exact not_isRearranging_of_cardinal_lt_boundingNumber P (lt_of_not_ge h) hP

/-- In particular, every rearranging family is infinite. -/
theorem aleph0_le_cardinal_of_isRearranging
    {P : Set (Equiv.Perm ℕ)} (hP : IsRearranging P) : ℵ₀ ≤ #P :=
  aleph0_lt_boundingNumber.le.trans (boundingNumber_le_cardinal_of_isRearranging hP)

end TopologyByExample.RearrangementNumber

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.RearrangementNumber.SlalomBound
section _Consolidated_006

/-!
# The cardinal conclusion for the concrete slalom relation

This is the analytic/combinatorial reduction of the manuscript, including the
classical bounding-number lower bound. The category comparison needed for
the topological cardinal `nonM` is proved in `TopologyByExample.RearrangementNumber.CategoryBound`.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/SlalomBound.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.RearrangementNumber

/-- The norm of the specific bounded-slalom relation used in the construction. -/
noncomputable def blockSlalomNumber : Cardinal :=
  (slalomRelation blockCapacity blockCapacity_pos).norm

/-- Every rearranging family has size at least the norm of the block slaloms. -/
theorem blockSlalomNumber_le_cardinal_of_isRearranging
    {P : Set (Equiv.Perm ℕ)} (hP : IsRearranging P) : blockSlalomNumber ≤ #P := by
  have hbP := boundingNumber_le_cardinal_of_isRearranging hP
  calc
    blockSlalomNumber ≤ boundingNumber * #P :=
      walshCatalogue.slalom_norm_le_bounding_mul_cardinal blockCapacity_pos
        blockTolerance_summable blockTolerance_nonneg hP
    _ ≤ #P * #P := mul_le_mul_left hbP _
    _ = #P := Cardinal.mul_eq_self (aleph0_le_cardinal_of_isRearranging hP)

/-- A family smaller than the block-slalom norm preserves some conditional series. -/
theorem exists_preserved_series_of_cardinal_lt_blockSlalomNumber
    {P : Set (Equiv.Perm ℕ)} (hP : #P < blockSlalomNumber) :
    ∃ a : ConditionalSeries, ∀ π ∈ P,
      HasSum (a.term ∘ π) a.sum (SummationFilter.conditional ℕ) := by
  have h : ¬ IsRearranging P := fun hr ↦
    (not_le_of_gt hP) (blockSlalomNumber_le_cardinal_of_isRearranging hr)
  simpa only [IsRearranging, Rearranges, not_forall, not_exists, not_and,
    Classical.not_not] using h

end TopologyByExample.RearrangementNumber

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.RearrangementNumber.GapBounding
section _Consolidated_007

/-!
# Unbounded families of interval gaps

An eventually unbounded family gives, without increasing its cardinality, a
family of increasing sequences whose successive gaps escape any prescribed
function. This is the bounding-number ingredient in the category reduction.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/GapBounding.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Filter Finset Cardinal

namespace TopologyByExample.RearrangementNumber

/-- A monotone pointwise majorant of an arbitrary function. -/
def monotoneMajorant (f : ℕ → ℕ) (n : ℕ) : ℕ :=
  max (n + 1) ((range (n + 1)).sup f)

theorem le_monotoneMajorant (f : ℕ → ℕ) (n : ℕ) : f n ≤ monotoneMajorant f n :=
  (le_sup (f := f) (mem_range.mpr (Nat.lt_succ_self n))).trans (le_max_right _ _)

theorem monotone_monotoneMajorant (f : ℕ → ℕ) : Monotone (monotoneMajorant f) := by
  intro m n hmn
  exact max_le_max (Nat.add_le_add_right hmn 1)
    (Finset.sup_mono (range_mono (Nat.add_le_add_right hmn 1)))

/-- Locate an integer between consecutive terms of an increasing sequence starting at zero. -/
theorem exists_between_consecutive {t : ℕ → ℕ} (ht : StrictMono t) (hzero : t 0 = 0)
    (n : ℕ) : ∃ k, t k ≤ n ∧ n < t (k + 1) := by
  induction n with
  | zero => exact ⟨0, hzero.le, by simpa only [hzero] using ht (Nat.zero_lt_succ 0)⟩
  | succ n ih =>
    obtain ⟨k, hkn, hnk⟩ := ih
    by_cases h : n + 1 < t (k + 1)
    · exact ⟨k, hkn.trans (Nat.le_succ n), h⟩
    · have heq : t (k + 1) = n + 1 := by omega
      exact ⟨k + 1, heq.le, by simpa only [heq] using ht (Nat.lt_succ_self (k + 1))⟩

/-- Tame successive gaps force eventual domination of the original function. -/
theorem eventuallyLE_of_tame_gaps (f h : ℕ → ℕ)
    (htame : ∀ᶠ k in atTop,
      spacedSequence (monotoneMajorant f) (k + 1) ≤
        h (spacedSequence (monotoneMajorant f) k)) :
    EventuallyLE f (monotoneMajorant h ∘ monotoneMajorant h) := by
  let t := spacedSequence (monotoneMajorant f)
  let H := monotoneMajorant h
  have ht : StrictMono t := spacedSequence_strictMono _
  have hH : Monotone H := monotone_monotoneMajorant _
  obtain ⟨N, hN⟩ := eventually_atTop.mp htame
  filter_upwards [eventually_ge_atTop (t N)] with n hn
  obtain ⟨k, hkn, hnk⟩ := exists_between_consecutive ht rfl n
  have hNk : N ≤ k := by
    by_contra h
    have hkN : k + 1 ≤ N := by omega
    have := ht.monotone hkN
    omega
  have hstep (j : ℕ) : monotoneMajorant f (t j) ≤ t (j + 1) := le_max_right _ _
  change f n ≤ H (H n)
  calc
    f n ≤ monotoneMajorant f n := le_monotoneMajorant f n
    _ ≤ monotoneMajorant f (t (k + 1)) := monotone_monotoneMajorant f hnk.le
    _ ≤ t (k + 1 + 1) := hstep (k + 1)
    _ ≤ h (t (k + 1)) := hN (k + 1) (by omega)
    _ ≤ H (t (k + 1)) := le_monotoneMajorant _ _
    _ ≤ H (h (t k)) := hH (hN k hNk)
    _ ≤ H (H (t k)) := hH (le_monotoneMajorant _ _)
    _ ≤ H (H n) := hH (hH hkn)

/-- There is a family of increasing sequences of size at most `b` whose gaps
escape every natural-valued function infinitely often. -/
theorem exists_gap_unbounded_family :
    ∃ B : Set (ℕ → ℕ), #B ≤ boundingNumber ∧
      (∀ t ∈ B, StrictMono t) ∧
      ∀ h : ℕ → ℕ, ∃ t ∈ B, ∃ᶠ k in atTop, h (t k) < t (k + 1) := by
  obtain ⟨G, hG, hcard⟩ := boundingRelation.exists_dominating_of_norm
  let Φ : (ℕ → ℕ) → (ℕ → ℕ) := fun f ↦ spacedSequence (monotoneMajorant f)
  refine ⟨Φ '' G, ?_, ?_, ?_⟩
  · exact Cardinal.mk_image_le.trans_eq hcard
  · rintro t ⟨f, hf, rfl⟩
    exact spacedSequence_strictMono _
  · intro h
    obtain ⟨f, hf, hescape⟩ := hG (monotoneMajorant h ∘ monotoneMajorant h)
    refine ⟨Φ f, Set.mem_image_of_mem _ hf, ?_⟩
    by_contra hnot
    have htame : ∀ᶠ k in atTop, Φ f (k + 1) ≤ h (Φ f k) := by
      simpa only [Filter.not_frequently, not_lt] using hnot
    exact (frequentlyLT_iff_not_eventuallyLE _ _).mp hescape
      (eventuallyLE_of_tame_gaps f h htame)

end TopologyByExample.RearrangementNumber

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.RearrangementNumber.CategoryTransfer
section _Consolidated_008

/-!
# Transferring category from binary sequences to the real line

Binary expansion is a continuous map from the space of binary sequences onto
the unit interval. Each nonempty open set of sequences has an image with
nonempty real interior. This suffices to preserve nonmeagreness of images;
injectivity and an identification of the spaces are unnecessary.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/CategoryTransfer.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Set Filter Finset Cardinal Topology

namespace TopologyByExample.RearrangementNumber

universe u

/-- A continuous map whose nonempty open images have nonempty interior pulls
meagre sets back to meagre sets. -/
theorem tendsto_residual_of_image_interior
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : Continuous f)
    (himage : ∀ U : Set X, IsOpen U → U.Nonempty → (interior (f '' U)).Nonempty) :
    Tendsto f (residual X) (residual Y) := by
  apply le_countableGenerate_iff_of_countableInterFilter.mpr
  rintro V ⟨hVopen, hVdense⟩
  apply residual_of_dense_open (hVopen.preimage hf)
  apply dense_iff_inter_open.mpr
  intro U hU hUne
  obtain ⟨y, hyimage, hyV⟩ :=
    hVdense.inter_open_nonempty (interior (f '' U)) isOpen_interior (himage U hU hUne)
  obtain ⟨x, hxU, rfl⟩ := interior_subset hyimage
  exact ⟨x, hxU, hyV⟩

/-- Category-preserving maps give the corresponding inequality of uniformities. -/
theorem nonMeagreCardinal_le_of_tendsto_residual
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [BaireSpace X] [Nonempty X]
    (f : X → Y) (hf : Tendsto f (residual X) (residual Y)) :
    nonMeagreCardinal Y ≤ nonMeagreCardinal X := by
  obtain ⟨s, hs, hcard⟩ := exists_nonmeagre_minimizer X
  have himage : ¬ IsMeagre (f '' s) := by
    intro h
    have hpre : IsMeagre (f ⁻¹' (f '' s)) := hf h
    exact hs (hpre.mono (subset_preimage_image f s))
  calc
    nonMeagreCardinal Y ≤ #(f '' s) := nonMeagreCardinal_le_mk himage
    _ ≤ #s := Cardinal.mk_image_le
    _ = nonMeagreCardinal X := hcard

/-- Fixing any finite binary prefix still leaves a nondegenerate real interval
in its image under binary expansion. -/
theorem binary_ofDigits_image_interior_nonempty
    (U : Set (ℕ → Fin 2)) (hU : IsOpen U) (hUne : U.Nonempty) :
    (interior (Real.ofDigits '' U)).Nonempty := by
  classical
  obtain ⟨f, hf⟩ := hUne
  obtain ⟨I, v, hv, hsub⟩ := isOpen_pi_iff.mp hU f hf
  let N : ℕ := I.sup id + 1
  let c : ℝ := ∑ i ∈ range N, Real.ofDigitsTerm f i
  let d : ℝ := ((2 : ℝ) ^ N)⁻¹
  have hd : 0 < d := by dsimp [d]; positivity
  have hinterval : Ioo c (c + d) ⊆ Real.ofDigits '' U := by
    intro x hx
    let y : ℝ := (x - c) / d
    have hy : y ∈ Ico (0 : ℝ) 1 := by
      constructor
      · exact (div_nonneg (sub_nonneg.mpr hx.1.le) hd.le)
      · exact (div_lt_one hd).mpr (by linarith [hx.2])
    let tail : ℕ → Fin 2 := Real.digits y 2
    have htailValue : Real.ofDigits tail = y :=
      Real.ofDigits_digits (by norm_num) hy
    let a : ℕ → Fin 2 := fun i ↦ if i < N then f i else tail (i - N)
    have haU : a ∈ U := by
      apply hsub
      intro i hi
      have hin : i < N := by
        have hle := Finset.le_sup (f := id) hi
        change i ≤ I.sup id at hle
        dsimp [N]
        omega
      simpa only [a, ite_eq_left hin] using (hv i hi).2
    refine ⟨a, haU, ?_⟩
    have hprefix : ∑ i ∈ range N, Real.ofDigitsTerm a i = c := by
      apply sum_congr rfl
      intro i hi
      simp only [Real.ofDigitsTerm, a, ite_eq_left (mem_range.mp hi)]
    have htail : (fun i ↦ a (i + N)) = tail := by
      funext i
      simp [a]
    rw [Real.ofDigits_eq_sum_add_ofDigits a N, hprefix, htail, htailValue]
    change c + d * ((x - c) / d) = x
    field_simp
    ring
  have hin : Ioo c (c + d) ⊆ interior (Real.ofDigits '' U) :=
    interior_maximal hinterval isOpen_Ioo
  exact ⟨c + d / 2, hin ⟨by linarith, by linarith⟩⟩

/-- The literal real uniformity is at most the uniformity on binary digit space. -/
theorem nonM_le_nonMeagreCardinal_finTwo :
    nonM ≤ nonMeagreCardinal (ℕ → Fin 2) := by
  apply nonMeagreCardinal_le_of_tendsto_residual (Real.ofDigits (b := 2))
  exact tendsto_residual_of_image_interior _ Real.continuous_ofDigits
    binary_ofDigits_image_interior_nonempty

/-- The coordinatewise identification of Boolean sequences with binary digits. -/
def boolSequenceHomeomorphFinTwo : (ℕ → Bool) ≃ₜ (ℕ → Fin 2) :=
  Homeomorph.piCongrRight (fun _ ↦ Homeomorph.ofDiscrete finTwoEquiv.symm)

/-- Category on Cantor space bounds category on the actual real line. -/
theorem nonM_le_nonMeagreCardinal_bool :
    nonM ≤ nonMeagreCardinal (ℕ → Bool) := by
  apply nonM_le_nonMeagreCardinal_finTwo.trans
  apply nonMeagreCardinal_le_of_tendsto_residual boolSequenceHomeomorphFinTwo
  exact tendsto_residual_of_isOpenMap boolSequenceHomeomorphFinTwo.continuous
    boolSequenceHomeomorphFinTwo.isOpenMap

end TopologyByExample.RearrangementNumber

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.RearrangementNumber.CategoryBlocks
section _Consolidated_009

/-!
# Finite-block descriptions of meagre sets in Cantor space

This is the topological coding ingredient of the Bartoszyński–Miller
characterisation. It does not identify any cardinal invariant by definition.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/CategoryBlocks.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.RearrangementNumber

/-- Replace the first `n` coordinates by a prescribed finite word. -/
def replacePrefix (n : ℕ) (s : Fin n → Bool) (x : ℕ → Bool) : ℕ → Bool :=
  fun i => if hi : i < n then s ⟨i, hi⟩ else x i

theorem continuous_replacePrefix (n : ℕ) (s : Fin n → Bool) :
    Continuous (replacePrefix n s) := by
  apply continuous_pi
  intro i
  by_cases hi : i < n
  · simpa only [replacePrefix, dite_eq_left hi] using
      (continuous_const : Continuous (fun _ : ℕ → Bool => s ⟨i, hi⟩))
  · simpa only [replacePrefix, dite_eq_right hi] using
      (continuous_apply i : Continuous (fun x : ℕ → Bool => x i))

/-- Fixing finitely many coordinates pulls a dense set back to a dense set. -/
theorem dense_preimage_replacePrefix (n : ℕ) (s : Fin n → Bool)
    {U : Set (ℕ → Bool)} (hU : Dense U) : Dense (replacePrefix n s ⁻¹' U) := by
  classical
  apply dense_iff_inter_open.mpr
  intro O hO hOne
  obtain ⟨f, hf⟩ := hOne
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp hO f hf
  let v (i : ℕ) : Set Bool := if hi : i < n then {s ⟨i, hi⟩} else u i
  let J : Finset ℕ := Finset.range n ∪ I
  have hVopen : IsOpen ((J : Set ℕ).pi v) := by
    apply isOpen_set_pi J.finite_toSet
    intro i hi
    by_cases hin : i < n
    · simp only [v, dite_eq_left hin]
      exact isOpen_discrete _
    · simp only [v, dite_eq_right hin]
      apply (hu i ?_).1
      have hi' : i ∈ Finset.range n ∪ I := hi
      simpa [Finset.mem_union, Finset.mem_range, hin] using hi'
  have hVne : ((J : Set ℕ).pi v).Nonempty := by
    refine ⟨replacePrefix n s f, ?_⟩
    intro i hi
    by_cases hin : i < n
    · simp [replacePrefix, v, hin]
    · have hiI : i ∈ I := by
        have hi' : i ∈ Finset.range n ∪ I := hi
        simpa [Finset.mem_union, Finset.mem_range, hin] using hi'
      simpa only [replacePrefix, v, dite_eq_right hin] using (hu i hiI).2
  obtain ⟨y, hyU, hyV⟩ := hU.exists_mem_open hVopen hVne
  let z : ℕ → Bool := fun i => if i < n then f i else y i
  refine ⟨z, hsub ?_, ?_⟩
  · intro i hi
    by_cases hin : i < n
    · simpa only [z, ite_eq_left hin] using (hu i hi).2
    · have hy := hyV i (Finset.mem_union_right (Finset.range n) hi)
      simpa only [z, ite_eq_right hin, v, dite_eq_right hin] using hy
  · have heq : replacePrefix n s z = y := by
      funext i
      by_cases hin : i < n
      · have hy := hyV i (Finset.mem_union_left I (Finset.mem_range.mpr hin))
        have hys : y i = s ⟨i, hin⟩ := by
          simpa only [v, dite_eq_left hin, Set.mem_singleton_iff] using hy
        simp only [replacePrefix, dite_eq_left hin, hys]
      · simp only [replacePrefix, dite_eq_right hin, z, ite_eq_right hin]
    simpa only [Set.mem_preimage, heq] using hyU

/-- A dense open subset of Cantor space contains a cylinder determined
by a finite block starting at any prescribed coordinate. -/
theorem exists_tail_block_subset_of_dense_open (n : ℕ)
    {U : Set (ℕ → Bool)} (hUopen : IsOpen U) (hUdense : Dense U) :
    ∃ m > n, ∃ a : ℕ → Bool,
      ∀ x : ℕ → Bool, (∀ i, n ≤ i → i < m → x i = a i) → x ∈ U := by
  classical
  let V : Set (ℕ → Bool) := ⋂ s : Fin n → Bool, replacePrefix n s ⁻¹' U
  have hVopen : IsOpen V := isOpen_iInter_of_finite fun s =>
    hUopen.preimage (continuous_replacePrefix n s)
  have hVdense : Dense V := dense_iInter_of_isOpen
    (fun s => hUopen.preimage (continuous_replacePrefix n s))
    (fun s => dense_preimage_replacePrefix n s hUdense)
  obtain ⟨a, ha⟩ := hVdense.nonempty
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp hVopen a ha
  let m := max (n + 1) (I.sup id + 1)
  have hnm : n < m := lt_of_lt_of_le (Nat.lt_succ_self n) (le_max_left _ _)
  refine ⟨m, hnm, a, ?_⟩
  intro x hx
  let z : ℕ → Bool := fun i => if i < n then a i else x i
  have hz : z ∈ V := by
    apply hsub
    intro i hi
    by_cases hin : i < n
    · simpa only [z, ite_eq_left hin] using (hu i hi).2
    · have him : i < m := by
        have hle : i ≤ I.sup id := Finset.le_sup (f := id) hi
        exact lt_of_lt_of_le (Nat.lt_succ_of_le hle) (le_max_right _ _)
      simpa only [z, ite_eq_right hin, hx i (Nat.le_of_not_gt hin) him] using (hu i hi).2
  have heq : replacePrefix n (fun i : Fin n => x i) z = x := by
    funext i
    by_cases hin : i < n <;> simp [replacePrefix, z, hin]
  have hzx : replacePrefix n (fun i : Fin n => x i) z ∈ U :=
    Set.mem_iInter.mp hz (fun i => x i)
  rwa [heq] at hzx

/-- Every meagre set in Cantor space is contained in a set described by
eventual failure to match prescribed finite blocks. -/
theorem meagre_subset_eventually_misses_blocks {M : Set (ℕ → Bool)}
    (hM : IsMeagre M) :
    ∃ g : ℕ → ℕ, ∃ a : ℕ → ℕ → Bool,
      (∀ n, n < g n) ∧ ∀ x ∈ M, ∀ᶠ n in atTop,
        ¬ (∀ i, n ≤ i → i < g n → x i = a n i) := by
  classical
  obtain ⟨S, hS, hc, hcover⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hM
  let F : ℕ → Set (ℕ → Bool) := Set.enumerateCountable hc ∅
  have hF (n : ℕ) : IsNowhereDense (F n) := by
    have hn : F n ∈ insert ∅ S :=
      Set.range_enumerateCountable_subset hc ∅ (Set.mem_range_self n)
    rcases Set.mem_insert_iff.mp hn with he | hs
    · rw [he]
      exact isNowhereDense_empty
    · exact hS _ hs
  let U (n : ℕ) : Set (ℕ → Bool) := ⋂ i : Fin (n + 1), (closure (F i))ᶜ
  have hUopen (n : ℕ) : IsOpen (U n) :=
    isOpen_iInter_of_finite fun _ => isClosed_closure.isOpen_compl
  have hUdense (n : ℕ) : Dense (U n) := by
    apply dense_iInter_of_isOpen (fun _ => isClosed_closure.isOpen_compl)
    intro i
    exact ((isClosed_isNowhereDense_iff_compl).mp
      ⟨isClosed_closure, (hF i).closure⟩).2
  choose g hg a ha using fun n =>
    exists_tail_block_subset_of_dense_open n (hUopen n) (hUdense n)
  refine ⟨g, a, hg, ?_⟩
  intro x hx
  obtain ⟨s, hsS, hxs⟩ := Set.mem_sUnion.mp (hcover hx)
  obtain ⟨j, hj⟩ := Set.subset_range_enumerate hc ∅ hsS
  have hxF : x ∈ F j := by simpa only [F, hj] using hxs
  filter_upwards [eventually_ge_atTop j] with n hn
  intro hmatches
  have hxU := ha n x hmatches
  have hxnot : x ∉ closure (F j) :=
    Set.mem_iInter.mp hxU ⟨j, by omega⟩
  exact hxnot (subset_closure hxF)

/-- A set of eventual failures to match blocks is itself meagre. -/
theorem isMeagre_eventually_misses_blocks (g : ℕ → ℕ) (a : ℕ → ℕ → Bool) :
    IsMeagre {x : ℕ → Bool | ∀ᶠ n in atTop,
      ¬ (∀ i, n ≤ i → i < g n → x i = a n i)} := by
  classical
  let B (n : ℕ) : Set (ℕ → Bool) :=
    {x | ∀ i, n ≤ i → i < g n → x i = a n i}
  have hBopen (n : ℕ) : IsOpen (B n) := by
    have heq : B n = (Finset.Ico n (g n) : Set ℕ).pi (fun i => {a n i}) := by
      ext x
      simp [B, Set.mem_pi, and_imp]
    rw [heq]
    exact isOpen_set_pi (Finset.finite_toSet _) (fun _ _ => isOpen_discrete _)
  let F (N : ℕ) : Set (ℕ → Bool) := {x | ∀ n, N ≤ n → x ∉ B n}
  have hFclosed (N : ℕ) : IsClosed (F N) := by
    have heq : F N = ⋂ n, ⋂ (_ : N ≤ n), (B n)ᶜ := by
      ext x
      simp [F]
    rw [heq]
    exact isClosed_iInter fun n => isClosed_iInter fun _ => (hBopen n).isClosed_compl
  have hFnowhere (N : ℕ) : IsNowhereDense (F N) := by
    rw [(hFclosed N).isNowhereDense_iff]
    apply Set.eq_empty_iff_forall_notMem.mpr
    intro f hf
    obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp isOpen_interior f hf
    let n := max N (I.sup id + 1)
    let y : ℕ → Bool := fun i => if n ≤ i ∧ i < g n then a n i else f i
    have hy : y ∈ interior (F N) := by
      apply hsub
      intro i hi
      have hin : ¬ n ≤ i := by
        have hi' : i ≤ I.sup id := Finset.le_sup (f := id) hi
        have hn' : I.sup id + 1 ≤ n := le_max_right _ _
        omega
      simpa only [y, hin, false_and, ite_false] using (hu i hi).2
    have hyB : y ∈ B n := by
      intro i hi hig
      simp only [y, hi, hig, and_self, ite_true]
    exact interior_subset hy n (le_max_left _ _) hyB
  have heq : {x : ℕ → Bool | ∀ᶠ n in atTop,
      ¬ (∀ i, n ≤ i → i < g n → x i = a n i)} = ⋃ N, F N := by
    ext x
    simp only [Set.mem_ofPred_eq, eventually_atTop, Set.mem_iUnion, F, B]
  rw [heq]
  exact isMeagre_iUnion fun N => (hFnowhere N).isMeagre

/-- The finite-block coding characterisation of meagre sets in Cantor space. -/
theorem isMeagre_iff_eventually_misses_blocks {M : Set (ℕ → Bool)} :
    IsMeagre M ↔ ∃ g : ℕ → ℕ, ∃ a : ℕ → ℕ → Bool,
      (∀ n, n < g n) ∧ ∀ x ∈ M, ∀ᶠ n in atTop,
        ¬ (∀ i, n ≤ i → i < g n → x i = a n i) := by
  constructor
  · exact meagre_subset_eventually_misses_blocks
  · rintro ⟨g, a, _, h⟩
    exact IsMeagre.mono (fun x hx ↦ h x hx) (isMeagre_eventually_misses_blocks g a)

/-- Blocks fitting between consecutive points of a strictly increasing
sequence can be pasted into one element of Cantor space. -/
theorem exists_pasted_blocks (t : ℕ → ℕ) (ht : StrictMono t)
    (g : ℕ → ℕ) (a : ℕ → ℕ → Bool) :
    ∃ x : ℕ → Bool, ∀ k, g (t k) < t (k + 1) →
      ∀ i, t k ≤ i → i < g (t k) → x i = a (t k) i := by
  classical
  let P (i k : ℕ) : Prop := g (t k) < t (k + 1) ∧ t k ≤ i ∧ i < g (t k)
  have huniq {i k l : ℕ} (hk : P i k) (hl : P i l) : k = l := by
    rcases lt_trichotomy k l with hkl | hkl | hkl
    · have hle : t (k + 1) ≤ t l := ht.monotone (Nat.succ_le_of_lt hkl)
      have hki : i < t (k + 1) := hk.2.2.trans hk.1
      exact False.elim ((not_lt_of_ge (hle.trans hl.2.1)) hki)
    · exact hkl
    · have hle : t (l + 1) ≤ t k := ht.monotone (Nat.succ_le_of_lt hkl)
      have hli : i < t (l + 1) := hl.2.2.trans hl.1
      exact False.elim ((not_lt_of_ge (hle.trans hk.2.1)) hli)
  let x : ℕ → Bool := fun i =>
    if hi : ∃ k, P i k then a (t (Classical.choose hi)) i else false
  refine ⟨x, ?_⟩
  intro k hk i hki hig
  have hex : ∃ l, P i l := ⟨k, hk, hki, hig⟩
  have heq : Classical.choose hex = k := huniq (Classical.choose_spec hex) ⟨hk, hki, hig⟩
  simp only [x, dite_eq_left hex, heq]

/-- Infinitely many shared fitting blocks force the pasted point outside
the meagre set coded by the second collection of blocks. -/
theorem pasted_blocks_frequently_match
    {t : ℕ → ℕ} (ht : StrictMono t) {g h : ℕ → ℕ}
    {a b : ℕ → ℕ → Bool} {x : ℕ → Bool}
    (hxpaste : ∀ k, g (t k) < t (k + 1) →
      ∀ i, t k ≤ i → i < g (t k) → x i = a (t k) i)
    (hmatch : ∃ᶠ k in atTop, h (t k) < t (k + 1) ∧
      g (t k) = h (t k) ∧
      (∀ i, t k ≤ i → i < h (t k) → a (t k) i = b (t k) i)) :
    ∃ᶠ n in atTop, ∀ i, n ≤ i → i < h n → x i = b n i := by
  rw [frequently_atTop] at hmatch ⊢
  intro N
  obtain ⟨k, hkN, hkgap, hkend, hkbits⟩ := hmatch N
  refine ⟨t k, hkN.trans (ht.id_le k), ?_⟩
  intro i hki hig
  have hgap : g (t k) < t (k + 1) := by rwa [hkend]
  have hig' : i < g (t k) := by rwa [hkend]
  exact (hxpaste k hgap i hki hig').trans (hkbits i hki hig)

end TopologyByExample.RearrangementNumber

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.RearrangementNumber.CategoryReduction
section _Consolidated_010

/-!
# From coincidence families to a nonmeagre set

The finite-block description is combined with the explicit pasting of
separated blocks. All cardinal estimates use images of actual families.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/CategoryReduction.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Set Filter Cardinal

namespace TopologyByExample.RearrangementNumber

/-- A family meeting each prescribed function infinitely often along
each infinite set of coordinates. -/
def StronglyCoincident (F : Set (ℕ → ℕ)) : Prop :=
  ∀ W : Set ℕ, W.Infinite → ∀ c : ℕ → ℕ,
    ∃ f ∈ F, ∃ᶠ n in atTop, n ∈ W ∧ f n = c n

/-- A family of increasing sequences with gaps escaping each bound. -/
def GapUnbounded (B : Set (ℕ → ℕ)) : Prop :=
  (∀ t ∈ B, StrictMono t) ∧ ∀ g : ℕ → ℕ,
    ∃ t ∈ B, ∃ᶠ k in atTop, g (t k) < t (k + 1)

/-- Finite binary words, including the empty word. -/
abbrev FiniteBinaryWord := Σ m : ℕ, Fin m → Bool

/-- The endpoint of a word placed at coordinate `n`. -/
def wordEnd (n : ℕ) (w : FiniteBinaryWord) : ℕ := n + w.1

/-- Read a word at offset `i - n`, returning `false` past its endpoint. -/
def wordValue (n : ℕ) (w : FiniteBinaryWord) (i : ℕ) : Bool :=
  if hi : i - n < w.1 then w.2 ⟨i - n, hi⟩ else false

/-- Encode a finite restriction of a binary sequence as a word. -/
def restrictWord (n m : ℕ) (a : ℕ → Bool) : FiniteBinaryWord :=
  ⟨m - n, fun i => a (n + i)⟩

theorem wordEnd_restrictWord {n m : ℕ} (hnm : n ≤ m) (a : ℕ → Bool) :
    wordEnd n (restrictWord n m a) = m := by
  simp only [wordEnd, restrictWord]
  omega

theorem wordValue_restrictWord {n m i : ℕ} (hni : n ≤ i) (him : i < m)
    (a : ℕ → Bool) : wordValue n (restrictWord n m a) i = a i := by
  have hlen : i - n < m - n := by omega
  simp only [wordValue, restrictWord, hlen, ↓reduceDIte]
  congr 1
  omega

/-- The central category reduction: pasting a gap-unbounded family and
a strong coincidence family yields a nonmeagre set of the expected size. -/
theorem exists_nonmeagre_of_gap_and_coincidence
    {B F : Set (ℕ → ℕ)} (hB : GapUnbounded B) (hF : StronglyCoincident F) :
    ∃ Y : Set (ℕ → Bool), ¬ IsMeagre Y ∧
      Cardinal.mk Y ≤ Cardinal.mk B * Cardinal.mk F := by
  classical
  obtain ⟨decode, hdecode⟩ := exists_surjective_nat FiniteBinaryWord
  let endOf (f : ℕ → ℕ) (n : ℕ) := wordEnd n (decode (f n))
  let bitsOf (f : ℕ → ℕ) (n i : ℕ) := wordValue n (decode (f n)) i
  choose paste hpaste using fun (t : B) (f : F) =>
    exists_pasted_blocks t (hB.1 t t.property) (endOf f) (bitsOf f)
  let Y : Set (ℕ → Bool) := Set.range (fun p : B × F => paste p.1 p.2)
  refine ⟨Y, ?_, ?_⟩
  · intro hY
    obtain ⟨g, a, hg, hcover⟩ := meagre_subset_eventually_misses_blocks hY
    choose c hc using fun n => hdecode (restrictWord n (g n) (a n))
    obtain ⟨t, htB, htgap⟩ := hB.2 g
    have ht : StrictMono t := hB.1 t htB
    let W : Set ℕ := t '' {k | g (t k) < t (k + 1)}
    have hWinf : W.Infinite :=
      (Nat.frequently_atTop_iff_infinite.mp htgap).image ht.injective.injOn
    obtain ⟨f, hfF, hfreq⟩ := hF W hWinf c
    let x : ℕ → Bool := paste ⟨t, htB⟩ ⟨f, hfF⟩
    have hxY : x ∈ Y := ⟨(⟨t, htB⟩, ⟨f, hfF⟩), rfl⟩
    have hmiss := hcover x hxY
    obtain ⟨n, ⟨hnW, hnc⟩, hnmiss⟩ := (hfreq.and_eventually hmiss).exists
    obtain ⟨k, hkgap, hkn⟩ := hnW
    subst n
    have hword : decode (f (t k)) = restrictWord (t k) (g (t k)) (a (t k)) := by
      rw [hnc]
      exact hc (t k)
    have hend : endOf f (t k) = g (t k) := by
      simp only [endOf, hword]
      exact wordEnd_restrictWord (hg (t k)).le _
    apply hnmiss
    intro i hki hig
    have hp := hpaste ⟨t, htB⟩ ⟨f, hfF⟩ k
      (show endOf f (t k) < t (k + 1) by rwa [hend]) i hki
      (show i < endOf f (t k) by rwa [hend])
    change x i = bitsOf f (t k) i at hp
    rw [hp]
    change wordValue (t k) (decode (f (t k))) i = a (t k) i
    rw [hword]
    exact wordValue_restrictWord hki hig _
  · have hcard : Cardinal.mk Y ≤ Cardinal.mk (B × F) := Cardinal.mk_range_le
    simpa only [Cardinal.mk_prod, Cardinal.lift_id] using hcard

theorem nonMeagreCardinal_le_product_of_gap_and_coincidence
    {B F : Set (ℕ → ℕ)} (hB : GapUnbounded B) (hF : StronglyCoincident F) :
    nonMeagreCardinal (ℕ → Bool) ≤ Cardinal.mk B * Cardinal.mk F := by
  obtain ⟨Y, hY, hcard⟩ := exists_nonmeagre_of_gap_and_coincidence hB hF
  exact (nonMeagreCardinal_le_mk hY).trans hcard

end TopologyByExample.RearrangementNumber

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.RearrangementNumber.CategoryBound
section _Consolidated_011

/-!
# The lower bound by the real meagre-ideal uniformity

The proof constructs a nonmeagre set of real numbers of cardinality at most
that of any rearranging family. All block, coding and category ingredients
are instantiated by the constructions in the preceding modules.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/CategoryBound.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.RearrangementNumber

/-- The category lower bound for the concrete slalom relation. -/
theorem nonM_le_bounding_mul_blockSlalomNumber :
    nonM ≤ boundingNumber * blockSlalomNumber := by
  obtain ⟨Φ, hΦ, hΦcard⟩ :=
    (slalomRelation blockCapacity blockCapacity_pos).exists_dominating_of_norm
  obtain ⟨F, hFcard, hF⟩ :=
    slalom_cover_to_strong_coincidence blockCapacity blockCapacity_pos Φ hΦ
  obtain ⟨B, hBcard, hBmono, hBgap⟩ := exists_gap_unbounded_family
  calc
    nonM ≤ nonMeagreCardinal (ℕ → Bool) := nonM_le_nonMeagreCardinal_bool
    _ ≤ #B * #F := nonMeagreCardinal_le_product_of_gap_and_coincidence
      ⟨hBmono, hBgap⟩ hF
    _ ≤ boundingNumber * #Φ := mul_le_mul' hBcard hFcard
    _ = boundingNumber * blockSlalomNumber := by rw [hΦcard]; rfl

/-- Every rearranging family has cardinality at least `nonM`, with `nonM`
defined using the actual meagre ideal on the real line. -/
theorem nonM_le_cardinal_of_isRearranging {P : Set (Equiv.Perm ℕ)}
    (hP : IsRearranging P) : nonM ≤ #P := by
  calc
    nonM ≤ boundingNumber * blockSlalomNumber := nonM_le_bounding_mul_blockSlalomNumber
    _ ≤ #P * #P := mul_le_mul'
      (boundingNumber_le_cardinal_of_isRearranging hP)
      (blockSlalomNumber_le_cardinal_of_isRearranging hP)
    _ = #P := Cardinal.mul_eq_self (aleph0_le_cardinal_of_isRearranging hP)

/-- The simultaneous witnessing formulation of the lower bound. -/
theorem exists_preserved_series_of_cardinal_lt_nonM
    {P : Set (Equiv.Perm ℕ)} (hP : #P < nonM) :
    ∃ a : ConditionalSeries, ∀ π ∈ P,
      HasSum (a.term ∘ π) a.sum (SummationFilter.conditional ℕ) := by
  have h : ¬ IsRearranging P := fun hr ↦
    (not_le_of_gt hP) (nonM_le_cardinal_of_isRearranging hr)
  simpa only [IsRearranging, Rearranges, not_forall, not_exists, not_and,
    Classical.not_not] using h

end TopologyByExample.RearrangementNumber

end
end _Consolidated_011

-- Source: TopologyByExample.Theorems.RearrangementNumber.Main
section _Consolidated_012

/-!
# The uniformity of the meagre ideal is at most the rearrangement number

Both cardinals have their literal definitions: `nonM` uses nonmeagre subsets
of the real line, and `rr` uses rearranging families of permutations of ℕ.
All preceding construction and category lemmas have been proved over mathlib.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/Main.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.RearrangementNumber

/-- The defining minimum of the rearrangement number has an actual witness. -/
theorem exists_rearranging_family_of_cardinal_rr :
    ∃ P : Set (Equiv.Perm ℕ), IsRearranging P ∧ #P = rr := by
  have hnonempty : {κ : Cardinal |
      ∃ P : Set (Equiv.Perm ℕ), IsRearranging P ∧ #P = κ}.Nonempty :=
    ⟨#(Set.univ : Set (Equiv.Perm ℕ)), Set.univ, isRearranging_univ, rfl⟩
  exact csInf_mem hnonempty

/-- The uniformity of the meagre ideal on the real line is at most the
rearrangement number. There are no additional hypotheses. -/
theorem nonM_le_rr : nonM ≤ rr := by
  obtain ⟨P, hP, hcard⟩ := exists_rearranging_family_of_cardinal_rr
  exact (nonM_le_cardinal_of_isRearranging hP).trans_eq hcard

end TopologyByExample.RearrangementNumber

end
end _Consolidated_012

-- Source: TopologyByExample.Theorems.RearrangementNumber.Morphism
section _Consolidated_013

/-!
# The morphism into the slaloms

This is the explicit Galois–Tukey morphism of Lemma 4.1 in the manuscript.
Its challenge map sends `e` to `e` together with the conditional series selected
from each catalogue indexed by `g`. Its response map records the exceptional
blocks of a growth function and a permutation.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/Morphism.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Filter

namespace TopologyByExample.RearrangementNumber

/-- The rearrangement relation on conditionally convergent real series.
The rearrangement theorem supplies a response to every challenge. -/
def rearrangementRelation : Relation where
  Challenge := ConditionalSeries
  Response := Equiv.Perm ℕ
  relates := Rearranges
  total := exists_rearranges

/-- The relation norm agrees with the cardinal-minimum definition of `rr`. -/
theorem rearrangementRelation_norm_eq_rr : rearrangementRelation.norm = rr := rfl

/-- The explicit morphism from the sequential bounding/rearrangement relation
to slaloms of width `8 * (2^(n+1))^4`. -/
noncomputable def blockMorphism :
    Relation.Morphism (boundingRelation.sequential rearrangementRelation)
      (slalomRelation blockCapacity blockCapacity_pos) where
  challenge e := (e, fun g => walshCatalogue.challengeSeries e g)
  response := walshCatalogue.response
  map_rel e p h :=
    walshCatalogue.catches_of_rearranges blockTolerance_summable blockTolerance_nonneg
      e p.1 p.2 h.1 h.2

/-- The concrete width bound of the block construction tends to infinity. -/
theorem blockCapacity_tendsto_atTop : Tendsto blockCapacity atTop atTop := by
  have hge (n : ℕ) : n ≤ blockCapacity n := by
    have hden : n ≤ blockDenominator n :=
      (Nat.le_succ n).trans (Nat.lt_two_pow_self (n := n + 1)).le
    have hpow : blockDenominator n ≤ blockDenominator n ^ 4 :=
      le_self_pow₀ (blockDenominator_pos n) (by decide)
    exact (hden.trans hpow).trans (Nat.le_mul_of_pos_left _ (by decide : 0 < 8))
  apply tendsto_atTop.2
  intro N
  filter_upwards [eventually_ge_atTop N] with n hn
  exact hn.trans (hge n)

/-- Lemma 4.1: a positive width tending to infinity admits a morphism from
the sequential bounding/rearrangement relation into its slalom relation. -/
theorem exists_divergent_slalom_morphism :
    ∃ r : ℕ → ℕ, ∃ hr : ∀ n, 0 < r n,
      Tendsto r atTop atTop ∧
        Nonempty (Relation.Morphism (boundingRelation.sequential rearrangementRelation)
          (slalomRelation r hr)) :=
  ⟨blockCapacity, blockCapacity_pos, blockCapacity_tendsto_atTop, ⟨blockMorphism⟩⟩

end TopologyByExample.RearrangementNumber

end
end _Consolidated_013
