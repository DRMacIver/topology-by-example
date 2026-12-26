/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Data.Fintype.Powerset

/-!
# Small supports of open sets in products

Let `κ` be a regular uncountable cardinal and let `D i` be infinite discrete spaces with fewer than
`κ` points. In the product of their one-point compactifications the basic boxes fix finitely many
coordinates to isolated points. For countably many open sets there is a set `J` of fewer than `κ`
coordinates such that a box meets one of these open sets as soon as its restriction to `J` does.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ScheepersDenseGame

variable {I : Type} {D : I → Type}

/-- The points of the product with prescribed isolated coordinates. -/
@[expose] def box (s : Finset (Σ i, D i)) : Set (∀ i, OnePoint (D i)) :=
  {z | ∀ x ∈ s, z x.1 = (x.2 : OnePoint (D x.1))}

/-- The finite sets of prescribed coordinates within a set. -/
@[expose] def within (J : Set I) : Set (Finset (Σ i, D i)) := {s | ∀ x ∈ s, x.1 ∈ J}

theorem box_anti {s t : Finset (Σ i, D i)} (h : s ⊆ t) : box t ⊆ box s :=
  fun _ hz x hx ↦ hz x (h hx)

section Topology

variable [∀ i, TopologicalSpace (D i)] [∀ i, DiscreteTopology (D i)]

theorem isOpen_box (s : Finset (Σ i, D i)) : IsOpen (box s) := by
  have : box s = ⋂ x ∈ s, (fun z : ∀ i, OnePoint (D i) ↦ z x.1) ⁻¹' {(x.2 : OnePoint (D x.1))} := by
    ext z
    simp only [box, mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff]
  rw [this]
  refine isOpen_biInter_finset fun x _ ↦ IsOpen.preimage (continuous_apply _) ?_
  rw [← image_singleton]
  exact OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete _)

/-- Every nonempty open set contains a nonempty box. -/
theorem exists_box [∀ i, Infinite (D i)] {O : Set (∀ i, OnePoint (D i))} (hO : IsOpen O)
    (hne : O.Nonempty) : ∃ s : Finset (Σ i, D i), (box s).Nonempty ∧ box s ⊆ O := by
  classical
  obtain ⟨z, hz⟩ := hne
  have (i : I) : NoncompactSpace (D i) :=
    ⟨fun h ↦ Set.infinite_univ (isCompact_iff_finite.mp h)⟩
  obtain ⟨F, u, hu, hsub⟩ := isOpen_pi_iff.mp hO z hz
  have hex (i : I) : ∃ d : D i, i ∈ F → (d : OnePoint (D i)) ∈ u i := by
    by_cases hi : i ∈ F
    · obtain ⟨_, hd, d, rfl⟩ :=
        OnePoint.denseRange_coe.inter_open_nonempty (u i) (hu i hi).1 ⟨_, (hu i hi).2⟩
      exact ⟨d, fun _ ↦ hd⟩
    · exact ⟨Classical.arbitrary _, fun h ↦ (hi h).elim⟩
  choose d hd using hex
  refine ⟨F.image fun i ↦ ⟨i, d i⟩, ⟨fun i ↦ d i, fun x hx ↦ ?_⟩, fun y hy ↦ hsub fun i hi ↦ ?_⟩
  · obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hx
    rfl
  · rw [hy ⟨i, d i⟩ (Finset.mem_image_of_mem _ hi)]
    exact hd i hi

end Topology

