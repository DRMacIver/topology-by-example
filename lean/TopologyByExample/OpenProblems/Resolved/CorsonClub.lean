/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CorsonGluing

/-!
# Chains of models: the regular case

Let `X` be a compact Hausdorff space which splits over the Corson compacta, with a dense set indexed
by a well-order `Λ` of uncountable regular type. We build a continuous increasing chain of closed
sets indexed by `Λ`, and add at each step a pair of points which is not separated, if there is one.
All these pairs are split by one set, because each pair contains a point which does not occur in an
earlier pair. A map which splits this set shows that the sets in the chain are models at all
closure points of a function on `Λ`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.CorsonGluing

open Models CorsonSplitting ClosingOff

/-- Transfinite recursion for increasing sequences of sets. -/
theorem exists_rec_iUnion {I V : Type} [LinearOrder I] [WellFoundedLT I] (F : I → Set V → Set V) :
    ∃ N : I → Set V, ∀ i, N i = F i (⋃ j ∈ Iio i, N j) := by
  let N : I → Set V := WellFounded.fix (r := ((· < ·) : I → I → Prop)) wellFounded_lt
    fun i N ↦ F i (⋃ j : Iio i, N j.val j.property)
  refine ⟨N, fun i ↦ ?_⟩
  change WellFounded.fix _ _ i = _
  rw [WellFounded.fix_eq, biUnion_eq_iUnion]

