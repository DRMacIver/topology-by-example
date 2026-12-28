/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.Theorems.TinyBundle004
import Mathlib.Order.Filter.Cocardinal
import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Special tree orders under Martin's axiom

A partial order in which the elements below any given element form a chain is called a tree order
here. Baumgartner, Malitz and Reinhardt (Proc. Nat. Acad. Sci. U.S.A. 67 (1970)) proved that under
`MA(ℵ₁)` a tree order of cardinality at most `ℵ₁` without uncountable chains is a countable union
of antichains. The conditions of the forcing are the finite partial colourings by natural numbers
which give different colours to different comparable elements. The countable chain condition is
proved with a uniform ultrafilter, following Baumgartner.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Cardinal TopologyByExample.SetTheory

namespace TopologyByExample.OpenProblems.Resolved.SpecialOrders

variable {T : Type} [PartialOrder T]

private theorem exists_eventually {I ι : Type} [Finite ι] (U : Ultrafilter I) {p : ι → I → Prop}
    (h : ∀ᶠ α in (U : Filter I), ∃ i, p i α) : ∃ i, ∀ᶠ α in (U : Filter I), p i α := by
  by_contra! hcon
  have h1 : ∀ᶠ α in (U : Filter I), ∀ i, ¬ p i α :=
    eventually_all.mpr hcon
  obtain ⟨α, ⟨i, hi⟩, hα⟩ := (h.and h1).exists
  exact hα i hi

