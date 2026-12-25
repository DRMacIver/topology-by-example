/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.ContinuousOn
public import Mathlib.Order.WellFounded
public import Mathlib.Data.Set.Card

/-!
# Ranked countable spaces

A rank function on a space is a function `r` with values in a well-ordered set such that each
neighbourhood of a point `x` has points of every rank less than `r x`, and `x` has a neighbourhood
in which all other points have smaller rank. For scattered spaces this is the Cantor–Bendixson rank.

Countable Hausdorff spaces with bases of compact open sets are considered. Two compact open sets
with the same largest rank and the same number of points of this rank are homeomorphic. This is a
form of a theorem of S. Mazurkiewicz and W. Sierpiński, proved by the back and forth method.
This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.RankedSpaces

/-- Compact sets are countable. -/
@[expose] def CountableCompacts (S : Type) [TopologicalSpace S] : Prop :=
  ∀ K : Set S, IsCompact K → K.Countable

/-- Two sets are homeomorphic by means of functions defined on the whole spaces. -/
@[expose] def Eqv {S S' : Type} [TopologicalSpace S] [TopologicalSpace S'] (P : Set S)
    (P' : Set S') : Prop :=
  ∃ (f : S → S') (g : S' → S), MapsTo f P P' ∧ MapsTo g P' P ∧ (∀ x ∈ P, g (f x) = x) ∧
    (∀ y ∈ P', f (g y) = y) ∧ ContinuousOn f P ∧ ContinuousOn g P'

/-- A rank function. -/
structure Ranked {S Λ : Type} [TopologicalSpace S] [LinearOrder Λ] (r : S → Λ) : Prop where
  exists_mem : ∀ x, ∀ V ∈ 𝓝 x, ∀ σ < r x, ∃ y ∈ V, r y = σ
  exists_nhds : ∀ x, ∃ V ∈ 𝓝 x, ∀ y ∈ V, y ≠ x → r y < r x

/-- Every point has arbitrarily small compact open neighbourhoods. -/
@[expose] def CompactOpenBase (S : Type) [TopologicalSpace S] : Prop :=
  ∀ x : S, ∀ V ∈ 𝓝 x, ∃ K ⊆ V, IsCompact K ∧ IsOpen K ∧ x ∈ K

variable {S S' : Type} [TopologicalSpace S] [TopologicalSpace S']

theorem Eqv.symm {P : Set S} {P' : Set S'} (h : Eqv P P') : Eqv P' P := by
  obtain ⟨f, g, h1, h2, h3, h4, h5, h6⟩ := h
  exact ⟨g, f, h2, h1, h4, h3, h6, h5⟩

/-- Homeomorphisms between the members of two disjoint sequences of open sets give a homeomorphism
between their unions, to each of which one limit point may be added. -/
private theorem glue [T2Space S] {D : ℕ → Set S} {D' : ℕ → Set S'} (hD : ∀ n, IsOpen (D n))
    (hDc : ∀ n, IsCompact (D n)) (hD' : ∀ n, IsOpen (D' n))
    (hdis' : Pairwise (Function.onFun Disjoint D'))
    {f : ℕ → S → S'} (hf : ∀ n, MapsTo (f n) (D n) (D' n)) (hfc : ∀ n, ContinuousOn (f n) (D n))
    {P : Set S} {P' : Set S'} {p : S} {p' : S'} (hP' : IsCompact P') (hPD : P = insert p (⋃ n, D n))
    (hPD' : P' = insert p' (⋃ n, D' n)) {F : S → S'} (hF : ∀ n, ∀ x ∈ D n, F x = f n x)
    (hFp : F p = p') : ContinuousOn F P := by
  intro x hx
  rw [hPD] at hx
  have key (x) (n) (hn : x ∈ D n) : ContinuousAt F x := by
    refine ((hfc n).continuousAt ((hD n).mem_nhds hn)).congr ?_
    filter_upwards [(hD n).mem_nhds hn] with y hy
    exact (hF n y hy).symm
  rcases hx with rfl | hx
  swap
  · obtain ⟨n, hn⟩ := mem_iUnion.1 hx
    exact (key x n hn).continuousWithinAt
  by_cases hxD : ∃ n, x ∈ D n
  · obtain ⟨n, hn⟩ := hxD
    exact (key x n hn).continuousWithinAt
  intro V hV
  rw [hFp] at hV
  obtain ⟨V', hV'V, hV', hpV'⟩ := mem_nhds_iff.1 hV
  obtain ⟨E, hE⟩ := (hP'.diff hV').elim_finite_subcover D' hD' (by
    rintro y ⟨hy, hyV⟩
    rw [hPD'] at hy
    rcases hy with rfl | hy
    · exact (hyV hpV').elim
    · exact hy)
  have hW : IsOpen (⋂ n ∈ E, (D n)ᶜ) :=
    isOpen_biInter_finset fun n _ ↦ (hDc n).isClosed.isOpen_compl
  have hxW : x ∈ ⋂ n ∈ E, (D n)ᶜ := mem_iInter₂.2 fun n _ h ↦ hxD ⟨n, h⟩
  refine mem_map.2 ?_
  filter_upwards [mem_nhdsWithin_of_mem_nhds (hW.mem_nhds hxW), self_mem_nhdsWithin] with y hy hyP
  rw [hPD] at hyP
  rcases hyP with rfl | hyP
  · exact hV'V (hFp ▸ hpV')
  obtain ⟨n, hn⟩ := mem_iUnion.1 hyP
  have h1 : F y ∈ D' n := hF n y hn ▸ hf n hn
  by_contra h2
  have h3 : F y ∈ P' \ V' :=
    ⟨hPD' ▸ Or.inr (mem_iUnion.2 ⟨n, h1⟩), fun h ↦ h2 (hV'V h)⟩
  obtain ⟨m, hm, h4⟩ := mem_iUnion₂.1 (hE h3)
  obtain rfl : m = n := by
    by_contra hne
    exact disjoint_left.1 (hdis' hne) h4 h1
  exact mem_iInter₂.1 hy m hm hn

/-- Gluing homeomorphisms between compact open sets. -/
private theorem Eqv.glue [T2Space S] [T2Space S'] {D : ℕ → Set S} {D' : ℕ → Set S'}
    (hD : ∀ n, IsOpen (D n)) (hDc : ∀ n, IsCompact (D n)) (hD' : ∀ n, IsOpen (D' n))
    (hDc' : ∀ n, IsCompact (D' n)) (hdis : Pairwise (Function.onFun Disjoint D))
    (hdis' : Pairwise (Function.onFun Disjoint D')) (h : ∀ n, Eqv (D n) (D' n)) {P : Set S}
    {P' : Set S'} {p : S} {p' : S'} (hP : IsCompact P) (hP' : IsCompact P')
    (hPD : P = insert p (⋃ n, D n)) (hPD' : P' = insert p' (⋃ n, D' n)) (hp : ∀ n, p ∉ D n)
    (hp' : ∀ n, p' ∉ D' n) : Eqv P P' := by
  classical
  choose f g hf hg hgf hfg hfc hgc using h
  let F (x : S) : S' := if h : ∃ n, x ∈ D n then f h.choose x else p'
  let G (y : S') : S := if h : ∃ n, y ∈ D' n then g h.choose y else p
  have hF (n) (x) (hx : x ∈ D n) : F x = f n x := by
    have h : ∃ n, x ∈ D n := ⟨n, hx⟩
    have h1 : h.choose = n := by
      by_contra hne
      exact disjoint_left.1 (hdis hne) h.choose_spec hx
    have h2 : F x = f h.choose x := dite_eq_left h
    rw [h2, h1]
  have hG (n) (y) (hy : y ∈ D' n) : G y = g n y := by
    have h : ∃ n, y ∈ D' n := ⟨n, hy⟩
    have h1 : h.choose = n := by
      by_contra hne
      exact disjoint_left.1 (hdis' hne) h.choose_spec hy
    have h2 : G y = g h.choose y := dite_eq_left h
    rw [h2, h1]
  have hFp : F p = p' := dite_eq_right fun ⟨n, h⟩ ↦ hp n h
  have hGp : G p' = p := dite_eq_right fun ⟨n, h⟩ ↦ hp' n h
  refine ⟨F, G, fun x hx ↦ ?_, fun y hy ↦ ?_, fun x hx ↦ ?_, fun y hy ↦ ?_,
    RankedSpaces.glue hD hDc hD' hdis' hf hfc hP' hPD hPD' hF hFp,
    RankedSpaces.glue hD' hDc' hD hdis hg hgc hP hPD' hPD hG hGp⟩
  · rw [hPD] at hx
    rw [hPD']
    rcases hx with rfl | hx
    · exact Or.inl hFp
    · obtain ⟨n, hn⟩ := mem_iUnion.1 hx
      exact Or.inr (mem_iUnion.2 ⟨n, hF n x hn ▸ hf n hn⟩)
  · rw [hPD'] at hy
    rw [hPD]
    rcases hy with rfl | hy
    · exact Or.inl hGp
    · obtain ⟨n, hn⟩ := mem_iUnion.1 hy
      exact Or.inr (mem_iUnion.2 ⟨n, hG n y hn ▸ hg n hn⟩)
  · rw [hPD] at hx
    rcases hx with rfl | hx
    · rw [hFp, hGp]
    · obtain ⟨n, hn⟩ := mem_iUnion.1 hx
      rw [hF n x hn, hG n _ (hf n hn), hgf n x hn]
  · rw [hPD'] at hy
    rcases hy with rfl | hy
    · rw [hGp, hFp]
    · obtain ⟨n, hn⟩ := mem_iUnion.1 hy
      rw [hG n y hn, hF n _ (hg n hn), hfg n y hn]

section Classification

variable {Λ : Type} [LinearOrder Λ] {r : S → Λ} {r' : S' → Λ}

private theorem eqv_empty (h : Nonempty S) (h' : Nonempty S') :
    Eqv (∅ : Set S) (∅ : Set S') :=
  ⟨fun _ ↦ h'.some, fun _ ↦ h.some, fun _ h ↦ h.elim, fun _ h ↦ h.elim, fun _ h ↦ h.elim,
    fun _ h ↦ h.elim, continuousOn_empty _, continuousOn_empty _⟩

/-- The set `P` is compact and open, and `p` is its only point of largest rank. -/
private structure Top (r : S → Λ) (P : Set S) (p : S) : Prop where
  isCompact : IsCompact P
  isOpen : IsOpen P
  mem : p ∈ P
  lt : ∀ y ∈ P, y ≠ p → r y < r p

private theorem exists_top (hr : Ranked r) (hb : CompactOpenBase S) {x : S} {V : Set S}
    (hV : V ∈ 𝓝 x) : ∃ P ⊆ V, Top r P x := by
  obtain ⟨V', hV', h⟩ := hr.exists_nhds x
  obtain ⟨K, hK, hKc, hKo, hxK⟩ := hb x _ (inter_mem hV hV')
  exact ⟨K, hK.trans inter_subset_left, hKc, hKo, hxK, fun y hy ↦ h y (hK hy).2⟩

/-- The step which covers a point of the first set. -/
private theorem exists_step [T2Space S] [T2Space S'] (hr : Ranked r) (hr' : Ranked r')
    (hb : CompactOpenBase S) (hb' : CompactOpenBase S') {P : Set S} {P' : Set S'} {p : S} {p' : S'}
    (hP : Top r P p) (hP' : Top r' P' p') (hpp : r p = r' p')
    (IH : ∀ q q' Q Q', Top r Q q → Top r' Q' q' → r q = r' q' → r q < r p → Eqv Q Q')
    {A : Set S} {A' : Set S'} (hA : IsClosed A) (hA' : IsClosed A') (hpA' : p' ∉ A') {x : S}
    (hx : x ∈ P) (hxp : x ≠ p) : ∃ (D : Set S) (D' : Set S'), IsCompact D ∧ IsOpen D ∧
      IsCompact D' ∧ IsOpen D' ∧ D ⊆ P \ insert p A ∧ D' ⊆ P' \ insert p' A' ∧ Eqv D D' ∧
        x ∈ A ∪ D := by
  by_cases hxA : x ∈ A
  · exact ⟨∅, ∅, isCompact_empty, isOpen_empty, isCompact_empty, isOpen_empty, empty_subset _,
      empty_subset _, eqv_empty ⟨p⟩ ⟨p'⟩, Or.inl hxA⟩
  have h1 : P \ insert p A ∈ 𝓝 x :=
    (hP.isOpen.sdiff (isClosed_singleton.union hA)).mem_nhds
      ⟨hx, by rintro (h | h); exacts [hxp h, hxA h]⟩
  obtain ⟨D, hD, hDx⟩ := exists_top hr hb h1
  have h2 : r x < r' p' := (hP.lt x hx hxp).trans_eq hpp
  obtain ⟨y, hy, hyr⟩ := hr'.exists_mem p' (P' \ A')
    ((hP'.isOpen.sdiff hA').mem_nhds ⟨hP'.mem, hpA'⟩) _ h2
  have hyp : y ≠ p' := by
    rintro rfl
    exact h2.ne' hyr
  have h3 : P' \ insert p' A' ∈ 𝓝 y :=
    (hP'.isOpen.sdiff (isClosed_singleton.union hA')).mem_nhds
      ⟨hy.1, by rintro (h | h); exacts [hyp h, hy.2 h]⟩
  obtain ⟨D', hD', hDy⟩ := exists_top hr' hb' h3
  exact ⟨D, D', hDx.isCompact, hDx.isOpen, hDy.isCompact, hDy.isOpen, hD, hD',
    IH x y D D' hDx hDy hyr.symm (hP.lt x hx hxp), Or.inr hDx.mem⟩

private theorem eqv_of_top [T2Space S] [T2Space S'] [WellFoundedLT Λ]
    (hc : CountableCompacts S) (hc' : CountableCompacts S') (hr : Ranked r) (hr' : Ranked r')
    (hb : CompactOpenBase S) (hb' : CompactOpenBase S') :
    ∀ ρ, ∀ p p' P P', Top r P p → Top r' P' p' → r p = r' p' → r p = ρ → Eqv P P' := by
  intro ρ
  induction ρ using WellFoundedLT.induction with
  | ind ρ ih =>
  rintro p p' P P' hP hP' hpp rfl
  have IH : ∀ q q' Q Q', Top r Q q → Top r' Q' q' → r q = r' q' → r q < r p → Eqv Q Q' :=
    fun q q' Q Q' h h' h1 h2 ↦ ih _ h2 q q' Q Q' h h' h1 rfl
  have IH' : ∀ q' q Q' Q, Top r' Q' q' → Top r Q q → r' q' = r q → r' q' < r' p' → Eqv Q' Q :=
    fun q' q Q' Q h h' h1 h2 ↦ (IH q q' Q Q' h' h h1.symm (by rwa [hpp, ← h1])).symm
  let St : Type := {A : Set S × Set S' // IsClosed A.1 ∧ IsClosed A.2 ∧ p ∉ A.1 ∧ p' ∉ A.2}
  let Tk : Type := {x // x ∈ P ∧ x ≠ p} ⊕ {x // x ∈ P' ∧ x ≠ p'}
  have hstep (A : St) (t : Option Tk) : ∃ D : Set S × Set S', (IsCompact D.1 ∧ IsOpen D.1 ∧
      IsCompact D.2 ∧ IsOpen D.2 ∧ D.1 ⊆ P \ insert p A.val.1 ∧ D.2 ⊆ P' \ insert p' A.val.2 ∧
        Eqv D.1 D.2) ∧ (∀ x, t = some (Sum.inl x) → x.val ∈ A.val.1 ∪ D.1) ∧
          ∀ x, t = some (Sum.inr x) → x.val ∈ A.val.2 ∪ D.2 := by
    obtain ⟨⟨A, A'⟩, hA, hA', hpA, hpA'⟩ := A
    rcases t with _ | ⟨x, hx, hxp⟩ | ⟨x, hx, hxp⟩
    · exact ⟨(∅, ∅), ⟨isCompact_empty, isOpen_empty, isCompact_empty, isOpen_empty, empty_subset _,
        empty_subset _, eqv_empty ⟨p⟩ ⟨p'⟩⟩, by simp, by simp⟩
    · obtain ⟨D, D', h1, h2, h3, h4, h5, h6, h7, h8⟩ :=
        exists_step hr hr' hb hb' hP hP' hpp IH hA hA' hpA' hx hxp
      refine ⟨(D, D'), ⟨h1, h2, h3, h4, h5, h6, h7⟩, fun y hy ↦ ?_, fun y hy ↦ ?_⟩
      · cases hy
        exact h8
      · cases hy
    · obtain ⟨D, D', h1, h2, h3, h4, h5, h6, h7, h8⟩ :=
        exists_step hr' hr hb' hb hP' hP hpp.symm IH' hA' hA hpA hx hxp
      refine ⟨(D', D), ⟨h3, h4, h1, h2, h6, h5, h7.symm⟩, fun y hy ↦ ?_, fun y hy ↦ ?_⟩
      · cases hy
      · cases hy
        exact h8
  choose D hD hDl hDr using hstep
  have hne : Nonempty (Option Tk) := ⟨none⟩
  have : Countable {x // x ∈ P ∧ x ≠ p} :=
    ((hc P hP.isCompact).mono (s₁ := {x | x ∈ P ∧ x ≠ p}) fun x hx ↦ hx.1).to_subtype
  have : Countable {x // x ∈ P' ∧ x ≠ p'} :=
    ((hc' P' hP'.isCompact).mono (s₁ := {x | x ∈ P' ∧ x ≠ p'}) fun x hx ↦ hx.1).to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat (Option Tk)
  let next (n : ℕ) (A : St) : St := ⟨(A.val.1 ∪ (D A (e n)).1, A.val.2 ∪ (D A (e n)).2),
    A.property.1.union (hD A (e n)).1.isClosed, A.property.2.1.union (hD A (e n)).2.2.1.isClosed,
    fun h ↦ h.elim A.property.2.2.1 fun h ↦ ((hD A (e n)).2.2.2.2.1 h).2 (Or.inl rfl),
    fun h ↦ h.elim A.property.2.2.2 fun h ↦ ((hD A (e n)).2.2.2.2.2.1 h).2 (Or.inl rfl)⟩
  let A (n : ℕ) : St := n.rec ⟨(∅, ∅), isClosed_empty, isClosed_empty, id, id⟩ next
  let C (n : ℕ) : Set S × Set S' := D (A n) (e n)
  have hC (n) := hD (A n) (e n)
  have hsucc (n) : (A (n + 1)).val = ((A n).val.1 ∪ (C n).1, (A n).val.2 ∪ (C n).2) := rfl
  have hmem (n) : (A n).val.1 ⊆ (⋃ m, (C m).1) ∧ (A n).val.2 ⊆ ⋃ m, (C m).2 := by
    induction n with
    | zero => exact ⟨empty_subset _, empty_subset _⟩
    | succ n ih =>
      rw [hsucc]
      exact ⟨union_subset ih.1 (subset_iUnion (fun m ↦ (C m).1) n),
        union_subset ih.2 (subset_iUnion (fun m ↦ (C m).2) n)⟩
  have hlt {m n : ℕ} (h : m < n) : (C m).1 ⊆ (A n).val.1 ∧ (C m).2 ⊆ (A n).val.2 := by
    induction n with
    | zero => exact absurd h m.not_lt_zero
    | succ n ih =>
      rw [hsucc]
      rcases Nat.lt_succ_iff_lt_or_eq.1 h with h | rfl
      · exact ⟨(ih h).1.trans subset_union_left, (ih h).2.trans subset_union_left⟩
      · exact ⟨subset_union_right, subset_union_right⟩
  have hdis : Pairwise (Function.onFun Disjoint fun n ↦ (C n).1) :=
    (pairwise_disjoint_on _).2 fun m n h ↦ disjoint_left.2 fun x hx hx' ↦
      ((hC n).2.2.2.2.1 hx').2 (Or.inr ((hlt h).1 hx))
  have hdis' : Pairwise (Function.onFun Disjoint fun n ↦ (C n).2) :=
    (pairwise_disjoint_on _).2 fun m n h ↦ disjoint_left.2 fun x hx hx' ↦
      ((hC n).2.2.2.2.2.1 hx').2 (Or.inr ((hlt h).2 hx))
  refine Eqv.glue (D := fun n ↦ (C n).1) (D' := fun n ↦ (C n).2) (p := p) (p' := p')
    (fun n ↦ (hC n).2.1) (fun n ↦ (hC n).1) (fun n ↦ (hC n).2.2.2.1) (fun n ↦ (hC n).2.2.1)
    hdis hdis' (fun n ↦ (hC n).2.2.2.2.2.2) hP.isCompact hP'.isCompact ?_ ?_
    (fun n h ↦ ((hC n).2.2.2.2.1 h).2 (Or.inl rfl))
    (fun n h ↦ ((hC n).2.2.2.2.2.1 h).2 (Or.inl rfl))
  · ext x
    constructor
    · intro hx
      by_cases hxp : x = p
      · exact Or.inl hxp
      obtain ⟨n, hn⟩ := he (some (Sum.inl ⟨x, hx, hxp⟩))
      rcases hDl (A n) (e n) _ hn with h | h
      · exact Or.inr ((hmem n).1 h)
      · exact Or.inr (mem_iUnion.2 ⟨n, h⟩)
    · rintro (rfl | hx)
      · exact hP.mem
      · obtain ⟨n, hn⟩ := mem_iUnion.1 hx
        exact ((hC n).2.2.2.2.1 hn).1
  · ext x
    constructor
    · intro hx
      by_cases hxp : x = p'
      · exact Or.inl hxp
      obtain ⟨n, hn⟩ := he (some (Sum.inr ⟨x, hx, hxp⟩))
      rcases hDr (A n) (e n) _ hn with h | h
      · exact Or.inr ((hmem n).2 h)
      · exact Or.inr (mem_iUnion.2 ⟨n, h⟩)
    · rintro (rfl | hx)
      · exact hP'.mem
      · obtain ⟨n, hn⟩ := mem_iUnion.1 hx
        exact ((hC n).2.2.2.2.2.1 hn).1

/-- Disjoint open pieces can be glued. -/
private theorem Eqv.union {A B : Set S} {A' B' : Set S'} (hA : IsOpen A) (hB : IsOpen B)
    (hA' : IsOpen A') (hB' : IsOpen B') (hAB : Disjoint A B) (hAB' : Disjoint A' B')
    (h : Eqv A A') (h' : Eqv B B') : Eqv (A ∪ B) (A' ∪ B') := by
  classical
  have key {S S' : Type} [TopologicalSpace S] [TopologicalSpace S'] {A B : Set S} {f f' : S → S'}
      (hA : IsOpen A) (hB : IsOpen B) (hAB : Disjoint A B) (hf : ContinuousOn f A)
      (hf' : ContinuousOn f' B) : ContinuousOn (fun x ↦ if x ∈ A then f x else f' x) (A ∪ B) := by
    rintro x (hx | hx)
    · refine ContinuousAt.continuousWithinAt ((hf.continuousAt (hA.mem_nhds hx)).congr ?_)
      filter_upwards [hA.mem_nhds hx] with y hy
      exact (ite_eq_left hy).symm
    · refine ContinuousAt.continuousWithinAt ((hf'.continuousAt (hB.mem_nhds hx)).congr ?_)
      filter_upwards [hB.mem_nhds hx] with y hy
      exact (ite_eq_right (disjoint_right.1 hAB hy)).symm
  obtain ⟨f, g, h1, h2, h3, h4, h5, h6⟩ := h
  obtain ⟨f', g', h1', h2', h3', h4', h5', h6'⟩ := h'
  have hn {x} (hx : x ∈ B) : x ∉ A := disjoint_right.1 hAB hx
  have hn' {x} (hx : x ∈ B') : x ∉ A' := disjoint_right.1 hAB' hx
  refine ⟨fun x ↦ if x ∈ A then f x else f' x, fun y ↦ if y ∈ A' then g y else g' y, ?_, ?_, ?_, ?_,
    key hA hB hAB h5 h5', key hA' hB' hAB' h6 h6'⟩
  · rintro x (hx | hx)
    · exact Or.inl (by simpa [hx] using h1 hx)
    · exact Or.inr (by simpa [hn hx] using h1' hx)
  · rintro x (hx | hx)
    · exact Or.inl (by simpa [hx] using h2 hx)
    · exact Or.inr (by simpa [hn' hx] using h2' hx)
  · rintro x (hx | hx)
    · simp [hx, h1 hx, h3 x hx]
    · simp [hn hx, hn' (h1' hx), h3' x hx]
  · rintro x (hx | hx)
    · simp [hx, h2 hx, h4 x hx]
    · simp [hn' hx, hn (h2' hx), h4' x hx]

/-- Compact open sets with the same largest rank and the same number of points of this rank are
homeomorphic. -/
theorem eqv_of_ncard [T2Space S] [T2Space S'] [WellFoundedLT Λ]
    (hc : CountableCompacts S) (hc' : CountableCompacts S') (hr : Ranked r) (hr' : Ranked r')
    (hb : CompactOpenBase S) (hb' : CompactOpenBase S') {ρ : Λ} (n : ℕ) :
    ∀ {P : Set S} {P' : Set S'}, IsCompact P → IsOpen P → IsCompact P' → IsOpen P' →
      (∀ x ∈ P, r x ≤ ρ) → (∀ x ∈ P', r' x ≤ ρ) → {x ∈ P | r x = ρ}.encard = n + 1 →
        {x ∈ P' | r' x = ρ}.encard = n + 1 → Eqv P P' := by
  induction n with
  | zero =>
    intro P P' hP hPo hP' hPo' hle hle' h h'
    rw [Nat.cast_zero, zero_add, encard_eq_one] at h h'
    obtain ⟨p, hp⟩ := h
    obtain ⟨p', hp'⟩ := h'
    have h1 : p ∈ {x ∈ P | r x = ρ} := hp ▸ rfl
    have h1' : p' ∈ {x ∈ P' | r' x = ρ} := hp' ▸ rfl
    refine eqv_of_top hc hc' hr hr' hb hb' ρ p p' P P' ⟨hP, hPo, h1.1, fun y hy hne ↦ ?_⟩
      ⟨hP', hPo', h1'.1, fun y hy hne ↦ ?_⟩ (h1.2.trans h1'.2.symm) h1.2
    · rw [h1.2]
      exact (hle y hy).lt_of_ne fun h ↦ hne (hp.subset ⟨hy, h⟩)
    · rw [h1'.2]
      exact (hle' y hy).lt_of_ne fun h ↦ hne (hp'.subset ⟨hy, h⟩)
  | succ n ih =>
    intro P P' hP hPo hP' hPo' hle hle' h h'
    -- split off one point of largest rank
    have split {S : Type} [TopologicalSpace S] [T2Space S] {r : S → Λ} (hr : Ranked r)
        (hb : CompactOpenBase S) {P : Set S} (hP : IsCompact P) (hPo : IsOpen P)
        (hle : ∀ x ∈ P, r x ≤ ρ) (h : {x ∈ P | r x = ρ}.encard = (n + 1 : ℕ) + 1) :
        ∃ p Q, r p = ρ ∧ Top r Q p ∧ Q ⊆ P ∧ IsCompact (P \ Q) ∧ IsOpen (P \ Q) ∧
          (∀ x ∈ P \ Q, r x ≤ ρ) ∧ {x ∈ P \ Q | r x = ρ}.encard = n + 1 := by
      obtain ⟨p, hp⟩ : {x ∈ P | r x = ρ}.Nonempty := by
        rw [← encard_pos, h]
        exact pos_of_ne_zero (by simp)
      obtain ⟨Q, hQP, hQ⟩ := exists_top hr hb (hPo.mem_nhds hp.1)
      refine ⟨p, Q, hp.2, hQ, hQP, hP.diff hQ.isOpen, hPo.sdiff hQ.isCompact.isClosed,
        fun x hx ↦ hle x hx.1, ?_⟩
      have h2 : {x ∈ P \ Q | r x = ρ} = {x ∈ P | r x = ρ} \ {p} := by
        ext x
        constructor
        · rintro ⟨⟨hx, hxQ⟩, hxr⟩
          refine ⟨⟨hx, hxr⟩, ?_⟩
          rintro rfl
          exact hxQ hQ.mem
        · rintro ⟨⟨hx, hxr⟩, hxp⟩
          exact ⟨⟨hx, fun hxQ ↦ (hQ.lt x hxQ hxp).ne (hxr.trans hp.2.symm)⟩, hxr⟩
      have h3 := encard_sdiff_singleton_add_one hp
      rw [← h2, h] at h3
      exact (ENat.add_left_injective_of_ne_top (by simp)) (h3.trans (by push_cast; rfl))
    obtain ⟨p, Q, hp, hQ, hQP, h1, h2, h3, h4⟩ := split hr hb hP hPo hle h
    obtain ⟨p', Q', hp', hQ', hQP', h1', h2', h3', h4'⟩ := split hr' hb' hP' hPo' hle' h'
    have h5 := Eqv.union hQ.isOpen h2 hQ'.isOpen h2' disjoint_sdiff_right disjoint_sdiff_right
      (eqv_of_top hc hc' hr hr' hb hb' ρ p p' Q Q' hQ hQ' (hp.trans hp'.symm) hp)
      (ih h1 h2 h1' h2' h3 h3' h4 h4')
    rwa [union_sdiff_cancel hQP, union_sdiff_cancel hQP'] at h5

/-- If each point has a neighbourhood in which `l` is smaller at all other points, there is a rank
function which is at most `l`. -/
theorem exists_ranked [WellFoundedLT Λ] {l : S → Λ}
    (hl : ∀ x, ∃ V ∈ 𝓝 x, ∀ y ∈ V, y ≠ x → l y < l x) :
    ∃ r : S → Λ, Ranked r ∧ ∀ x, r x ≤ l x := by
  classical
  -- the set of candidates for the rank
  let R (r : S → Λ) (x : S) (μ : Λ) : Prop :=
    μ ≤ l x ∧ ∃ V ∈ 𝓝 x, ∀ y ∈ V, y ≠ x → l y < l x ∧ r y < μ
  let Fr (x : S) (ih : ∀ y, l y < l x → Λ) : Λ :=
    if h : ∃ μ, R (fun y ↦ if hy : l y < l x then ih y hy else l y) x μ then
      wellFounded_lt.min {μ | R (fun y ↦ if hy : l y < l x then ih y hy else l y) x μ} h else l x
  let r : S → Λ := (InvImage.wf l (wellFounded_lt (α := Λ))).fix Fr
  have hr (x) : r x = Fr x fun y _ ↦ r y := WellFounded.fix_eq _ _ _
  have hR (x μ) : R (fun y ↦ if l y < l x then r y else l y) x μ ↔ R r x μ := by
    refine and_congr_right fun _ ↦ exists_congr fun V ↦ and_congr_right fun _ ↦
      forall₃_congr fun y _ _ ↦ and_congr_right fun h ↦ ?_
    dsimp only
    rw [ite_eq_left h]
  have key (x) : R r x (r x) ∧ ∀ μ < r x, ¬ R r x μ := by
    induction h : l x using WellFoundedLT.induction generalizing x with
    | ind ρ ih =>
    subst h
    let M : Set Λ := {μ | R (fun y ↦ if l y < l x then r y else l y) x μ}
    have hex : M.Nonempty := by
      refine ⟨l x, (hR x _).2 ⟨le_rfl, ?_⟩⟩
      obtain ⟨V, hV, h⟩ := hl x
      exact ⟨V, hV, fun y hy hne ↦
        ⟨h y hy hne, (ih _ (h y hy hne) y rfl).1.1.trans_lt (h y hy hne)⟩⟩
    have h1 : r x = wellFounded_lt.min M hex := (hr x).trans (dite_eq_left hex)
    constructor
    · rw [h1]
      exact (hR x _).1 (wellFounded_lt.min_mem M hex)
    · intro μ hμ h2
      rw [h1] at hμ
      exact wellFounded_lt.not_lt_min M ((hR x μ).2 h2) hμ
  refine ⟨r, ⟨?_, fun x ↦ ?_⟩, fun x ↦ (key x).1.1⟩
  · intro x
    induction h : l x using WellFoundedLT.induction generalizing x with
    | ind ρ ih =>
    subst h
    intro V hV σ hσ
    obtain ⟨V', hV', h1⟩ := (key x).1.2
    have h2 := (key x).2 σ hσ
    have h3 : ∃ y ∈ interior V ∩ interior V', y ≠ x ∧ σ ≤ r y := by
      by_contra! hcon
      refine h2 ⟨hσ.le.trans (key x).1.1, _, inter_mem (interior_mem_nhds.2 hV)
        (interior_mem_nhds.2 hV'), fun y hy hne ↦
          ⟨(h1 y (interior_subset hy.2) hne).1, hcon y hy hne⟩⟩
    obtain ⟨y, hy, hne, hσy⟩ := h3
    rcases hσy.eq_or_lt with h4 | h4
    · exact ⟨y, interior_subset hy.1, h4.symm⟩
    · exact ih _ (h1 y (interior_subset hy.2) hne).1 y rfl V
        (mem_interior_iff_mem_nhds.1 hy.1) σ h4
  · obtain ⟨V, hV, h⟩ := (key x).1.2
    exact ⟨V, hV, fun y hy hne ↦ (h y hy hne).2⟩

end Classification

end TopologyByExample.OpenProblems.Resolved.RankedSpaces
