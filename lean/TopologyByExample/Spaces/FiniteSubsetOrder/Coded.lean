/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteSubsetOrder.Rigid
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Topology.Separation.Basic
import Mathlib.GroupTheory.Perm.Finite
import Mathlib.GroupTheory.OrderOfElement

/-!
# Isolated points indexed by coded sets

We adjoin an isolated point for each element of the group of finite subsets to the four-level
order. Points on the third level are limits of translates of a fixed set of labels. On the
lowest level we use a group topology in which left coordinates are discrete, finitely many
coordinates in a fixed countable set are controlled, and countably many other right
coordinates are controlled.

The labels code every countable subset of the group by uncountably many left indices.
If a homeomorphism fixes the ordered part and moves infinitely many isolated points, choose
an infinite set of moved points disjoint from its image. A translate of the labels contains
this set and misses the image, which contradicts continuity at the corresponding limit point.
Thus every homeomorphism is a translation up to finitely many isolated points and has finite
order.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Topology TopologicalSpace Filter
open scoped symmDiff

namespace TopologyByExample.FiniteSubsetOrder

/-- Indices coding all countable families of finite sets, with a marked countable set. -/
class Coding (I : Type) where
  /-- The family coded by an index. -/
  code : I → Set (Subsets I)
  /-- Coded families are countable. -/
  countable_code : ∀ i, (code i).Countable
  /-- Each countable family has uncountably many codes. -/
  uncountable_fibre : ∀ M : Set (Subsets I), M.Countable → ¬{i | code i = M}.Countable
  /-- Right indices controlled finitely many at a time. -/
  rare : Set I
  /-- The marked set is countable. -/
  countable_rare : rare.Countable
  /-- The marked set is infinite. -/
  infinite_rare : rare.Infinite

/-- The four-level order together with isolated points. -/
inductive Coded (I : Type) where
  /-- A point of the ordered set. -/
  | ordered (p : Point I) : Coded I
  /-- An additional isolated point. -/
  | isolated (d : Subsets I) : Coded I

namespace Coded

variable {I : Type} [LinearOrder I] [Coding I]

/-- Finite sets consisting of a left index and a member of the family it codes. -/
def labels (I : Type) [LinearOrder I] [Coding I] : Set (Subsets I) :=
  {s | ∃ i, Sum.inl i ∈ s ∧ s.erase (Sum.inl i) ∈ Coding.code i}

/-- Two finite sets have the same left elements. -/
def SameLeft (x y : Subsets I) : Prop := ∀ i, Sum.inl i ∈ y ↔ Sum.inl i ∈ x

/-- A set of right indices which a neighbourhood may control. -/
def Small (N : Set I) : Prop := N.Countable ∧ (N ∩ Coding.rare).Finite

omit [LinearOrder I] in
/-- Two sets of controlled indices can be combined. -/
theorem Small.union {M N : Set I} (hM : Small M) (hN : Small N) : Small (M ∪ N) :=
  ⟨hM.1.union hN.1, by rw [union_inter_distrib_right]; exact hM.2.union hN.2⟩

omit [LinearOrder I] in
/-- Any finite set of right indices may be controlled. -/
theorem small_of_finite {N : Set I} (h : N.Finite) : Small N :=
  ⟨h.countable, h.inter_of_left _⟩

