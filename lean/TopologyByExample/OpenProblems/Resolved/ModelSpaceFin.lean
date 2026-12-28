/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ModelSpaceSide

/-!
# Finite approximations of a locally compact scattered space

A finite condition consists of a finite subset `a` of a linear order, a number `n`, finite sets
`h x j` with `max (h x j) = x` for `x ∈ a` and `j < n`, and finite sets `i x y j` below `x` for
`x < y`. If a point `z` of `h x 0` is separated from `x` by the set `h y j`, then `z` belongs to
`h w 0` for some `w` in `i x y j`. These conditions are due to Juhász, Koszmider and Soukup, *A
first countable, initially `ω₁`-compact but non-compact space*, Definition 4.1.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.GenericSpace

variable {K Ω : Type*} [LinearOrder K] [LinearOrder Ω] [OrderBot Ω]

/-- A finite condition. -/
@[ext]
structure Fp (K : Type*) [LinearOrder K] where
  /-- The finite set of points. -/
  a : Set K
  /-- The number of sets for each point. -/
  n : ℕ
  /-- The point `y` belongs to the set with number `j` of the point `x`. -/
  h : K → ℕ → K → Prop
  /-- The point `z` belongs to the finite set of `x`, `y` and `j`. -/
  i : K → K → ℕ → K → Prop
  /-- There are finitely many points. -/
  fin : a.Finite
  /-- There is at least one set for each point. -/
  pos : 0 < n
  /-- The sets are subsets of `a`. -/
  h_dom : ∀ {x j y}, h x j y → x ∈ a ∧ j < n ∧ y ∈ a ∧ y ≤ x
  /-- A point belongs to its sets. -/
  h_self : ∀ {x j}, x ∈ a → j < n → h x j x
  /-- The set with number `0` is the largest one. -/
  h_zero : ∀ {x j y}, h x j y → h x 0 y
  /-- The finite sets lie below the first point. -/
  i_dom : ∀ {x y j z}, i x y j z → x ∈ a ∧ y ∈ a ∧ x < y ∧ j < n ∧ z ∈ a ∧ z < x
  /-- The points of `h x 0` that are separated from `x` are covered. -/
  rel : ∀ {x y j z}, x ∈ a → y ∈ a → x < y → j < n → h x 0 z → ¬(h y j x ↔ h y j z) →
    ∃ w, i x y j w ∧ h w 0 z

/-- The finite condition `u` respects the side condition `s`. -/
structure Fp.Ok (s : Side K Ω) (u : Fp K) : Prop where
  /-- The points belong to the side condition. -/
  sub : u.a ⊆ s.A
  /-- The points of the finite sets have small values. -/
  le : ∀ {x y j z}, u.i x y j z → s.ρ z y ≤ s.ρ x y

/-- The finite condition `v` extends the finite condition `u`. -/
structure Fp.Ext (u v : Fp K) : Prop where
  /-- The set of points grows. -/
  sub : u.a ⊆ v.a
  /-- The number of sets grows. -/
  le : u.n ≤ v.n
  /-- The sets keep their trace. -/
  h : ∀ {x j y}, x ∈ u.a → j < u.n → y ∈ u.a → (v.h x j y ↔ u.h x j y)
  /-- The finite sets do not change. -/
  i : ∀ {x y j z}, x ∈ u.a → y ∈ u.a → j < u.n → (v.i x y j z ↔ u.i x y j z)

variable {s t : Side K Ω} {u v w : Fp K}

theorem Fp.Ext.refl (u : Fp K) : u.Ext u := ⟨subset_rfl, le_rfl, fun _ _ _ ↦ .rfl, fun _ _ _ ↦ .rfl⟩

