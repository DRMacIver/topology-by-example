/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Run
import TopologyByExample.Forcing.Internal.Selector

/-!
# From locally induced to induced automorphisms

Let `N ⊆ N'` be transitive models of ZFC, let `N'` contain a Cohen real `x` over `N`, and let `Φ`
be an automorphism of the sets of natural numbers in `N'` modulo finite sets, which maps the sets in
`N` onto the sets in `N`.

* `exists_partialInj`: a relation with finite rows in `N` which induces `Φ` on the subsets of `a`
  can be replaced by a one-to-one partial function in `N`, defined at almost all points of `a`.
* `induces_of_dense`: if a one-to-one partial function in `N` induces `Φ` on densely many sets in
  `N`, then it induces `Φ` on all sets in `N`.
* `exists_global`: suppose that `Φ` is induced by one-to-one partial functions on a large family of
  sets, and that countably many names in `N` for partial functions, evaluated at `x`, contain
  modulo finite sets the image and the inverse image of `x` under each of these functions. Then one
  function in `N` induces `Φ` on all sets in `N`.

Nothing is assumed on the way in which `N'` arises, so the results apply to iterations with finite
and with countable supports.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.FilterMiller

/-! ### Partial functions -/

/-- The graph `H` is that of a one-to-one partial function. -/
@[expose] def PartialInj (H : Set (ℕ × ℕ)) : Prop :=
  ∀ p ∈ H, ∀ q ∈ H, p.1 = q.1 ↔ p.2 = q.2

/-- The image of a set under a relation. -/
@[expose] def img (H : Set (ℕ × ℕ)) (Δ : Set ℕ) : Set ℕ := addMap (fun l ↦ {j | (l, j) ∈ H}) Δ

/-- The domain of a relation. -/
@[expose] def domain (H : Set (ℕ × ℕ)) : Set ℕ := {l | ∃ j, (l, j) ∈ H}

/-- The relation `g` has finite rows and induces `Φ` on the subsets of `a` which are in `N`. -/
@[expose] def InducedOn (N : Set ZFSet.{u}) (Φ : Set ℕ → Set ℕ) (a : Set ℕ) (g : Set (ℕ × ℕ)) :
    Prop :=
  (∀ l, {j | (l, j) ∈ g}.Finite) ∧ ∀ Δ, FilterMiller.Real N Δ → Δ ⊆ a → img g Δ =* Φ Δ

variable {H H' : Set (ℕ × ℕ)} {Δ : Set ℕ}

theorem mem_img {j : ℕ} : j ∈ img H Δ ↔ ∃ l ∈ Δ, (l, j) ∈ H := by
  simp only [img, addMap, mem_iUnion, mem_ofPred_eq, exists_prop]

theorem img_mono {Δ' : Set ℕ} (h : Δ ⊆ Δ') : img H Δ ⊆ img H Δ' := fun _ hj ↦
  let ⟨l, hl, h'⟩ := mem_img.mp hj; mem_img.mpr ⟨l, h hl, h'⟩

theorem PartialInj.finite_rows (hH : PartialInj H) (l : ℕ) : {j | (l, j) ∈ H}.Finite :=
  Set.Subsingleton.finite fun _ h _ h' ↦ (hH _ h _ h').mp rfl

/-- An infinite part of a one-to-one partial function has members outside given finite sets. -/
theorem PartialInj.exists_notMem (hH : PartialInj H) {C : Set (ℕ × ℕ)} (hC : C ⊆ H)
    (hi : C.Infinite) {A B : Set ℕ} (hA : A.Finite) (hB : B.Finite) :
    ∃ p ∈ C, p.1 ∉ A ∧ p.2 ∉ B := by
  by_contra! hno
  have h1 : {p ∈ C | p.1 ∈ A}.Finite := Set.Finite.of_finite_image
    (hA.subset (by rintro _ ⟨p, hp, rfl⟩; exact hp.2)) fun p hp q hq h ↦
      Prod.ext h ((hH p (hC hp.1) q (hC hq.1)).mp h)
  have h2 : {p ∈ C | p.2 ∈ B}.Finite := Set.Finite.of_finite_image
    (hB.subset (by rintro _ ⟨p, hp, rfl⟩; exact hp.2)) fun p hp q hq h ↦
      Prod.ext ((hH p (hC hp.1) q (hC hq.1)).mpr h) h
  refine hi ((h1.union h2).subset fun p hp ↦ ?_)
  by_cases h : p.1 ∈ A
  exacts [.inl ⟨hp, h⟩, .inr ⟨hp, hno p hp h⟩]

theorem infinite_of_forall_exists_le {A : Set ℕ} (h : ∀ m, ∃ n ∈ A, m ≤ n) : A.Infinite :=
  Set.infinite_of_not_bddAbove fun ⟨b, hb⟩ ↦
    let ⟨n, hn, hm⟩ := h (b + 1); absurd (hb hn) (by omega)

/-! ### Cohen reals -/

/-- The finite sequence `s'` extends `s`. -/
@[expose] def Ext (s' s : ℕ × Finset ℕ) : Prop :=
  s.1 ≤ s'.1 ∧ ∀ i, i < s.1 → (i ∈ s'.2 ↔ i ∈ s.2)

theorem Ext.refl (s : ℕ × Finset ℕ) : Ext s s := ⟨le_rfl, fun _ _ ↦ Iff.rfl⟩