instance : TopologicalSpace (Coded I) where
  IsOpen U := (∀ p q, p ≤ q → ordered p ∈ U → ordered q ∈ U) ∧
    (∀ x, ordered ⟨x, 0⟩ ∈ U → ∃ N : Set I, Small N ∧ ∀ y, SameLeft x y →
      (∀ n ∈ N, Sum.inr n ∈ y ↔ Sum.inr n ∈ x) → ordered ⟨y, 0⟩ ∈ U) ∧
    ∀ g, ordered ⟨g, 2⟩ ∈ U → {s ∈ labels I | isolated (g ∆ s) ∉ U}.Finite
  isOpen_univ := ⟨fun _ _ _ _ ↦ trivial, fun _ _ ↦ ⟨∅, small_of_finite finite_empty,
    fun _ _ _ ↦ trivial⟩, fun _ _ ↦ by simp⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun p q h hp ↦ ⟨hU.1 p q h hp.1, hV.1 p q h hp.2⟩, fun x hx ↦ ?_, fun g hg ↦ ?_⟩
    · obtain ⟨N, hN, h⟩ := hU.2.1 x hx.1
      obtain ⟨M, hM, h'⟩ := hV.2.1 x hx.2
      exact ⟨N ∪ M, hN.union hM, fun y hy hn ↦ ⟨h y hy fun n hnN ↦ hn n (Or.inl hnN),
        h' y hy fun n hnM ↦ hn n (Or.inr hnM)⟩⟩
    · refine ((hU.2.2 g hg.1).union (hV.2.2 g hg.2)).subset fun s ⟨hs, h⟩ ↦ ?_
      by_cases h' : isolated (g ∆ s) ∈ U
      · exact Or.inr ⟨hs, fun h'' ↦ h ⟨h', h''⟩⟩
      · exact Or.inl ⟨hs, h'⟩
  isOpen_sUnion S hS := by
    refine ⟨fun p q h ⟨U, hU, hp⟩ ↦ ⟨U, hU, (hS U hU).1 p q h hp⟩, fun x ⟨U, hU, hx⟩ ↦ ?_,
      fun g ⟨U, hU, hg⟩ ↦ ?_⟩
    · obtain ⟨N, hN, h⟩ := (hS U hU).2.1 x hx
      exact ⟨N, hN, fun y hy hn ↦ ⟨U, hU, h y hy hn⟩⟩
    · exact ((hS U hU).2.2 g hg).subset fun s ⟨hs, h⟩ ↦ ⟨hs, fun h' ↦ h ⟨U, hU, h'⟩⟩

/-- The three conditions defining the topology. -/
theorem isOpen_iff {U : Set (Coded I)} : IsOpen U ↔
    (∀ p q, p ≤ q → ordered p ∈ U → ordered q ∈ U) ∧
    (∀ x, ordered ⟨x, 0⟩ ∈ U → ∃ N : Set I, Small N ∧ ∀ y, SameLeft x y →
      (∀ n ∈ N, Sum.inr n ∈ y ↔ Sum.inr n ∈ x) → ordered ⟨y, 0⟩ ∈ U) ∧
    ∀ g, ordered ⟨g, 2⟩ ∈ U → {s ∈ labels I | isolated (g ∆ s) ∉ U}.Finite := Iff.rfl

/-- Any set of isolated points is open. -/
theorem isOpen_isolated (D : Set (Subsets I)) : IsOpen (isolated '' D) := by
  simp [isOpen_iff]

/-- The additional points are open. -/
theorem isOpen_singleton_isolated (d : Subsets I) : IsOpen {(isolated d : Coded I)} := by
  simpa using isOpen_isolated {d}

/-- A set containing the ordered part and all but finitely many isolated points is open. -/
theorem isOpen_of_cofinite {U : Set (Coded I)} (h : ∀ p, ordered p ∈ U)
    (hf : {d | isolated d ∉ U}.Finite) : IsOpen U :=
  ⟨fun _ q _ _ ↦ h q, fun _ _ ↦ ⟨∅, small_of_finite finite_empty, fun _ _ _ ↦ h _⟩,
    fun g _ ↦ (hf.preimage (symmDiff_right_injective g).injOn).subset fun _ hs ↦ hs.2⟩

/-- The additional points are closed. -/
theorem isClosed_singleton_isolated (d : Subsets I) : IsClosed {(isolated d : Coded I)} := by
  rw [← isOpen_compl_iff]
  exact isOpen_of_cofinite (by simp) ((finite_singleton d).subset fun e he ↦ by simpa using he)

