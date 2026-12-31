/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSplitting.Transfer
import Mathlib.Data.Set.Finite.Lemmas
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Constructing generic filters agreeing on a set of tests

Work with pairs of conditions satisfying a relation that can be maintained while
meeting a dense set on either side. A test passes in both generic filters if
forcing the test on one side implies compatibility with it on the other.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler

/-- A decreasing sequence meeting countably many requirements. The order may be a
preorder only on the chosen type of states. -/
theorem exists_chain_meeting {X I : Type*} [Countable I] [Nonempty I]
    {r : X → X → Prop} (refl : ∀ x, r x x) (tr : ∀ x y z, r x y → r y z → r x z)
    (D : I → X → Prop) (dense : ∀ i x, ∃ y, r y x ∧ D i y) (a : X) :
    ∃ s : ℕ → X, s 0 = a ∧ (∀ m n, m ≤ n → r (s n) (s m)) ∧ ∀ i, ∃ n, D i (s n) := by
  obtain ⟨e, he⟩ := exists_surjective_nat I
  choose next le hit using dense
  let s : ℕ → X := fun n ↦ Nat.rec a (fun k x ↦ next (e k) x) n
  refine ⟨s, rfl, fun m n h ↦ ?_, fun i ↦ ?_⟩
  · induction h with
    | refl => exact refl _
    | step _ ih => exact tr _ _ _ (le _ _) ih
  · obtain ⟨n, rfl⟩ := he i
    exact ⟨n + 1, hit _ _⟩

