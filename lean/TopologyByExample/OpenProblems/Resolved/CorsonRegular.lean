/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CorsonClub

/-!
# Compacta with a dense set of regular size which split over the Corson compacta

Let `X` be a compact Hausdorff space which splits over the Corson compacta and has a dense set
indexed by a well-order `Λ` such that fewer than `#Λ` indices are always bounded. If the closure of
every smaller subset of `X` has a point-countable separating family, then so has `X`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.CorsonGluing

open Models CorsonSplitting ClosingOff

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- The regular case. -/
theorem hasFamily_of_regular (h : Splits X) {Λ : Type} [LinearOrder Λ] [WellFoundedLT Λ]
    (hω : ℵ₀ < #Λ) (hI : ∀ i : Λ, #(Iio i) < #Λ)
    (hbd : ∀ S : Set Λ, #S < #Λ → ∃ b, ∀ s ∈ S, s < b) (d : Λ → X) (hd : DenseRange d)
    (IH : ∀ A : Set X, #A < #Λ → HasFamily (closure A)) : HasFamily (univ : Set X) := by
  classical
  have hΛ : Nonempty Λ := mk_ne_zero_iff.1 (aleph0_pos.trans hω).ne'
  have hbdω (a : ℕ → Λ) : ∃ b, ∀ n, a n < b := by
    obtain ⟨b, hb⟩ := hbd (range a)
      ((le_aleph0_iff_set_countable.2 (countable_range a)).trans_lt hω)
    exact ⟨b, fun n ↦ hb _ (mem_range_self n)⟩
  choose sep hsepc hsep using h.exists_separating
  have hbad (N : Set (X ⊕ C(X, ℝ))) : ∃ x y : X, (Closed op N ∧ ¬ Good N) →
      x ≠ y ∧ y ∉ pts N ∧ x ∈ closure (pts N) ∧ y ∈ closure (pts N) ∧
        ∀ g ∈ fns N, g x = g y := by
    by_cases hN : Closed op N ∧ ¬ Good N
    · obtain ⟨x, y, hxy⟩ := exists_bad_pair hN.1 hN.2
      exact ⟨x, y, fun _ ↦ hxy⟩
    · exact ⟨d hΛ.some, d hΛ.some, fun h' ↦ absurd h' hN⟩
  choose bx bY hbxy using hbad
  obtain ⟨N, hN⟩ := exists_rec_iUnion fun (i : Λ) (M : Set (X ⊕ C(X, ℝ))) ↦
    hull op (M ∪ (Sum.inr '' sep (pts M) ∪ {Sum.inl (d i), Sum.inl (bx M), Sum.inl (bY M)}))
  let M : Λ → Set (X ⊕ C(X, ℝ)) := fun i ↦ ⋃ j ∈ Iio i, N j
  have hsub (i) : M i ∪ (Sum.inr '' sep (pts (M i)) ∪
      {Sum.inl (d i), Sum.inl (bx (M i)), Sum.inl (bY (M i))}) ⊆ N i := by
    rw [hN i]
    exact subset_hull _
  have hNcl (i) : Closed op (N i) := by
    rw [hN i]
    exact closed_hull _
  have hNM {i j : Λ} (hij : i < j) : N i ⊆ M j := fun s hs ↦ mem_iUnion₂.2 ⟨i, hij, hs⟩
  have hMN (i) : M i ⊆ N i := subset_union_left.trans (hsub i)
  have hmono : Monotone N := fun i j hij ↦ by
    rcases hij.eq_or_lt with rfl | hij
    · exact Subset.rfl
    · exact (hNM hij).trans (hMN j)
  have hMcl (i : Λ) (hi : ∃ j, j < i) : Closed op (M i) := by
    have : Nonempty (Iio i) := let ⟨j, hj⟩ := hi; ⟨⟨j, hj⟩⟩
    have h1 : M i = ⋃ j : Iio i, N j := biUnion_eq_iUnion _ _
    rw [h1]
    exact closed_iUnion (fun j ↦ hNcl j)
      (hmono.comp (Subtype.mono_coe _)).directed_le
  have hptle (A : Set (X ⊕ C(X, ℝ))) : #(pts A) ≤ #A :=
    mk_le_of_injective (f := fun x : pts A ↦ (⟨Sum.inl x.val, x.property⟩ : A)) fun x y hxy ↦
      Subtype.ext (Sum.inl_injective (congrArg Subtype.val hxy))
  have hsizeM (i : Λ) (hi : ∀ j < i, #(N j) ≤ max ℵ₀ #(Iio j)) : #(M i) ≤ max ℵ₀ #(Iio i) := by
    have h1 : M i = ⋃ j : Iio i, N j := biUnion_eq_iUnion _ _
    rw [h1]
    refine (mk_iUnion_le _).trans (mul_le_of_le (le_max_left _ _) (le_max_right _ _)
      (ciSup_le' fun j ↦ (hi j j.property).trans (max_le_max le_rfl ?_)))
    exact mk_le_mk_of_subset (Iio_subset_Iio (le_of_lt j.property))
  have hsize (i : Λ) : #(N i) ≤ max ℵ₀ #(Iio i) := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      have hM := hsizeM i ih
      have hω' : ℵ₀ ≤ max ℵ₀ #(Iio i) := le_max_left _ _
      rw [hN i]
      refine (mk_hull_le countable_op _).trans (max_le ?_ hω')
      refine (mk_union_le _ _).trans (add_le_of_le hω' hM ((mk_union_le _ _).trans
        (add_le_of_le hω' (mk_image_le.trans ((hsepc _).trans (max_le ((hptle _).trans hM) hω')))
          (((toFinite _).lt_aleph0.le).trans hω'))))
  have hsizelt (i : Λ) : #(M i) < #Λ :=
    (hsizeM i fun j _ ↦ hsize j).trans_lt (max_lt hω (hI i))
  have hdense (x : X) : x ∈ closure (⋃ i, pts (N i)) := by
    refine closure_mono ?_ (hd x)
    rintro _ ⟨i, rfl⟩
    exact mem_iUnion.2 ⟨i, hsub i (Or.inr (Or.inr (by simp)))⟩
  have hseq (x : X) : ∃ i, ∀ j ≥ i, x ∈ closure (pts (M j)) := by
    obtain ⟨a, ha, hax⟩ := h.exists_seq (hdense x)
    choose b hb using fun n ↦ mem_iUnion.1 (ha n)
    obtain ⟨i, hi⟩ := hbdω b
    exact ⟨i, fun j hj ↦ mem_closure_of_tendsto hax (Eventually.of_forall fun n ↦
      hNM ((hi n).trans_le hj) (hb n))⟩
  have hsepN (x y : X) (hxy : ∀ i, ∀ g ∈ fns (N i), g x = g y) : x = y := by
    obtain ⟨i, hi⟩ := hseq x
    obtain ⟨j, hj⟩ := hseq y
    refine hsep _ x (hi _ (le_max_left i j)) y (hj _ (le_max_right i j)) fun g hg ↦ ?_
    exact hxy (max i j) g (hsub _ (Or.inr (Or.inl (mem_image_of_mem _ hg))))
  let B : Set Λ := {i | Closed op (M i) ∧ ¬ Good (M i)}
  have hBx (j i : B) (hji : j < i) : bx (M j) ∈ pts (M i) :=
    hNM (show j.val < i.val from hji) (hsub _ (Or.inr (Or.inr (by simp))))
  have hBy (j i : B) (hji : j < i) : bY (M j) ∈ pts (M i) :=
    hNM (show j.val < i.val from hji) (hsub _ (Or.inr (Or.inr (by simp))))
  obtain ⟨A, hA⟩ := exists_split_pairs (fun i : B ↦ bx (M i)) (fun i : B ↦ bY (M i))
    (fun i ↦ (hbxy _ i.property).1)
    (fun j i hji heq ↦ (hbxy _ i.property).2.1 (heq ▸ hBx j i hji))
    (fun j i hji heq ↦ (hbxy _ i.property).2.1 (heq ▸ hBy j i hji))
  obtain ⟨Γ, f, hf, hfc, hfs⟩ := h A
  have hfB (i : B) : ∃ γ, f γ (bx (M i)) ≠ f γ (bY (M i)) := by
    by_cases hx : bx (M i) ∈ A
    · exact hfs _ hx _ ((hA i).1 hx)
    · have hy : bY (M i) ∈ A := by
        by_contra hy
        exact hx ((hA i).2 hy)
      obtain ⟨γ, hγ⟩ := hfs _ hy _ hx
      exact ⟨γ, hγ.symm⟩
  choose ι hι using fun γ ↦ exists_index hmono hbdω hsepN (hf γ)
  let E : Set Λ := {i | (∃ j, j < i) ∧ ∀ a ∈ pts (M i), ∀ γ, f γ a ≠ 0 → ι γ < i}
  have hEgood (e) (he : e ∈ E) : IsModel (M e) := by
    refine ⟨hMcl e he.1, ?_⟩
    by_contra hbad
    have heB : e ∈ B := ⟨hMcl e he.1, hbad⟩
    obtain ⟨-, -, hx, hy, hg⟩ := hbxy _ heB
    obtain ⟨γ, hγ⟩ := hfB ⟨e, heB⟩
    by_cases h0 : ∀ a ∈ pts (M e), f γ a = 0
    · have h1 : closure (pts (M e)) ⊆ {z | f γ z = 0} :=
        closure_minimal h0 (isClosed_eq (hf γ) continuous_const)
      exact hγ ((h1 hx).trans (h1 hy).symm)
    · push Not at h0
      obtain ⟨a, ha, h0⟩ := h0
      obtain ⟨g, hg', hne⟩ := hι γ _ _ hγ
      exact hne (hg g (hNM (he.2 a ha γ h0) hg'))
  have hstep (j : Λ) : ∃ u, j < u ∧ ∀ a ∈ pts (N j), ∀ γ, f γ a ≠ 0 → ι γ < u := by
    obtain ⟨b, hb⟩ := hbd (insert j (⋃ a : pts (N j), ι '' {γ | f γ a ≠ 0})) (by
      have hj : max ℵ₀ #(Iio j) < #Λ := max_lt hω (hI j)
      refine (mk_insert_le).trans_lt (add_lt_of_lt hω.le ?_ (one_lt_aleph0.trans hω))
      refine lt_of_le_of_lt ((mk_iUnion_le _).trans (mul_le_of_le (le_max_left _ _)
        ((hptle _).trans (hsize j)) (ciSup_le' fun a ↦ ?_))) hj
      exact (le_aleph0_iff_set_countable.2 ((hfc a).image ι)).trans (le_max_left _ _))
    exact ⟨b, hb j (mem_insert _ _), fun a ha γ hγ ↦
      hb _ (mem_insert_of_mem _ (mem_iUnion.2 ⟨⟨a, ha⟩, γ, hγ, rfl⟩))⟩
  choose u hju hu using hstep
  have hunb (i : Λ) : ∃ e ∈ E, i < e := by
    let a : ℕ → Λ := fun n ↦ u^[n] i
    have ha (n) : a (n + 1) = u (a n) := iterate_succ_apply' u n i
    have hne : {e | ∀ n, a n < e}.Nonempty := hbdω a
    let e := wellFounded_lt.min _ hne
    have he : ∀ n, a n < e := wellFounded_lt.min_mem _ hne
    refine ⟨e, ⟨⟨i, he 0⟩, fun x hx γ hγ ↦ ?_⟩, he 0⟩
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 hx
    have hj' : ¬ ∀ n, a n < j := fun h' ↦ wellFounded_lt.not_lt_min {e | ∀ n, a n < e} h' hj
    push Not at hj'
    obtain ⟨n, hn⟩ := hj'
    refine (hu (a n) x (hmono hn hxj) γ hγ).trans ?_
    rw [← ha]
    exact he (n + 1)
  have hclosed (e : Λ) (h1 : ∃ e' ∈ E, e' ≤ e) (h2 : ∀ k < e, ∃ e' ∈ E, k < e' ∧ e' ≤ e) :
      e ∈ E := by
    obtain ⟨e', he', hle⟩ := h1
    obtain ⟨j, hj⟩ := he'.1
    refine ⟨⟨j, hj.trans_le hle⟩, fun x hx γ hγ ↦ ?_⟩
    obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.1 hx
    obtain ⟨e'', he'', hke, hle'⟩ := h2 k hk
    exact (he''.2 x (hNM hke hxk) γ hγ).trans_le hle'
  obtain ⟨C, ⟨e, -, hZ⟩, hR⟩ := nonempty_chain_of_club E hEgood hunb hclosed hdense hsepN
  refine C.hasFamily (fun A x hx ↦ h.exists_seq hx) ?_ fun i ↦ ?_
  · rw [hZ]
    exact IH _ ((hptle _).trans_lt (hsizelt e))
  · obtain ⟨e', -, hR'⟩ := hR i
    rw [hR']
    exact IH _ ((hptle _).trans_lt (hsizelt e'))

end TopologyByExample.OpenProblems.Resolved.CorsonGluing

end