theorem Ext.trans {s s' s'' : ℕ × Finset ℕ} (h : Ext s'' s') (h' : Ext s' s) : Ext s'' s :=
  ⟨h'.1.trans h.1, fun i hi ↦ (h.2 i (hi.trans_le h'.1)).trans (h'.2 i hi)⟩

theorem Reads.ext {x : Set ℕ} {s s' : ℕ × Finset ℕ} (h : Reads x s) (h' : Reads x s')
    (hs : s.1 ≤ s'.1) : Ext s' s :=
  ⟨hs, fun i hi ↦ (h' i (hi.trans_le hs)).symm.trans (h i hi)⟩

/-- Each sequence has an extension with given values at two different new places. -/
theorem exists_ext (s : ℕ × Finset ℕ) {u v : ℕ} (hu : s.1 ≤ u) (hv : s.1 ≤ v) (h : u ≠ v) :
    ∃ s', Ext s' s ∧ u < s'.1 ∧ v < s'.1 ∧ u ∈ s'.2 ∧ v ∉ s'.2 := by
  refine ⟨(u + v + 1, insert u (s.2.filter (· < s.1))), ⟨by dsimp only; omega, fun i hi ↦ ?_⟩,
    by dsimp only; omega, by dsimp only; omega, Finset.mem_insert_self _ _, ?_⟩
  · rw [Finset.mem_insert, Finset.mem_filter]
    exact ⟨fun h ↦ h.elim (fun h ↦ by omega) (·.1), fun h ↦ .inr ⟨h, hi⟩⟩
  · rw [Finset.mem_insert, Finset.mem_filter]
    rintro (h' | ⟨-, h'⟩)
    exacts [h h'.symm, by omega]

section Models

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N'] {x : Set ℕ}

theorem Ext.definable {a b : (ℕ → ZFSet.{u}) → ℕ × Finset ℕ} (ha : Term N a) (hb : Term N b) :
    DefinablePred N (fun ρ ↦ Ext (a ρ) (b ρ)) := by
  have hv : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 0)) := .ofDef (.var 0)
  exact .and (Term.le hb.fst ha.fst) (all_coded (.imp (Term.lt hv hb.shift.fst)
    (.iff (Term.finMem hv ha.shift.snd) (Term.finMem hv hb.shift.snd))))

/-- A Cohen real decides each set of finite sequences in the model. -/
theorem CohenOver.decides (hx : CohenOver N x) {U : Set (ℕ × Finset ℕ)} (hU : Real N U) :
    ∃ s, Reads x s ∧ (s ∈ U ∨ ∀ s', Ext s' s → s' ∉ U) := by
  have hv : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × Finset ℕ) (ρ 0)) := .ofDef (.var 0)
  have hw : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × Finset ℕ) (ρ 1)) := .ofDef (.var 1)
  have hD : Real N {s | s ∈ U ∨ ∀ s', Ext s' s → s' ∉ U} :=
    STerm.real (.setOf (.or (Term.mem hv (.const hU)) (all_coded
      (.imp (Ext.definable hv hw) (.not (Term.mem hv (.const hU)))))))
  obtain ⟨s, hs, h⟩ := hx _ hD fun s ↦ by
    by_cases h : ∃ s', Ext s' s ∧ s' ∈ U
    · obtain ⟨s', h1, h2⟩ := h
      exact ⟨s', .inl h2, h1⟩
    · push Not at h
      exact ⟨s, .inr h, Ext.refl s⟩
  exact ⟨s, h, hs⟩

/-- A Cohen real separates some pair, if arbitrarily late pairs are given. -/
theorem CohenOver.separates (hx : CohenOver N x) {P : Set (ℕ × ℕ)} (hP : Real N P)
    (hne : ∀ p ∈ P, p.1 ≠ p.2) (h : ∀ n, ∃ p ∈ P, n ≤ p.1 ∧ n ≤ p.2) :
    ∃ p ∈ P, p.1 ∈ x ∧ p.2 ∉ x := by
  have hv : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
  have hw : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × Finset ℕ) (ρ 1)) := .ofDef (.var 1)
  have hD : Real N {s : ℕ × Finset ℕ | ∃ p : ℕ × ℕ, p ∈ P ∧ p.1 < s.1 ∧ p.2 < s.1 ∧
      p.1 ∈ s.2 ∧ p.2 ∉ s.2} :=
    STerm.real (.setOf (ex_coded (.and (Term.mem hv (.const hP)) (.and (Term.lt hv.fst hw.fst)
      (.and (Term.lt hv.snd hw.fst) (.and (Term.finMem hv.fst hw.snd)
        (.not (Term.finMem hv.snd hw.snd))))))))
  obtain ⟨s, ⟨p, hp, h1, h2, h3, h4⟩, hs⟩ := hx _ hD fun s ↦ by
    obtain ⟨p, hp, h1, h2⟩ := h s.1
    obtain ⟨s', h3, h4⟩ := exists_ext s h1 h2 (hne p hp)
    exact ⟨s', ⟨p, hp, h4⟩, h3⟩
  exact ⟨p, hp, (hs _ h1).mpr h3, fun h ↦ h4 ((hs _ h2).mp h)⟩

theorem real_img (hH : Real N H) (hΔ : Real N Δ) : Real N (img H Δ) := by
  have h : Real N {j : ℕ | ∃ l : ℕ, l ∈ Δ ∧ (l, j) ∈ H} := STerm.real (.setOf (ex_coded
    (.and (Term.mem (.ofDef (.var 0)) (.const hΔ))
      (Term.mem (.prodMk (.ofDef (.var 0)) (.ofDef (.var 1))) (.const hH)))))
  convert h using 1
  ext j
  exact mem_img

theorem real_domain (hH : Real N H) : Real N (domain H) :=
  STerm.real (.setOf (ex_coded
    (Term.mem (.prodMk (.ofDef (.var 1)) (.ofDef (.var 0))) (.const hH))))

theorem _root_.TopologyByExample.Forcing.FilterMiller.Real.inter {A B : Set ℕ} (hA : Real N A)
    (hB : Real N B) : Real N (A ∩ B) :=
  STerm.real (.inter (.const hA) (.const hB))

theorem _root_.TopologyByExample.Forcing.FilterMiller.Real.diff {A B : Set ℕ} (hA : Real N A)
    (hB : Real N B) : Real N (A \ B) :=
  STerm.real (.inter (.const hA) (STerm.const hB).compl)

variable {Φ : Set ℕ → Set ℕ}

theorem PartialAut.almost_subset {S : Set (Set ℕ)} (hΦ : PartialAut Φ S) {A B : Set ℕ}
    (hA : A ∈ S) (hB : B ∈ S) (h : A ⊆ B) : (Φ A \ Φ B).Finite := by
  have h1 := hΦ.inter A hA B hB
  rw [inter_eq_self_of_subset_left h] at h1
  exact (almostEq_iff.mp h1).1.subset fun n hn ↦ ⟨hn.1, fun h ↦ hn.2 h.2⟩