namespace Pairing

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {O R S K p q : ZFSet.{u}} {C : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The two requirements on the first projection of a relation between conditions. -/
structure Projects (V : Set ZFSet.{u}) (O R S K : ZFSet.{u}) (C : ZFSet.{u} → ZFSet.{u} → Prop) :
    Prop where
  /-- Extend on both sides so as to meet a dense set on the first. -/
  meet : ∀ p ∈ O, ∀ q ∈ O, C p q → ∀ D ∈ V, (∀ a ∈ O, ∃ b ∈ D, ZFSet.pair b a ∈ R) →
    ∃ r ∈ D, ∃ s, ZFSet.pair r p ∈ R ∧ ZFSet.pair s q ∈ S ∧ C r s
  /-- A test forced by the first condition is possible on the other side. -/
  test : ∀ p ∈ O, ∀ q ∈ O, C p q → ∀ i ∈ K, ZFSet.pair p i ∈ R →
    ∃ b, ZFSet.pair b q ∈ S ∧ ZFSet.pair b i ∈ S

private def Dense (V : Set ZFSet.{u}) (O R : ZFSet.{u}) : Set ZFSet.{u} :=
  {D ∈ V | ∀ a ∈ O, ∃ b ∈ D, ZFSet.pair b a ∈ R}

private noncomputable def generated (O R : ZFSet.{u}) (s : ℕ → ZFSet.{u}) :=
  ZFSet.sep (fun x ↦ ∃ n, ZFSet.pair (s n) x ∈ R) O

omit [TransitiveModel V] in
private theorem generic (hr : IsPre O R) (s : ℕ → ZFSet.{u}) (hs : ∀ n, s n ∈ O)
    (h : ∀ m n, m ≤ n → ZFSet.pair (s n) (s m) ∈ R)
    (hd : ∀ D : Dense V O R, ∃ n, ∃ b ∈ D.val, ZFSet.pair (s n) b ∈ R) :
    IsGenericSet V O R (generated O R s) ∧ ∀ n, s n ∈ generated O R s := by
  have he (n) : s n ∈ generated O R s := ZFSet.mem_sep.mpr ⟨hs n, n, hr.refl _ (hs n)⟩
  refine ⟨⟨ZFSet.sep_subset, ZFSet.mem_sep.mpr ⟨hr.zero, 0, hr.top _ (hs 0)⟩,
    fun a ha b hab ↦ ?_, fun a ha b hb ↦ ?_, fun D hD hd' ↦ ?_⟩, he⟩
  · obtain ⟨n, hn⟩ := (ZFSet.mem_sep.mp ha).2
    exact ZFSet.mem_sep.mpr ⟨hr.right hab, n, hr.trans _ _ _ hn hab⟩
  · obtain ⟨m, hm⟩ := (ZFSet.mem_sep.mp ha).2
    obtain ⟨n, hn⟩ := (ZFSet.mem_sep.mp hb).2
    exact ⟨_, he (max m n), hr.trans _ _ _ (h _ _ (le_max_left _ _)) hm,
      hr.trans _ _ _ (h _ _ (le_max_right _ _)) hn⟩
  · obtain ⟨n, b, hb, hn⟩ := hd ⟨D, hD, hd'⟩
    exact ⟨b, ZFSet.mem_sep.mpr ⟨hr.right hn, n, hn⟩, hb⟩

/-- Whenever the left side forces the test `i`, the right side is compatible with `j`. -/
def Test (O R S : ZFSet.{u}) (C : ZFSet.{u} → ZFSet.{u} → Prop) (i j : ZFSet.{u}) : Prop :=
  ∀ p ∈ O, ∀ q ∈ O, C p q → ZFSet.pair p i ∈ R → ∃ b, ZFSet.pair b q ∈ S ∧ ZFSet.pair b j ∈ S

private theorem transfer_test (ho : O ∈ W) (hs : S ∈ W) (hr : IsPre O S)
    (a b : ℕ → ZFSet.{u}) (ha : ∀ n, a n ∈ O) (hb : ∀ n, b n ∈ O) (hc : ∀ n, C (a n) (b n))
    (hr' : IsPre O R)
    (chain : ∀ m n, m ≤ n → ZFSet.pair (a n) (a m) ∈ R ∧ ZFSet.pair (b n) (b m) ∈ S)
    (hd : IsGenericSet W O S (generated O S b)) {i j : ZFSet.{u}} (hj : j ∈ O)
    (ht : Test O R S C i j) (hi : i ∈ generated O R a) : j ∈ generated O S b := by
  obtain ⟨m, hm⟩ := (ZFSet.mem_sep.mp hi).2
  have hjv := trans ho hj
  let D := ZFSet.sep (fun x ↦ ZFSet.pair x j ∈ S ∨
    ¬∃ y ∈ O, ZFSet.pair y x ∈ S ∧ ZFSet.pair y j ∈ S) O
  have hD : D ∈ W := sep_mem_of_definable (by zfdef) ho
  obtain ⟨x, hx, hxD⟩ := hd.meets D hD fun z hz ↦ by
    by_cases he : ∃ y ∈ O, ZFSet.pair y z ∈ S ∧ ZFSet.pair y j ∈ S
    · obtain ⟨y, hy, h1, h2⟩ := he
      exact ⟨y, ZFSet.mem_sep.mpr ⟨hy, .inl h2⟩, h1⟩
    · exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, .inr he⟩, hr.refl _ hz⟩
  refine hd.up _ hx _ ((ZFSet.mem_sep.mp hxD).2.resolve_right fun hn ↦ ?_)
  obtain ⟨n, hn'⟩ := (ZFSet.mem_sep.mp hx).2
  obtain ⟨y, hy, hyi⟩ := ht _ (ha (max m n)) _ (hb _) (hc _)
    (hr'.trans _ _ _ (chain _ _ (le_max_left m n)).1 hm)
  exact hn ⟨y, hr.left hy, hr.trans _ _ _ hy
    (hr.trans _ _ _ (chain _ _ (le_max_right m n)).2 hn'), hyi⟩

/-- Two generic filters simultaneously passing all tests in both directions. -/
theorem exists_tested (hv : V.Countable) (hw : W.Countable)
    (hov : O ∈ V) (how : O ∈ W) (hrv : R ∈ V) (hsw : S ∈ W)
    (hr : IsPre O R) (hs : IsPre O S)
    (h : Projects V O R S K C) (h' : Projects W O S R K (flip C))
    (hp : p ∈ O) (hq : q ∈ O) (hc : C p q) :
    ∃ g g', IsGenericSet V O R g ∧ IsGenericSet W O S g' ∧ p ∈ g ∧ q ∈ g' ∧
      (∀ i, ∀ j ∈ O, Test O R S C i j → i ∈ g → j ∈ g') ∧
      (∀ i, ∀ j ∈ O, Test O S R (flip C) i j → i ∈ g' → j ∈ g) := by
  let X := {x : ZFSet.{u} × ZFSet.{u} // x.1 ∈ O ∧ x.2 ∈ O ∧ C x.1 x.2}
  let L (x y : X) := ZFSet.pair x.val.1 y.val.1 ∈ R ∧ ZFSet.pair x.val.2 y.val.2 ∈ S
  have : Countable (Dense V O R) :=
    (show (Dense V O R).Countable from hv.mono fun _ h ↦ h.1).to_subtype
  have : Countable (Dense W O S) :=
    (show (Dense W O S).Countable from hw.mono fun _ h ↦ h.1).to_subtype
  have : Nonempty (Dense V O R) := ⟨⟨O, hov, fun i hi ↦ ⟨i, hi, hr.refl _ hi⟩⟩⟩
  let D : Dense V O R ⊕ Dense W O S → X → Prop
    | .inl d, x => x.val.1 ∈ d.val
    | .inr d, x => x.val.2 ∈ d.val
  have hd (d) (x : X) : ∃ y, L y x ∧ D d y := by
    rcases x with ⟨⟨a, b⟩, ha, hb, hab⟩
    rcases d with d | d
    · obtain ⟨r, hdr, s, h1, h2, h3⟩ := h.meet _ ha _ hb hab _ d.property.1 d.property.2
      exact ⟨⟨(r, s), hr.left h1, hs.left h2, h3⟩, ⟨h1, h2⟩, hdr⟩
    · obtain ⟨s, hds, r, h2, h1, h3⟩ := h'.meet _ hb _ ha hab _ d.property.1 d.property.2
      exact ⟨⟨(r, s), hr.left h1, hs.left h2, h3⟩, ⟨h1, h2⟩, hds⟩
  obtain ⟨s, h0, hchain, hh⟩ := exists_chain_meeting (r := L)
    (fun x ↦ ⟨hr.refl _ x.property.1, hs.refl _ x.property.2.1⟩)
    (fun _ _ _ e f ↦ ⟨hr.trans _ _ _ e.1 f.1, hs.trans _ _ _ e.2 f.2⟩) D hd
    ⟨(p, q), hp, hq, hc⟩
  let a n := (s n).val.1
  let b n := (s n).val.2
  have ha (n) : a n ∈ O := (s n).property.1
  have hb (n) : b n ∈ O := (s n).property.2.1
  obtain ⟨hg, hga⟩ := generic hr a ha (fun _ _ h ↦ (hchain _ _ h).1) (V := V)
    fun d ↦ by
      obtain ⟨n, hn⟩ := hh (.inl d)
      exact ⟨n, a n, hn, hr.refl _ (ha n)⟩
  obtain ⟨hg', hgb⟩ := generic hs b hb (fun _ _ h ↦ (hchain _ _ h).2) (V := W)
    fun d ↦ by
      obtain ⟨n, hn⟩ := hh (.inr d)
      exact ⟨n, b n, hn, hs.refl _ (hb n)⟩
  refine ⟨_, _, hg, hg', ?_, ?_, fun _ _ hj ↦ ?_, fun _ _ hj ↦ ?_⟩
  · simpa only [a, h0] using hga 0
  · simpa only [b, h0] using hgb 0
  · exact transfer_test how hsw hs a b ha hb (fun n ↦ (s n).property.2.2) hr hchain hg' hj
  · exact transfer_test hov hrv hr b a hb ha (fun n ↦ (s n).property.2.2) hs
      (fun _ _ h ↦ (hchain _ _ h).symm) hg hj

/-- A pair of generic filters agreeing on all tests in `K`. -/
theorem exists_generics (hv : V.Countable) (hw : W.Countable)
    (hov : O ∈ V) (how : O ∈ W) (hrv : R ∈ V) (hsw : S ∈ W)
    (hr : IsPre O R) (hs : IsPre O S) (hk : K ⊆ O)
    (h : Projects V O R S K C) (h' : Projects W O S R K (flip C))
    (hp : p ∈ O) (hq : q ∈ O) (hc : C p q) :
    ∃ g g', IsGenericSet V O R g ∧ IsGenericSet W O S g' ∧ p ∈ g ∧ q ∈ g' ∧
      ∀ i ∈ K, i ∈ g ↔ i ∈ g' := by
  obtain ⟨g, g', hg, hg', hp', hq', hl, hr⟩ :=
    exists_tested hv hw hov how hrv hsw hr hs h h' hp hq hc
  exact ⟨g, g', hg, hg', hp', hq', fun i hi ↦
    ⟨hl i i (hk hi) (fun _ ha _ hb hc ↦ h.test _ ha _ hb hc i hi),
      hr i i (hk hi) (fun _ ha _ hb hc ↦ h'.test _ ha _ hb hc i hi)⟩⟩

/-- One way of matching conditions of two preorders. A refinement in the first order
can be matched while retaining the old partner as an upper bound in the second. -/
structure Transport (O R S : ZFSet.{u}) (C : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  total : ∀ p ∈ O, ∃ q ∈ O, C p q
  extend : ∀ p ∈ O, ∀ q ∈ O, C p q → ∀ i ∈ O, ∀ j ∈ O, C i j → ZFSet.pair p i ∈ R →
    ∃ b, ZFSet.pair b q ∈ S ∧ ZFSet.pair b j ∈ S ∧ C p b

/-- Equality of semantic values across two presentations gives transport immediately
when it respects the order on the nose. -/
theorem Transport.of_le (hs : IsPre O S) (ht : ∀ p ∈ O, ∃ q ∈ O, C p q)
    (h : ∀ p ∈ O, ∀ q ∈ O, C p q → ∀ i ∈ O, ∀ j ∈ O, C i j → ZFSet.pair p i ∈ R →
      ZFSet.pair q j ∈ S) : Transport O R S C :=
  ⟨ht, fun p hp q hq hc i hi j hj hf he ↦
    ⟨q, hs.refl q hq, h p hp q hq hc i hi j hj hf he, hc⟩⟩

omit [TransitiveModel V] in
private theorem Transport.projects (h : Transport O R S C) (hr : IsPre O R) :
    Projects V O R S ∅ C where
  meet i hi j hj hc D _ hd := by
    obtain ⟨p, hp, hpi⟩ := hd i hi
    obtain ⟨q, hq, hf⟩ := h.total p (hr.left hpi)
    obtain ⟨b, -, hb, hg⟩ := h.extend p (hr.left hpi) q hq hf i hi j hj hc hpi
    exact ⟨p, hp, b, hpi, hb, hg⟩
  test _ _ _ _ _ _ hi := (ZFSet.notMem_empty _ hi).elim

private theorem Transport.test (h : Transport O R S C) (hp : p ∈ O) (hq : q ∈ O)
    (hc : C p q) : Test O R S C p q := fun i hi j hj hf he ↦
  let ⟨b, h1, h2, _⟩ := h.extend i hi j hj hf p hp q hq hc he
  ⟨b, h1, h2⟩

/-- A pair of generic filters agreeing on every pair of matching codes. -/
theorem Transport.exists_pair (h : Transport O R S C) (h' : Transport O S R (flip C))
    (hv : V.Countable) (hw : W.Countable)
    (hov : O ∈ V) (how : O ∈ W) (hrv : R ∈ V) (hsw : S ∈ W)
    (hr : IsPre O R) (hs : IsPre O S)
    (start : ∃ i j, ZFSet.pair i p ∈ R ∧ ZFSet.pair j q ∈ S ∧ C i j) :
    ∃ g g', IsGenericSet V O R g ∧ IsGenericSet W O S g' ∧ p ∈ g ∧ q ∈ g' ∧
      ∀ i ∈ O, ∀ j ∈ O, C i j → (i ∈ g ↔ j ∈ g') := by
  obtain ⟨i, j, hip, hjq, hc⟩ := start
  obtain ⟨g, g', hg, hg', hi, hj, hl, hr⟩ :=
    exists_tested hv hw hov how hrv hsw hr hs (h.projects hr) (h'.projects hs)
      (hr.left hip) (hs.left hjq) hc
  exact ⟨g, g', hg, hg', hg.up i hi p hip, hg'.up j hj q hjq, fun a ha b hb hm ↦
    ⟨hl a b hb (h.test ha hb hm), hr b a ha (h'.test hb ha hm)⟩⟩

section Family

variable {ι J : Type*} [Finite ι] [Nonempty ι] [Countable J]
  {V : ι → Set ZFSet.{u}} [∀ i, TransitiveModel (V i)] {R : ι → ZFSet.{u}}
  {A : (ι → ZFSet.{u}) → Prop}

/-- Construct finitely many generic filters meeting additional countably many
joint requests. The starting tuple and cofinally many tuples in the filters
satisfy `A`. Every filter sees the same conditions of `K`. -/
theorem exists_family (hv : ∀ i, (V i).Countable) (ho : ∀ i, O ∈ V i)
    (hr : ∀ i, R i ∈ V i) (pre : ∀ i, IsPre O (R i))
    (meet : ∀ x, (∀ i, x i ∈ O) → A x → ∀ i, ∀ D ∈ V i,
      (∀ a ∈ O, ∃ b ∈ D, ZFSet.pair b a ∈ R i) →
      ∃ y, (∀ j, ZFSet.pair (y j) (x j) ∈ R j) ∧ A y ∧
        ∃ b ∈ D, ZFSet.pair (y i) b ∈ R i)
    (test : ∀ x, (∀ i, x i ∈ O) → A x → ∀ i j, ∀ t ∈ K,
      ZFSet.pair (x i) t ∈ R i → ∃ b, ZFSet.pair b (x j) ∈ R j ∧ ZFSet.pair b t ∈ R j)
    (D : J → (ι → ZFSet.{u}) → Prop)
    (dense : ∀ x, (∀ i, x i ∈ O) → A x → ∀ k,
      ∃ y, (∀ j, ZFSet.pair (y j) (x j) ∈ R j) ∧ A y ∧ D k y)
    {p : ι → ZFSet.{u}} (hp : ∀ i, p i ∈ O) (ha : A p) :
    ∃ g : ι → ZFSet.{u}, (∀ i, IsGenericSet (V i) O (R i) (g i)) ∧
      (∀ i, p i ∈ g i) ∧ (∀ i j, ∀ t ∈ K, t ∈ g i → t ∈ g j) ∧
      (∀ x : ι → ZFSet.{u}, (∀ i, x i ∈ g i) → ∃ y, (∀ i, y i ∈ g i) ∧
        (∀ i, ZFSet.pair (y i) (x i) ∈ R i) ∧ A y) ∧
      ∀ k, ∃ x, (∀ i, x i ∈ g i) ∧ D k x := by
  let X := {x : ι → ZFSet.{u} // (∀ i, x i ∈ O) ∧ A x}
  let L (x y : X) := ∀ i, ZFSet.pair (x.val i) (y.val i) ∈ R i
  have : ∀ i, Countable (Dense (V i) O (R i)) :=
    fun i ↦ (show (Dense (V i) O (R i)).Countable from (hv i).mono fun _ h ↦ h.1).to_subtype
  have : Nonempty ((Σ i, Dense (V i) O (R i)) ⊕ J) := by
    obtain ⟨i⟩ := ‹Nonempty ι›
    exact ⟨.inl ⟨i, O, ho i, fun _ h ↦ ⟨_, h, (pre i).refl _ h⟩⟩⟩
  let tasks : (Σ i, Dense (V i) O (R i)) ⊕ J → X → Prop
    | .inl d, x => ∃ b ∈ d.2.val, ZFSet.pair (x.val d.1) b ∈ R d.1
    | .inr k, x => D k x.val
  have step d (x : X) : ∃ y, L y x ∧ tasks d y := by
    rcases d with ⟨i, d⟩ | k
    · obtain ⟨y, h, a, b⟩ := meet _ x.property.1 x.property.2 i _ d.property.1 d.property.2
      exact ⟨⟨y, fun j ↦ (pre j).left (h j), a⟩, h, b⟩
    · obtain ⟨y, h, a, b⟩ := dense _ x.property.1 x.property.2 k
      exact ⟨⟨y, fun j ↦ (pre j).left (h j), a⟩, h, b⟩
  obtain ⟨s, h0, chain, hit⟩ := exists_chain_meeting (r := L)
    (fun x i ↦ (pre i).refl _ (x.property.1 i))
    (fun _ _ _ f g i ↦ (pre i).trans _ _ _ (f i) (g i)) tasks step ⟨p, hp, ha⟩
  let a (i : ι) (n : ℕ) := (s n).val i
  have hs (i n) : a i n ∈ O := (s n).property.1 i
  have hg (i) := generic (pre i) (a i) (hs i) (fun _ _ h ↦ chain _ _ h i)
    (V := V i) fun d ↦ hit (.inl ⟨i, d⟩)
  refine ⟨fun i ↦ generated O (R i) (a i), fun i ↦ (hg i).1, fun i ↦ ?_, ?_, ?_, ?_⟩
  · have e : a i 0 = p i := by simp [a, h0]
    exact e ▸ (hg i).2 0
  · intro i j t ht hi
    let C (b c : ZFSet.{u}) := ∃ x, (∀ k, x k ∈ O) ∧ A x ∧ x i = b ∧ x j = c
    have tt : Test O (R i) (R j) C t t := by
      rintro b - c - ⟨x, hx, ax, rfl, rfl⟩
      exact test x hx ax i j t ht
    exact transfer_test (ho j) (hr j) (pre j) (a i) (a j) (hs i) (hs j)
      (fun n ↦ ⟨_, (s n).property.1, (s n).property.2, rfl, rfl⟩) (pre i)
      (fun _ _ h ↦ ⟨chain _ _ h i, chain _ _ h j⟩) (hg j).1 (ZFSet.mem_sep.mp hi).1 tt hi
  · intro x hx
    choose n hn using fun i ↦ (ZFSet.mem_sep.mp (hx i)).2
    obtain ⟨j, -, hj⟩ := Set.exists_max_image Set.univ n Set.finite_univ Set.univ_nonempty
    exact ⟨_, fun i ↦ (hg i).2 (n j), fun i ↦ (pre i).trans _ _ _
      (chain _ _ (hj i trivial) i) (hn i), (s (n j)).property.2⟩
  · intro k
    obtain ⟨n, hn⟩ := hit (.inr k)
    exact ⟨_, fun i ↦ (hg i).2 n, hn⟩

end Family

end Pairing
end TopologyByExample.Forcing