/-- Points above a point outside the lowest level, with all isolated points. -/
theorem isOpen_above {p : Point I} (h : p.level ≠ 0) :
    IsOpen (ordered '' Ici p ∪ range isolated : Set (Coded I)) := by
  refine ⟨?_, ?_, ?_⟩
  · rintro q r hqr (⟨q, hq, ⟨⟩⟩ | ⟨_, ⟨⟩⟩)
    exact Or.inl ⟨r, le_trans hq hqr, rfl⟩
  · rintro x (⟨q, hq, ⟨⟩⟩ | ⟨_, ⟨⟩⟩)
    exact absurd (congrArg Point.level (Point.eq_of_le_zero hq rfl)) h
  · exact fun g _ ↦ by simp

/-- A limit point on the third level with its successors and its translated labels. -/
def star (g : Subsets I) : Set (Coded I) :=
  ordered '' Ici ⟨g, 2⟩ ∪ (fun s ↦ isolated (g ∆ s)) '' labels I

/-- The star of a limit point is open. -/
theorem isOpen_star (g : Subsets I) : IsOpen (star g) := by
  refine ⟨?_, ?_, ?_⟩
  · rintro q r hqr (⟨q, hq, ⟨⟩⟩ | ⟨_, _, ⟨⟩⟩)
    exact Or.inl ⟨r, le_trans hq hqr, rfl⟩
  · rintro x (⟨q, hq, ⟨⟩⟩ | ⟨_, _, ⟨⟩⟩)
    exact absurd (congrArg Point.level (Point.eq_of_le_zero hq rfl))
      (show (2 : Fin 4) ≠ 0 by decide)
  · rintro h (⟨q, hq, ⟨⟩⟩ | ⟨_, _, ⟨⟩⟩)
    obtain rfl : g = h := congrArg Point.set (Point.le_of_level_eq hq rfl)
    refine finite_empty.subset fun s ⟨hs, hn⟩ ↦ hn (Or.inr ⟨s, hs, rfl⟩)

