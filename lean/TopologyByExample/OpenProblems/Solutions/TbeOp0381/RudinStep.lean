/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0381.RudinStepBasic
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# A screenable normal space that is not collectionwise normal

Let `X` be a normal `T₁` screenable space with an increasing open cover `(W n)` such that every
sequence of open sets `G n ⊇ X \ W n` has a common point (as for the sets `X \ W n` of a Dowker
space). Rudin's space `RudinSpace I X W` built over `X` is then normal, `T₁` and screenable; we
show here that it is not collectionwise normal when the index type `I` is large enough, namely
when every map `I → X` has an uncountable fibre, which holds for `I = Set (X × ℕ)`.

Suppose the copies `{i} × X` had pairwise disjoint open neighbourhoods `O i`. The hypothesis on
`W` gives, for each `i`, a point `x i` that lies in neighbourhoods of points outside any given
`W n`; uncountably many `i` share the same point `x`. Since a basic neighbourhood of a point
outside `W M` only constrains indices beyond `M`, two such `i ≠ j` give basic sets inside `O i`
and `O j` whose index constraints are disjoint and whose coordinate constraints are compatible
(by a counting argument on finite sets), and these two sets share an isolated point.

## Main results

* `TopologyByExample.ScreenableDowker.exists_ne_agree`: among uncountably many finite sets `F i` of
  coordinates with assignments `p i`, two distinct `i ≠ j` have `p i = p j` on `F i ∩ F j`.
* `TopologyByExample.ScreenableDowker.RudinSpace.not_isCollectionwiseNormal`.
* `TopologyByExample.ScreenableDowker.exists_screenable_normal_not_cwn_of_dowker`: the existence of
  a normal `T₁` screenable space that is not collectionwise normal, from a space `X` as above.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set
open scoped Cardinal

namespace TopologyByExample.ScreenableDowker

/-! ## Counting -/