/-- **Relations and functions.** A relation with finite rows which induces an automorphism on the
subsets of `a` agrees, up to a finite set of points, with a one-to-one partial function. -/
theorem exists_partialInj (hN : N ⊆ N') (hx : CohenOver N x) (hxN : Real N' x)
    (hΦ : PartialAut Φ {A | Real N' A}) (hs : ∀ A, Real N A → ∃ B, Real N B ∧ Φ B =* A)
    {a : Set ℕ} (ha : Real N a) {g : ℕ → Set ℕ} (hg : Real N {p : ℕ × ℕ | p.2 ∈ g p.1})
    (hgf : ∀ l, (g l).Finite) (hi : ∀ Δ, Real N' Δ → Δ ⊆ a → addMap g Δ =* Φ Δ) :
    ∃ H, Real N H ∧ PartialInj H ∧ domain H ⊆ a ∧ (a \ domain H).Finite ∧
      ∀ Δ, Real N' Δ → Δ ⊆ a → img H Δ =* Φ Δ := by
  have v (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
  have w : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
  have hgd {l j : (ℕ → ZFSet.{u}) → ℕ} (hl : Term N l) (hj : Term N j) :
      DefinablePred N (fun ρ ↦ j ρ ∈ g (l ρ)) :=
    (Term.mem (.prodMk hl hj) (.const hg)).of_iff fun _ _ ↦ Iff.rfl
  have had {l : (ℕ → ZFSet.{u}) → ℕ} (hl : Term N l) : DefinablePred N (fun ρ ↦ l ρ ∈ a) :=
    Term.mem hl (.const ha)
  have mem_add {Δ : Set ℕ} {j : ℕ} : j ∈ addMap g Δ ↔ ∃ l ∈ Δ, j ∈ g l := by
    simp only [addMap, mem_iUnion, exists_prop]
  -- the values taken twice
  let J : Set ℕ := {j | ∃ l l' : ℕ, l ∈ a ∧ l' ∈ a ∧ l ≠ l' ∧ j ∈ g l ∧ j ∈ g l'}
  have hJ : J.Finite := by
    by_contra hJ
    have hxa : Real N' (x ∩ a) := hxN.inter (hN ha)
    have hxa' : Real N' (a \ x) := FilterMiller.Real.diff (hN ha) hxN
    have h1 : (Φ (x ∩ a) ∩ Φ (a \ x)).Finite := by
      have h2 := hΦ.inter _ hxa _ hxa'
      have h3 : x ∩ a ∩ (a \ x) = ∅ :=
        Set.eq_empty_of_forall_notMem fun n hn ↦ hn.2.2 hn.1.1
      rw [h3] at h2
      exact h2.symm.finite_of_finite ((hΦ.finite _ (h3 ▸ hxa.inter hxa')).mpr finite_empty)
    have h2 :=
      ((hi _ hxa inter_subset_right).inter (hi _ hxa' Set.sdiff_subset)).finite_of_finite h1
    refine infinite_of_forall_exists_le (fun m ↦ ?_) h2
    let P : Set (ℕ × ℕ) := {p | p.1 ∈ a ∧ p.2 ∈ a ∧ p.1 ≠ p.2 ∧ ∃ j, m ≤ j ∧ j ∈ g p.1 ∧ j ∈ g p.2}
    have hP : Real N P := STerm.real (.setOf (.and (had w.fst) (.and (had w.snd)
      (.and (.not (Term.eq w.fst w.snd)) (ex_coded (.and (Term.le (.const m) (v 0))
        (.and (hgd w.fst.shift (v 0)) (hgd w.snd.shift (v 0)))))))))
    obtain ⟨p, ⟨h3, h4, -, j, hj, h5, h6⟩, h7, h8⟩ := hx.separates hP (fun p hp ↦ hp.2.2.1)
      fun n ↦ by
        have hf : ((⋃ l ∈ Set.Iio n, g l) ∪ Set.Iio m).Finite :=
          ((Set.finite_Iio n).biUnion fun l _ ↦ hgf l).union (Set.finite_Iio m)
        obtain ⟨j, ⟨l, l', h1, h2, h3, h4, h5⟩, hj⟩ := (Set.Infinite.sdiff hJ hf).nonempty
        simp only [mem_union, mem_iUnion, mem_Iio, exists_prop, not_or, not_exists, not_and,
          not_lt] at hj
        exact ⟨(l, l'), ⟨h1, h2, h3, j, hj.2, h4, h5⟩,
          by_contra fun h ↦ hj.1 l (by simpa using h) h4,
          by_contra fun h ↦ hj.1 l' (by simpa using h) h5⟩
    exact ⟨j, ⟨mem_add.mpr ⟨_, ⟨h7, h3⟩, h5⟩, mem_add.mpr ⟨_, ⟨h4, h8⟩, h6⟩⟩, hj⟩
  -- the relation without these values
  let H₀ : Set (ℕ × ℕ) := {p | p.1 ∈ a ∧ p.2 ∈ g p.1 ∧ ∀ l, l ∈ a → p.2 ∈ g l → l = p.1}
  have hH₀ : Real N H₀ := STerm.real (.setOf (.and (had w.fst) (.and (hgd w.fst w.snd)
    (all_coded (.imp (had (v 0)) (.imp (hgd (v 0) w.snd.shift) (Term.eq (v 0) w.fst.shift)))))))
  have hH₀d {l j : (ℕ → ZFSet.{u}) → ℕ} (hl : Term N l) (hj : Term N j) :
      DefinablePred N (fun ρ ↦ (l ρ, j ρ) ∈ H₀) := Term.mem (.prodMk hl hj) (.const hH₀)
  have hH₀J {l j : ℕ} (hl : l ∈ a) (hj : j ∈ g l) (hJ : j ∉ J) : (l, j) ∈ H₀ :=
    ⟨hl, hj, fun l' h1 h2 ↦ by_contra fun h ↦ hJ ⟨l', l, h1, hl, h, h2, hj⟩⟩
  -- the points without values
  let D : Set ℕ := {l | l ∈ a ∧ ∀ j, (l, j) ∉ H₀}
  have hDr : Real N D := STerm.real (.setOf (.and (had (v 0))
    (all_coded (.not (hH₀d (v 1) (v 0))))))
  have hD : D.Finite := by
    refine (hΦ.finite _ (hN hDr)).mp ((hi _ (hN hDr) fun _ h ↦ h.1).symm.finite_of_finite
      (hJ.subset fun j hj ↦ ?_))
    obtain ⟨l, hl, h⟩ := mem_add.mp hj
    exact by_contra fun hJ ↦ hl.2 j (hH₀J hl.1 h hJ)
  -- the points with two values
  let L : Set ℕ := {l | ∃ j j', (l, j) ∈ H₀ ∧ (l, j') ∈ H₀ ∧ j ≠ j'}
  have hLa : L ⊆ a := fun l ⟨_, _, h, _⟩ ↦ h.1
  have hLr : Real N L := STerm.real (.setOf (ex_coded (ex_coded (.and (hH₀d (v 2) (v 1))
    (.and (hH₀d (v 2) (v 0)) (.not (Term.eq (v 1) (v 0))))))))
  have hL : L.Finite := by
    let y : Set ℕ := {j | ∃ l, l ∈ L ∧ (l, j) ∈ H₀ ∧ ∀ j', (l, j') ∈ H₀ → j ≤ j'}
    have hy : Real N y := STerm.real (.setOf (ex_coded (.and (Term.mem (v 0) (.const hLr))
      (.and (hH₀d (v 0) (v 1)) (all_coded (.imp (hH₀d (v 1) (v 0)) (Term.le (v 2) (v 0))))))))
    have hyL (l : ℕ) (hl : l ∈ L) : ∃ j ∈ y, (l, j) ∈ H₀ := by
      classical
      have hex : ∃ j, (l, j) ∈ H₀ := let ⟨j, _, h, _⟩ := hl; ⟨j, h⟩
      exact ⟨Nat.find hex, ⟨l, hl, Nat.find_spec hex, fun j' h ↦ Nat.find_min' hex h⟩,
        Nat.find_spec hex⟩
    obtain ⟨B, hB, hBy⟩ := hs y hy
    have hBL := hB.inter hLr
    have hyg : y ⊆ addMap g L := fun j ⟨l, hl, h, _⟩ ↦ mem_add.mpr ⟨l, hl, h.2.1⟩
    have h1 : Φ (B ∩ L) =* y := by
      have h2 := (hΦ.inter _ (hN hB) _ (hN hLr)).trans (hBy.inter (hi _ (hN hLr) hLa).symm)
      rwa [inter_eq_self_of_subset_left hyg] at h2
    have h2 := (hi _ (hN hBL) (inter_subset_right.trans hLa)).trans h1
    have h3 : (B ∩ L).Finite := by
      choose! e he using fun (l : ℕ) (hl : l ∈ B ∩ L) ↦
        (show ∃ j, (l, j) ∈ H₀ ∧ j ∉ y by
          obtain ⟨j, j', h3, h4, hne⟩ := hl.2
          have hun {k : ℕ} (hk : k ∈ y) (hk' : (l, k) ∈ H₀) : ∀ j', (l, j') ∈ H₀ → k ≤ j' := by
            obtain ⟨l', hl', h5, h6⟩ := hk
            obtain rfl : l' = l := (hk'.2.2 l' h5.1 h5.2.1)
            exact h6
          by_cases h5 : j ∈ y
          · exact ⟨j', h4, fun h6 ↦ hne (le_antisymm (hun h5 h3 _ h4) (hun h6 h4 _ h3))⟩
          · exact ⟨j, h3, h5⟩)
      refine Set.Finite.of_finite_image (f := e) ((almostEq_iff.mp h2).1.subset ?_)
        fun l hl l' hl' h ↦ ?_
      · rintro _ ⟨l, hl, rfl⟩
        exact ⟨mem_add.mpr ⟨l, hl, (he l hl).1.2.1⟩, (he l hl).2⟩
      · have h4 := (he l hl).1
        have h5 := (he l' hl').1
        rw [h] at h4
        exact h5.2.2 l h4.1 h4.2.1
    have h4 : y.Finite := h1.symm.finite_of_finite ((hΦ.finite _ (hN hBL)).mpr h3)
    choose! e he using hyL
    refine Set.Finite.of_finite_image (f := e) (h4.subset ?_) fun l hl l' hl' h ↦ ?_
    · rintro _ ⟨l, hl, rfl⟩
      exact (he l hl).1
    · have h5 := (he l hl).2
      have h6 := (he l' hl').2
      rw [h] at h5
      exact h6.2.2 l h5.1 h5.2.1
  refine ⟨{p | p ∈ H₀ ∧ p.1 ∉ L}, STerm.real (.setOf (.and (Term.mem w (.const hH₀))
    (.not (Term.mem w.fst (.const hLr))))), fun p hp q hq ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩,
    fun l ⟨_, h⟩ ↦ h.1.1, (hD.union hL).subset fun l hl ↦ ?_, fun Δ hΔ hΔa ↦ ?_⟩
  · exact by_contra fun hne ↦ hp.2 ⟨p.2, q.2, hp.1, h ▸ hq.1, hne⟩
  · exact hq.1.2.2 _ hp.1.1 (h ▸ hp.1.2.1)
  · by_cases h : l ∈ L
    · exact .inr h
    · exact .inl ⟨hl.1, fun j hj ↦ hl.2 ⟨j, hj, h⟩⟩
  · refine AlmostEq.trans ?_ (hi Δ hΔ hΔa)
    refine (hJ.union (hL.biUnion fun l _ ↦ hgf l)).subset fun j hj ↦ ?_
    rcases hj with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · obtain ⟨l, hl, h⟩ := mem_img.mp h1
      exact (h2 (mem_add.mpr ⟨l, hl, h.1.2.1⟩)).elim
    · obtain ⟨l, hl, h⟩ := mem_add.mp h1
      by_cases hj : j ∈ J
      · exact .inl hj
      · by_cases hlL : l ∈ L
        · exact .inr (mem_biUnion hlL h)
        · exact (h2 (mem_img.mpr ⟨l, hl, hH₀J (hΔa hl) h hj, hlL⟩)).elim

/-- Two one-to-one partial functions which induce the same automorphism have different values at
finitely many points only. -/
theorem finite_ne (hN : N ⊆ N') (hx : CohenOver N x) (hxN : Real N' x) (hH : Real N H)
    (hH' : Real N H') (hi : PartialInj H) (hi' : PartialInj H')
    (h : ∀ Δ, Real N' Δ → Δ ⊆ domain H → img H Δ =* Φ Δ)
    (h' : ∀ Δ, Real N' Δ → Δ ⊆ domain H' → img H' Δ =* Φ Δ) :
    {p ∈ H | p.1 ∈ domain H' ∧ p ∉ H'}.Finite := by
  by_contra hinf
  have v (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
  have w : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
  have hd := real_domain hH
  have hd' := real_domain hH'
  have hΔ : Real N' (x ∩ (domain H ∩ domain H')) := hxN.inter (hN (hd.inter hd'))
  have he := (h _ hΔ fun _ h ↦ h.2.1).trans (h' _ hΔ fun _ h ↦ h.2.2).symm
  refine infinite_of_forall_exists_le (fun m ↦ ?_) (almostEq_iff.mp he).1
  let P : Set (ℕ × ℕ) := {p | p.1 ∈ domain H' ∧ p.1 ≠ p.2 ∧ ∃ j, m ≤ j ∧ (p.1, j) ∈ H ∧
    ∀ l, (l, j) ∈ H' → l = p.2}
  have hP : Real N P := STerm.real (.setOf (.and (Term.mem w.fst (.const hd'))
    (.and (.not (Term.eq w.fst w.snd)) (ex_coded (.and (Term.le (.const m) (v 0))
      (.and (Term.mem (.prodMk w.fst.shift (v 0)) (.const hH)) (all_coded (.imp
        (Term.mem (.prodMk (v 0) (v 1)) (.const hH')) (Term.eq (v 0) w.snd.shift.shift)))))))))
  obtain ⟨p, ⟨h1, -, j, hj, h2, h3⟩, h4, h5⟩ := hx.separates hP (fun p hp ↦ hp.2.1) fun n ↦ by
    obtain ⟨⟨l, j⟩, ⟨h1, h2, h3⟩, h4, h5⟩ := hi.exists_notMem (sep_subset _ _) hinf
      (Set.finite_Iio n) (B := Set.Iio m ∪ ⋃ l ∈ Set.Iio n, {j | (l, j) ∈ H'})
      ((Set.finite_Iio m).union ((Set.finite_Iio n).biUnion fun l _ ↦ hi'.finite_rows l))
    simp only [mem_union, mem_iUnion, mem_Iio, exists_prop, not_or, not_exists, not_and,
      not_lt, mem_ofPred_eq] at h4 h5
    by_cases hr : ∃ l', (l', j) ∈ H'
    · obtain ⟨l', hl'⟩ := hr
      refine ⟨(l, l'), ⟨h2, fun he ↦ h3 ?_, j, h5.1, h1, fun k hk ↦ (hi' _ hk _ hl').mpr rfl⟩, h4,
        by_contra fun hlt ↦ h5.2 l' (by simpa using hlt) hl'⟩
      obtain rfl : l = l' := he
      exact hl'
    · exact ⟨(l, l + 1), ⟨h2, by simp, j, h5.1, h1, fun k hk ↦ (hr ⟨k, hk⟩).elim⟩, h4,
        h4.trans l.le_succ⟩
  refine ⟨j, ⟨mem_img.mpr ⟨p.1, ⟨h4, ⟨j, h2⟩, h1⟩, h2⟩, fun hj' ↦ ?_⟩, hj⟩
  obtain ⟨l, hl, hlj⟩ := mem_img.mp hj'
  exact h5 (h3 l hlj ▸ hl.1)

/-- **Gluing along a dense family.** If a one-to-one partial function `H` in `N` gives the image of
some infinite subset in `N` of each infinite set in `N`, then it induces the automorphism on all
sets in `N`. -/
theorem induces_of_dense (hΦ : PartialAut Φ {A | Real N A}) (hm : ∀ A, Real N A → Real N (Φ A))
    (hs : ∀ A, Real N A → ∃ B, Real N B ∧ Φ B =* A) (hH : Real N H) (hi : PartialInj H)
    (hd : ∀ c, Real N c → c.Infinite → ∃ d, Real N d ∧ d ⊆ c ∧ d.Infinite ∧ img H d =* Φ d)
    {c : Set ℕ} (hc : Real N c) : img H c =* Φ c := by
  have himg := real_img hH hc
  refine almostEq_iff.mpr ⟨by_contra fun hinf ↦ ?_, by_contra fun hinf ↦ ?_⟩
  · let c' : Set ℕ := {l | l ∈ c ∧ ∃ j, (l, j) ∈ H ∧ j ∉ Φ c}
    have hc' : Real N c' := STerm.real (.setOf (.and (Term.mem (.ofDef (.var 0)) (.const hc))
      (ex_coded (.and (Term.mem (.prodMk (.ofDef (.var 1)) (.ofDef (.var 0))) (.const hH))
        (.not (Term.mem (.ofDef (.var 0)) (.const (hm c hc))))))))
    have hci : c'.Infinite := fun hf ↦ hinf ((hf.biUnion fun l _ ↦ hi.finite_rows l).subset
      fun j ⟨h1, h2⟩ ↦ by
        obtain ⟨l, hl, h⟩ := mem_img.mp h1
        exact mem_biUnion (show l ∈ c' from ⟨hl, j, h, h2⟩) h)
    obtain ⟨d, hdr, hdc, hdi, h⟩ := hd c' hc' hci
    refine hdi ((hΦ.finite d hdr).mp ?_)
    refine ((almostEq_iff.mp h).2.union (hΦ.almost_subset hdr hc fun _ h ↦ (hdc h).1)).subset
      fun j hj ↦ ?_
    by_cases h1 : j ∈ img H d
    · refine .inr ⟨hj, ?_⟩
      obtain ⟨l, hl, h2⟩ := mem_img.mp h1
      obtain ⟨-, j', h3, h4⟩ := hdc hl
      obtain rfl : j = j' := (hi _ h2 _ h3).mp rfl
      exact h4
    · exact .inl ⟨hj, h1⟩
  · have hY := FilterMiller.Real.diff (hm c hc) himg
    obtain ⟨e, he, heY⟩ := hs _ hY
    have hec : Φ (e ∩ c) =* Φ c \ img H c := by
      have := (hΦ.inter e he c hc).trans (heY.inter (AlmostEq.refl _))
      rwa [inter_eq_self_of_subset_left Set.sdiff_subset] at this
    have hei : (e ∩ c).Infinite := fun hf ↦
      hinf (hec.symm.finite_of_finite ((hΦ.finite _ (he.inter hc)).mpr hf))
    obtain ⟨d, hdr, hdc, hdi, h⟩ := hd _ (he.inter hc) hei
    refine hdi ((hΦ.finite d hdr).mp ?_)
    refine (((almostEq_iff.mp h).2.union (hΦ.almost_subset hdr (he.inter hc) hdc)).union
      (almostEq_iff.mp hec).1).subset fun j hj ↦ ?_
    by_cases h1 : j ∈ img H d
    · by_cases h2 : j ∈ Φ (e ∩ c)
      · exact .inr ⟨h2, fun h3 ↦ h3.2 (img_mono (hdc.trans inter_subset_right) h1)⟩
      · exact .inl (.inr ⟨hj, h2⟩)
    · exact .inl (.inl ⟨hj, h1⟩)

/-! ### Names for partial functions -/

/-- Countably many names in `N` for partial functions, evaluated at the Cohen real `x`. The member
`(i, s, j, v)` of `E` says that the condition `s` decides the `i`-th function at `j`; the value is
"yes" if `v = 0`, and "no" otherwise. -/
structure CohenNames (N : Set ZFSet.{u}) (x : Set ℕ)
    (E : Set (ℕ × (ℕ × Finset ℕ) × ℕ × ℕ)) : Prop where
  /-- The names are in the model. -/
  real : Real N E
  /-- Decisions remain valid for longer sequences. -/
  mono : ∀ i s s' j v, (i, s, j, v) ∈ E → Ext s' s → (i, s', j, v) ∈ E
  /-- The decisions along the real are consistent. -/
  consistent : ∀ i s s' j v v', Reads x s → Reads x s' → (i, s, j, v) ∈ E → (i, s', j, v') ∈ E →
    (v = 0 ↔ v' = 0)

/-- For almost all pairs `(l, j)` in `H` the `i`-th function is defined at `j`, and the value is
"yes" if and only if `l` belongs to `x`. -/
@[expose] def Matches (x : Set ℕ) (E : Set (ℕ × (ℕ × Finset ℕ) × ℕ × ℕ)) (i m : ℕ)
    (H : Set (ℕ × ℕ)) : Prop :=
  ∀ l j, (l, j) ∈ H → m ≤ l → m ≤ j → ∃ s v, Reads x s ∧ (i, s, j, v) ∈ E ∧ (v = 0 ↔ l ∈ x)

/-- The condition `s` forces that the `i`-th function is defined at `j` and that its value is that
of the real at `l`. -/
@[expose] def Copies (E : Set (ℕ × (ℕ × Finset ℕ) × ℕ × ℕ)) (s : ℕ × Finset ℕ) (i l j : ℕ) : Prop :=
  ∀ s', Ext s' s → (∃ s'' v, Ext s'' s' ∧ (i, s'', j, v) ∈ E) ∧
    ∀ v, l < s'.1 → (i, s', j, v) ∈ E → (v = 0 ↔ l ∈ s'.2)

variable {E : Set (ℕ × (ℕ × Finset ℕ) × ℕ × ℕ)}

theorem Copies.mono {s s' : ℕ × Finset ℕ} {i l j : ℕ} (h : Copies E s i l j) (hs : Ext s' s) :
    Copies E s' i l j := fun _ h' ↦ h _ (h'.trans hs)

/-- One value cannot copy the real at two places. -/
theorem Copies.eq {s : ℕ × Finset ℕ} {i l l' j : ℕ} (h : Copies E s i l j)
    (h' : Copies E s i l' j) (hl : s.1 ≤ l) (hl' : s.1 ≤ l') : l = l' := by
  by_contra hne
  obtain ⟨s', h1, h2, h3, h4, h5⟩ := exists_ext s hl hl' hne
  obtain ⟨s'', v, h6, h7⟩ := (h s' h1).1
  have h8 := (h s'' (h6.trans h1)).2 v (h2.trans_le h6.1) h7
  have h9 := (h' s'' (h6.trans h1)).2 v (h3.trans_le h6.1) h7
  exact h5 ((h6.2 _ h3).mp (h9.mp (h8.mpr ((h6.2 _ h2).mpr h4))))

theorem CohenNames.copies_def (hE : CohenNames N x E) {s : (ℕ → ZFSet.{u}) → ℕ × Finset ℕ}
    {i l j : (ℕ → ZFSet.{u}) → ℕ} (hs : Term N s) (hi : Term N i) (hl : Term N l)
    (hj : Term N j) : DefinablePred N (fun ρ ↦ Copies E (s ρ) (i ρ) (l ρ) (j ρ)) := by
  have hv : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 0)) := .ofDef (.var 0)
  have hw (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × Finset ℕ) (ρ k)) := .ofDef (.var k)
  have he {i j v : (ℕ → ZFSet.{u}) → ℕ} {s : (ℕ → ZFSet.{u}) → ℕ × Finset ℕ} (hi : Term N i)
      (hs : Term N s) (hj : Term N j) (hv : Term N v) :
      DefinablePred N (fun ρ ↦ (i ρ, s ρ, j ρ, v ρ) ∈ E) :=
    Term.mem (.prodMk hi (.prodMk hs (.prodMk hj hv))) (.const hE.real)
  exact all_coded (.imp (Ext.definable (hw 0) hs.shift) (.and
    (ex_coded (ex_coded (.and (Ext.definable (hw 1) (hw 2))
      (he hi.shift.shift.shift (hw 1) hj.shift.shift.shift hv))))
    (all_coded (.imp (Term.lt hl.shift.shift (hw 1).fst)
      (.imp (he hi.shift.shift (hw 1) hj.shift.shift hv)
        (.iff (Term.eq hv (.const 0)) (Term.finMem hl.shift.shift (hw 1).snd)))))))

/-- If a name matches a relation, then some initial part of the real forces this. -/
theorem CohenNames.exists_copies (hE : CohenNames N x E) (hx : CohenOver N x) (hH : Real N H)
    {i m : ℕ} (h : Matches x E i m H) :
    ∃ s, Reads x s ∧ ∀ l j, (l, j) ∈ H → m ≤ l → m ≤ j → Copies E s i l j := by
  have v (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
  have w (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × Finset ℕ) (ρ k)) := .ofDef (.var k)
  have he {i j v : (ℕ → ZFSet.{u}) → ℕ} {s : (ℕ → ZFSet.{u}) → ℕ × Finset ℕ} (hi : Term N i)
      (hs : Term N s) (hj : Term N j) (hv : Term N v) :
      DefinablePred N (fun ρ ↦ (i ρ, s ρ, j ρ, v ρ) ∈ E) :=
    Term.mem (.prodMk hi (.prodMk hs (.prodMk hj hv))) (.const hE.real)
  have hU : Real N {s : ℕ × Finset ℕ | ∃ l j : ℕ, (l, j) ∈ H ∧ m ≤ l ∧ m ≤ j ∧
      ((l < s.1 ∧ ∃ v : ℕ, (i, s, j, v) ∈ E ∧ ¬ (v = 0 ↔ l ∈ s.2)) ∨
        ∀ s' : ℕ × Finset ℕ, Ext s' s → ∀ v : ℕ, (i, s', j, v) ∉ E)} :=
    STerm.real (.setOf (ex_coded (ex_coded (.and (Term.mem (.prodMk (v 1) (v 0)) (.const hH))
      (.and (Term.le (.const m) (v 1)) (.and (Term.le (.const m) (v 0)) (.or
        (.and (Term.lt (v 1) (w 2).fst) (ex_coded (.and (he (.const i) (w 3) (v 1) (v 0))
          (.not (.iff (Term.eq (v 0) (.const 0)) (Term.finMem (v 2) (w 3).snd))))))
        (all_coded (.imp (Ext.definable (w 0) (w 3)) (all_coded
          (.not (he (.const i) (w 1) (v 2) (v 0)))))))))))))
  obtain ⟨s, hs, hU | hU⟩ := hx.decides hU
  · obtain ⟨l, j, h1, h2, h3, h4⟩ := hU
    obtain ⟨s₁, v₁, h5, h6, h7⟩ := h l j h1 h2 h3
    rcases h4 with ⟨h4, v', h8, h9⟩ | h4
    · exact (h9 ((hE.consistent _ _ _ _ _ _ hs h5 h8 h6).trans (h7.trans (hs l h4)))).elim
    · rcases le_total s.1 s₁.1 with h8 | h8
      · exact (h4 s₁ (hs.ext h5 h8) v₁ h6).elim
      · exact (h4 s (Ext.refl s) v₁ (hE.mono _ _ _ _ _ h6 (h5.ext hs h8))).elim
  · refine ⟨s, hs, fun l j h1 h2 h3 s' h4 ↦ ⟨?_, fun v' h5 h6 ↦ ?_⟩⟩
    · by_contra! hno
      exact hU s' h4 ⟨l, j, h1, h2, h3, .inr fun s'' h5 v' ↦ hno s'' v' h5⟩
    · by_contra hno
      exact hU s' h4 ⟨l, j, h1, h2, h3, .inl ⟨h5, v', h6, hno⟩⟩

/-- The converse of a relation. -/
@[expose] def swap (H : Set (ℕ × ℕ)) : Set (ℕ × ℕ) := {p | (p.2, p.1) ∈ H}

/-- The family `W` of graphs in `N` has large domains: countably many infinite sets, given by a
sequence in `N`, have infinite intersections with the domain of one member. -/
@[expose] def LargeDomains (N W : Set ZFSet.{u}) : Prop :=
  ∀ c : ℕ → Set ℕ, Real N {p : ℕ × ℕ | p.2 ∈ c p.1} → (∀ k, (c k).Infinite) →
    ∃ X ∈ W, ∀ k, (domain (rd (ℕ × ℕ) X) ∩ c k).Infinite

/-- A family of graphs has large domains if, for each function `f` in `N`, the domain of some member
contains infinitely many intervals `[n, f n)`. In other words, the domains form a family which is
not meagre in `N`. -/
theorem LargeDomains.of_intervals {W : Set ZFSet.{u}}
    (h : ∀ f : ℕ → ℕ, Real N {p : ℕ × ℕ | p.2 = f p.1} →
      ∃ X ∈ W, ∀ m, ∃ n, m ≤ n ∧ ∀ l, n ≤ l → l < f n → l ∈ domain (rd (ℕ × ℕ) X)) :
    LargeDomains N W := by
  classical
  intro c hc hi
  have v (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
  have w : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
  let R (n b : ℕ) : Prop := ∀ k, k ≤ n → ∃ l, n ≤ l ∧ l < b ∧ l ∈ c k
  have hR {n b : (ℕ → ZFSet.{u}) → ℕ} (hn : Term N n) (hb : Term N b) :
      DefinablePred N (fun ρ ↦ R (n ρ) (b ρ)) :=
    all_coded (.imp (Term.le (v 0) hn.shift) (ex_coded (.and (Term.le hn.shift.shift (v 0))
      (.and (Term.lt (v 0) hb.shift.shift) ((Term.mem (.prodMk (v 1) (v 0)) (.const hc)).of_iff
        fun _ _ ↦ Iff.rfl)))))
  have hex (n : ℕ) : ∃ b, R n b := by
    choose l hl hln using fun k ↦ (hi k).exists_gt n
    refine ⟨(Finset.range (n + 1)).sup l + 1, fun k hk ↦ ⟨l k, (hln k).le, ?_, hl k⟩⟩
    exact Nat.lt_succ_of_le (Finset.le_sup (Finset.mem_range.mpr (Nat.lt_succ_of_le hk)))
  have hf : Real N {p : ℕ × ℕ | p.2 = Nat.find (hex p.1)} := by
    have h1 : Real N {p : ℕ × ℕ | R p.1 p.2 ∧ ∀ b, R p.1 b → p.2 ≤ b} :=
      STerm.real (.setOf (.and (hR w.fst w.snd) (all_coded (.imp (hR w.fst.shift (v 0))
        (Term.le w.snd.shift (v 0))))))
    convert h1 using 1
    ext p
    refine ⟨fun (h : p.2 = _) ↦ ?_, fun ⟨h2, h3⟩ ↦ ?_⟩
    · rw [mem_ofPred_eq, h]
      exact ⟨Nat.find_spec (hex p.1), fun b hb ↦ Nat.find_min' _ hb⟩
    · exact le_antisymm (h3 _ (Nat.find_spec (hex p.1))) (Nat.find_min' _ h2)
  obtain ⟨X, hX, h⟩ := h (fun n ↦ Nat.find (hex n)) hf
  refine ⟨X, hX, fun k ↦ infinite_of_forall_exists_le fun m ↦ ?_⟩
  obtain ⟨n, hn, h1⟩ := h (max m k)
  obtain ⟨l, h2, h3, h4⟩ := Nat.find_spec (hex n) k ((le_max_right m k).trans hn)
  exact ⟨l, ⟨h1 l h2 h3, h4⟩, ((le_max_left m k).trans hn).trans h2⟩

/-- **From locally induced to induced.** Let `N'` contain a Cohen real `x` over `N`, and let `Φ` be
an automorphism of the sets in `N` modulo finite sets, which maps them onto the sets in `N`.
Let `W` be a set in `N` of graphs of one-to-one partial functions with large domains, each of which
induces `Φ` on the subsets of its domain in `N'`. Suppose that each member of `W` and its converse
are matched by some of countably many names in `N` for partial functions. Then one one-to-one
partial function in `N` induces `Φ` on all sets in `N`. -/
theorem exists_global (hN : N ⊆ N') (hx : CohenOver N x) (hxN : Real N' x)
    (hΦ : PartialAut Φ {A | Real N A}) (hm : ∀ A, Real N A → Real N (Φ A))
    (hs : ∀ A, Real N A → ∃ B, Real N B ∧ Φ B =* A) {W : ZFSet.{u}} (hW : W ∈ N)
    (hinj : ∀ X ∈ W, PartialInj (rd (ℕ × ℕ) X))
    (hind : ∀ X ∈ W, ∀ Δ, Real N' Δ → Δ ⊆ domain (rd (ℕ × ℕ) X) → img (rd (ℕ × ℕ) X) Δ =* Φ Δ)
    (hlarge : LargeDomains N {X | X ∈ W}) (hE : CohenNames N x E)
    (hmatch : ∀ X ∈ W, (∃ i m, Matches x E i m (rd (ℕ × ℕ) X)) ∧
      ∃ i m, Matches x E i m (swap (rd (ℕ × ℕ) X))) :
    ∃ H, Real N H ∧ PartialInj H ∧ ∀ c, Real N c → img H c =* Φ c := by
  classical
  have hWN {X : ZFSet.{u}} (hX : X ∈ W) : Real N (rd (ℕ × ℕ) X) := real_rd (trans hW hX)
  have v (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
  let C (k : (ℕ × Finset ℕ) × ℕ × ℕ × ℕ) (l j : ℕ) : Prop :=
    Copies E k.1 k.2.1 l j ∧ Copies E k.1 k.2.2.1 j l
  have hC {k : (ℕ → ZFSet.{u}) → (ℕ × Finset ℕ) × ℕ × ℕ × ℕ} {l j : (ℕ → ZFSet.{u}) → ℕ}
      (hk : Term N k) (hl : Term N l) (hj : Term N j) :
      DefinablePred N (fun ρ ↦ C (k ρ) (l ρ) (j ρ)) :=
    .and (hE.copies_def hk.fst hk.snd.fst hl hj) (hE.copies_def hk.fst hk.snd.snd.fst hj hl)
  let Q (k : (ℕ × Finset ℕ) × ℕ × ℕ × ℕ) (X : ZFSet.{u}) : Prop :=
    ∀ l j, (l, j) ∈ rd (ℕ × ℕ) X → k.2.2.2 ≤ l → k.2.2.2 ≤ j → C k l j
  -- one index is good for many members of `W`
  have hgood : ∃ k, ∀ c, Real N c → c.Infinite →
      ∃ X ∈ W, Q k X ∧ (domain (rd (ℕ × ℕ) X) ∩ c).Infinite := by
    by_contra! hno
    have hd : Definable2 N (fun y z ↦ (∀ n : ℕ, ∃ l : ℕ, n ≤ l ∧ l ∈ rd ℕ z) ∧
        ∀ X ∈ W, Q (de _ y) X → ∃ n : ℕ, ∀ l j : ℕ, l ∈ rd ℕ z → (l, j) ∈ rd (ℕ × ℕ) X →
          l < n) := by
      have h1 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ ∀ n : ℕ, ∃ l : ℕ, n ≤ l ∧
          l ∈ rd ℕ (ρ 1)) :=
        all_coded (ex_coded (.and (Term.le (v 1) (v 0)) (Term.mem (v 0) (.ofDef (.var 3)))))
      have h2 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ Q (de _ (ρ 1)) (ρ 0) →
          ∃ n : ℕ, ∀ l j : ℕ, l ∈ rd ℕ (ρ 2) → (l, j) ∈ rd (ℕ × ℕ) (ρ 0) → l < n) := by
        have hk : Term N (fun ρ : ℕ → ZFSet.{u} ↦
            de ((ℕ × Finset ℕ) × ℕ × ℕ × ℕ) (ρ 3)) := .ofDef (.var 3)
        exact .imp (all_coded (all_coded (.imp (Term.mem (.prodMk (v 1) (v 0)) (.ofDef (.var 2)))
          (.imp (Term.le hk.snd.snd.snd (v 1)) (.imp (Term.le hk.snd.snd.snd (v 0))
            (hC hk (v 1) (v 0)))))))
          (ex_coded (all_coded (all_coded (.imp (Term.mem (v 1) (.ofDef (.var 5)))
            (.imp (Term.mem (.prodMk (v 1) (v 0)) (.ofDef (.var 3))) (Term.lt (v 1) (v 2)))))))
      exact .and h1 (.ball_const trans hW h2)
    obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable (M := N) omega_mem
      (powersetIn_mem omega_mem) hd fun y _ ↦ by
        obtain ⟨c, hc, hci, h⟩ := hno (de _ y)
        refine ⟨st c, (mem_powersetIn omega_mem).mpr ⟨hc, st_subset c⟩, ?_⟩
        rw [rd_st]
        refine ⟨fun n ↦ let ⟨l, hl, h⟩ := hci.exists_gt n; ⟨l, h.le, hl⟩, fun X hX hQ ↦ ?_⟩
        obtain ⟨b, hb⟩ := (h X hX hQ).bddAbove
        exact ⟨b + 1, fun l j hl hlj ↦ Nat.lt_succ_of_le (hb ⟨⟨j, hlj⟩, hl⟩)⟩
    have hFa {y z : ZFSet.{u}} (hy : y ∈ ZFSet.omega) (h : ZFSet.pair y z ∈ F) : z = apply F y :=
      (apply_eq_of_mem (isFunction_of_isFunc hFf) h).symm
    have hFp {y : ZFSet.{u}} (hy : y ∈ ZFSet.omega) : ZFSet.pair y (apply F y) ∈ F :=
      pair_apply_mem (isFunction_of_isFunc hFf) ((dom_eq_of_isFunc hFf).symm ▸ hy)
    let c (n : ℕ) : Set ℕ := rd ℕ (apply F (zfNat n))
    have hn (n : ℕ) : (de ℕ (zfNat.{u} n)) = n := nt_zfNat n
    have hcr : Real N {p : ℕ × ℕ | p.2 ∈ c p.1} := by
      have w (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ k)) := .ofDef (.var k)
      have h1 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ ∃ y ∈ (ZFSet.omega : ZFSet.{u}),
          ∃ z ∈ powersetIn N ZFSet.omega, ZFSet.pair y z ∈ F ∧ de ℕ y = (de (ℕ × ℕ) (ρ 0)).1 ∧
            (de (ℕ × ℕ) (ρ 0)).2 ∈ rd ℕ z) := by
        have h2 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ ZFSet.pair (ρ 1) (ρ 0) ∈ F) :=
          ((Delta0Pred.pair_mem_const trans nonempty hF 1 0).toDefinable).of_iff fun _ _ ↦ Iff.rfl
        exact .bex_const trans omega_mem (.bex_const trans (powersetIn_mem omega_mem)
          (.and h2 (.and (Term.eq (v 1) (w 2).fst) (Term.mem (w 2).snd (.ofDef (.var 0))))))
      refine STerm.real (.setOf (h1.of_iff fun ρ _ ↦ ⟨?_, fun h ↦ ?_⟩))
      · rintro ⟨y, hy, z, -, h3, h4, h5⟩
        obtain rfl := hFa hy h3
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
        rw [hn] at h4
        exact h4 ▸ h5
      · exact ⟨_, zfNat_mem_omega _, _, apply_mem_codomain hFf (zfNat_mem_omega _),
          hFp (zfNat_mem_omega _), hn _, h⟩
    have hcs (n : ℕ) := hFs _ (zfNat_mem_omega n)
    obtain ⟨X, hX, h⟩ := hlarge c hcr fun n ↦
      infinite_of_forall_exists_le fun m ↦ let ⟨l, h1, h2⟩ := (hcs n).1 m; ⟨l, h2, h1⟩
    obtain ⟨⟨i, m, h1⟩, i', m', h2⟩ := hmatch X hX
    have hsw : Real N (swap (rd (ℕ × ℕ) X)) :=
      STerm.real (.setOf (Term.mem
        (.prodMk (Term.snd (.ofDef (.var 0))) (Term.fst (.ofDef (.var 0)))) (.const (hWN hX))))
    obtain ⟨s, hs1, h3⟩ := hE.exists_copies hx (hWN hX) h1
    obtain ⟨s', hs2, h4⟩ := hE.exists_copies hx hsw h2
    obtain ⟨r, hr, hr'⟩ : ∃ r, Ext r s ∧ Ext r s' := by
      rcases le_total s.1 s'.1 with h | h
      exacts [⟨s', hs1.ext hs2 h, Ext.refl _⟩, ⟨s, Ext.refl _, hs2.ext hs1 h⟩]
    let k : (ℕ × Finset ℕ) × ℕ × ℕ × ℕ := (r, i, i', max m m')
    have hQ : Q k X := fun l j hlj hl hj ↦
      ⟨(h3 l j hlj ((le_max_left _ _).trans hl) ((le_max_left _ _).trans hj)).mono hr,
        (h4 j l hlj ((le_max_right _ _).trans hj) ((le_max_right _ _).trans hl)).mono hr'⟩
    have hk : de ((ℕ × Finset ℕ) × ℕ × ℕ × ℕ) (zfNat.{u} (Coded.enc k)) = k := de_en k
    obtain ⟨n, hn'⟩ := (hcs (Coded.enc k)).2 X hX (hk.symm ▸ hQ)
    exact h (Coded.enc k) ((Set.finite_Iio n).subset fun l ⟨⟨j, hj⟩, hl⟩ ↦ hn' l j hl hj)
  obtain ⟨k, hk⟩ := hgood
  let H : Set (ℕ × ℕ) := {p | k.1.1 ≤ p.1 ∧ k.1.1 ≤ p.2 ∧ C k p.1 p.2}
  have hH : Real N H := by
    have w : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
    exact STerm.real (.setOf (.and (Term.le (.const _) w.fst) (.and (Term.le (.const _) w.snd)
      (hC (.const k) w.fst w.snd))))
  have hHi : PartialInj H := by
    rintro ⟨l, j⟩ ⟨h1, h2, h3⟩ ⟨l', j'⟩ ⟨h1', h2', h3'⟩
    constructor
    · rintro rfl
      exact h3.2.eq h3'.2 h2 h2'
    · rintro rfl
      exact h3.1.eq h3'.1 h1 h1'
  -- each member of `W` is contained in `H` up to a finite set
  have hsub {X : ZFSet.{u}} (hX : X ∈ W) : (rd (ℕ × ℕ) X \ H).Finite := by
    by_contra hinf
    have hcr : Real N {l : ℕ | ∃ j : ℕ, (l, j) ∈ rd (ℕ × ℕ) X ∧ (l, j) ∉ H} :=
      STerm.real (.setOf (ex_coded (.and (Term.mem (.prodMk (v 1) (v 0)) (.const (hWN hX)))
        (.not (Term.mem (.prodMk (v 1) (v 0)) (.const hH))))))
    obtain ⟨X', hX', hQ, h1⟩ := hk _ hcr fun hf ↦ by
      obtain ⟨p, hp, h1, -⟩ := (hinj X hX).exists_notMem Set.sdiff_subset hinf hf finite_empty
      exact h1 ⟨p.2, hp⟩
    have h2 := finite_ne hN hx hxN (hWN hX) (hWN hX') (hinj X hX) (hinj X' hX')
      (hind X hX) (hind X' hX')
    refine h1 (((h2.image Prod.fst).union (((Set.finite_Iio (max k.1.1 k.2.2.2))).union
      ((Set.finite_Iio (max k.1.1 k.2.2.2)).biUnion fun j _ ↦
        (show {l | (l, j) ∈ rd (ℕ × ℕ) X}.Finite from
          (Set.Subsingleton.finite fun l h l' h' ↦ (hinj X hX _ h _ h').mpr rfl))))).subset ?_)
    rintro l ⟨hl, j, h3, h4⟩
    by_cases h5 : (l, j) ∈ rd (ℕ × ℕ) X'
    · by_cases h6 : l < max k.1.1 k.2.2.2
      · exact .inr (.inl h6)
      · by_cases h7 : j < max k.1.1 k.2.2.2
        · exact .inr (.inr (mem_biUnion (show j ∈ Set.Iio _ from h7) h3))
        · rw [not_lt, max_le_iff] at h6 h7
          exact (h4 ⟨h6.1, h7.1, hQ l j h5 h6.2 h7.2⟩).elim
    · exact .inl ⟨(l, j), ⟨h3, hl, h5⟩, rfl⟩
  refine ⟨H, hH, hHi, fun c hc ↦ induces_of_dense hΦ hm hs hH hHi (fun c hc hci ↦ ?_) hc⟩
  obtain ⟨X, hX, -, h⟩ := hk c hc hci
  have hd := (real_domain (hWN hX)).inter hc
  refine ⟨_, hd, inter_subset_right, h, AlmostEq.trans ?_
    (hind X hX _ (hN hd) inter_subset_left)⟩
  have h1 := hsub hX
  refine ((h1.image Prod.snd).union ((h1.image Prod.fst).biUnion fun l _ ↦
    hHi.finite_rows l)).subset fun j hj ↦ ?_
  rcases hj with ⟨h2, h3⟩ | ⟨h2, h3⟩
  · obtain ⟨l, hl, h4⟩ := mem_img.mp h2
    obtain ⟨j', h5⟩ := hl.1
    by_cases h6 : (l, j') ∈ H
    · obtain rfl : j = j' := (hHi _ h4 _ h6).mp rfl
      exact (h3 (mem_img.mpr ⟨l, hl, h5⟩)).elim
    · exact .inr (mem_biUnion ⟨(l, j'), ⟨h5, h6⟩, rfl⟩ h4)
  · obtain ⟨l, hl, h4⟩ := mem_img.mp h2
    refine .inl ⟨(l, j), ⟨h4, fun h5 ↦ h3 (mem_img.mpr ⟨l, hl, h5⟩)⟩, rfl⟩

end Models

end TopologyByExample.TrivialAutomorphisms
