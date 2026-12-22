/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finset.SymmDiff
public import Mathlib.Order.WellFounded
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Set.Countable
import Mathlib.Order.InitialSeg
import Mathlib.Tactic.FinCases

/-!
# A four-level order with only translations as symmetries

Let `I` be a well-ordered set and let `G` be the group of finite subsets of `I ⊕ I` under
symmetric difference. We order `G × {0, 1, 2, 3}` so that consecutive levels record equality in
`G`, while the longer steps record three relations: differing by one left element, by one right
element, and by a pair consisting of a left element `i` and a right element `j ≥ i`.

An automorphism preserves the levels. It therefore acts by one permutation of `G`, which
preserves the three relations. The first two make it a translation followed by a permutation
of the indices. The third recovers the order of `I`, and a well-order has no nontrivial
automorphism.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function
open scoped symmDiff

namespace TopologyByExample.FiniteSubsetOrder

variable {I : Type} [LinearOrder I]

/-- Finite subsets of two copies of the index set. -/
abbrev Subsets (I : Type) := Finset (I ⊕ I)

/-- A single left element. -/
def IsLeft (d : Subsets I) : Prop := ∃ i, d = {Sum.inl i}

/-- A single right element. -/
def IsRight (d : Subsets I) : Prop := ∃ j, d = {Sum.inr j}

/-- A left element and a right element which is at least as large. -/
def IsPair (d : Subsets I) : Prop := ∃ i j, i ≤ j ∧ d = {Sum.inl i, Sum.inr j}

/-- Adding a set twice has no effect. -/
theorem symmDiff_left_cancel' (x y : Subsets I) : x ∆ (x ∆ y) = y :=
  symmDiff_symmDiff_cancel_left x y

/-- Translations preserve differences. -/
theorem symmDiff_translate (g x y : Subsets I) : (g ∆ x) ∆ (g ∆ y) = x ∆ y := by
  rw [symmDiff_comm g x, symmDiff_assoc, symmDiff_symmDiff_cancel_left]

/-- Sets at distance one from two neighbours of `w` are the other corners of the square. -/
private theorem square {w z : Subsets I} {a b : I ⊕ I} (hab : a ≠ b)
    {p q : I ⊕ I} (hp : z ∆ (w ∆ {a}) = {p}) (hq : z ∆ (w ∆ {b}) = {q}) :
    z = w ∨ z = (w ∆ {a}) ∆ {b} := by
  have h : ({p} : Subsets I) ∆ {q} = {a} ∆ {b} := by
    rw [← hp, ← hq, symmDiff_translate, symmDiff_translate]
  have ha : a = p ∨ a = q := by
    have : a ∈ ({p} : Subsets I) ∆ {q} := by rw [h]; simp [Finset.mem_symmDiff, hab]
    simp only [Finset.mem_symmDiff, Finset.mem_singleton] at this
    tauto
  have hb : b = p ∨ b = q := by
    have : b ∈ ({p} : Subsets I) ∆ {q} := by rw [h]; simp [Finset.mem_symmDiff, hab.symm]
    simp only [Finset.mem_symmDiff, Finset.mem_singleton] at this
    tauto
  have hz : z = (w ∆ {a}) ∆ {p} := by
    rw [← hp, symmDiff_comm z, symmDiff_symmDiff_cancel_left]
  rcases ha with rfl | rfl
  · left
    rw [hz, symmDiff_assoc, symmDiff_self, symmDiff_bot]
  · rcases hb with rfl | rfl
    · exact Or.inr hz
    · exact absurd rfl hab

