/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

import TopologyByExample.Crosswalk.AssertDecl

public import Mathlib.Order.Interval.Set.Nat
public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters

/-!
# Q-points from a short dominating family

Mathias proved the existence of a Q-point under `𝔡 = ℵ₁`. See J. Verner,
*Ultrafilters and Independent Systems*, Theorem 3.26. We give the argument for
`𝔡 ≤ 𝔱`. At each step thin a pseudo-intersection of all previous sets so that the
next point after `n` lies beyond the value at `n` of the prescribed function.
Each free ultrafilter extending this family then contains selectors for every
partition into finite sets.

We also verify that the Q-point is itself rapid. This proves the negative
consistency direction of TBE-OP-0384. We leave open the existence of a model
with a rapid ultrafilter and no Q-points.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

open Set Filter Function Cardinal
open TopologyByExample.CardinalCharacteristics TopologyByExample.SetTheory

namespace TopologyByExample.OpenProblems.Resolved.SparseUltrafilter

private def Gaps (g : ℕ → ℕ) (A : Set ℕ) : Prop :=
  ∀ a ∈ A, ∀ b ∈ A, a < b → g a < b

private theorem thin (g : ℕ → ℕ) {S : Set ℕ} (hs : S.Infinite) :
    ∃ T ⊆ S, T.Infinite ∧ (S \ T).Infinite ∧ Gaps g T := by
  obtain ⟨A, ha, hi, hs'⟩ := exists_infinite_subset_infinite_sdiff hs
  have step (s : Finset ℕ) (_ : ∀ n ∈ s, n ∈ A) :
      ∃ y ∈ A, ∀ x ∈ s, max x (g x) < y := by
    obtain ⟨y, hy, h⟩ := hi.exists_gt (s.sup fun x => max x (g x))
    exact ⟨y, hy, fun x hx => (Finset.le_sup (f := fun x => max x (g x)) hx).trans_lt h⟩
  obtain ⟨f, hf, hgap⟩ := exists_seq_of_forall_finset_exists
    (· ∈ A) (fun x y => max x (g x) < y) step
  have hm : StrictMono f := fun _ _ h => (max_lt_iff.mp (hgap _ _ h)).1
  have hfa := range_subset_iff.mpr hf
  refine ⟨range f, hfa.trans ha, infinite_range_of_injective hm.injective,
    hs'.mono (sdiff_subset_sdiff_right hfa), ?_⟩
  rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ hmn
  exact (max_lt_iff.mp (hgap m n (hm.lt_iff_lt.mp hmn))).2

private def Descending {ι : Type} [LinearOrder ι] (A : ι → Set ℕ) : Prop :=
  (∀ i, (A i).Infinite) ∧ ∀ i j, i < j → A j ⊆* A i ∧ (A i \ A j).Infinite

