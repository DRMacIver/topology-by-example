/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AutomorphismModels.LocallyInduced

/-!
# From relations with finite rows to one-to-one partial functions

Let `Φ` be an automorphism, modulo finite sets, of the sets of natural numbers in a transitive model
`N`, and let a relation `g` in `N` with finite rows induce `Φ` on the subsets of an infinite set `a`
in `N`. Then part of `g` is an infinite one-to-one partial function in `N` which induces `Φ` on the
subsets of its domain. So the density assumed in the gluing theorem may be proved with relations
with finite rows.

* `finite_columns`: only finitely many numbers belong to infinitely many of the rows of `g` at
  points of `a`.
* `exists_partialInj_of_rows`: the one-to-one partial function.
* `exists_inducesOn_of_rows`: the same for a function in `N` which lifts an automorphism.
* `exists_inducesMap_of_rows`: the gluing theorem, with the density stated for relations with finite
  rows.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.TrivialGluing

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.FilterMiller

variable {N : Set ZFSet.{u}} [TransitiveModel N] {Φ : Set ℕ → Set ℕ} {a : Set ℕ}
  {g : Set (ℕ × ℕ)}

omit [TransitiveModel N] in
/-- Disjoint sets have almost disjoint images under a relation inducing `Φ`. -/
private theorem finite_inter (hi : ∀ A, Real N A → ∀ B, Real N B → Φ (A ∩ B) =* Φ A ∩ Φ B)
    (h0 : (Φ ∅).Finite) {b c E : Set ℕ} (hb : Real N b) (hc : Real N c) (hbc : b ∩ c = ∅)
    (h1 : image g b =* Φ b) (h2 : Φ c =* E) : (image g b ∩ E).Finite := by
  have h3 := hi b hb c hc
  rw [hbc] at h3
  exact ((h1.inter h2.symm).trans h3.symm).finite_of_finite h0