/-- A map preserving single differences and the empty set permutes the indices. -/
private theorem image_of_singletons (τ : Subsets I → Subsets I) (π : I ⊕ I → I ⊕ I)
    (hτ : Injective τ) (h0 : τ ∅ = ∅) (h1 : ∀ j, τ {j} = {π j})
    (hd : ∀ x y j, x ∆ y = {j} → ∃ k, τ x ∆ τ y = {k}) (x : Subsets I) :
    τ x = x.image π := by
  have hπ : Injective π := fun a b h ↦ Finset.singleton_injective
    (hτ (by rw [h1, h1, h]))
  induction hn : x.card using Nat.strong_induction_on generalizing x with
  | _ n ih =>
  rcases x.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
  · simpa using h0
  by_cases hs : x = {a}
  · rw [hs, h1, Finset.image_singleton]
  obtain ⟨b, hb, hba⟩ : ∃ b ∈ x, b ≠ a := by
    by_contra! h
    exact hs (Finset.eq_singleton_iff_unique_mem.mpr ⟨ha, h⟩)
  let w := (x.erase a).erase b
  have haw : a ∉ w := by simp [w]
  have hbw : b ∉ w := by simp [w]
  have hbxa : b ∈ x.erase a := Finset.mem_erase.mpr ⟨hba, hb⟩
  have hxw : x = insert a (insert b w) := by
    rw [Finset.insert_erase hbxa, Finset.insert_erase ha]
  have hcard : x.card = w.card + 2 := by
    rw [hxw, Finset.card_insert_of_notMem (by simp [hba.symm, haw]),
      Finset.card_insert_of_notMem hbw]
  have hins {c : I ⊕ I} {u : Subsets I} (hc : c ∉ u) : insert c u = u ∆ {c} := by
    ext y
    by_cases hy : y = c <;> simp_all [Finset.mem_symmDiff]
  have hw := ih w.card (by omega) w rfl
  have hwa := ih (insert a w).card (by rw [Finset.card_insert_of_notMem haw]; omega) _ rfl
  have hwb := ih (insert b w).card (by rw [Finset.card_insert_of_notMem hbw]; omega) _ rfl
  have hna : π a ∉ w.image π := by simpa [hπ.eq_iff] using haw
  have hnb : π b ∉ w.image π := by simpa [hπ.eq_iff] using hbw
  rw [Finset.image_insert, hins hna] at hwa
  rw [Finset.image_insert, hins hnb] at hwb
  have hxa : x ∆ insert a w = {b} := by
    rw [hxw]; ext y
    by_cases h1 : y = a <;> by_cases h2 : y = b <;> simp_all [Finset.mem_symmDiff]
  have hxb : x ∆ insert b w = {a} := by
    rw [hxw]; ext y
    by_cases h1 : y = a <;> by_cases h2 : y = b <;> simp_all [Finset.mem_symmDiff]
  obtain ⟨p, hp⟩ := hd _ _ _ hxa
  obtain ⟨q, hq⟩ := hd _ _ _ hxb
  rw [hwa] at hp
  rw [hwb] at hq
  rcases square (hπ.ne hba.symm) hp hq with h | h
  · have : x = w := hτ (h.trans hw.symm)
    rw [this] at ha
    exact absurd ha haw
  · have hn : π b ∉ insert (π a) (w.image π) := by
      rw [Finset.mem_insert, not_or]
      exact ⟨hπ.ne hba, hnb⟩
    rw [h, hxw, Finset.image_insert, Finset.image_insert, ← hins hna, ← hins hn,
      Finset.insert_comm]

section WellOrder

variable [WellFoundedLT I]