/-- An uncountable set mapped into a countable type has an uncountable fibre. -/
theorem exists_not_countable_inter_fiber {ι β : Type*} [Countable β] {s : Set ι}
    (hs : ¬ s.Countable) (f : ι → β) : ∃ b, ¬ (s ∩ f ⁻¹' {b}).Countable := by
  by_contra h
  simp only [not_exists, not_not] at h
  refine hs ((countable_iUnion h).mono ?_)
  intro i hi
  exact mem_iUnion.2 ⟨f i, hi, rfl⟩

/-- Every map from `Set (X × ℕ)` to `X` has an uncountable fibre. -/
theorem exists_not_countable_fiber {X : Type*} (f : Set (X × ℕ) → X) :
    ∃ x, ¬ {i | f i = x}.Countable := by
  by_contra h
  simp only [not_exists, not_not] at h
  choose e he using fun x ↦ Set.countable_iff_exists_injective.1 (h x)
  refine Function.cantor_injective (fun i ↦ (f i, e (f i) ⟨i, rfl⟩)) ?_
  intro i i' hii
  have key : ∀ x y (hx : f i = x) (hy : f i' = y), x = y →
      e x ⟨i, hx⟩ = e y ⟨i', hy⟩ → i = i' := by
    rintro x y hx hy rfl hxy
    exact congrArg Subtype.val (he x hxy)
  exact key _ _ rfl rfl (Prod.ext_iff.1 hii).1 (Prod.ext_iff.1 hii).2

/-- If every point lies in only countably many of the sets `F i` (`i ∈ J`) and `J` is
uncountable, two distinct members of the family are disjoint. -/
theorem exists_ne_disjoint {ι κ : Type*} (F : ι → Finset κ) {J : Set ι} (hJ : ¬ J.Countable)
    (h : ∀ c, {i | i ∈ J ∧ c ∈ F i}.Countable) :
    ∃ i ∈ J, ∃ j ∈ J, i ≠ j ∧ ∀ c ∈ F i, c ∉ F j := by
  have hne : J.Nonempty := by
    by_contra hne
    rw [not_nonempty_iff_eq_empty] at hne
    exact hJ (hne ▸ countable_empty)
  obtain ⟨i₀, hi₀⟩ := hne
  have hT : (⋃ c ∈ (F i₀ : Set κ), {i | i ∈ J ∧ c ∈ F i}).Countable :=
    (F i₀).countable_toSet.biUnion fun c _ ↦ h c
  have hns : ¬ (J ⊆ (⋃ c ∈ (F i₀ : Set κ), {i | i ∈ J ∧ c ∈ F i}) ∪ {i₀}) := fun hsub ↦
    hJ ((hT.union (countable_singleton i₀)).mono hsub)
  obtain ⟨j, hj, hjn⟩ := not_subset.1 hns
  refine ⟨i₀, hi₀, j, hj, fun h ↦ hjn (Or.inr h.symm), fun c hc hcj ↦ hjn (Or.inl ?_)⟩
  exact mem_biUnion (Finset.mem_coe.2 hc) ⟨hj, hcj⟩

/-- The compatibility lemma for families of sets of bounded size. -/
theorem exists_ne_agree_of_card_le {ι κ : Type*} (p : ι → κ → Bool) (n : ℕ) :
    ∀ (F : ι → Finset κ) (J : Set ι), ¬ J.Countable → (∀ i ∈ J, (F i).card ≤ n) →
      ∃ i ∈ J, ∃ j ∈ J, i ≠ j ∧ ∀ c ∈ F i, c ∈ F j → p i c = p j c := by
  classical
  induction n with
  | zero =>
    intro F J hJ hF
    obtain ⟨i, hi, j, hj, hij, hd⟩ := exists_ne_disjoint F hJ fun c ↦ by
      refine countable_empty.mono ?_
      rintro i ⟨hi, hc⟩
      have h0 := hF i hi
      rw [Nat.le_zero, Finset.card_eq_zero] at h0
      simp [h0] at hc
    exact ⟨i, hi, j, hj, hij, fun c hc hcj ↦ absurd hcj (hd c hc)⟩
  | succ n ih =>
    intro F J hJ hF
    by_cases h : ∃ c, ¬ {i | i ∈ J ∧ c ∈ F i}.Countable
    · obtain ⟨c, hc⟩ := h
      obtain ⟨b, hb⟩ := exists_not_countable_inter_fiber hc (fun i ↦ p i c)
      obtain ⟨i, hi, j, hj, hij, hag⟩ := ih (fun i ↦ (F i).erase c) _ hb fun i hi ↦ by
        have h1 := hF i hi.1.1
        rw [Finset.card_erase_of_mem hi.1.2]
        omega
      refine ⟨i, hi.1.1, j, hj.1.1, hij, fun c' hc' hc'j ↦ ?_⟩
      by_cases hcc : c' = c
      · subst hcc
        exact (hi.2 : p i c' = b).trans (hj.2 : p j c' = b).symm
      · exact hag c' (Finset.mem_erase.2 ⟨hcc, hc'⟩) (Finset.mem_erase.2 ⟨hcc, hc'j⟩)
    · simp only [not_exists, not_not] at h
      obtain ⟨i, hi, j, hj, hij, hd⟩ := exists_ne_disjoint F hJ h
      exact ⟨i, hi, j, hj, hij, fun c hc hcj ↦ absurd hcj (hd c hc)⟩

/-- **Compatibility lemma.** Given finite sets `F i` and assignments `p i` for `i` in an
uncountable set `J`, there are distinct `i, j ∈ J` such that `p i` and `p j` agree on
`F i ∩ F j`. -/
theorem exists_ne_agree {ι κ : Type*} (F : ι → Finset κ) (p : ι → κ → Bool) {J : Set ι}
    (hJ : ¬ J.Countable) :
    ∃ i ∈ J, ∃ j ∈ J, i ≠ j ∧ ∀ c ∈ F i, c ∈ F j → p i c = p j c := by
  obtain ⟨n, hn⟩ := exists_not_countable_inter_fiber hJ (fun i ↦ (F i).card)
  obtain ⟨i, hi, j, hj, hij, h⟩ :=
    exists_ne_agree_of_card_le p n F _ hn fun i hi ↦ le_of_eq (hi.2 : (F i).card = n)
  exact ⟨i, hi.1, j, hj.1, hij, h⟩

namespace RudinSpace

variable {I X : Type} [TopologicalSpace X] {W : ℕ → Set X}

/-- Rudin's space is not collectionwise normal when `W` is increasing, every sequence of open
sets `G n ⊇ X \ W n` has a common point, and every map `I → X` has an uncountable fibre. -/
theorem not_isCollectionwiseNormal (hWm : Monotone W)
    (hD : ∀ G : ℕ → Set X, (∀ n, IsOpen (G n)) → (∀ n, (W n)ᶜ ⊆ G n) → (⋂ n, G n).Nonempty)
    (hI : ∀ f : I → X, ∃ x, ¬ {i | f i = x}.Countable) :
    ¬ OpenProblems.IsCollectionwiseNormal (RudinSpace I X W) := by
  classical
  intro hcwn
  obtain ⟨O, hO, hdisj⟩ := hcwn I (copy W) isClosed_copy isDiscreteFamily_copy
  have hex : ∀ i z, ∃ (U : Set X) (Φ : Finset (I × X → Bool)) (N : Finset ℕ) (k : ℕ),
      Adm W U N ∧ z ∈ U ∧ box W i U Φ N k ⊆ O i := fun i z ↦
    exists_box_of_isOpen (hO i).1 ((hO i).2 ⟨z, rfl⟩)
  choose U Φ N k hU hzU hUO using hex
  have hG : ∀ i, (⋂ n, ⋃ z ∈ (W n)ᶜ, U i z).Nonempty := fun i ↦
    hD _ (fun n ↦ isOpen_biUnion fun z _ ↦ (hU i z).1)
      (fun n z hz ↦ mem_biUnion hz (hzU i z))
  choose xs hxs using hG
  obtain ⟨x, hx⟩ := hI xs
  have hz : ∀ i n, ∃ z, z ∉ W n ∧ xs i ∈ U i z := fun i n ↦ by
    have h := mem_iInter.1 (hxs i) n
    simpa only [mem_iUnion, mem_compl_iff, exists_prop] using h
  choose zf hzf using hz
  obtain ⟨M, hM⟩ := exists_not_countable_inter_fiber hx (fun i ↦ (N i x).sup id + 1)
  obtain ⟨i, hi, j, hj, hij, hag⟩ :=
    exists_ne_agree (fun i ↦ Φ i x ∪ Φ i (zf i M)) (fun i c ↦ c (i, x)) hM
  have hxj : xs j = x := hj.1
  have hMi : (N i x).sup id + 1 = M := hi.2
  have hdisjN : ∀ n ∈ N j (zf j M), n ∉ N i x := by
    intro n hn hn'
    have h1 : zf j M ∈ W n := (hU j (zf j M)).2 n hn (hzU j (zf j M))
    have h2 : n ≤ (N i x).sup id := Finset.le_sup (f := id) hn'
    exact (hzf j M).1 (hWm (by omega) h1)
  let w : RudinSpace I X W := iso x (fun c ↦ if c ∈ Φ i x then c (i, x) else c (j, x))
    (fun n ↦ if n ∈ N i x then i else j) (max (k i x) (k j (zf j M)))
  have hwi : w ∈ O i := hUO i x (by
    simp only [w, mem_box_iso]
    exact ⟨hzU i x, fun c hc ↦ by simp [hc], fun n hn ↦ by simp [hn], le_max_left _ _⟩)
  have hwj : w ∈ O j := hUO j (zf j M) (by
    simp only [w, mem_box_iso]
    refine ⟨hxj ▸ (hzf j M).2, fun c hc ↦ ?_, fun n hn ↦ by simp [hdisjN n hn],
      le_max_right _ _⟩
    by_cases hci : c ∈ Φ i x
    · simp only [hci, ite_true]
      exact hag c (Finset.mem_union_left _ hci) (Finset.mem_union_right _ hc)
    · simp [hci])
  exact disjoint_left.1 (hdisj hij) hwi hwj

end RudinSpace

/-- From a normal `T₁` screenable space `X` with an increasing open cover `(W n)` such that
every sequence of open sets `G n ⊇ X \ W n` has a common point, Rudin's construction gives a
normal `T₁` screenable space that is not collectionwise normal. -/
theorem exists_screenable_normal_not_cwn_of_dowker {X : Type} [TopologicalSpace X]
    [NormalSpace X] [T1Space X] (hscr : OpenProblems.IsScreenable X) (W : ℕ → Set X)
    (hWo : ∀ n, IsOpen (W n)) (hWm : Monotone W) (hWu : ⋃ n, W n = univ)
    (hD : ∀ G : ℕ → Set X, (∀ n, IsOpen (G n)) → (∀ n, (W n)ᶜ ⊆ G n) → (⋂ n, G n).Nonempty) :
    ∃ (Z : Type) (_ : TopologicalSpace Z), NormalSpace Z ∧ T1Space Z ∧
      OpenProblems.IsScreenable Z ∧ ¬ OpenProblems.IsCollectionwiseNormal Z := by
  have : Nonempty X := by
    obtain ⟨x, -⟩ := hD (fun _ ↦ univ) (fun _ ↦ isOpen_univ) (fun _ ↦ subset_univ _)
    exact ⟨x⟩
  exact ⟨RudinSpace (Set (X × ℕ)) X W, inferInstance, inferInstance, inferInstance,
    RudinSpace.isScreenable hscr hWo hWu,
    RudinSpace.not_isCollectionwiseNormal hWm hD exists_not_countable_fiber⟩

end TopologyByExample.ScreenableDowker