/-- Among uncountably many pairwise disjoint finite sets of the same size in a tree order without
uncountable chains there are two without comparable elements. -/
private theorem exists_incomparable (htree : ∀ x y z : T, x < z → y < z → x ≤ y ∨ y ≤ x)
    (hchain : ∀ C : Set T, IsChain (· ≤ ·) C → C.Countable) {I : Type} [Uncountable I] {n : ℕ}
    (e : I → Fin n → T) (he : ∀ α β i j, e α i = e β j → α = β) :
    ∃ α β, α ≠ β ∧ ∀ i j, ¬ e α i < e β j ∧ ¬ e β j < e α i := by
  by_contra! hcon
  have hne : (cocountable : Filter I).NeBot := by
    refine ⟨fun h ↦ not_countable_univ (α := I) ?_⟩
    have : (∅ : Set I) ∈ (cocountable : Filter I) := h ▸ mem_bot
    simpa using mem_cocountable.mp this
  let U : Ultrafilter I := Ultrafilter.of cocountable
  have hU {s : Set I} (hs : s.Countable) : ∀ᶠ α in (U : Filter I), α ∉ s :=
    Ultrafilter.of_le _ (mem_cocountable.mpr (hs.mono fun _ h ↦ not_not.mp h))
  have hbelow (x : T) : {y | y < x}.Countable :=
    hchain _ fun y hy z hz _ ↦ htree y z x hy hz
  have h1 (α : I) : ∃ i j, ∀ᶠ β in (U : Filter I), e α i < e β j := by
    have h2 : ∀ᶠ β in (U : Filter I), ∃ i j, e α i < e β j := by
      have h3 : ∀ᶠ β in (U : Filter I), ∀ i j, ¬ e β j < e α i := by
        refine eventually_all.mpr fun i ↦ eventually_all.mpr fun j ↦
          hU (s := {β | e β j < e α i}) ?_
        exact (hbelow (e α i)).preimage fun β γ h ↦ he β γ j j h
      filter_upwards [hU (countable_singleton α), h3] with β hβ hβ'
      obtain ⟨i, j, h⟩ := hcon α β (Ne.symm hβ)
      exact ⟨i, j, by_contra fun h' ↦ hβ' i j (h h')⟩
    obtain ⟨i, hi⟩ := exists_eventually U h2
    exact ⟨i, exists_eventually U hi⟩
  choose i j hij using h1
  obtain ⟨i₀, hi₀⟩ := exists_eventually U
    (.of_forall fun α ↦ ⟨i α, rfl⟩ : ∀ᶠ α in (U : Filter I), ∃ i₀, i α = i₀)
  obtain ⟨j₀, hj₀⟩ := exists_eventually U
    (.of_forall fun α ↦ ⟨j α, rfl⟩ : ∀ᶠ α in (U : Filter I), ∃ j₀, j α = j₀)
  let Z : Set I := {α | i α = i₀ ∧ j α = j₀}
  have hZ : ¬ Z.Countable := fun h ↦ by
    obtain ⟨α, hα, h1, h2⟩ := ((hU h).and (hi₀.and hj₀)).exists
    exact hα ⟨h1, h2⟩
  refine hZ (countable_of_injective_of_countable_image (f := fun α ↦ e α i₀)
    (fun α _ β _ h ↦ he α β i₀ i₀ h) (hchain _ ?_))
  rintro _ ⟨α, ⟨rfl, hα⟩, rfl⟩ _ ⟨β, ⟨h1, hβ⟩, rfl⟩ _
  have h2 := hij α
  have h3 := hij β
  rw [hα] at h2
  rw [h1, hβ] at h3
  obtain ⟨γ, h4, h5⟩ := (h2.and h3).exists
  exact htree _ _ _ h4 h5

/-! ### Finite colourings -/

variable (T) in
/-- The finite partial colourings of `T` by natural numbers which give different colours to
different comparable elements, ordered by inclusion. -/
abbrev Cond : Type := {p : Finset (T × ℕ) //
  (∀ a ∈ p, ∀ b ∈ p, a.1 = b.1 → a.2 = b.2) ∧ ∀ a ∈ p, ∀ b ∈ p, a.1 < b.1 → a.2 ≠ b.2}

private theorem exists_uncountable_fiber {α β : Type} [Countable β] {S : Set α}
    (hS : ¬ S.Countable) (φ : α → β) : ∃ b, ¬ {a ∈ S | φ a = b}.Countable := by
  by_contra! h
  exact hS ((countable_iUnion h).mono fun a ha ↦
    mem_iUnion.mpr ⟨φ a, show a ∈ S ∧ φ a = φ a from ⟨ha, rfl⟩⟩)

private theorem ccc (htree : ∀ x y z : T, x < z → y < z → x ≤ y ∨ y ≤ x)
    (hchain : ∀ C : Set T, IsChain (· ≤ ·) C → C.Countable) : CCC (Cond T) := by
  classical
  intro A hA
  by_contra hunc
  have hunc' {B : Set (Cond T)} (hB : ¬ B.Countable) : Cardinal.aleph 1 ≤ #B :=
    Cardinal.aleph_one_le_iff.mpr (not_le.mp fun h ↦ hB (Cardinal.le_aleph0_iff_set_countable.mp h))
  obtain ⟨S, hSA, hS, R, -, hpair⟩ := Morita.exists_deltaSystem Cardinal.isRegular_aleph_one
    Cardinal.aleph0_lt_aleph_one (S := A) (hunc' hunc)
    fun p ↦ p.val.image Prod.fst
  replace hS : ¬ S.Countable := fun h ↦
    (Cardinal.aleph_one_le_iff.mp hS).not_ge (Cardinal.le_aleph0_iff_set_countable.mpr h)
  have hinj : Function.Injective fun x : R × ℕ ↦ ((x.1 : T), x.2) := fun x y h ↦ by
    obtain ⟨h1, h2⟩ := Prod.mk.inj h
    exact Prod.ext (Subtype.ext h1) h2
  let φ (p : Cond T) : Finset (R × ℕ) := p.val.preimage _ hinj.injOn
  obtain ⟨v, hv⟩ := exists_uncountable_fiber hS φ
  let W (p : Cond T) : Finset (T × ℕ) := p.val.filter fun a ↦ a.1 ∉ R
  obtain ⟨n, hn⟩ := exists_uncountable_fiber hv fun p ↦ (W p).card
  obtain ⟨Z, hZ, hZS, hroot, hcard⟩ : ∃ Z : Set (Cond T), ¬ Z.Countable ∧ Z ⊆ S ∧
      (∀ p ∈ Z, ∀ q ∈ Z, ∀ a ∈ p.val, a.1 ∈ R → a ∈ q.val) ∧ ∀ p ∈ Z, (W p).card = n := by
    refine ⟨_, hn, fun p hp ↦ hp.1.1, fun p hp q hq a ha haR ↦ ?_, fun p hp ↦ hp.2⟩
    have h : (⟨a.1, haR⟩, a.2) ∈ φ p := Finset.mem_preimage.mpr ha
    rw [hp.1.2.trans hq.1.2.symm] at h
    exact Finset.mem_preimage.mp h
  have : Uncountable Z := not_countable_iff.mp fun h ↦ hZ (countable_coe_iff.mp h)
  let e (p : Z) (i : Fin n) : T := ((W p.val).equivFinOfCardEq (hcard _ p.property)).symm i |>.val.1
  have he (p : Z) {a : T × ℕ} (ha : a ∈ p.val.val) (haR : a.1 ∉ R) : ∃ i, e p i = a.1 := by
    have h : a ∈ W p.val := Finset.mem_filter.mpr ⟨ha, haR⟩
    exact ⟨(W p.val).equivFinOfCardEq (hcard _ p.property) ⟨a, h⟩, by simp [e]⟩
  have hdisj {p q : Cond T} (hp : p ∈ S) (hq : q ∈ S) (hpq : p ≠ q) {a b : T × ℕ}
      (ha : a ∈ p.val) (hb : b ∈ q.val) (h : a.1 = b.1) : a.1 ∈ R := by
    by_contra haR
    exact Finset.disjoint_left.mp (hpair hp hq hpq)
      (Finset.mem_sdiff.mpr ⟨Finset.mem_image_of_mem _ ha, haR⟩)
      (Finset.mem_sdiff.mpr ⟨h ▸ Finset.mem_image_of_mem _ hb, haR⟩)
  obtain ⟨p, q, hpq, h⟩ := exists_incomparable htree hchain e fun p q i j h ↦ by
    by_contra hpq
    have hi := Finset.mem_filter.mp
      (((W p.val).equivFinOfCardEq (hcard _ p.property)).symm i).property
    have hj := Finset.mem_filter.mp
      (((W q.val).equivFinOfCardEq (hcard _ q.property)).symm j).property
    exact hi.2 (hdisj (hZS p.property) (hZS q.property) (fun h ↦ hpq (Subtype.ext h)) hi.1 hj.1 h)
  have hpq' : p.val ≠ q.val := fun h ↦ hpq (Subtype.ext h)
  refine hA p (hSA (hZS p.property)) q (hSA (hZS q.property)) hpq'
    ⟨⟨p.val.val ∪ q.val.val, fun a ha b hb hab ↦ ?_, fun a ha b hb hab ↦ ?_⟩,
      Finset.subset_union_left, Finset.subset_union_right⟩
  · have key {p q : Cond T} (hp : p ∈ Z) (hq : q ∈ Z) (hpq : p ≠ q) {a b : T × ℕ}
        (ha : a ∈ p.val) (hb : b ∈ q.val) (hab : a.1 = b.1) : a.2 = b.2 :=
      q.property.1 a (hroot p hp q hq a ha (hdisj (hZS hp) (hZS hq) hpq ha hb hab)) b hb hab
    rcases Finset.mem_union.mp ha with ha | ha <;> rcases Finset.mem_union.mp hb with hb | hb
    · exact p.val.property.1 a ha b hb hab
    · exact key p.property q.property hpq' ha hb hab
    · exact key q.property p.property hpq'.symm ha hb hab
    · exact q.val.property.1 a ha b hb hab
  · have key {p q : Z} (h : ∀ i j, ¬ e p i < e q j) {a b : T × ℕ}
        (ha : a ∈ p.val.val) (hb : b ∈ q.val.val) (hab : a.1 < b.1) : a.2 ≠ b.2 := by
      by_cases haR : a.1 ∈ R
      · exact q.val.property.2 a (hroot _ p.property _ q.property a ha haR) b hb hab
      by_cases hbR : b.1 ∈ R
      · exact p.val.property.2 a ha b (hroot _ q.property _ p.property b hb hbR) hab
      obtain ⟨i, hi⟩ := he p ha haR
      obtain ⟨j, hj⟩ := he q hb hbR
      exact (h i j (hi ▸ hj ▸ hab)).elim
    rcases Finset.mem_union.mp ha with ha | ha <;> rcases Finset.mem_union.mp hb with hb | hb
    · exact p.val.property.2 a ha b hb hab
    · exact key (fun i j ↦ (h i j).1) ha hb hab
    · exact key (fun i j ↦ (h j i).2) ha hb hab
    · exact q.val.property.2 a ha b hb hab

/-- Under `MA(ℵ₁)`, a tree order of cardinality at most `ℵ₁` without uncountable chains has a
colouring by natural numbers which gives different colours to different comparable elements. -/
public theorem exists_coloring (hMA : MartinsAxiomKappa (Cardinal.aleph 1))
    (htree : ∀ x y z : T, x < z → y < z → x ≤ y ∨ y ≤ x)
    (hchain : ∀ C : Set T, IsChain (· ≤ ·) C → C.Countable) (hT : #T ≤ Cardinal.aleph 1) :
    ∃ c : T → ℕ, ∀ x y, x < y → c x ≠ c y := by
  classical
  let D (t : T) : Set (Cond T) := {p | ∃ k, (t, k) ∈ p.val}
  have : Nonempty (Cond T) := ⟨⟨∅, by simp, by simp⟩⟩
  obtain ⟨G, ⟨-, hdir, -⟩, hG⟩ := hMA (Cond T) (ccc htree hchain) (range D)
    (by
      rintro _ ⟨t, rfl⟩
      refine ⟨fun p q hpq ⟨k, hk⟩ ↦ ⟨k, hpq hk⟩, fun p ↦ ?_⟩
      by_cases ht : ∃ k, (t, k) ∈ p.val
      · exact ⟨p, ht, le_rfl⟩
      obtain ⟨k, hk⟩ := Infinite.exists_notMem_finset (p.val.image Prod.snd)
      have hk' (a) (ha : a ∈ p.val) : a.2 ≠ k := fun h ↦ hk (h ▸ Finset.mem_image_of_mem _ ha)
      have ht' (a) (ha : a ∈ p.val) : a.1 ≠ t := fun h ↦ ht ⟨a.2, h ▸ ha⟩
      refine ⟨⟨insert (t, k) p.val, fun a ha b hb hab ↦ ?_, fun a ha b hb hab ↦ ?_⟩,
        ⟨k, Finset.mem_insert_self _ _⟩, Finset.subset_insert _ _⟩
      · obtain rfl | ha := Finset.mem_insert.mp ha <;> obtain rfl | hb := Finset.mem_insert.mp hb
        · rfl
        · exact (ht' b hb hab.symm).elim
        · exact (ht' a ha hab).elim
        · exact p.property.1 a ha b hb hab
      · obtain rfl | ha := Finset.mem_insert.mp ha <;> obtain rfl | hb := Finset.mem_insert.mp hb
        · exact (hab.ne rfl).elim
        · exact (hk' b hb).symm
        · exact hk' a ha
        · exact p.property.2 a ha b hb hab)
    (mk_range_le.trans hT)
  choose p hp using fun t ↦ hG (D t) (mem_range_self t)
  choose c hc using fun t ↦ (hp t).2
  refine ⟨c, fun x y hxy ↦ ?_⟩
  obtain ⟨r, -, hx, hy⟩ := hdir _ (hp x).1 _ (hp y).1
  exact r.property.2 _ (hx (hc x)) _ (hy (hc y)) hxy

end TopologyByExample.OpenProblems.Resolved.SpecialOrders