/-- A permutation preserving the three relations and the empty set is the identity. -/
private theorem fixed_eq_id (τ : Subsets I ≃ Subsets I) (h0 : τ ∅ = ∅)
    (hl : ∀ x y, IsLeft (x ∆ y) ↔ IsLeft (τ x ∆ τ y))
    (hr : ∀ x y, IsRight (x ∆ y) ↔ IsRight (τ x ∆ τ y))
    (hp : ∀ x y, IsPair (x ∆ y) ↔ IsPair (τ x ∆ τ y)) (x : Subsets I) : τ x = x := by
  have hem (y : Subsets I) : (∅ : Subsets I) ∆ y = y := bot_symmDiff y
  have hl' (y : Subsets I) : IsLeft y ↔ IsLeft (τ y) := by simpa only [h0, hem] using hl ∅ y
  have hr' (y : Subsets I) : IsRight y ↔ IsRight (τ y) := by simpa only [h0, hem] using hr ∅ y
  have hp' (y : Subsets I) : IsPair y ↔ IsPair (τ y) := by simpa only [h0, hem] using hp ∅ y
  choose a ha using fun i : I ↦ (hl' {Sum.inl i}).mp ⟨i, rfl⟩
  choose b hb using fun i : I ↦ (hr' {Sum.inr i}).mp ⟨i, rfl⟩
  have key := image_of_singletons τ (Sum.map a b) τ.injective h0
    (by rintro (i | i); exacts [ha i, hb i]) (by
      rintro u v (j | j) h
      · obtain ⟨k, hk⟩ := (hl u v).mp ⟨j, h⟩
        exact ⟨_, hk⟩
      · obtain ⟨k, hk⟩ := (hr u v).mp ⟨j, h⟩
        exact ⟨_, hk⟩)
  have hai : Injective a := fun i j h ↦ by
    have := τ.injective ((ha i).trans ((congrArg (fun t ↦ ({Sum.inl t} : Subsets I)) h).trans
      (ha j).symm))
    simpa using this
  have has : Surjective a := fun i ↦ by
    obtain ⟨y, hy⟩ := τ.surjective {Sum.inl i}
    obtain ⟨j, rfl⟩ := (hl' y).mpr ⟨i, hy⟩
    exact ⟨j, by simpa using (ha j).symm.trans hy⟩
  have hbs : Surjective b := fun i ↦ by
    obtain ⟨y, hy⟩ := τ.surjective {Sum.inr i}
    obtain ⟨j, rfl⟩ := (hr' y).mpr ⟨i, hy⟩
    exact ⟨j, by simpa using (hb j).symm.trans hy⟩
  have hpair (i j : I) : IsPair ({Sum.inl i, Sum.inr j} : Subsets I) ↔ i ≤ j := by
    constructor
    · rintro ⟨i', j', h, he⟩
      have h1 : Sum.inl i ∈ ({Sum.inl i', Sum.inr j'} : Subsets I) := he ▸ by simp
      have h2 : Sum.inr j ∈ ({Sum.inl i', Sum.inr j'} : Subsets I) := he ▸ by simp
      simp only [Finset.mem_insert, Finset.mem_singleton, Sum.inl.injEq, reduceCtorEq, or_false,
        Sum.inr.injEq, false_or] at h1 h2
      rwa [h1, h2]
    · exact fun h ↦ ⟨i, j, h, rfl⟩
  have hab (i j : I) : i ≤ j ↔ a i ≤ b j := by
    rw [← hpair, hp', key, Finset.image_insert, Finset.image_singleton]
    exact hpair _ _
  have hmono (i i' : I) : a i ≤ a i' ↔ i ≤ i' := by
    constructor
    · intro h
      exact (hab i i').mpr (h.trans ((hab i' i').mp le_rfl))
    · intro h
      obtain ⟨j, hj⟩ := hbs (a i')
      rw [← hj, ← hab]
      exact h.trans ((hab i' j).mpr hj.ge)
  let e : I ≃o I := ⟨Equiv.ofBijective a ⟨hai, has⟩, fun {i j} ↦ hmono i j⟩
  have hae (i : I) : a i = i := by
    have : e = OrderIso.refl I := Subsingleton.elim _ _
    exact congrArg (fun f : I ≃o I ↦ f i) this
  have hbe (j : I) : b j = j := by
    apply le_antisymm
    · exact (hab _ _).mpr (by rw [hae])
    · have := (hab j j).mp le_rfl
      rwa [hae] at this
  rw [key]
  have : Sum.map a b = id := by
    funext t
    rcases t with t | t <;> simp [hae, hbe]
  rw [this, Finset.image_id]

/-- A permutation preserving the three relations is a translation. -/
theorem translation_of_relations (σ : Subsets I ≃ Subsets I)
    (hl : ∀ x y, IsLeft (x ∆ y) ↔ IsLeft (σ x ∆ σ y))
    (hr : ∀ x y, IsRight (x ∆ y) ↔ IsRight (σ x ∆ σ y))
    (hp : ∀ x y, IsPair (x ∆ y) ↔ IsPair (σ x ∆ σ y)) (x : Subsets I) : σ x = σ ∅ ∆ x := by
  let t : Subsets I ≃ Subsets I :=
    ⟨fun x ↦ σ ∅ ∆ x, fun x ↦ σ ∅ ∆ x, symmDiff_left_cancel' _, symmDiff_left_cancel' _⟩
  have h := fixed_eq_id (σ.trans t) (symmDiff_self _)
    (fun x y ↦ by
      change _ ↔ IsLeft ((σ ∅ ∆ σ x) ∆ (σ ∅ ∆ σ y))
      rw [symmDiff_translate]; exact hl x y)
    (fun x y ↦ by
      change _ ↔ IsRight ((σ ∅ ∆ σ x) ∆ (σ ∅ ∆ σ y))
      rw [symmDiff_translate]; exact hr x y)
    (fun x y ↦ by
      change _ ↔ IsPair ((σ ∅ ∆ σ x) ∆ (σ ∅ ∆ σ y))
      rw [symmDiff_translate]; exact hp x y) x
  change σ ∅ ∆ σ x = x at h
  conv_rhs => rw [← h]
  rw [symmDiff_left_cancel']

end WellOrder

/-- The differences allowed between a point at level `a` and a higher point at level `b`. -/
def Link (a b : Fin 4) (d : Subsets I) : Prop :=
  d = ∅ ∨ (a = 0 ∧ 2 ≤ b ∧ IsLeft d) ∨ (a ≤ 1 ∧ b = 3 ∧ IsRight d) ∨ (a = 0 ∧ b = 3 ∧ IsPair d)

/-- Four copies of the group of finite subsets. -/
@[ext]
structure Point (I : Type) where
  /-- The finite set. -/
  set : Subsets I
  /-- The level. -/
  level : Fin 4

namespace Point

/-- Longer differences are allowed on longer steps. -/
theorem link_mono {a b c d : Fin 4} (hab : a ≤ b) (hcd : c ≤ d) {s : Subsets I}
    (h : Link b c s) : Link a d s := by
  rcases h with h | ⟨h1, h2, h⟩ | ⟨h1, h2, h⟩ | ⟨h1, h2, h⟩
  · exact Or.inl h
  · exact Or.inr (Or.inl ⟨by omega, by omega, h⟩)
  · exact Or.inr (Or.inr (Or.inl ⟨by omega, by omega, h⟩))
  · exact Or.inr (Or.inr (Or.inr ⟨by omega, by omega, h⟩))

/-- Two consecutive steps cannot both have nonempty difference. -/
private theorem link_trans {a b c : Fin 4} (hab : a < b) (hbc : b < c) {s t : Subsets I}
    (hs : Link a b s) (ht : Link b c t) : Link a c (s ∆ t) := by
  by_cases h : s = ∅
  · rw [h, ← Finset.bot_eq_empty, bot_symmDiff]
    exact link_mono hab.le le_rfl ht
  by_cases h' : t = ∅
  · rw [h', ← Finset.bot_eq_empty, symmDiff_bot]
    exact link_mono le_rfl hbc.le hs
  exfalso
  simp only [Link, h, h', false_or] at hs ht
  omega

instance : PartialOrder (Point I) where
  le p q := p = q ∨ (p.level < q.level ∧ Link p.level q.level (p.set ∆ q.set))
  le_refl p := Or.inl rfl
  le_trans p q r := by
    rintro (rfl | ⟨h, hd⟩) (rfl | ⟨h', hd'⟩)
    · exact Or.inl rfl
    · exact Or.inr ⟨h', hd'⟩
    · exact Or.inr ⟨h, hd⟩
    · refine Or.inr ⟨h.trans h', ?_⟩
      have := link_trans h h' hd hd'
      rwa [symmDiff_assoc, symmDiff_left_cancel'] at this
  le_antisymm p q := by
    rintro (h | ⟨h, -⟩) (h' | ⟨h', -⟩)
    · exact h
    · exact h
    · exact h'.symm
    · exact absurd h' h.asymm

/-- Comparable points are equal or joined by a link. -/
theorem le_def {p q : Point I} :
    p ≤ q ↔ p = q ∨ (p.level < q.level ∧ Link p.level q.level (p.set ∆ q.set)) := Iff.rfl

/-- Levels increase strictly. -/
theorem level_lt {p q : Point I} (h : p < q) : p.level < q.level := by
  rcases h.le with rfl | h'
  · exact absurd h (lt_irrefl _)
  · exact h'.1

/-- Points on the same level are incomparable. -/
theorem le_of_level_eq {p q : Point I} (h : p ≤ q) (hl : p.level = q.level) : p = q := by
  rcases h with h | h
  · exact h
  · exact absurd hl h.1.ne

/-- The copies of one finite set form a chain. -/
theorem same_le (x : Subsets I) {a b : Fin 4} (h : a ≤ b) : (⟨x, a⟩ : Point I) ≤ ⟨x, b⟩ := by
  rcases h.eq_or_lt with rfl | h
  · exact le_rfl
  · exact Or.inr ⟨h, Or.inl (symmDiff_self x)⟩

/-- Translation by a finite set. -/
def translate (g : Subsets I) : Point I ≃o Point I where
  toFun p := ⟨g ∆ p.set, p.level⟩
  invFun p := ⟨g ∆ p.set, p.level⟩
  left_inv p := by simp
  right_inv p := by simp
  map_rel_iff' {p q} := by
    simp only [Equiv.coe_fn_mk, le_def, symmDiff_translate, Point.ext_iff]
    simp

/-- Translation adds a fixed set. -/
@[simp] theorem translate_set (g : Subsets I) (p : Point I) :
    (translate g p).set = g ∆ p.set := rfl

/-- Translation keeps the level. -/
@[simp] theorem translate_level (g : Subsets I) (p : Point I) :
    (translate g p).level = p.level := rfl

/-- Automorphisms cannot lower the level. -/
private theorem level_le (φ : Point I ≃o Point I) (p : Point I) :
    p.level ≤ (φ p).level := by
  obtain ⟨x, k⟩ := p
  have hs (a b : Fin 4) (h : a < b) : (φ ⟨x, a⟩).level < (φ ⟨x, b⟩).level :=
    level_lt (φ.strictMono ((same_le x h.le).lt_of_ne fun he ↦ h.ne (congrArg level he)))
  have h01 := hs 0 1 (by decide)
  have h12 := hs 1 2 (by decide)
  have h23 := hs 2 3 (by decide)
  fin_cases k <;> simp <;> omega

/-- Automorphisms preserve the level. -/
theorem level_eq (φ : Point I ≃o Point I) (p : Point I) : (φ p).level = p.level :=
  le_antisymm (by simpa using level_le φ.symm (φ p)) (level_le φ p)

/-- Consecutive levels only link equal sets. -/
private theorem set_step (φ : Point I ≃o Point I) (x : Subsets I) {a b : Fin 4}
    (h : a < b) (hl : ∀ d : Subsets I, Link a b d → d = ∅) :
    (φ ⟨x, a⟩).set = (φ ⟨x, b⟩).set := by
  rcases φ.monotone (same_le x h.le) with he | ⟨-, he⟩
  · rw [he]
  · rw [level_eq, level_eq] at he
    exact symmDiff_eq_bot.mp (hl _ he)

section Automorphisms

variable [WellFoundedLT I]

/-- The translations are the only automorphisms. -/
theorem eq_translate (φ : Point I ≃o Point I) : ∃ g, φ = translate g := by
  have h01 (x) := set_step φ x (a := 0) (b := 1) (by decide) (by simp [Link])
  have h12 (x) := set_step φ x (a := 1) (b := 2) (by decide) (by simp [Link])
  have h23 (x) := set_step φ x (a := 2) (b := 3) (by decide) (by simp [Link])
  have hset (x : Subsets I) (k : Fin 4) : (φ ⟨x, k⟩).set = (φ ⟨x, 0⟩).set := by
    fin_cases k
    · rfl
    · exact (h01 x).symm
    · exact ((h01 x).trans (h12 x)).symm
    · exact ((h01 x).trans ((h12 x).trans (h23 x))).symm
  have hφ (x : Subsets I) (k : Fin 4) : φ ⟨x, k⟩ = ⟨(φ ⟨x, 0⟩).set, k⟩ :=
    Point.ext (hset x k) (level_eq φ _)
  let σ : Subsets I ≃ Subsets I := Equiv.ofBijective (fun x ↦ (φ ⟨x, 0⟩).set) <| by
    constructor
    · intro x y h
      have : φ ⟨x, 0⟩ = φ ⟨y, 0⟩ := Point.ext h ((level_eq φ ⟨x, 0⟩).trans (level_eq φ ⟨y, 0⟩).symm)
      exact congrArg set (φ.injective this)
    · intro y
      refine ⟨(φ.symm ⟨y, 0⟩).set, ?_⟩
      have : (⟨(φ.symm ⟨y, 0⟩).set, 0⟩ : Point I) = φ.symm ⟨y, 0⟩ :=
        Point.ext rfl (level_eq φ.symm ⟨y, 0⟩).symm
      simp only [this, OrderIso.apply_symm_apply]
  have hlink (x y : Subsets I) {a b : Fin 4} (h : a < b) :
      Link a b (x ∆ y) ↔ Link a b (σ x ∆ σ y) := by
    have := φ.le_iff_le (x := ⟨x, a⟩) (y := ⟨y, b⟩)
    rw [hφ x a, hφ y b, le_def, le_def] at this
    change _ ↔ Link a b ((φ ⟨x, 0⟩).set ∆ (φ ⟨y, 0⟩).set)
    simpa [h, h.ne, Point.ext_iff] using this.symm
  have hempty (x y : Subsets I) : x ∆ y = ∅ ↔ σ x ∆ σ y = ∅ := by
    rw [← Finset.bot_eq_empty, symmDiff_eq_bot, symmDiff_eq_bot, σ.injective.eq_iff]
  have nl (d : Subsets I) (h : IsLeft d) : d ≠ ∅ := by
    rintro rfl
    obtain ⟨i, hi⟩ := h
    exact (Finset.singleton_nonempty _).ne_empty hi.symm
  have nr (d : Subsets I) (h : IsRight d) : d ≠ ∅ := by
    rintro rfl
    obtain ⟨i, hi⟩ := h
    exact (Finset.singleton_nonempty _).ne_empty hi.symm
  have hl (x y : Subsets I) : IsLeft (x ∆ y) ↔ IsLeft (σ x ∆ σ y) := by
    have h := hlink x y (a := 0) (b := 2) (by decide)
    have := hempty x y
    have := nl (x ∆ y)
    have := nl (σ x ∆ σ y)
    simp only [Link, le_refl, true_and, show (2 : Fin 4) ≠ 3 by decide, false_and, and_false,
      or_false] at h
    tauto
  have hr (x y : Subsets I) : IsRight (x ∆ y) ↔ IsRight (σ x ∆ σ y) := by
    have h := hlink x y (a := 1) (b := 3) (by decide)
    have := hempty x y
    have := nr (x ∆ y)
    have := nr (σ x ∆ σ y)
    simp only [Link, le_refl, true_and, show (1 : Fin 4) ≠ 0 by decide, false_and,
      or_false, false_or] at h
    tauto
  have np (d : Subsets I) (h : IsPair d) : d ≠ ∅ ∧ ¬IsLeft d ∧ ¬IsRight d := by
    obtain ⟨i, j, -, rfl⟩ := h
    have hc : ({Sum.inl i, Sum.inr j} : Subsets I).card = 2 := Finset.card_pair (by simp)
    refine ⟨by simp, ?_, ?_⟩
    · rintro ⟨k, hk⟩
      rw [hk] at hc
      simp at hc
    · rintro ⟨k, hk⟩
      rw [hk] at hc
      simp at hc
  have hp (x y : Subsets I) : IsPair (x ∆ y) ↔ IsPair (σ x ∆ σ y) := by
    have h := hlink x y (a := 0) (b := 3) (by decide)
    have := hempty x y
    have := hl x y
    have := hr x y
    have := np (x ∆ y)
    have := np (σ x ∆ σ y)
    simp only [Link, show (2 : Fin 4) ≤ 3 by decide, show (0 : Fin 4) ≤ 1 by decide,
      true_and] at h
    tauto
  refine ⟨σ ∅, OrderIso.ext (funext fun p ↦ ?_)⟩
  rw [show p = ⟨p.set, p.level⟩ from rfl, hφ]
  exact Point.ext (translation_of_relations σ hl hr hp p.set) rfl

end Automorphisms

/-- Comparable points have linked sets. -/
theorem link_of_le {p q : Point I} (h : p ≤ q) : Link p.level q.level (p.set ∆ q.set) := by
  rcases h with rfl | h
  · exact Or.inl (symmDiff_self _)
  · exact h.2

/-- Each point on the lowest level is minimal. -/
theorem eq_of_le_zero {p q : Point I} (h : p ≤ q) (hq : q.level = 0) : p = q :=
  le_of_level_eq h (by rw [hq]; have := h.lt_or_eq; rcases this with h | rfl
                       · have := level_lt h; omega
                       · exact hq)

end Point

/-- A link contains at most one left element. -/
theorem Link.left_unique {a b : Fin 4} {d : Subsets I} (h : Link a b d) {i j : I}
    (hi : Sum.inl i ∈ d) (hj : Sum.inl j ∈ d) : i = j := by
  rcases h with rfl | ⟨-, -, k, rfl⟩ | ⟨-, -, k, rfl⟩ | ⟨-, -, k, l, -, rfl⟩ <;> simp_all

/-- Removing elements from a link leaves a link. -/
theorem Link.mono {a b : Fin 4} {d e : Subsets I} (h : Link a b d) (hed : e ⊆ d) : Link a b e := by
  rcases h with rfl | ⟨h1, h2, k, rfl⟩ | ⟨h1, h2, k, rfl⟩ | ⟨h1, h2, k, l, hkl, rfl⟩
  · exact Or.inl (Finset.subset_empty.mp hed)
  · rcases Finset.subset_singleton_iff.mp hed with rfl | rfl
    · exact Or.inl rfl
    · exact Or.inr (Or.inl ⟨h1, h2, k, rfl⟩)
  · rcases Finset.subset_singleton_iff.mp hed with rfl | rfl
    · exact Or.inl rfl
    · exact Or.inr (Or.inr (Or.inl ⟨h1, h2, k, rfl⟩))
  · by_cases hk : Sum.inl k ∈ e <;> by_cases hl : Sum.inr l ∈ e
    · have : e = {Sum.inl k, Sum.inr l} := hed.antisymm (by simp [Finset.insert_subset_iff, hk, hl])
      exact Or.inr (Or.inr (Or.inr ⟨h1, h2, k, l, hkl, this⟩))
    · refine Or.inr (Or.inl ⟨h1, by omega, k, Finset.eq_singleton_iff_unique_mem.mpr ⟨hk, ?_⟩⟩)
      intro x hx
      rcases Finset.mem_insert.mp (hed hx) with h | h
      · exact h
      · exact absurd (Finset.mem_singleton.mp h ▸ hx) hl
    · refine Or.inr (Or.inr (Or.inl ⟨by omega, h2, l,
        Finset.eq_singleton_iff_unique_mem.mpr ⟨hl, ?_⟩⟩))
      intro x hx
      rcases Finset.mem_insert.mp (hed hx) with h | h
      · exact absurd (h ▸ hx) hk
      · exact Finset.mem_singleton.mp h
    · refine Or.inl (Finset.eq_empty_of_forall_notMem fun x hx ↦ ?_)
      rcases Finset.mem_insert.mp (hed hx) with h | h
      · exact hk (h ▸ hx)
      · exact hl (Finset.mem_singleton.mp h ▸ hx)

/-- A link containing a left and a right element is the corresponding pair. -/
theorem Link.eq_pair {a b : Fin 4} {d : Subsets I} (h : Link a b d) {i j : I}
    (hi : Sum.inl i ∈ d) (hj : Sum.inr j ∈ d) : d = {Sum.inl i, Sum.inr j} := by
  rcases h with rfl | ⟨-, -, k, rfl⟩ | ⟨-, -, k, rfl⟩ | ⟨-, -, k, l, -, rfl⟩ <;> simp_all

omit [LinearOrder I] in
/-- Countably many finite sets have countably many left elements. -/
theorem countable_left {C : Set (Subsets I)} (hC : C.Countable) :
    {i : I | ∃ c ∈ C, Sum.inl i ∈ c}.Countable := by
  have : {i : I | ∃ c ∈ C, Sum.inl i ∈ c} = ⋃ c ∈ C, {i | Sum.inl i ∈ c} := by ext; simp
  rw [this]
  exact hC.biUnion fun c _ ↦ (c.finite_toSet.preimage Sum.inl_injective.injOn).countable

/-- An uncountable set exceeds each of its countable subsets. -/
theorem exists_notMem_of_countable {A : Type*} [Uncountable A] {S : Set A} (hS : S.Countable) :
    ∃ i, i ∉ S := by
  by_contra! h
  exact Set.not_countable_univ (hS.mono fun i _ ↦ h i)

omit [LinearOrder I] in
/-- Two left elements can be chosen outside countably many finite sets. -/
theorem exists_new_pair [Uncountable I] {C : Set (Subsets I)} (hC : C.Countable) :
    ∃ i j : I, i ≠ j ∧ ∀ c ∈ C, Sum.inl i ∉ c ∧ Sum.inl j ∉ c := by
  obtain ⟨i, hi⟩ := exists_notMem_of_countable (countable_left hC)
  obtain ⟨j, hj⟩ := exists_notMem_of_countable ((countable_left hC).insert i)
  simp only [Set.mem_insert_iff, Set.mem_ofPred_eq, not_or, not_exists, not_and] at hi hj
  exact ⟨i, j, Ne.symm hj.1, fun c hc ↦ ⟨hi c hc, hj.2 c hc⟩⟩

/-- Countably many sets leave some set at a long distance from all of them. -/
theorem exists_far [Uncountable I] {C : Set (Subsets I)} (hC : C.Countable) :
    ∃ s : Subsets I, ∀ c ∈ C, ∀ a b, ¬Link a b (s ∆ c) := by
  obtain ⟨i, j, hij, h⟩ := exists_new_pair hC
  refine ⟨{Sum.inl i, Sum.inl j}, fun c hc a b hl ↦ hij (hl.left_unique ?_ ?_)⟩
  · simp [Finset.mem_symmDiff, (h c hc).1]
  · simp [Finset.mem_symmDiff, (h c hc).2]

end TopologyByExample.FiniteSubsetOrder