/-- Membership in a star is membership in a translate of the labels. -/
theorem isolated_mem_star {g d : Subsets I} : (isolated d : Coded I) ∈ star g ↔
    g ∆ d ∈ labels I := by
  constructor
  · rintro (⟨_, _, ⟨⟩⟩ | ⟨s, hs, ⟨⟩⟩)
    rwa [symmDiff_left_cancel']
  · exact fun h ↦ Or.inr ⟨_, h, by simp only [symmDiff_left_cancel']⟩

omit [Coding I] in
/-- On the lowest level the order condition is the link condition. -/
theorem zero_le_iff {x : Subsets I} {p : Point I} :
    (⟨x, 0⟩ : Point I) ≤ p ↔ Link 0 p.level (x ∆ p.set) := by
  refine ⟨Point.link_of_le, fun h ↦ ?_⟩
  rcases eq_or_ne p.level 0 with h0 | h0
  · left
    rw [h0] at h
    have : x ∆ p.set = ∅ := by simpa [Link] using h
    exact Point.ext (symmDiff_eq_bot.mp this) h0.symm
  · exact Or.inr ⟨by simpa [Fin.pos_iff_ne_zero] using h0, h⟩

omit [LinearOrder I] [Coding I] in
/-- The finite set of right indices in a finite set. -/
theorem finite_right (x : Subsets I) : {n : I | Sum.inr n ∈ x}.Finite :=
  x.finite_toSet.preimage Sum.inr_injective.injOn

omit [Coding I] in
/-- A difference persists in every finite set close enough to the first one. -/
theorem symmDiff_subset_of_agree {x y z : Subsets I} (h : SameLeft x y)
    (hr : ∀ n, Sum.inr n ∈ x ∆ z → (Sum.inr n ∈ y ↔ Sum.inr n ∈ x)) : x ∆ z ⊆ y ∆ z := by
  rintro (i | n) hi
  · simp only [Finset.mem_symmDiff] at hi ⊢
    rwa [h i]
  · have := hr n hi
    simp only [Finset.mem_symmDiff] at hi ⊢
    rwa [this]

/-- Principal lower sets are closed. -/
theorem isClosed_below (p : Point I) : IsClosed (ordered '' Iic p : Set (Coded I)) := by
  rw [← isOpen_compl_iff]
  refine ⟨?_, fun x hx ↦ ?_, fun g _ ↦ by simp⟩
  · rintro q r hqr hq ⟨r, hr, ⟨⟩⟩
    exact hq ⟨q, le_trans hqr hr, rfl⟩
  · refine ⟨_, small_of_finite (finite_right (x ∆ p.set)), fun y hy hn ↦ ?_⟩
    rintro ⟨r, hr, ⟨⟩⟩
    exact hx ⟨_, zero_le_iff.mpr ((zero_le_iff.mp hr).mono (symmDiff_subset_of_agree hy hn)), rfl⟩

/-- On the ordered part, specialization is the given order. -/
theorem specializes_iff {p q : Point I} : (ordered q : Coded I) ⤳ ordered p ↔ p ≤ q := by
  rw [specializes_iff_forall_open]
  constructor
  · intro h
    by_contra hn
    refine h (ordered '' Iic q)ᶜ (isClosed_below q).isOpen_compl ?_ ⟨q, le_refl q, rfl⟩
    rintro ⟨_, hr, ⟨⟩⟩
    exact hn hr
  · exact fun h U hU hp ↦ (isOpen_iff.mp hU).1 p q h hp

/-- Clopen sets contain a whole chain with each ordered point. -/
theorem mem_of_isClopen {U : Set (Coded I)} (h : IsClopen U) {x : Subsets I} {k : Fin 4}
    (hx : ordered ⟨x, k⟩ ∈ U) (l : Fin 4) : ordered ⟨x, l⟩ ∈ U := by
  have h3 := (isOpen_iff.mp h.2).1 _ _ (Point.same_le x (Fin.le_last k)) hx
  exact (specializes_iff.mpr (Point.same_le x (Fin.le_last l))).mem_closed h.1 h3

/-- The simultaneous translation of both parts. -/
def shift (g : Subsets I) : Coded I → Coded I
  | ordered p => ordered (Point.translate g p)
  | isolated d => isolated (g ∆ d)

omit [Coding I] in
/-- Translations are involutions. -/
theorem shift_shift (g : Subsets I) (p : Coded I) : shift g (shift g p) = p := by
  rcases p with p | d
  · exact congrArg ordered (by ext1 <;> simp)
  · exact congrArg isolated (symmDiff_left_cancel' g d)

/-- Translations are continuous. -/
theorem continuous_shift (g : Subsets I) : Continuous (shift g) := by
  refine ⟨fun U hU ↦ ⟨fun p q h hp ↦ hU.1 _ _ ((Point.translate g).monotone h) hp,
    fun x hx ↦ ?_, fun h hh ↦ ?_⟩⟩
  · obtain ⟨N, hN, h⟩ := hU.2.1 _ hx
    refine ⟨N, hN, fun y hy hn ↦ h _ (fun i ↦ ?_) fun n hnN ↦ ?_⟩
    · simp only [Finset.mem_symmDiff, hy i]
    · simp only [Finset.mem_symmDiff, hn n hnN]
  · refine (hU.2.2 _ hh).subset fun s ⟨hs, hn⟩ ↦ ⟨hs, fun h' ↦ hn ?_⟩
    change isolated (g ∆ (h ∆ s)) ∈ U
    rwa [← symmDiff_assoc]

/-- Translation as a homeomorphism. -/
def translate (g : Subsets I) : Coded I ≃ₜ Coded I where
  toFun := shift g
  invFun := shift g
  left_inv := shift_shift g
  right_inv := shift_shift g
  continuous_toFun := continuous_shift g
  continuous_invFun := continuous_shift g

/-- The four levels and the isolated points represent all homeomorphism orbits. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace (Coded I) := by
  refine ⟨Finite.of_surjective (α := Option (Fin 4))
    (fun k ↦ Quotient.mk (homeoOrbitSetoid (Coded I))
      (k.elim (isolated ∅) fun k ↦ ordered ⟨∅, k⟩)) fun q ↦ ?_⟩
  obtain ⟨⟨x, k⟩ | d, rfl⟩ := Quotient.exists_rep q
  · exact ⟨some k, Quotient.sound ⟨translate x, congrArg ordered
      (Point.ext (symmDiff_bot x) rfl)⟩⟩
  · exact ⟨none, Quotient.sound ⟨translate d, congrArg isolated (symmDiff_bot d)⟩⟩

/-- Homeomorphisms preserve the ordered part. -/
theorem exists_ordered (f : Coded I ≃ₜ Coded I) (p : Point I) :
    ∃ q, f (ordered p) = ordered q := by
  rcases h : f (ordered p) with q | d
  · exact ⟨q, rfl⟩
  exfalso
  have hc : IsClopen (f ⁻¹' {isolated d}) :=
    ⟨(isClosed_singleton_isolated d).preimage f.continuous,
      (isOpen_singleton_isolated d).preimage f.continuous⟩
  have hp : (ordered ⟨p.set, p.level⟩ : Coded I) ∈ f ⁻¹' {isolated d} := h
  have := f.injective ((mem_of_isClopen hc hp 0).trans (mem_of_isClopen hc hp 1).symm)
  exact absurd (congrArg Point.level (ordered.inj this)) (show (0 : Fin 4) ≠ 1 by decide)

/-- The action of a homeomorphism on the ordered part is a translation. -/
theorem exists_translate [WellFoundedLT I] (f : Coded I ≃ₜ Coded I) :
    ∃ g, ∀ p, f (ordered p) = ordered (Point.translate g p) := by
  choose a ha using exists_ordered f
  choose b hb using exists_ordered f.symm
  let φ : Point I ≃o Point I :=
    { toFun := a
      invFun := b
      left_inv := fun p ↦ ordered.inj (by rw [← hb, ← ha, f.symm_apply_apply])
      right_inv := fun p ↦ ordered.inj (by rw [← ha, ← hb, f.apply_symm_apply])
      map_rel_iff' := fun {p q} ↦ by
        change a p ≤ a q ↔ p ≤ q
        rw [← specializes_iff, ← ha, ← ha, f.isInducing.specializes_iff, specializes_iff] }
  obtain ⟨g, hg⟩ := Point.eq_translate φ
  exact ⟨g, fun p ↦ (ha p).trans (congrArg (fun ψ : Point I ≃o Point I ↦ ordered (ψ p)) hg)⟩

/-- An infinite set of moved points has an infinite subset disjoint from its image. -/
private theorem exists_infinite_disjoint {A : Type*} (δ : A → A) (hδ : Injective δ) {E : Set A}
    (hE : E.Infinite) (hm : ∀ e ∈ E, δ e ≠ e) :
    ∃ M ⊆ E, M.Infinite ∧ ∀ a ∈ M, δ a ∉ M := by
  obtain ⟨M, hM⟩ := zorn_subset {M : Set A | M ⊆ E ∧ ∀ a ∈ M, δ a ∉ M} fun c hc hch ↦ by
    refine ⟨⋃₀ c, ⟨sUnion_subset fun s hs ↦ (hc hs).1, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
    rintro a ⟨s, hs, ha⟩ ⟨t, ht, hat⟩
    rcases hch.total hs ht with h | h
    · exact (hc ht).2 a (h ha) hat
    · exact (hc hs).2 a ha (h hat)
  refine ⟨M, hM.prop.1, fun hfin ↦ hE ?_, hM.prop.2⟩
  refine (hfin.union ((hfin.preimage hδ.injOn).union (hfin.image δ))).subset fun e he ↦ ?_
  by_contra hn
  simp only [mem_union, mem_preimage, mem_image, not_or, not_exists, not_and] at hn
  refine hn.1 (hM.le_of_ge ⟨insert_subset he hM.prop.1, ?_⟩ (subset_insert e M)
    (mem_insert e M))
  rintro a (rfl | ha) (h | h)
  · exact hm _ he h
  · exact hn.2.1 h
  · exact hn.2.2 a ha h
  · exact hM.prop.2 a ha h

/-- A homeomorphism fixing the ordered part moves finitely many isolated points. -/
theorem finite_moved (h : Coded I ≃ₜ Coded I) (hfix : ∀ p, h (ordered p) = ordered p)
    (δ : Subsets I → Subsets I) (hδ : ∀ d, h (isolated d) = isolated (δ d)) :
    {d | δ d ≠ d}.Finite := by
  by_contra hinf
  have hinj : Injective δ := fun a b hab ↦
    isolated.inj (h.injective (by rw [hδ, hδ, hab]))
  obtain ⟨M', -, hM', hdis'⟩ := exists_infinite_disjoint δ hinj hinf fun _ h ↦ h
  obtain ⟨M, hMM', hMc, hM⟩ := hM'.exists_subset_countable_infinite
  have hdis : ∀ a ∈ M, δ a ∉ M := fun a ha h ↦ hdis' a (hMM' ha) (hMM' h)
  let J : Set I := {i | ∃ c ∈ δ '' M, Sum.inl i ∈ c}
  have hJ : J.Countable := countable_left (hMc.image δ)
  have hbad : ((J ∪ {i | ∃ c ∈ M, Sum.inl i ∈ c}) ∪
      {i | ∃ c ∈ ⋃ j ∈ J, Coding.code j, Sum.inl i ∈ c}).Countable :=
    (hJ.union (countable_left hMc)).union
      (countable_left (hJ.biUnion fun j _ ↦ Coding.countable_code j))
  obtain ⟨i, hi, hib⟩ : ∃ i, Coding.code i = M ∧ i ∉ ((J ∪ {i | ∃ c ∈ M, Sum.inl i ∈ c}) ∪
      {i | ∃ c ∈ ⋃ j ∈ J, Coding.code j, Sum.inl i ∈ c}) := by
    by_contra! hall
    exact Coding.uncountable_fibre M hMc (hbad.mono hall)
  simp only [mem_union, not_or] at hib
  obtain ⟨⟨hi1, hi2⟩, hi3⟩ := hib
  have hins {d : Subsets I} (hd : Sum.inl i ∉ d) : ({Sum.inl i} : Subsets I) ∆ d =
      insert (Sum.inl i) d := by
    ext y
    by_cases hy : y = Sum.inl i <;> simp_all [Finset.mem_symmDiff]
  have hin : ∀ e ∈ M, ({Sum.inl i} : Subsets I) ∆ e ∈ labels I := by
    intro e he
    have hie : Sum.inl i ∉ e := fun h ↦ hi2 ⟨e, he, h⟩
    rw [hins hie]
    exact ⟨i, Finset.mem_insert_self _ _, by rwa [Finset.erase_insert hie, hi]⟩
  have hout : ∀ e ∈ M, ({Sum.inl i} : Subsets I) ∆ δ e ∉ labels I := by
    intro e he hl
    have hie : Sum.inl i ∉ δ e := fun h ↦ hi1 ⟨_, mem_image_of_mem δ he, h⟩
    rw [hins hie] at hl
    obtain ⟨j, hj, hc⟩ := hl
    rcases Finset.mem_insert.mp hj with hji | hj
    · obtain rfl := Sum.inl_injective hji
      rw [Finset.erase_insert hie, hi] at hc
      exact hdis e he hc
    · have hij : i ≠ j := by rintro rfl; exact hie hj
      refine hi3 ⟨_, mem_iUnion₂.mpr ⟨j, ⟨_, mem_image_of_mem δ he, hj⟩, hc⟩, ?_⟩
      simp [hij]
  have hopen := (isOpen_star ({Sum.inl i} : Subsets I)).preimage h.continuous
  have hfin := (isOpen_iff.mp hopen).2.2 {Sum.inl i} (by
    rw [mem_preimage, hfix]
    exact Or.inl ⟨_, le_refl (_ : Point I), rfl⟩)
  refine hM ((hfin.image (({Sum.inl i} : Subsets I) ∆ ·)).subset fun e he ↦
    ⟨_, ⟨hin e he, ?_⟩, symmDiff_left_cancel' _ e⟩)
  rw [symmDiff_left_cancel', mem_preimage, hδ, isolated_mem_star]
  exact hout e he

/-- A permutation moving finitely many points has finite order. -/
private theorem exists_pow_eq_one {A : Type*} (δ : Equiv.Perm A) (h : {a | δ a ≠ a}.Finite) :
    ∃ n, 0 < n ∧ δ ^ n = 1 := by
  classical
  have : Finite {a // δ a ≠ a} := h.to_subtype
  let ρ := δ.subtypePerm (p := fun a ↦ δ a ≠ a) fun a ↦ by simp
  refine ⟨orderOf ρ, orderOf_pos ρ, ?_⟩
  have he : Equiv.Perm.ofSubtype ρ = δ :=
    Equiv.Perm.ofSubtype_subtypePerm (fun a ↦ by simp) fun _ h ↦ h
  calc
    δ ^ orderOf ρ = Equiv.Perm.ofSubtype ρ ^ orderOf ρ := by rw [he]
    _ = 1 := by rw [← map_pow, pow_orderOf_eq_one, map_one]

/-- Every homeomorphism has finite order. -/
theorem torsion [WellFoundedLT I] : TorsionHomeomorphismGroup (Coded I) := by
  refine ⟨fun f ↦ ?_⟩
  obtain ⟨g, hg⟩ := exists_translate f
  let h := f.trans f
  have hfix (p : Point I) : h (ordered p) = ordered p := by
    change f (f (ordered p)) = _
    rw [hg, hg]
    exact shift_shift g (ordered p)
  have hiso (k : Coded I ≃ₜ Coded I) (hk : ∀ p, k (ordered p) = ordered p) (d : Subsets I) :
      ∃ e, k (isolated d) = isolated e := by
    rcases he : k (isolated d) with p | e
    · exact absurd (k.injective (he.trans (hk p).symm)) (by simp)
    · exact ⟨e, rfl⟩
  have hfix' (p : Point I) : h.symm (ordered p) = ordered p := by
    rw [Homeomorph.symm_apply_eq, hfix]
  choose a ha using hiso h hfix
  choose b hb using hiso h.symm hfix'
  let δ : Equiv.Perm (Subsets I) :=
    ⟨a, b, fun d ↦ isolated.inj (by rw [← hb, ← ha, h.symm_apply_apply]),
      fun d ↦ isolated.inj (by rw [← ha, ← hb, h.apply_symm_apply])⟩
  obtain ⟨n, hn, hδ⟩ := exists_pow_eq_one δ (finite_moved h hfix a ha)
  refine ⟨2 * n, by omega, ?_⟩
  rw [iterate_mul]
  change h^[n] = id
  funext p
  rcases p with p | d
  · exact iterate_fixed (hfix p) n
  · have hit (m : ℕ) : h^[m] (isolated d) = isolated ((δ ^ m) d) := by
      induction m with
      | zero => rfl
      | succ m ih => rw [iterate_succ_apply', ih, ha, pow_succ']; rfl
    rw [hit, hδ]
    rfl

end Coded

end TopologyByExample.FiniteSubsetOrder