/-- Only finitely many numbers belong to infinitely many of the rows at points of `a`. -/
theorem finite_columns (hi : ∀ A, Real N A → ∀ B, Real N B → Φ (A ∩ B) =* Φ A ∩ Φ B)
    (h0 : (Φ ∅).Finite) (ha : Real N a) (hg : Real N g)
    (hind : ∀ c, Real N c → c ⊆ a → image g c =* Φ c) :
    {j | {l | l ∈ a ∧ (l, j) ∈ g}.Infinite}.Finite := by
  by_contra hJ
  have v (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
  -- different numbers `j`, each with two points whose rows contain it
  obtain ⟨x, hxN, hx⟩ := exists_greedy_real (N := N) (α := ℕ × ℕ × ℕ)
    (A := fun _ x ↦ (x.2.1 ∈ a ∧ (x.2.1, x.1) ∈ g) ∧ (x.2.2 ∈ a ∧ (x.2.2, x.1) ∈ g) ∧
      x.2.1 ≠ x.2.2)
    (B := fun _ x _ y ↦ x.1 ≠ y.1 ∧ x.2.1 ≠ y.2.2 ∧ x.2.2 ≠ y.2.1)
    (by
      have hq : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ × ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
      exact STerm.real (.setOf (.and
        (.and (Term.mem hq.snd.snd.fst (.const ha))
          (Term.mem (.prodMk hq.snd.snd.fst hq.snd.fst) (.const hg)))
        (.and (.and (Term.mem hq.snd.snd.snd (.const ha))
          (Term.mem (.prodMk hq.snd.snd.snd hq.snd.fst) (.const hg)))
          (.not (Term.eq hq.snd.snd.fst hq.snd.snd.snd))))))
    (by
      have hq : Term N (fun ρ : ℕ → ZFSet.{u} ↦
        de ((ℕ × ℕ × ℕ × ℕ) × ℕ × ℕ × ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
      exact STerm.real (.setOf (.and (.not (Term.eq hq.fst.snd.fst hq.snd.snd.fst))
        (.and (.not (Term.eq hq.fst.snd.snd.fst hq.snd.snd.snd.snd))
          (.not (Term.eq hq.fst.snd.snd.snd hq.snd.snd.snd.fst))))))
    fun s y ↦ by
      have hJ' : {j | {l | l ∈ a ∧ (l, j) ∈ g}.Infinite}.Infinite := hJ
      obtain ⟨j, hj, hj'⟩ := hJ'.exists_notMem_finite ((finite_Iio s).image fun t ↦ (y t).1)
      have hj : {l | l ∈ a ∧ (l, j) ∈ g}.Infinite := hj
      obtain ⟨l, hl, hl'⟩ := hj.exists_notMem_finite ((finite_Iio s).image fun t ↦ (y t).2.2)
      obtain ⟨m, hm, hm'⟩ := hj.exists_notMem_finite
        (((finite_Iio s).image fun t ↦ (y t).2.1).union (finite_singleton l))
      exact ⟨(j, l, m), ⟨hl, hm, fun h ↦ hm' (.inr h.symm)⟩, fun t ht ↦
        ⟨fun h ↦ hj' ⟨t, ht, h.symm⟩, fun h ↦ hl' ⟨t, ht, h.symm⟩,
          fun h ↦ hm' (.inl ⟨t, ht, h.symm⟩)⟩⟩
  have hb : Real N {l | ∃ s, (x s).2.1 = l} :=
    STerm.real (.setOf (ex_coded (Term.eq (seq_def hxN (v 0)).snd.fst (v 1))))
  have hc : Real N {l | ∃ s, (x s).2.2 = l} :=
    STerm.real (.setOf (ex_coded (Term.eq (seq_def hxN (v 0)).snd.snd (v 1))))
  have hd : {l | ∃ s, (x s).2.1 = l} ∩ {l | ∃ s, (x s).2.2 = l} = ∅ := by
    refine eq_empty_of_forall_notMem ?_
    rintro _ ⟨⟨s, rfl⟩, t, h1⟩
    rcases lt_trichotomy s t with h2 | rfl | h2
    exacts [((hx t).2 s h2).2.2 h1, (hx s).1.2.2 h1.symm, ((hx s).2 t h2).2.1 h1.symm]
  have hinj : Function.Injective fun s ↦ (x s).1 := by
    intro s t h1
    rcases lt_trichotomy s t with h2 | h2 | h2
    exacts [(((hx t).2 s h2).1 h1.symm).elim, h2, (((hx s).2 t h2).1 h1).elim]
  refine infinite_range_of_injective hinj ((finite_inter hi h0 hb hc hd
    (hind _ hb ?_) (hind _ hc ?_).symm).subset ?_)
  · rintro _ ⟨s, rfl⟩
    exact (hx s).1.1.1
  · rintro _ ⟨s, rfl⟩
    exact (hx s).1.2.1.1
  · rintro _ ⟨s, rfl⟩
    exact ⟨⟨_, ⟨s, rfl⟩, (hx s).1.1.2⟩, _, ⟨s, rfl⟩, (hx s).1.2.1.2⟩

/-- **One-to-one parts.** A relation in `N` with finite rows which induces `Φ` on the subsets of an
infinite set `a` contains an infinite one-to-one partial function in `N`, with domain contained in
`a`, which induces `Φ` on the subsets of its domain. -/
theorem exists_partialInj_of_rows
    (hi : ∀ A, Real N A → ∀ B, Real N B → Φ (A ∩ B) =* Φ A ∩ Φ B)
    (hf : ∀ A, Real N A → ((Φ A).Finite ↔ A.Finite))
    (hs : ∀ E, Real N E → ∃ C, Real N C ∧ Φ C =* E)
    (ha : Real N a) (hai : a.Infinite) (hg : Real N g) (hgf : ∀ l, {j | (l, j) ∈ g}.Finite)
    (hind : ∀ c, Real N c → c ⊆ a → image g c =* Φ c) :
    ∃ X, Real N X ∧ PartialInj X ∧ X.Infinite ∧ X ⊆ g ∧ (∀ q ∈ X, q.1 ∈ a) ∧
      ∀ c, Real N c → (∀ l ∈ c, ∃ j, (l, j) ∈ X) → image X c =* Φ c := by
  have v (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
  have h0 : (Φ ∅).Finite := (hf ∅ (STerm.real
    ((DefinablePred.prop' False).of_iff fun _ _ ↦ Iff.rfl))).mpr finite_empty
  have hJ := finite_columns hi h0 ha hg hind
  -- the numbers which belong to infinitely many rows
  let J : Set ℕ := {j | {l | l ∈ a ∧ (l, j) ∈ g}.Infinite}
  have hJd {t : (ℕ → ZFSet.{u}) → ℕ} (ht : Term N t) : DefinablePred N (fun ρ ↦ t ρ ∈ J) :=
    .not (finite_def (.setOf (.and (Term.mem (v 0) (.const ha))
      (Term.mem (.prodMk (v 0) ht.shift) (.const hg)))))
  have hcov {S T : Set ℕ} (hT : T.Finite) (hS : ∀ l ∈ S, l ∈ a ∧ ∃ j ∈ T, j ∉ J ∧ (l, j) ∈ g) :
      S.Finite := by
    refine ((hT.sep (· ∉ J)).biUnion (t := fun j ↦ {l | l ∈ a ∧ (l, j) ∈ g}) fun j hj ↦
      not_not.mp hj.2).subset fun l hl ↦ ?_
    obtain ⟨h1, j, h2, h3, h4⟩ := hS l hl
    exact mem_biUnion (x := j) ⟨h2, h3⟩ ⟨h1, h4⟩
  -- points with disjoint rows, up to the members of `J`
  obtain ⟨x, hxN, hx⟩ := exists_greedy_real (N := N) (α := ℕ × ℕ)
    (A := fun _ x ↦ x.1 ∈ a ∧ x ∈ g ∧ x.2 ∉ J)
    (B := fun _ x _ y ↦ ∀ j, j ∉ J → (x.1, j) ∈ g → (y.1, j) ∉ g)
    (by
      have hq : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
      exact STerm.real (.setOf (.and (Term.mem hq.snd.fst (.const ha))
        (.and (Term.mem hq.snd (.const hg)) (.not (hJd hq.snd.snd))))))
    (by
      have hq : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ((ℕ × ℕ × ℕ) × ℕ × ℕ × ℕ) (ρ 0)) :=
        .ofDef (.var 0)
      exact STerm.real (.setOf (all_coded (.imp (.not (hJd (v 0)))
        (.imp (Term.mem (.prodMk hq.fst.snd.fst.shift (v 0)) (.const hg))
          (.not (Term.mem (.prodMk hq.snd.snd.fst.shift (v 0)) (.const hg))))))))
    fun s y ↦ by
      have h1 : {l | l ∈ a ∧ ∀ j, (l, j) ∈ g → j ∈ J}.Finite := by
        have hr : Real N {l | l ∈ a ∧ ∀ j, (l, j) ∈ g → j ∈ J} :=
          STerm.real (.setOf (.and (Term.mem (v 0) (.const ha)) (all_coded
            (.imp (Term.mem (.prodMk (v 1) (v 0)) (.const hg)) (hJd (v 0))))))
        refine (hf _ hr).mp ((hind _ hr fun l hl ↦ hl.1).symm.finite_of_finite (hJ.subset ?_))
        rintro j ⟨l, hl, h⟩
        exact hl.2 j h
      have h2 : {l | l ∈ a ∧ ∃ j ∈ ⋃ t ∈ Iio s, {j | ((y t).1, j) ∈ g},
          j ∉ J ∧ (l, j) ∈ g}.Finite :=
        hcov ((finite_Iio s).biUnion fun t _ ↦ hgf _) fun l hl ↦ hl
      obtain ⟨l, hl, hl'⟩ := hai.exists_notMem_finite (h1.union h2)
      obtain ⟨i, h3, h4⟩ : ∃ i, (l, i) ∈ g ∧ i ∉ J := by
        by_contra! h3
        exact hl' (.inl ⟨hl, h3⟩)
      exact ⟨(l, i), ⟨hl, h3, h4⟩, fun t ht j h5 h6 h7 ↦
        hl' (.inr ⟨hl, j, mem_biUnion (show t ∈ Iio s from ht) h7, h5, h6⟩)⟩
  have hne {s t j : ℕ} (hj : j ∉ J) (h1 : ((x s).1, j) ∈ g) (h2 : ((x t).1, j) ∈ g) : s = t := by
    rcases lt_trichotomy s t with h3 | h3 | h3
    exacts [((hx t).2 s h3 j hj h2 h1).elim, h3, ((hx s).2 t h3 j hj h1 h2).elim]
  have hX : Real N (range x) :=
    STerm.real (.setOf (ex_coded (Term.eq (seq_def hxN (v 0)) (.ofDef (.var 1)))))
  have hXg : range x ⊆ g := by
    rintro _ ⟨s, rfl⟩
    exact (hx s).1.2.1
  have hXa : ∀ q ∈ range x, q.1 ∈ a := by
    rintro _ ⟨s, rfl⟩
    exact (hx s).1.1
  have hXJ {l i : ℕ} (h : (l, i) ∈ range x) : i ∉ J := by
    obtain ⟨s, h⟩ := h
    have h1 := (hx s).1.2.2
    rwa [h] at h1
  have hXi : PartialInj (range x) := by
    rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩
    refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · rw [hne (hx s).1.2.2 (hx s).1.2.1 (show ((x t).1, (x s).2) ∈ g from h ▸ (hx s).1.2.1)]
    · rw [hne (hx s).1.2.2 (hx s).1.2.1 (show ((x t).1, (x s).2) ∈ g from h ▸ (hx t).1.2.1)]
  -- the points whose rows have further members
  let D : Set ℕ := {l | ∃ i j, (l, i) ∈ range x ∧ (l, j) ∈ g ∧ j ∉ J ∧ j ≠ i}
  have hDa : D ⊆ a := fun l ⟨i, _, h, _⟩ ↦ hXa _ h
  have hD : Real N D :=
    STerm.real (.setOf (ex_coded (ex_coded (.and (Term.mem (.prodMk (v 2) (v 1)) (.const hX))
      (.and (Term.mem (.prodMk (v 2) (v 0)) (.const hg)) (.and (.not (hJd (v 0)))
        (.not (Term.eq (v 0) (v 1)))))))))
  obtain ⟨C, hC, hCE⟩ := hs {i | ∃ l, (l, i) ∈ range x}
    (STerm.real (.setOf (ex_coded (Term.mem (.prodMk (v 0) (v 1)) (.const hX)))))
  have hDf : D.Finite := by
    have h1 : Real N (D ∩ C) := STerm.real (.inter (.const hD) (.const hC))
    have h2 : Real N (D \ C) := STerm.real (.inter (.const hD) (STerm.const hC).compl)
    have h3 : (image g (D ∩ C) \ {i | ∃ l, (l, i) ∈ range x}).Finite := by
      have h4 := ((hind _ h1 (inter_subset_left.trans hDa)).trans (hi D hD C hC)).trans
        ((AlmostEq.refl (Φ D)).inter hCE)
      exact (almostEq_iff.mp h4).1.subset fun j hj ↦ ⟨hj.1, fun h ↦ hj.2 h.2⟩
    have h4 : (image g (D \ C) ∩ {i | ∃ l, (l, i) ∈ range x}).Finite :=
      finite_inter hi h0 h2 hC (Set.sdiff_inter_self) (hind _ h2 (sdiff_subset.trans hDa)) hCE
    rw [← inter_union_sdiff D C]
    refine (hcov h3 fun l hl ↦ ?_).union (hcov h4 fun l hl ↦ ?_)
    · obtain ⟨i, j, h5, h6, h7, h8⟩ := hl.1
      refine ⟨hDa hl.1, j, ⟨⟨l, hl, h6⟩, ?_⟩, h7, h6⟩
      rintro ⟨m, t, ht⟩
      obtain ⟨s, hs'⟩ := h5
      have h9 : s = t := hne h7 (by rwa [hs']) (by rw [ht]; exact hXg ⟨t, ht⟩)
      rw [← h9, hs'] at ht
      exact h8 (congrArg Prod.snd ht).symm
    · obtain ⟨i, j, h5, h6, h7, h8⟩ := hl.1
      exact ⟨hDa hl.1, i, ⟨⟨l, hl, hXg h5⟩, l, h5⟩, hXJ h5, hXg h5⟩
  refine ⟨range x, hX, hXi, infinite_range_of_injective fun s t h ↦ ?_, hXg, hXa,
    fun c hc hcX ↦ AlmostEq.trans ?_ (hind c hc fun l hl ↦ ?_)⟩
  · exact hne (hx s).1.2.2 (hx s).1.2.1 (h ▸ (hx s).1.2.1)
  · refine almostEq_iff.mpr ⟨finite_empty.subset ?_, (hJ.union (hDf.biUnion fun l _ ↦
      hgf l)).subset ?_⟩
    · rintro j ⟨⟨l, hl, h⟩, h'⟩
      exact h' ⟨l, hl, hXg h⟩
    · rintro j ⟨⟨l, hl, h⟩, h'⟩
      by_cases h1 : j ∈ J
      · exact .inl h1
      · obtain ⟨i, h2⟩ := hcX l hl
        refine .inr (mem_biUnion (x := l) ⟨i, j, h2, h, h1, fun h3 ↦ h' ⟨l, hl, ?_⟩⟩ h)
        rwa [h3]
  · obtain ⟨j, h⟩ := hcX l hl
    exact hXa _ h

variable {F : ZFSet.{u}}

/-- If a relation in `N` with finite rows induces the function `F` on the subsets of an infinite set
`a`, then a one-to-one partial function in `N`, defined at infinitely many points of `a`, induces
`F` on the subsets of its domain. -/
theorem exists_inducesOn_of_rows
    (hF : ZFSet.IsFunc (powersetIn N ZFSet.omega) (powersetIn N ZFSet.omega) F)
    (hL : LiftsAut (powersetIn N ZFSet.omega) ZFSet.omega F)
    (ha : Real N a) (hai : a.Infinite) (hg : Real N g) (hgf : ∀ l, {j | (l, j) ∈ g}.Finite)
    (hind : ∀ c, Real N c → c ⊆ a → image g c =* TrivialAutomorphisms.ofFun F c) :
    ∃ X, Real N X ∧ InducesOn N F X ∧ X ⊆ g ∧ {q ∈ X | q.1 ∈ a}.Infinite := by
  obtain ⟨-, h2, h3, h4⟩ := mapOf_spec hF hL
  obtain ⟨X, h5, h6, h7, h8, h9, h10⟩ := exists_partialInj_of_rows h2 h3 h4 ha hai hg hgf hind
  exact ⟨X, h5, ⟨h6, h10⟩, h8, h7.mono fun q hq ↦ ⟨hq, h9 q hq⟩⟩

/-- **Locally induced automorphisms are induced.** Let the function `F` in `N` lift an automorphism
of the sets of natural numbers in `N` modulo finite sets. Suppose that each infinite set in `N` has
an infinite subset in `N` on whose subsets `F` is induced by a relation in `N` with finite rows, and
that every one-to-one partial function in `N` inducing `F` on the subsets of its domain is contained
modulo a finite set in a term of the sequence `h` in `N` of one-to-one partial functions. Then `F`
is induced by a relation in `N` with finite rows. -/
theorem exists_inducesMap_of_rows (hFN : F ∈ N)
    (hF : ZFSet.IsFunc (powersetIn N ZFSet.omega) (powersetIn N ZFSet.omega) F)
    (hL : LiftsAut (powersetIn N ZFSet.omega) ZFSet.omega F)
    {h : ℕ → Set (ℕ × ℕ)} (hN : Real N {q : ℕ × ℕ × ℕ | q.2 ∈ h q.1}) (hh : ∀ k, PartialInj (h k))
    (hcov : ∀ X, Real N X → InducesOn N F X → ∃ k, (X \ h k).Finite)
    (hl : ∀ c : Set ℕ, Real N c → c.Infinite → ∃ b g, Real N b ∧ b ⊆ c ∧ b.Infinite ∧ Real N g ∧
      (∀ l, {j | (l, j) ∈ g}.Finite) ∧ ∀ d, Real N d → d ⊆ b →
      image g d =* TrivialAutomorphisms.ofFun F d) :
    ∃ G ∈ N, G ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧
      InducesMap (powersetIn N ZFSet.omega) ZFSet.omega F G := by
  refine exists_inducesMap hFN hF hL hN hh hcov fun c hc hci ↦ ?_
  obtain ⟨b, g, h1, h2, h3, h4, h5, h6⟩ := hl c hc hci
  obtain ⟨X, h7, h8, -, h9⟩ := exists_inducesOn_of_rows hF hL h1 h3 h4 h5 h6
  have hsub : {q ∈ X | q.1 ∈ b} ⊆ {q ∈ X | q.1 ∈ c} := fun q hq ↦ ⟨hq.1, h2 hq.2⟩
  exact ⟨X, h7, h8, h9.mono hsub⟩

end TopologyByExample.TrivialGluing