/-- There are few finite sets of prescribed coordinates within a small set. -/
theorem mk_within_lt {κ : Cardinal.{0}} (hκ : κ.IsRegular) (hω : ℵ₀ < κ) (hD : ∀ i, #(D i) < κ)
    {J : Set I} (hJ : #J < κ) : #(within (D := D) J) < κ := by
  classical
  let e : (Σ i : J, D i) → Σ i, D i := fun x ↦ ⟨x.1, x.2⟩
  have hsub : within (D := D) J ⊆ range fun s : Finset (Σ i : J, D i) ↦ s.image e := by
    intro s hs
    refine ⟨s.attach.image fun x ↦ ⟨⟨x.val.1, hs _ x.property⟩, x.val.2⟩, ?_⟩
    ext x
    simp only [Finset.mem_image, Finset.mem_attach, true_and, Subtype.exists]
    constructor
    · rintro ⟨_, ⟨y, hy, rfl⟩, rfl⟩
      exact hy
    · exact fun hx ↦ ⟨_, ⟨x, hx, rfl⟩, rfl⟩
  have hsum : #(Σ i : J, D i) < κ := by
    rw [mk_sigma]
    exact sum_lt_of_isRegular hκ hJ fun i ↦ hD i
  refine ((mk_le_mk_of_subset hsub).trans mk_range_le).trans_lt ?_
  rcases finite_or_infinite (Σ i : J, D i) with h | h
  · have := Fintype.ofFinite (Σ i : J, D i)
    exact (mk_lt_aleph0 (α := Finset (Σ i : J, D i))).trans hω
  · rwa [mk_finset_of_infinite]

/-- A small set of coordinates supports countably many open sets. -/
theorem exists_support [∀ i, TopologicalSpace (D i)] [∀ i, DiscreteTopology (D i)]
    [∀ i, Infinite (D i)] {κ : Cardinal.{0}} (hκ : κ.IsRegular) (hω : ℵ₀ < κ)
    (hD : ∀ i, #(D i) < κ) {ι : Type} [Countable ι] {O : ι → Set (∀ i, OnePoint (D i))}
    (hO : ∀ n, IsOpen (O n)) : ∃ J : Set I, #J < κ ∧ ∀ q : Finset (Σ i, D i), (box q).Nonempty →
      ∃ p ∈ within J, (box p).Nonempty ∧ ∀ n, (box p ∩ O n).Nonempty → (box q ∩ O n).Nonempty := by
  classical
  have hex (p : Finset (Σ i, D i)) (n : ι) : ∃ r : Finset (Σ i, D i), (box p ∩ O n).Nonempty →
      (box r).Nonempty ∧ box r ⊆ box p ∩ O n := by
    by_cases h : (box p ∩ O n).Nonempty
    · obtain ⟨r, hr⟩ := exists_box ((isOpen_box p).inter (hO n)) h
      exact ⟨r, fun _ ↦ hr⟩
    · exact ⟨∅, fun h' ↦ (h h').elim⟩
  choose R hR using hex
  let next (J : Set I) : Set I :=
    J ∪ ⋃ p : within (D := D) J, ⋃ n, Sigma.fst '' (↑(R p.val n) : Set (Σ i, D i))
  let A (m : ℕ) : Set I := next^[m] ∅
  have hA (m : ℕ) : A (m + 1) = next (A m) := Function.iterate_succ_apply' next m ∅
  have hsmall (m : ℕ) : #(A m) < κ := by
    induction m with
    | zero => exact (mk_eq_zero (∅ : Set I)).trans_lt (aleph0_pos.trans hω)
    | succ m ih =>
      rw [hA]
      refine (mk_union_le _ _).trans_lt (add_lt_of_lt hω.le ih ?_)
      rw [card_iUnion_lt_iff_forall_of_isRegular hκ (mk_within_lt hκ hω hD ih)]
      intro p
      rw [card_iUnion_lt_iff_forall_of_isRegular hκ (mk_le_aleph0.trans_lt hω)]
      exact fun n ↦ (((R p.val n).finite_toSet.image _).lt_aleph0).trans hω
  have hmono : Monotone A := monotone_nat_of_le_succ fun m ↦ by
    rw [hA]
    exact subset_union_left
  refine ⟨⋃ m, A m, ?_, fun q hq ↦ ?_⟩
  · rw [card_iUnion_lt_iff_forall_of_isRegular hκ (mk_nat.trans_lt hω)]
    exact hsmall
  let p := q.filter fun x ↦ x.1 ∈ ⋃ m, A m
  have hp : ∃ m, p ∈ within (A m) := by
    have : ∀ x ∈ p, ∃ m, x.1 ∈ A m := fun x hx ↦ mem_iUnion.mp (Finset.mem_filter.mp hx).2
    choose! m hm using this
    exact ⟨p.sup m, fun x hx ↦ hmono (Finset.le_sup hx) (hm x hx)⟩
  refine ⟨p, fun x hx ↦ (Finset.mem_filter.mp hx).2, hq.mono (box_anti (Finset.filter_subset _ _)),
    fun n hn ↦ ?_⟩
  obtain ⟨⟨z, hz⟩, hsub⟩ := hR p n hn
  obtain ⟨m, hm⟩ := hp
  have hr : ∀ x ∈ R p n, x.1 ∈ ⋃ m, A m := fun x hx ↦ by
    refine mem_iUnion.mpr ⟨m + 1, ?_⟩
    rw [hA]
    exact .inr (mem_iUnion.mpr ⟨⟨p, hm⟩, mem_iUnion.mpr ⟨n, x, hx, rfl⟩⟩)
  obtain ⟨w, hw⟩ := hq
  let v : ∀ i, OnePoint (D i) := fun i ↦ if i ∈ ⋃ m, A m then z i else w i
  have hv : v ∈ box (R p n) := fun x hx ↦ (ite_eq_left (hr x hx)).trans (hz x hx)
  refine ⟨v, fun x hx ↦ ?_, (hsub hv).2⟩
  by_cases hxJ : x.1 ∈ ⋃ m, A m
  · exact (ite_eq_left hxJ).trans ((hsub hz).1 x (Finset.mem_filter.mpr ⟨hx, hxJ⟩))
  · exact (ite_eq_right hxJ).trans (hw x hx)

end TopologyByExample.OpenProblems.Resolved.ScheepersDenseGame