theorem Fp.Ext.trans (h : u.Ext v) (h' : v.Ext w) : u.Ext w :=
  ⟨h.sub.trans h'.sub, h.le.trans h'.le,
    fun hx hj hy ↦ (h'.h (h.sub hx) (hj.trans_le h.le) (h.sub hy)).trans (h.h hx hj hy),
    fun hx hy hj ↦ (h'.i (h.sub hx) (h.sub hy) (hj.trans_le h.le)).trans (h.i hx hy hj)⟩

theorem Fp.Ok.mono (h : u.Ok s) (hs : s.Ext t) : u.Ok t := by
  refine ⟨h.sub.trans hs.sub, fun {x y j z} hi ↦ ?_⟩
  obtain ⟨hx, hy, hxy, -, hz, hzx⟩ := u.i_dom hi
  rw [hs.agree z (h.sub hz) y (h.sub hy) (hzx.trans hxy), hs.agree x (h.sub hx) y (h.sub hy) hxy]
  exact h.le hi

/-- Isolated points and trivial sets can be added to a finite condition. -/
def Fp.grow (u : Fp K) (C : Set K) (hC : C.Finite) (m : ℕ) (hm : u.n ≤ m) : Fp K where
  a := u.a ∪ C
  n := m
  h x j y := u.h x j y ∨ (x ∉ u.a ∨ u.n ≤ j) ∧ x ∈ u.a ∪ C ∧ j < m ∧ y = x
  i := u.i
  fin := u.fin.union hC
  pos := u.pos.trans_le hm
  h_dom := by
    rintro x j y (h | ⟨-, hx, hj, rfl⟩)
    · obtain ⟨h₁, h₂, h₃, h₄⟩ := u.h_dom h
      exact ⟨.inl h₁, h₂.trans_le hm, .inl h₃, h₄⟩
    · exact ⟨hx, hj, hx, le_rfl⟩
  h_self := by
    intro x j hx hj
    by_cases h : x ∈ u.a ∧ j < u.n
    · exact .inl (u.h_self h.1 h.2)
    · refine .inr ⟨?_, hx, hj, rfl⟩
      by_cases h' : x ∈ u.a
      · exact .inr (not_lt.mp fun h'' ↦ h ⟨h', h''⟩)
      · exact .inl h'
  h_zero := by
    rintro x j y (h | ⟨-, hx, hj, rfl⟩)
    · exact .inl (u.h_zero h)
    · by_cases h : y ∈ u.a
      · exact .inl (u.h_self h u.pos)
      · exact .inr ⟨.inl h, hx, (Nat.zero_le _).trans_lt hj, rfl⟩
  i_dom h := by
    obtain ⟨h₁, h₂, h₃, h₄, h₅, h₆⟩ := u.i_dom h
    exact ⟨.inl h₁, .inl h₂, h₃, h₄.trans_le hm, .inl h₅, h₆⟩
  rel := by
    rintro x y j z - - hxy - (hz | ⟨-, -, -, rfl⟩) hne
    · obtain ⟨hx, -, hz', hzx⟩ := u.h_dom hz
      by_cases h : y ∈ u.a ∧ j < u.n
      · have h₁ (z) : (u.h y j z ∨ (y ∉ u.a ∨ u.n ≤ j) ∧ y ∈ u.a ∪ C ∧ j < m ∧ z = y) ↔
            u.h y j z := or_iff_left fun h' ↦ h'.1.elim (· h.1) (not_le.mpr h.2)
        rw [h₁, h₁] at hne
        obtain ⟨w, hw, hz⟩ := u.rel hx h.1 hxy h.2 hz hne
        exact ⟨w, hw, .inl hz⟩
      · refine (hne ⟨?_, ?_⟩).elim
        · rintro (h' | ⟨-, -, -, rfl⟩)
          · exact (h ⟨(u.h_dom h').1, (u.h_dom h').2.1⟩).elim
          · exact hxy.false.elim
        · rintro (h' | ⟨-, -, -, rfl⟩)
          · exact (h ⟨(u.h_dom h').1, (u.h_dom h').2.1⟩).elim
          · exact (hzx.trans_lt hxy).false.elim
    · exact (hne .rfl).elim

theorem Fp.ext_grow (u : Fp K) {C : Set K} (hC : C.Finite) {m : ℕ} (hm : u.n ≤ m) :
    u.Ext (u.grow C hC m hm) :=
  ⟨Set.subset_union_left, hm, fun hx hj _ ↦ or_iff_left fun h ↦ h.1.elim (· hx) (not_le.mpr hj),
    fun _ _ _ ↦ .rfl⟩

theorem Fp.Ok.grow (h : u.Ok s) {C : Set K} (hC : C.Finite) (hCs : C ⊆ s.A) {m : ℕ}
    (hm : u.n ≤ m) : (u.grow C hC m hm).Ok s :=
  ⟨Set.union_subset h.sub hCs, h.le⟩

/-- The restriction of a finite condition to a closed set of points. -/
def Fp.restrict (u : Fp K) (S : Set K) (hS : ∀ {x y j z}, x ∈ S → y ∈ S → u.i x y j z → z ∈ S) :
    Fp K where
  a := u.a ∩ S
  n := u.n
  h x j y := u.h x j y ∧ x ∈ S ∧ y ∈ S
  i x y j z := u.i x y j z ∧ x ∈ S ∧ y ∈ S
  fin := u.fin.subset Set.inter_subset_left
  pos := u.pos
  h_dom h := ⟨⟨(u.h_dom h.1).1, h.2.1⟩, (u.h_dom h.1).2.1, ⟨(u.h_dom h.1).2.2.1, h.2.2⟩,
    (u.h_dom h.1).2.2.2⟩
  h_self hx hj := ⟨u.h_self hx.1 hj, hx.2, hx.2⟩
  h_zero h := ⟨u.h_zero h.1, h.2⟩
  i_dom h := by
    obtain ⟨h₁, h₂, h₃, h₄, h₅, h₆⟩ := u.i_dom h.1
    exact ⟨⟨h₁, h.2.1⟩, ⟨h₂, h.2.2⟩, h₃, h₄, ⟨h₅, hS h.2.1 h.2.2 h.1⟩, h₆⟩
  rel := by
    intro x y j z hx hy hxy hj hz hne
    rw [and_iff_left ⟨hy.2, hx.2⟩, and_iff_left ⟨hy.2, hz.2.2⟩] at hne
    obtain ⟨w, hw, hw'⟩ := u.rel hx.1 hy.1 hxy hj hz.1 hne
    exact ⟨w, ⟨hw, hx.2, hy.2⟩, hw', hS hx.2 hy.2 hw, hz.2.2⟩

theorem Fp.restrict_ext (u : Fp K) {S : Set K}
    (hS : ∀ {x y j z}, x ∈ S → y ∈ S → u.i x y j z → z ∈ S) : (u.restrict S hS).Ext u :=
  ⟨Set.inter_subset_left, le_rfl, fun hx _ hy ↦ (and_iff_left ⟨hx.2, hy.2⟩).symm,
    fun hx hy _ ↦ (and_iff_left ⟨hx.2, hy.2⟩).symm⟩

/-- The set of points of a weaker side condition is closed. -/
theorem Fp.Ok.closed (h : u.Ok t) (hs : s.Ext t) {x y z : K} {j : ℕ} (hx : x ∈ s.A) (hy : y ∈ s.A)
    (hi : u.i x y j z) : z ∈ s.A := by
  obtain ⟨-, -, hxy, -, hz, hzx⟩ := u.i_dom hi
  exact hs.mem_of_le (h.sub hz) hx hy hzx hxy (h.le hi)

theorem Fp.Ok.restrict (h : u.Ok t) (hs : s.Ext t) :
    (u.restrict s.A (h.closed hs)).Ok s := by
  refine ⟨Set.inter_subset_right, fun {x y j z} hi ↦ ?_⟩
  obtain ⟨-, -, hxy, -, -, hzx⟩ := u.i_dom hi.1
  have hz := h.closed hs hi.2.1 hi.2.2 hi.1
  rw [← hs.agree z hz y hi.2.2 (hzx.trans hxy), ← hs.agree x hi.2.1 y hi.2.2 hxy]
  exact h.le hi.1

/-- There are countably many finite conditions with points from a countable set. -/
theorem Fp.countable {A : Set K} (hA : A.Countable) : {u : Fp K | u.a ⊆ A}.Countable := by
  let N : Set ℕ := Set.univ
  let B : Set (K × ℕ × K) := A ×ˢ N ×ˢ A
  let D : Set (K × K × ℕ × K) := A ×ˢ A ×ˢ N ×ˢ A
  have hN : N.Countable := Set.countable_univ
  have hB : B.Countable := hA.prod (hN.prod hA)
  have hD : D.Countable := hA.prod (hA.prod (hN.prod hA))
  let f (u : Fp K) : Set K × ℕ × Set (K × ℕ × K) × Set (K × K × ℕ × K) :=
    (u.a, u.n, {p | u.h p.1 p.2.1 p.2.2}, {p | u.i p.1 p.2.1 p.2.2.1 p.2.2.2})
  have hf : Function.Injective f := by
    intro u v h
    simp only [f, Prod.mk.injEq, Set.ext_iff, Set.mem_ofPred_eq, Prod.forall] at h
    exact Fp.ext (Set.ext h.1) h.2.1 (funext₃ fun x j y ↦ propext (h.2.2.1 x j y))
      (funext₃ fun x y j ↦ funext fun z ↦ propext (h.2.2.2 x y j z))
  refine Set.MapsTo.countable_of_injOn (f := f) (t := {F | F.Finite ∧ F ⊆ A} ×ˢ N ×ˢ
    {F | F.Finite ∧ F ⊆ B} ×ˢ {F | F.Finite ∧ F ⊆ D}) ?_ hf.injOn
    ((Set.countable_ofPred_finite_subset hA).prod (hN.prod
      ((Set.countable_ofPred_finite_subset hB).prod (Set.countable_ofPred_finite_subset hD))))
  intro u hu
  have hfin := u.fin
  have hn := Set.finite_lt_nat u.n
  refine ⟨⟨hfin, hu⟩, trivial, ⟨(hfin.prod (hn.prod hfin)).subset ?_, ?_⟩,
    (hfin.prod (hfin.prod (hn.prod hfin))).subset ?_, ?_⟩
  · rintro ⟨x, j, y⟩ h
    exact ⟨(u.h_dom h).1, (u.h_dom h).2.1, (u.h_dom h).2.2.1⟩
  · rintro ⟨x, j, y⟩ h
    exact ⟨hu (u.h_dom h).1, trivial, hu (u.h_dom h).2.2.1⟩
  · rintro ⟨x, y, j, z⟩ h
    obtain ⟨h₁, h₂, -, h₄, h₅, -⟩ := u.i_dom h
    exact ⟨h₁, h₂, h₄, h₅⟩
  · rintro ⟨x, y, j, z⟩ h
    obtain ⟨h₁, h₂, -, h₄, h₅, -⟩ := u.i_dom h
    exact ⟨hu h₁, hu h₂, trivial, hu h₅⟩

/-- A condition consists of a side condition and a finite condition that respects it. -/
structure Cond (K Ω : Type*) [LinearOrder K] [LinearOrder Ω] [OrderBot Ω] where
  /-- The side condition. -/
  s : Side K Ω
  /-- The finite condition. -/
  u : Fp K
  /-- The finite condition respects the side condition. -/
  ok : u.Ok s

/-- The condition `q` extends the condition `p`. -/
def Cond.Ext (p q : Cond K Ω) : Prop := p.s.Ext q.s ∧ p.u.Ext q.u

theorem Cond.Ext.refl (p : Cond K Ω) : p.Ext p := ⟨.refl _, .refl _⟩

theorem Cond.Ext.trans {p q r : Cond K Ω} (h : p.Ext q) (h' : q.Ext r) : p.Ext r :=
  ⟨h.1.trans h'.1, h.2.trans h'.2⟩

/-- Every condition has an extension that contains given points and has many sets. -/
theorem Cond.exists_grow (hΩ : ∀ ν : Ω, ∃ μ, ν < μ) (p : Cond K Ω) {C : Set K} (hC : C.Finite)
    (m : ℕ) : ∃ q : Cond K Ω, p.Ext q ∧ C ⊆ q.u.a ∧ m ≤ q.u.n := by
  obtain ⟨t, ht, hA⟩ := p.s.exists_add hΩ hC.countable
  refine ⟨⟨t, p.u.grow C hC (max p.u.n m) (le_max_left _ _),
    (p.ok.mono ht).grow hC (hA ▸ Set.subset_union_right) (le_max_left _ _)⟩,
    ⟨ht, p.u.ext_grow hC (le_max_left _ _)⟩,
    Set.subset_union_right, le_max_right _ _⟩

end TopologyByExample.OpenProblems.Resolved.GenericSpace