private theorem extend {ι : Type} [LinearOrder ι] [WellFoundedLT ι] (hι : #ι < towerNumber)
    (g : ℕ → ℕ) (A : ι → Set ℕ) (ha : Descending A) :
    ∃ T : Set ℕ, T.Infinite ∧ Gaps g T ∧ ∀ i, T ⊆* A i ∧ (A i \ T).Infinite := by
  have hp : ∃ S : Set ℕ, S.Infinite ∧ ∀ i, S ⊆* A i := by
    by_contra! hn
    have ht : IsTower A := by
      refine ⟨ha.1, ?_, fun i j h => (ha.2 i j h).2, hn⟩
      intro i j hij
      rcases hij.eq_or_lt with rfl | h
      · exact .rfl
      · exact (ha.2 i j h).1
    exact hι.not_ge (towerNumber_le_mk ht)
  obtain ⟨S, hs, hsub⟩ := hp
  obtain ⟨T, ht, hi, hdiff, hg⟩ := thin g hs
  exact ⟨T, hi, hg, fun i =>
    ⟨AlmostSubset.subset_trans ht (hsub i), (hsub i).infinite_sdiff hdiff⟩⟩

private theorem build {ι : Type} [LinearOrder ι] [WellFoundedLT ι]
    (hc : ∀ i : ι, #(Iio i) < towerNumber) (g : ι → ℕ → ℕ) :
    ∃ A : ι → Set ℕ, Descending A ∧ ∀ i, Gaps (g i) (A i) := by
  classical
  let step (i : ι) (s : Iio i → Set ℕ) :=
    if hs : Descending s then (extend (hc i) (g i) s hs).choose else ∅
  let A : ι → Set ℕ :=
    wellFounded_lt.fix fun i rec => step i (fun j => rec j.val j.property)
  have he (i : ι) : A i = step i (fun j => A j.val) := by
    unfold A
    rw [WellFounded.fix_eq]
  have hv (i : ι) : (A i).Infinite ∧ Gaps (g i) (A i) ∧
      ∀ j < i, A i ⊆* A j ∧ (A j \ A i).Infinite := by
    induction i using WellFoundedLT.induction with
    | _ i ih =>
      have hs : Descending (fun j : Iio i => A j.val) :=
        ⟨fun j => (ih _ j.property).1,
          fun j k hjk => (ih _ k.property).2.2 _ hjk⟩
      rw [he, show step i (fun j => A j.val) = _ from dite_eq_left hs]
      have h := (extend (hc i) (g i) _ hs).choose_spec
      exact ⟨h.1, h.2.1, fun j hj => h.2.2 ⟨j, hj⟩⟩
  exact ⟨A, ⟨fun i => (hv i).1, fun i j hij => (hv j).2.2 i hij⟩, fun i => (hv i).2.1⟩

private theorem free_extension {ι : Type} [LinearOrder ι] [Nonempty ι]
    {A : ι → Set ℕ} (ha : Descending A) :
    ∃ U : Ultrafilter ℕ, IsFreeUltrafilter U ∧ ∀ i, A i ∈ U := by
  have hm {i j} (h : i ≤ j) : A j ⊆* A i := by
    rcases h.eq_or_lt with rfl | hlt
    · exact .rfl
    · exact (ha.2 _ _ hlt).1
  obtain ⟨i₀⟩ := ‹Nonempty ι›
  let F : Filter ℕ := {
    sets := {s | ∃ i, A i ⊆* s}
    univ_sets := ⟨i₀, almostSubset_of_subset (subset_univ _)⟩
    sets_of_superset := by
      rintro _ _ ⟨i, hi⟩ h
      exact ⟨i, hi.trans_subset h⟩
    inter_sets := by
      rintro s t ⟨i, hi⟩ ⟨j, hj⟩
      refine ⟨max i j, ?_⟩
      have hs := (hm (le_max_left i j)).trans hi
      have ht := (hm (le_max_right i j)).trans hj
      rw [almostSubset_iff, sdiff_inter]
      exact hs.union ht
  }
  have : F.NeBot := by
    rw [neBot_iff, Ne, ← empty_mem_iff_bot]
    rintro ⟨i, hi⟩
    exact hi.infinite (ha.1 i) finite_empty
  refine ⟨Ultrafilter.of F, (Ultrafilter.of_le F).trans ?_, fun i =>
    Ultrafilter.of_le F (show A i ∈ F from ⟨i, .rfl⟩)⟩
  intro s hs
  exact ⟨i₀, (mem_cofinite.mp hs).subset fun _ hx => hx.2⟩

/-- Whenever the dominating number is at most the tower number there exists a Q-point. -/
public theorem exists_qpoint (h : CardinalCharacteristics.dominatingNumber ≤ towerNumber) :
    ∃ U : Ultrafilter ℕ, IsQPointUltrafilter U := by
  let ι := CardinalCharacteristics.dominatingNumber.ord.ToType
  have hi : #ι = CardinalCharacteristics.dominatingNumber := by rw [mk_toType, card_ord]
  have hc (i : ι) : #(Iio i) < towerNumber :=
    (mk_Iio_lt i (by rw [hi, Ordinal.type_toType])).trans_le (hi.le.trans h)
  obtain ⟨D, hd, he⟩ := exists_dominating_cardinal_eq
  let e : ι ≃ D := Classical.choice (Cardinal.eq.mp (hi.trans he.symm))
  have : Nonempty ι := by
    obtain ⟨g, hg, -⟩ := hd id
    exact ⟨e.symm ⟨g, hg⟩⟩
  obtain ⟨A, ha, hg⟩ := build hc fun i => (e i).val
  obtain ⟨U, hu, hm⟩ := free_extension ha
  refine ⟨U, hu, fun f hf => ?_⟩
  choose b hb using fun k => (hf k).bddAbove
  obtain ⟨g, hgd, hdom⟩ := hd fun n => b (f n)
  obtain ⟨i, hi'⟩ := e.surjective ⟨g, hgd⟩
  obtain ⟨N, hn⟩ := eventually_atTop.mp hdom
  have inj (x y : ℕ) (hx : x ∈ A i ∩ Ici N) (hy : y ∈ A i ∩ Ici N)
      (hxy : x < y) (heq : f y = f x) : False := by
    have hgap := hg i _ hx.1 _ hy.1 hxy
    rw [hi'] at hgap
    exact hgap.not_ge ((hb (f x) (show y ∈ f ⁻¹' {f x} from heq)).trans (hn x hx.2))
  have htail : Ici N ∈ (cofinite : Filter ℕ) := by
    rw [Nat.cofinite_eq_atTop]
    exact Ici_mem_atTop _
  refine ⟨A i ∩ Ici N, inter_mem (hm i) (hu htail), fun k x hx y hy => ?_⟩
  have heq : f y = f x := (show f y = k from hy.2).trans (show f x = k from hx.2).symm
  exact le_antisymm (not_lt.mp (fun hlt => inj y x hy.1 hx.1 hlt heq.symm))
    (not_lt.mp (fun hlt => inj x y hx.1 hy.1 hlt heq))

/-- Every Q-point is rapid. Assign each number to the first initial segment containing
it, then delete the zeroth fibre from a selector to get the sharp bound at every index. -/
public theorem rapid_of_qpoint {U : Ultrafilter ℕ} (h : IsQPointUltrafilter U) :
    IsRapidUltrafilter U := by
  refine ⟨h.1, fun f => ?_⟩
  have hx (a : ℕ) : ∃ i, a ≤ max i (f i) := ⟨a, le_max_left _ _⟩
  let k (a : ℕ) := Nat.find (hx a)
  have hf (i : ℕ) : (k ⁻¹' {i}).Finite := by
    refine (finite_Iic (max i (f i))).subset ?_
    intro a ha
    change k a = i at ha
    rw [← ha]
    exact Nat.find_spec (hx a)
  obtain ⟨A, ha, hs⟩ := h.2 k hf
  have ht : (k ⁻¹' {0})ᶜ ∈ (cofinite : Filter ℕ) :=
    mem_cofinite.mpr (by rw [compl_compl]; exact hf 0)
  refine ⟨A ∩ (k ⁻¹' {0})ᶜ, inter_mem ha (h.1 ht), fun n => ?_⟩
  refine (ncard_le_ncard_of_injOn (t := Ioc 0 n) k ?_ ?_ (finite_Ioc _ _)).trans ?_
  · intro a hmem
    exact ⟨Nat.pos_of_ne_zero hmem.1.2, Nat.find_min' (hx a) (hmem.2.trans (le_max_right _ _))⟩
  · intro a ha' b hb' hab
    exact hs (k b) ⟨ha'.1.1, hab⟩ ⟨hb'.1.1, rfl⟩
  · simp

/-- Mathias's theorem excludes a rapid ultrafilter without Q-points under `𝔡 = ℵ₁`. -/
public theorem not_rapid_without_qpoint (h : CardinalCharacteristics.dominatingNumber = aleph 1) :
    ¬ BetaNatAndUltrafilters.RapidUltrafilterWithoutQPoint := by
  obtain ⟨U, hu⟩ := exists_qpoint (h.le.trans aleph_one_le_towerNumber)
  exact fun he => he.2 U hu

assert_standard_axioms not_rapid_without_qpoint

end TopologyByExample.OpenProblems.Resolved.SparseUltrafilter