/-- If each pair `x i`, `y i` has a point `y i` which does not occur in an earlier pair, then one
set splits all pairs. -/
theorem exists_split_pairs {I V : Type} [LinearOrder I] [WellFoundedLT I] (x y : I → V)
    (h1 : ∀ i, x i ≠ y i) (h2 : ∀ j i, j < i → y i ≠ x j) (h3 : ∀ j i, j < i → y i ≠ y j) :
    ∃ A : Set V, ∀ i, x i ∈ A ↔ y i ∉ A := by
  obtain ⟨N, hN⟩ := exists_rec_iUnion fun i (M : Set V) ↦ {v | v = y i ∧ x i ∉ M}
  have hmem (i : I) (v : V) : v ∈ N i ↔ v = y i ∧ x i ∉ ⋃ j ∈ Iio i, N j := by
    rw [hN i]
    rfl
  refine ⟨⋃ i, N i, fun i ↦ ?_⟩
  have hx : x i ∈ ⋃ i, N i ↔ x i ∈ ⋃ j ∈ Iio i, N j := by
    refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨k, hk⟩ := mem_iUnion.1 h
      have hk' := ((hmem k _).1 hk).1
      rcases lt_trichotomy k i with h' | rfl | h'
      · exact mem_iUnion₂.2 ⟨k, h', hk⟩
      · exact absurd hk' (h1 k)
      · exact absurd hk'.symm (h2 i k h')
    · obtain ⟨k, -, hk⟩ := mem_iUnion₂.1 h
      exact mem_iUnion.2 ⟨k, hk⟩
  have hy : y i ∈ ⋃ i, N i ↔ x i ∉ ⋃ j ∈ Iio i, N j := by
    refine ⟨fun h ↦ ?_, fun h ↦ mem_iUnion.2 ⟨i, (hmem i _).2 ⟨rfl, h⟩⟩⟩
    obtain ⟨k, hk⟩ := mem_iUnion.1 h
    have hk' := (hmem k _).1 hk
    rcases lt_trichotomy k i with h' | rfl | h'
    · exact absurd hk'.1 (h3 k i h')
    · exact hk'.2
    · exact absurd hk'.1.symm (h3 i k h')
  rw [hx, hy, not_not]

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- A closed set which is not a model has a pair of points in the closure of its points which is
not separated by its functions, and one of these points is not in the set. -/
theorem exists_bad_pair {N : Set (X ⊕ C(X, ℝ))} (hN : Closed op N) (hb : ¬ Good N) :
    ∃ x y : X, x ≠ y ∧ y ∉ pts N ∧ x ∈ closure (pts N) ∧ y ∈ closure (pts N) ∧
      ∀ g ∈ fns N, g x = g y := by
  simp only [Good] at hb
  push Not at hb
  obtain ⟨x, hx, y, hy, hg, hxy⟩ := hb
  by_cases h : y ∈ pts N
  · refine ⟨y, x, hxy.symm, fun h' ↦ ?_, hy, hx, fun g hg' ↦ (hg g hg').symm⟩
    obtain ⟨g, hg', hne⟩ := exists_fn_ne hN h' h hxy
    exact hne (hg g hg')
  · exact ⟨x, y, hxy, h, hx, hy, hg⟩

omit [T2Space X] in
/-- A continuous function depends on the functions of one member of an increasing sequence of
closed sets, if countable sets of indices are bounded. -/
theorem exists_index {Λ : Type} [LinearOrder Λ] [Nonempty Λ] {N : Λ → Set (X ⊕ C(X, ℝ))}
    (hmono : Monotone N) (hbd : ∀ a : ℕ → Λ, ∃ b, ∀ n, a n < b)
    (hsep : ∀ x y : X, (∀ i, ∀ g ∈ fns (N i), g x = g y) → x = y) {f : X → ℝ}
    (hf : Continuous f) : ∃ i, ∀ x y, f x ≠ f y → ∃ g ∈ fns (N i), g x ≠ g y := by
  have h1 (n : ℕ) : ∃ i, ∀ x y, 1 / ((n : ℝ) + 1) ≤ |f x - f y| →
      ∃ g ∈ fns (N i), g x ≠ g y := by
    let K : Set (X × X) := {p | 1 / ((n : ℝ) + 1) ≤ |f p.1 - f p.2|}
    have hK : IsCompact K := (isClosed_le continuous_const
      ((hf.comp continuous_fst).sub (hf.comp continuous_snd)).abs).isCompact
    let U : Λ → Set (X × X) := fun i ↦ ⋃ g ∈ fns (N i), {p | g p.1 ≠ g p.2}
    have hU : Monotone U := fun i j hij ↦ biUnion_mono (fns_mono (hmono hij)) fun _ _ ↦ Subset.rfl
    obtain ⟨i, hi⟩ := hK.elim_directed_cover U
      (fun i ↦ isOpen_biUnion fun g _ ↦ isOpen_ne_fun (by fun_prop) (by fun_prop)) (by
        rintro ⟨x, y⟩ hxy
        by_contra hcon
        have hxy' : x = y := hsep x y fun i g hg ↦ by
          by_contra hne
          exact hcon (mem_iUnion.2 ⟨i, mem_iUnion₂.2 ⟨g, hg, hne⟩⟩)
        subst hxy'
        have h2 : 1 / ((n : ℝ) + 1) ≤ |f x - f x| := hxy
        rw [sub_self, abs_zero] at h2
        exact absurd h2 (not_le.2 (by positivity))) hU.directed_le
    refine ⟨i, fun x y hxy ↦ ?_⟩
    obtain ⟨g, hg, hne⟩ := mem_iUnion₂.1 (hi (show (x, y) ∈ K from hxy))
    exact ⟨g, hg, hne⟩
  choose a ha using h1
  obtain ⟨b, hb⟩ := hbd a
  refine ⟨b, fun x y hxy ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (abs_pos.2 (sub_ne_zero.2 hxy))
  obtain ⟨g, hg, hne⟩ := ha n x y hn.le
  exact ⟨g, fns_mono (hmono (hb n).le) hg, hne⟩

/-- An increasing chain with good closure points gives a chain of models. Here `M i` is the union of
all `N j`, `j < i`, and `E` is a closed unbounded set of indices `i` for which `M i` is a model. -/
theorem nonempty_chain_of_club {Λ : Type} [LinearOrder Λ] [WellFoundedLT Λ] [Nonempty Λ]
    {N : Λ → Set (X ⊕ C(X, ℝ))} (E : Set Λ)
    (hmodel : ∀ e ∈ E, IsModel (⋃ j ∈ Iio e, N j)) (hunb : ∀ i, ∃ e ∈ E, i < e)
    (hclosed : ∀ e, (∃ e' ∈ E, e' ≤ e) → (∀ k < e, ∃ e' ∈ E, k < e' ∧ e' ≤ e) → e ∈ E)
    (hdense : ∀ x, x ∈ closure (⋃ i, pts (N i)))
    (hsep : ∀ x y : X, (∀ i, ∀ g ∈ fns (N i), g x = g y) → x = y) :
    ∃ C : Chain X, (∃ e ∈ E, C.Z = ⋃ j ∈ Iio e, N j) ∧
      ∀ i, ∃ e ∈ E, C.R i = ⋃ j ∈ Iio e, N j := by
  classical
  let M : Λ → Set (X ⊕ C(X, ℝ)) := fun e ↦ ⋃ j ∈ Iio e, N j
  have hM : Monotone M := fun i j hij ↦ biUnion_mono (Iio_subset_Iio hij) fun _ _ ↦ Subset.rfl
  have hNM {i j : Λ} (h : i < j) : N i ⊆ M j := fun s hs ↦ mem_iUnion₂.2 ⟨i, h, hs⟩
  have hne : E.Nonempty := by
    obtain ⟨e, he, -⟩ := hunb (Classical.arbitrary Λ)
    exact ⟨e, he⟩
  obtain ⟨m, hm, hmin⟩ : ∃ m ∈ E, ∀ e ∈ E, m ≤ e :=
    ⟨wellFounded_lt.min E hne, wellFounded_lt.min_mem E hne,
      fun e he ↦ not_lt.1 (wellFounded_lt.not_lt_min E he)⟩
  have hnx (i : Λ) : ∃ e ∈ E, i < e ∧ ∀ e' ∈ E, i < e' → e ≤ e' := by
    have h : {e | e ∈ E ∧ i < e}.Nonempty := by
      obtain ⟨e, he, hie⟩ := hunb i
      exact ⟨e, he, hie⟩
    exact ⟨wellFounded_lt.min _ h, (wellFounded_lt.min_mem _ h).1, (wellFounded_lt.min_mem _ h).2,
      fun e' he' hie' ↦ not_lt.1 (wellFounded_lt.not_lt_min {e | e ∈ E ∧ i < e} ⟨he', hie'⟩)⟩
  choose nx hnxE hnxlt hnxmin using hnx
  have hbig (i : Λ) : ∃ e : E, N i ⊆ M (nx e) := by
    obtain ⟨e, he, hie⟩ := hunb i
    exact ⟨⟨e, he⟩, hNM (hie.trans (hnxlt e))⟩
  refine ⟨{
    I := E
    Z := M m
    L := fun e ↦ M e
    R := fun e ↦ M (nx e)
    model_Z := hmodel m hm
    model_L := fun e ↦ hmodel e e.property
    model_R := fun e ↦ hmodel _ (hnxE e)
    Z_subset_L := fun e ↦ hM (hmin e e.property)
    L_subset_R := fun e ↦ hM (hnxlt e).le
    R_subset_L := fun {j i} hji ↦ hM (hnxmin j i i.property hji)
    mem_L := ?_
    dense := ?_
    separates := ?_ }, ⟨m, hm, rfl⟩, fun e ↦ ⟨nx e, hnxE e, rfl⟩⟩
  · rintro ⟨e, he⟩ s hs
    obtain ⟨j, hj, hsj⟩ := mem_iUnion₂.1 hs
    rcases lt_or_ge j m with hjm | hmj
    · exact Or.inl (hNM hjm hsj)
    right
    have hub : {i | ∀ k ∈ E, k ≤ j → k ≤ i}.Nonempty := ⟨j, fun k _ hk ↦ hk⟩
    let e' := wellFounded_lt.min _ hub
    have h1 : ∀ k ∈ E, k ≤ j → k ≤ e' := wellFounded_lt.min_mem _ hub
    have h2 : e' ≤ j := not_lt.1 (wellFounded_lt.not_lt_min
      {i | ∀ k ∈ E, k ≤ j → k ≤ i} fun k _ hk ↦ hk)
    have h3 : e' ∈ E := by
      refine hclosed e' ⟨m, hm, h1 m hm hmj⟩ fun k hk ↦ ?_
      by_contra hcon
      push Not at hcon
      refine wellFounded_lt.not_lt_min {i | ∀ k ∈ E, k ≤ j → k ≤ i} (x := k) ?_ hk
      intro l hl hlj
      by_contra hkl
      exact absurd (h1 l hl hlj) (not_le.2 (hcon l hl (not_le.1 hkl)))
    refine ⟨⟨e', h3⟩, show e' < e from h2.trans_lt hj, hNM ?_ hsj⟩
    by_contra h4
    exact absurd (h1 _ (hnxE e') (not_lt.1 h4)) (not_le.2 (hnxlt e'))
  · intro x
    refine closure_mono (Subset.trans (iUnion_subset fun i ↦ ?_) subset_union_right) (hdense x)
    obtain ⟨e, he⟩ := hbig i
    exact (pts_mono he).trans (subset_iUnion (fun e : E ↦ pts (M (nx e))) e)
  · intro x y _ h
    refine hsep x y fun i g hg ↦ ?_
    obtain ⟨e, he⟩ := hbig i
    exact h e g (fns_mono he hg)

end TopologyByExample.OpenProblems.Resolved.CorsonGluing

end
